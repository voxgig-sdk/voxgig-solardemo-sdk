package main

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"strings"

	"github.com/google/jsonschema-go/jsonschema"
	"github.com/modelcontextprotocol/go-sdk/mcp"
	sdk "github.com/voxgig-sdk/voxgig-solardemo-sdk/go"
)

// ListArgs is what an agent sends to voxgig-solardemo_list.
type ListArgs struct {
	Entity string         `json:"entity" jsonschema:"one of: moon | planet"`
	Query  map[string]any `json:"query,omitempty" jsonschema:"filter map; moon needs one naming the parent, and for the others omit it for the first page"`
}

// LoadArgs is what an agent sends to voxgig-solardemo_load.
type LoadArgs struct {
	Entity string         `json:"entity" jsonschema:"one of: moon | planet"`
	Query  map[string]any `json:"query" jsonschema:"match map naming the record by its identifying fields"`
}

func registerTools(server *mcp.Server, client *sdk.VoxgigSolardemoSDK) {
	mcp.AddTool(server, &mcp.Tool{
		Name:        "voxgig-solardemo_list",
		Description: "List records from VoxgigSolardemo. Args: entity, query (filter map; moon needs one naming the parent, and for the others omit it for the first page). Returns the first page of records under `items` as JSON.",
		Annotations: &mcp.ToolAnnotations{ReadOnlyHint: true},
		InputSchema: entitySchema[ListArgs]("moon", "planet"),
	}, func(ctx context.Context, req *mcp.CallToolRequest, args ListArgs) (*mcp.CallToolResult, any, error) {
		return runOp(ctx, client, "list", args.Entity, args.Query)
	})
	mcp.AddTool(server, &mcp.Tool{
		Name:        "voxgig-solardemo_load",
		Description: "Load one record from VoxgigSolardemo. Args: entity, query (match map naming the record by its identifying fields). Returns the record as JSON.",
		Annotations: &mcp.ToolAnnotations{ReadOnlyHint: true},
		InputSchema: entitySchema[LoadArgs]("moon", "planet"),
	}, func(ctx context.Context, req *mcp.CallToolRequest, args LoadArgs) (*mcp.CallToolResult, any, error) {
		return runOp(ctx, client, "load", args.Entity, args.Query)
	})
}

// entitySchema is the schema inferred from In, its entity limited to the
// entities the tool serves.
func entitySchema[In any](names ...string) *jsonschema.Schema {
	schema, err := jsonschema.For[In](nil)
	if err != nil {
		panic(err)
	}
	enum := make([]any, len(names))
	for i, name := range names {
		enum[i] = name
	}
	schema.Properties["entity"].Enum = enum
	return schema
}

func runOp(_ context.Context, client *sdk.VoxgigSolardemoSDK, op string, entity string, input map[string]any) (*mcp.CallToolResult, any, error) {
	ent, err := entityFor(client, entity)
	if err != nil {
		return opError(err)
	}

	var result any
	switch op {
	case "list":
		result, err = ent.List(input, nil)
	case "load":
		result, err = ent.Load(input, nil)
	case "create":
		result, err = ent.Create(input, nil)
	case "update":
		result, err = ent.Update(input, nil)
	case "patch":
		result, err = ent.Patch(input, nil)
	case "remove":
		result, err = ent.Remove(input, nil)
	default:
		return toolError(fmt.Sprintf("unknown op %q", op))
	}
	if err != nil {
		return opError(err)
	}

	data := extractData(result)
	// MCP requires structuredContent to be an object, so a list is wrapped.
	switch items := data.(type) {
	case []any:
		data = map[string]any{"items": items}
	case nil:
		if "list" == op {
			data = map[string]any{"items": []any{}}
		}
	}
	return answer(data)
}

// answer marshals data once: the MCP library sends structured content that is
// already bytes as it is, and the text is those bytes indented. No data has
// no structured content, as the library gives none for a nil value.
func answer(data any) (*mcp.CallToolResult, any, error) {
	structured, err := json.Marshal(data)
	if err != nil {
		return toolError(fmt.Sprintf("marshal: %v", err))
	}
	var text bytes.Buffer
	if err := json.Indent(&text, structured, "", "  "); err != nil {
		return toolError(fmt.Sprintf("marshal: %v", err))
	}
	res := &mcp.CallToolResult{
		Content: []mcp.Content{
			&mcp.TextContent{Text: text.String()},
		},
	}
	if data != nil {
		res.StructuredContent = json.RawMessage(structured)
	}
	return res, nil, nil
}

// entityFor dispatches on the lowercase entity name. The generator
// emits one `case "<name>":` per entity defined in the SDK model.
func entityFor(client *sdk.VoxgigSolardemoSDK, name string) (sdk.VoxgigSolardemoEntityBase, error) {
	switch strings.ToLower(name) {
	case "moon":
		return client.Moon(nil), nil
	case "planet":
		return client.Planet(nil), nil
	}
	return nil, fmt.Errorf("unknown entity %q", name)
}

// Data() already returns a copy, and only a list holds entities, so nothing
// else is walked or copied.
func extractData(x any) any {
	switch v := x.(type) {
	case sdk.Entity:
		return v.Data()
	case []any:
		out := make([]any, len(v))
		for i, item := range v {
			if ent, ok := item.(sdk.Entity); ok {
				out[i] = ent.Data()
			} else {
				out[i] = item
			}
		}
		return out
	}
	return x
}

// The variables the credential is read from.
var credentialVars = []string{}

// opError is an operation's error as the SDK made it, and, after a 401 or 403,
// a sentence naming the credential variables that are unset.
func opError(err error) (*mcp.CallToolResult, any, error) {
	if line := unsetLine(err); "" != line {
		return toolError(err.Error() + "\n" + line + ".")
	}
	return toolError(err.Error())
}

// unsetLine names the credential variables that are unset, after a 401 or 403
// or a client refused for want of its credential; empty otherwise.
func unsetLine(err error) string {
	var sdkErr *sdk.VoxgigSolardemoError
	if !errors.As(err, &sdkErr) ||
		(401 != sdkErr.Status && 403 != sdkErr.Status && "auth_required" != sdkErr.Code) {
		return ""
	}
	unset := []string{}
	for _, name := range credentialVars {
		if os.Getenv(name) == "" {
			unset = append(unset, name)
		}
	}
	switch len(unset) {
	case 0:
		return ""
	case 1:
		return unset[0] + " is not set"
	}
	return strings.Join(unset, " and ") + " are not set"
}

func toolError(msg string) (*mcp.CallToolResult, any, error) {
	return &mcp.CallToolResult{
		IsError: true,
		Content: []mcp.Content{
			&mcp.TextContent{Text: msg},
		},
	}, nil, nil
}

// hint is an MCP annotation that defaults to true unless stated.
func hint(b bool) *bool {
	return &b
}
