package sdktest

import (
	"fmt"
	"os"
	"strings"
	"testing"

	sdk "github.com/voxgig-sdk/voxgig-solardemo-sdk/go"
	"github.com/voxgig-sdk/voxgig-solardemo-sdk/go/core"

	vs "github.com/voxgig-sdk/voxgig-solardemo-sdk/go/utility/struct"
)

// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const moonEntityLiveStrict = true


func TestMoonEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.Moon(nil)
		if ent == nil {
			t.Fatal("expected non-nil MoonEntity")
		}
	})

	t.Run("validate", func(t *testing.T) {
		if !fhHasFeature("validate") {
			t.Skip("feature not present in this SDK: validate")
		}
		called := 0
		sink := func(map[string]any) { called++; panic("sink failure") }
		client := sdk.TestSDK(nil, atPath(map[string]any{
			"feature": map[string]any{"validate": map[string]any{"active": true, "sink": sink}},
		}))
		_, err := client.Moon(nil).List(map[string]any{"planet_id": 1}, nil)
		if sdkerr, ok := err.(*core.VoxgigSolardemoError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected the sink once, got %d call(s)", called)
		}
	})

	t.Run("create-route", func(t *testing.T) {
		client := sdk.TestSDK(nil, nil)
		given := func() map[string]any { return map[string]any{"planet_id": "route101"} }
		dflt := sdk.TestSDK(nil, atPath(map[string]any{"params": given()}))
		for i, call := range []struct {
			ent  core.VoxgigSolardemoEntityBase
			data map[string]any
		}{{client.Moon(given()), map[string]any{}}, {client.Moon(nil), given()},
			{dflt.Moon(nil), map[string]any{}}} {
			explain := map[string]any{}
			if _, err := call.ent.Create(call.data, map[string]any{"explain": explain}); err != nil {
				t.Fatalf("create %d: %v", i, err)
			}
			fetchdef, _ := explain["fetchdef"].(map[string]any)
			url, _ := fetchdef["url"].(string)
			for _, val := range []string{"route101"} {
				if !strings.Contains(url, val) {
					t.Fatalf("create %d: %q lacks %q", i, url, val)
				}
			}
		}
	})

	t.Run("direct-route", func(t *testing.T) {
		dflt := sdk.TestSDK(nil, atPath(map[string]any{"params": map[string]any{"planet_id": "route101"}}))
		fetchdef, err := dflt.Prepare(map[string]any{"path": "/api/planet/{planet_id}/moon", "method": "GET"})
		if err != nil {
			t.Fatalf("prepare: %v", err)
		}
		url, _ := fetchdef["url"].(string)
		for _, val := range []string{"route101"} {
			if !strings.Contains(url, val) {
				t.Fatalf("%q lacks %q", url, val)
			}
		}
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := moonBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"create", "list", "update", "load", "remove"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "moon." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"moon.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /api/planet/{planet_id}/moon\"}")
			t.Log("LIVE STEP {\"id\":\"moon.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PUT /api/planet/{planet_id}/moon/{moon_id}\"}")
			t.Log("LIVE STEP {\"id\":\"moon.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /api/planet/{planet_id}/moon/{moon_id}\"}")
			t.Log("LIVE STEP {\"id\":\"moon.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}")
		if setup.live {
			for _, _liveKey := range []string{"planet01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, moonEntityLiveStrict, "Live entity test blocked: needs %s via VOXGIG_SOLARDEMO_TEST_MOON_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client
		if setup.live {
			var _liveId any
			if !setup.syntheticOnly {
				_liveId = setup.idmap["moon01"]
			}
			livePace()
			liveExisting(t, moonEntityLiveStrict, setup.data, "moon", "id", _liveId,
				func() (any, error) {
					return client.Moon(nil).List(map[string]any{"planet_id": setup.idmap["planet01"]}, nil)
				})
		}

		// Bootstrap entity data from existing test data (no create step in flow).
		moonRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.moon")))
		var moonRef01Data map[string]any
		if len(moonRef01DataRaw) > 0 {
			moonRef01Data = core.ToMapAny(moonRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = moonRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		moonRef01Ent := client.Moon(nil)
		moonRef01Match := map[string]any{
			"planet_id": setup.idmap["planet01"],
		}

		moonRef01ListResult, err := moonRef01Ent.List(moonRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, moonRef01ListOk := moonRef01ListResult.([]any)
		if !moonRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", moonRef01ListResult)
		}

		if setup.live {
			livePace()
		}
		// LOAD
		moonRef01MatchDt0 := map[string]any{
			"id": moonRef01Data["id"],
		}
		switch v := moonRef01Data["planet_id"].(type) {
		case string, bool, float64, int, int64:
			moonRef01MatchDt0["planet_id"] = v
		default:
			if v := setup.idmap["planet_id"]; v != nil {
				moonRef01MatchDt0["planet_id"] = v
			} else {
				moonRef01MatchDt0["planet_id"] = setup.idmap["planet01"]
			}
		}
		moonRef01DataDt0Loaded, err := moonRef01Ent.Load(moonRef01MatchDt0, nil)
		if err != nil {
			t.Fatalf("load failed: %v", err)
		}
		moonRef01DataDt0LoadResult := core.ToMapAny(entityData(moonRef01DataDt0Loaded))
		if moonRef01DataDt0LoadResult == nil {
			t.Fatal("expected load result to be a map")
		}
		if !liveSameId(moonRef01DataDt0LoadResult["id"], moonRef01Data["id"]) {
			t.Fatal("expected load result id to match")
		}

		return
		}

		if setup.live {
			for _, _liveKey := range []string{"planet01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, moonEntityLiveStrict, "Live entity test blocked: needs %s via VOXGIG_SOLARDEMO_TEST_MOON_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		if setup.live {
			livePace()
		}
		// CREATE
		moonRef01Ent := client.Moon(nil)
		moonRef01Data := core.ToMapAny(vs.GetProp(
			vs.GetPath(setup.data, []any{"new", "moon"}), "moon_ref01"))
		moonRef01Data["planet_id"] = setup.idmap["planet01"]

		moonRef01DataResult, err := moonRef01Ent.Create(moonRef01Data, nil)
		if err != nil {
			t.Fatalf("create failed: %v", err)
		}
		moonRef01Data = core.ToMapAny(entityData(moonRef01DataResult))
		if moonRef01Data == nil {
			t.Fatal("expected create result to be a map")
		}
		if moonRef01Data["id"] == nil {
			t.Fatal("expected created entity to have an id")
		}

		if setup.live {
			livePace()
		}
		// LIST
		moonRef01Match := map[string]any{
			"planet_id": setup.idmap["planet01"],
		}

		moonRef01ListResult, err := moonRef01Ent.List(moonRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		moonRef01List, moonRef01ListOk := moonRef01ListResult.([]any)
		if !moonRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", moonRef01ListResult)
		}

		foundItem := vs.Select(entityListToData(moonRef01List), map[string]any{"id": moonRef01Data["id"]})
		if vs.IsEmpty(foundItem) {
			t.Fatal("expected to find created entity in list")
		}

		if setup.live {
			livePace()
		}
		// UPDATE
		moonRef01DataUp0Up := map[string]any{
			"id": moonRef01Data["id"],
			"planet_id": setup.idmap["planet_id"],
		}

		moonRef01MarkdefUp0Name := "kind"
		moonRef01MarkdefUp0Value := fmt.Sprintf("Mark01-moon_ref01_%d", setup.now)
		moonRef01DataUp0Up[moonRef01MarkdefUp0Name] = moonRef01MarkdefUp0Value

		moonRef01ResdataUp0Result, err := moonRef01Ent.Update(moonRef01DataUp0Up, nil)
		if err != nil {
			t.Fatalf("update failed: %v", err)
		}
		moonRef01ResdataUp0 := core.ToMapAny(entityData(moonRef01ResdataUp0Result))
		if moonRef01ResdataUp0 == nil {
			t.Fatal("expected update result to be a map")
		}
		if !liveSameId(moonRef01ResdataUp0["id"], moonRef01DataUp0Up["id"]) {
			t.Fatal("expected update result id to match")
		}
		if moonRef01ResdataUp0[moonRef01MarkdefUp0Name] != moonRef01MarkdefUp0Value {
			t.Fatalf("expected %s to be updated, got %v", moonRef01MarkdefUp0Name, moonRef01ResdataUp0[moonRef01MarkdefUp0Name])
		}

		if setup.live {
			livePace()
		}
		// LOAD
		moonRef01MatchDt0 := map[string]any{
			"id": moonRef01Data["id"],
		}
		switch v := moonRef01Data["planet_id"].(type) {
		case string, bool, float64, int, int64:
			moonRef01MatchDt0["planet_id"] = v
		default:
			if v := setup.idmap["planet_id"]; v != nil {
				moonRef01MatchDt0["planet_id"] = v
			} else {
				moonRef01MatchDt0["planet_id"] = setup.idmap["planet01"]
			}
		}
		moonRef01DataDt0Loaded, err := moonRef01Ent.Load(moonRef01MatchDt0, nil)
		if err != nil {
			t.Fatalf("load failed: %v", err)
		}
		moonRef01DataDt0LoadResult := core.ToMapAny(entityData(moonRef01DataDt0Loaded))
		if moonRef01DataDt0LoadResult == nil {
			t.Fatal("expected load result to be a map")
		}
		if !liveSameId(moonRef01DataDt0LoadResult["id"], moonRef01Data["id"]) {
			t.Fatal("expected load result id to match")
		}

		if setup.live {
			livePace()
		}
		// REMOVE
		moonRef01MatchRm0 := map[string]any{
			"id": moonRef01Data["id"],
		}
		if v := setup.idmap["planet_id"]; v != nil {
			moonRef01MatchRm0["planet_id"] = v
		} else {
			moonRef01MatchRm0["planet_id"] = setup.idmap["planet01"]
		}
		if !setup.live {
			moonRef01MatchRm0Found, err := moonRef01Ent.Load(moonRef01MatchRm0, nil)
			if err != nil || !liveSameId(core.ToMapAny(entityData(moonRef01MatchRm0Found))["id"], moonRef01Data["id"]) {
				t.Fatalf("load before remove failed: %v", err)
			}
		}
		_, err = moonRef01Ent.Remove(moonRef01MatchRm0, nil)
		if err != nil {
			t.Fatalf("remove failed: %v", err)
		}
		if !setup.live {
			_, err = moonRef01Ent.Load(moonRef01MatchRm0, nil)
			if nf, ok := err.(interface{ NotFound() bool }); !ok || !nf.NotFound() {
				t.Fatalf("expected the removed record to be not found: %v", err)
			}
		}

		if setup.live {
			livePace()
		}
		// LIST
		moonRef01MatchRt0 := map[string]any{
			"planet_id": setup.idmap["planet01"],
		}

		moonRef01ListRt0Result, err := moonRef01Ent.List(moonRef01MatchRt0, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		moonRef01ListRt0, moonRef01ListRt0Ok := moonRef01ListRt0Result.([]any)
		if !moonRef01ListRt0Ok {
			t.Fatalf("expected list result to be an array, got %T", moonRef01ListRt0Result)
		}

		notFoundItem := vs.Select(entityListToData(moonRef01ListRt0), map[string]any{"id": moonRef01Data["id"]})
		if !vs.IsEmpty(notFoundItem) {
			t.Fatal("expected removed entity to not be in list")
		}

	})
}

func moonBasicSetup(extra map[string]any) *entityTestSetup {
	return setupEntity(entitySetupSpec{
		name:    "moon",
		data:    "MoonTestData.json",
		entid:   "VOXGIG_SOLARDEMO_TEST_MOON_ENTID",
		idnames: []any{"moon01", "moon02", "moon03", "planet01", "planet02", "planet03"},
		aliases: [][2]string{{"planet_id", "planet01"}},
	}, extra)
}
