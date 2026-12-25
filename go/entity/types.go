// Typed models for the VoxgigSolardemo SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
// @voxgig/apidef VALID_CANON). Do not edit by hand.
package entity

import (
	"encoding/json"
	"reflect"
	"strings"

	"github.com/voxgig-sdk/voxgig-solardemo-sdk/go/core"
)

// Moon is the typed data model for the moon entity.
type Moon struct {
	Diameter float64 `json:"diameter"`
	Id string `json:"id"`
	Kind string `json:"kind"`
	Name string `json:"name"`
	PlanetId string `json:"planet_id"`
}

// MoonMatch is what MoonEntity.MatchTyped holds: a field of the record or a path
// parameter of a route. A name given more than one type is any.
type MoonMatch struct {
	Diameter *float64 `json:"diameter,omitempty"`
	Id *string `json:"id,omitempty"`
	Kind *string `json:"kind,omitempty"`
	Name *string `json:"name,omitempty"`
	PlanetId *string `json:"planet_id,omitempty"`
}

// MoonLoadMatch is the typed request payload for MoonEntity.LoadTyped.
type MoonLoadMatch struct {
	Id string `json:"id"`
	PlanetId string `json:"planet_id"`
}

// MoonListMatch is the typed request payload for MoonEntity.ListTyped.
type MoonListMatch struct {
	PlanetId string `json:"planet_id"`
}

// MoonCreateData is the typed request payload for MoonEntity.CreateTyped.
type MoonCreateData struct {
	PlanetId string `json:"planet_id"`
	Diameter float64 `json:"diameter"`
	Id string `json:"id"`
	Kind string `json:"kind"`
	Name string `json:"name"`
}

// MoonUpdateData is the typed request payload for MoonEntity.UpdateTyped.
type MoonUpdateData struct {
	Id string `json:"id"`
	PlanetId string `json:"planet_id"`
	Diameter *float64 `json:"diameter,omitempty"`
	Kind *string `json:"kind,omitempty"`
	Name *string `json:"name,omitempty"`
}

// MoonRemoveMatch is the typed request payload for MoonEntity.RemoveTyped.
type MoonRemoveMatch struct {
	Id string `json:"id"`
	PlanetId string `json:"planet_id"`
}

// Planet is the typed data model for the planet entity.
type Planet struct {
	Diameter float64 `json:"diameter"`
	ForbidReason *string `json:"forbidReason,omitempty"`
	ForbidState *string `json:"forbidState,omitempty"`
	Id string `json:"id"`
	Kind string `json:"kind"`
	Name string `json:"name"`
	TerraformState *string `json:"terraformState,omitempty"`
}

// PlanetMatch is what PlanetEntity.MatchTyped holds: a field of the record or a path
// parameter of a route. A name given more than one type is any.
type PlanetMatch struct {
	Diameter *float64 `json:"diameter,omitempty"`
	ForbidReason *string `json:"forbidReason,omitempty"`
	ForbidState *string `json:"forbidState,omitempty"`
	Id *string `json:"id,omitempty"`
	Kind *string `json:"kind,omitempty"`
	Name *string `json:"name,omitempty"`
	TerraformState *string `json:"terraformState,omitempty"`
}

// PlanetLoadMatch is the typed request payload for PlanetEntity.LoadTyped.
type PlanetLoadMatch struct {
	Id string `json:"id"`
}

// PlanetListMatch is the typed request payload for PlanetEntity.ListTyped.
type PlanetListMatch struct {
	Diameter *float64 `json:"diameter,omitempty"`
	ForbidReason *string `json:"forbidReason,omitempty"`
	ForbidState *string `json:"forbidState,omitempty"`
	Id *string `json:"id,omitempty"`
	Kind *string `json:"kind,omitempty"`
	Name *string `json:"name,omitempty"`
	TerraformState *string `json:"terraformState,omitempty"`
}

// PlanetCreateData is the typed request payload for PlanetEntity.CreateTyped.
type PlanetCreateData struct {
	Diameter float64 `json:"diameter"`
	Id string `json:"id"`
	Kind string `json:"kind"`
	Name string `json:"name"`
}

// PlanetUpdateData is the typed request payload for PlanetEntity.UpdateTyped.
type PlanetUpdateData struct {
	Id string `json:"id"`
	Diameter *float64 `json:"diameter,omitempty"`
	Kind *string `json:"kind,omitempty"`
	Name *string `json:"name,omitempty"`
}

// PlanetRemoveMatch is the typed request payload for PlanetEntity.RemoveTyped.
type PlanetRemoveMatch struct {
	Id string `json:"id"`
}

// asMap turns a typed request/data struct into the map[string]any the
// runtime op pipeline consumes, honouring the json tags above.
func asMap(v any) map[string]any {
	out := map[string]any{}
	b, err := json.Marshal(v)
	if err != nil {
		return out
	}
	_ = json.Unmarshal(b, &out)
	return out
}

// asData is asMap for the data a call sends, with file content as it was given:
// JSON would write it as text.
func asData(v any) map[string]any {
	out := asMap(v)
	data := reflect.ValueOf(v)
	for i := 0; i < data.NumField(); i++ {
		held := reflect.Indirect(data.Field(i))
		if held.IsValid() && holdsFile(held.Interface()) {
			name, _, _ := strings.Cut(data.Type().Field(i).Tag.Get("json"), ",")
			out[name] = held.Interface()
		}
	}
	return out
}

// holdsFile reports whether a value is the content of a file, or a list of them.
func holdsFile(v any) bool {
	if content, ok := v.([]byte); ok {
		return nil != content
	}
	if list, ok := v.([]any); ok {
		for _, item := range list {
			if holdsFile(item) {
				return true
			}
		}
	}
	_, source := core.AsAnySource(v)
	return source || core.IsStream(v)
}

// entityData unwraps an entity to its data map.
//
// Operations resolve to the ENTITY, not the raw data, and an
// entity's fields are UNEXPORTED — marshalling one directly yields `{}`, so
// every typed accessor would silently hand back a zero-valued struct. The
// typed boundary therefore takes the data hop first.
func entityData(v any) any {
	if ent, ok := v.(core.Entity); ok {
		return ent.Data()
	}
	return v
}

// typedFrom decodes a runtime value (an entity, or the map[string]any the op
// pipeline produced) into a typed model T via a JSON round-trip. On any error
// it returns the zero value of T; the op's own (value, error) tuple carries
// the real error.
func typedFrom[T any](v any) T {
	var out T
	v = entityData(v)
	if v == nil {
		return out
	}
	b, err := json.Marshal(v)
	if err != nil {
		return out
	}
	_ = json.Unmarshal(b, &out)
	return out
}

// typedSliceFrom decodes a runtime list value into a typed slice []T via a
// JSON round-trip, for list ops. `list` resolves to a slice of ENTITY
// instances, so each element takes the data hop.
func typedSliceFrom[T any](v any) []T {
	var out []T
	if v == nil {
		return out
	}
	if list, ok := v.([]any); ok {
		unwrapped := make([]any, 0, len(list))
		for _, item := range list {
			unwrapped = append(unwrapped, entityData(item))
		}
		v = unwrapped
	}
	b, err := json.Marshal(v)
	if err != nil {
		return out
	}
	_ = json.Unmarshal(b, &out)
	return out
}
