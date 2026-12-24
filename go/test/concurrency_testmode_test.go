package sdktest

import (
	"sync"
	"testing"

	sdk "github.com/voxgig-sdk/voxgig-solardemo-sdk/go"
)

func TestConcurrentTestModeClients(t *testing.T) {
	var wg sync.WaitGroup
	for g := 0; g < 8; g++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for i := 0; i < 25; i++ {
				seed := map[string]any{"entity": map[string]any{
					"moon": map[string]any{"route101": map[string]any{"id": "route101", "planet_id": "route102"}},
				}}
				client := sdk.TestSDK(seed, nil)
				if _, err := client.Moon(nil).Load(map[string]any{"id": "route101", "planet_id": "route102"}, nil); err != nil {
					t.Errorf("load %d: %v", i, err)
					return
				}
			}
		}()
	}
	wg.Wait()
}

func TestConcurrentTestModeRequests(t *testing.T) {
	seed := map[string]any{"entity": map[string]any{
		"moon": map[string]any{"route101": map[string]any{"id": "route101", "planet_id": "route102"}},
	}}
	client := sdk.TestSDK(seed, nil)
	var wg sync.WaitGroup
	for g := 0; g < 8; g++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for i := 0; i < 25; i++ {
				if _, err := client.Moon(nil).Load(map[string]any{"id": "route101", "planet_id": "route102"}, nil); err != nil {
					t.Errorf("load %d: %v", i, err)
					return
				}
			}
		}()
	}
	wg.Wait()
}
