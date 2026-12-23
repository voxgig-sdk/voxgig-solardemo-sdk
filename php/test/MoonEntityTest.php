<?php
declare(strict_types=1);

// Moon entity test

require_once __DIR__ . '/../voxgigsolardemo_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;
use Voxgig\Struct\Struct as Vs;

class MoonEntityTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    public function test_create_instance(): void
    {
        $testsdk = VoxgigSolardemoSDK::test(null, null);
        $ent = $testsdk->Moon(null);
        $this->assertNotNull($ent);
    }

    public function test_validate(): void
    {
        $cfg = VoxgigSolardemoConfig::shared_config();
        if (!isset($cfg["feature"]["validate"])) {
            $this->markTestSkipped('feature not present in this SDK: validate');
        }
        $client = VoxgigSolardemoSDK::test(null, Runner::atPath(["feature" => ["validate" => ["active" => true]]]));
        $err = null;
        try {
            $client->Moon(null)->list(["planet_id" => 1], null);
        } catch (\Throwable $e) {
            $err = $e;
        }
        $this->assertSame('validate_failed', $err->sdk_code ?? null);
    }

    public function test_create_route(): void
    {
        // explain is copied into the call, so the record is read off its context.
        $watcher = new class () extends VoxgigSolardemoBaseFeature {
            public ?VoxgigSolardemoContext $last = null;

            public function __construct()
            {
                parent::__construct();
                $this->name = 'watcher';
            }

            public function PrePoint(VoxgigSolardemoContext $ctx): void
            {
                $this->last = $ctx;
            }
        };
        $opts = ["feature" => ["test" => ["active" => true]], "extend" => [$watcher]];
        $client = Runner::extendedClient($opts);
        $dflt = Runner::extendedClient(array_merge($opts, ["params" => ["planet_id" => 'route101']]));
        foreach ([[$client->Moon(["planet_id" => 'route101']), []], [$client->Moon(null), ["planet_id" => 'route101']],
            [$dflt->Moon(null), []]] as [$ent, $data]) {
            $this->assertSame($ent, $ent->create($data, ["explain" => ["on" => true]]));
            $url = (string) ($watcher->last?->ctrl->explain["fetchdef"]["url"] ?? "");
            foreach (["planet_id" => 'route101'] as $val) {
                $this->assertStringContainsString((string) $val, $url);
            }
        }
    }

    public function test_direct_route(): void
    {
        $given = ["planet_id" => 'route101'];
        $fetchdef = VoxgigSolardemoSDK::test(null, Runner::atPath(["params" => $given]))
            ->prepare(["path" => '/api/planet/{planet_id}/moon', "method" => "GET"]);
        foreach ($given as $val) {
            $this->assertStringContainsString((string) $val, $fetchdef["url"]);
        }
    }

    public function test_basic_flow(): void
    {
        $setup = moon_basic_setup(null);
        // Per-op sdk-test-control.json skip.
        $_live = !empty($setup["live"]);
        foreach (["create", "list", "update", "load", "remove"] as $_op) {
            [$_shouldSkip, $_reason] = Runner::is_control_skipped("entityOp", "moon." . $_op, $_live ? "live" : "unit");
            if ($_shouldSkip) {
                $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
                return;
            }
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE") {
            fwrite(STDOUT, 'LIVE STEP {"id":"moon.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /api/planet/{planet_id}/moon"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"moon.update.2","state":"excluded","attempted":false,"reason":"GET-only live run: needs PUT /api/planet/{planet_id}/moon/{moon_id}"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"moon.remove.4","state":"excluded","attempted":false,"reason":"GET-only live run: needs DELETE /api/planet/{planet_id}/moon/{moon_id}"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"moon.list.5","state":"excluded","attempted":false,"reason":"GET-only live run: checks a removal this run does not make"}' . "\n");
        if (!empty($setup["live"])) {
            foreach (["planet01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via VOXGIG_SOLARDEMO_TEST_MOON_ENTID");
                }
            }
        }
        $client = $setup["client"];
        if (!empty($setup["live"])) {
            $_liveId = empty($setup["synthetic_only"]) ? ($setup["idmap"]["moon01"] ?? null) : null;
            Runner::live_pace();
            Runner::live_existing($setup, self::LIVE_STRICT, "moon",
                fn() => $client->Moon(null)->list(["planet_id" => $setup["idmap"]["planet01"] ?? null], null), "id", $_liveId);
        }

        // Bootstrap entity data from existing test data.
        $moon_ref01_data_raw = Vs::items(Helpers::to_map(
            Vs::getpath($setup["data"], "existing.moon")));
        $moon_ref01_data = null;
        if (count($moon_ref01_data_raw) > 0) {
            $moon_ref01_data = Helpers::to_map($moon_ref01_data_raw[0][1]);
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $moon_ref01_ent = $client->Moon(null);
        $moon_ref01_match = [
            "planet_id" => $setup["idmap"]["planet01"],
        ];

        $moon_ref01_list_result = $moon_ref01_ent->list($moon_ref01_match, null);
        $this->assertIsArray($moon_ref01_list_result);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LOAD
        $moon_ref01_match_dt0 = [
            "id" => $moon_ref01_data["id"],
        ];
        $moon_ref01_match_dt0["planet_id"] = is_scalar($moon_ref01_data["planet_id"] ?? null) ? $moon_ref01_data["planet_id"] : ($setup["idmap"]["planet_id"] ?? $setup["idmap"]["planet01"] ?? null);
        $moon_ref01_data_dt0_loaded = $moon_ref01_ent->load($moon_ref01_match_dt0, null);
        $moon_ref01_data_dt0_load_result = Helpers::to_map(is_object($moon_ref01_data_dt0_loaded) && method_exists($moon_ref01_data_dt0_loaded, 'data_get') ? $moon_ref01_data_dt0_loaded->data_get() : $moon_ref01_data_dt0_loaded);
        $this->assertNotNull($moon_ref01_data_dt0_load_result);
        $this->assertTrue(Runner::live_same_id($moon_ref01_data_dt0_load_result["id"] ?? null, $moon_ref01_data["id"]));

            return;
        }

        if (!empty($setup["live"])) {
            foreach (["planet01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via VOXGIG_SOLARDEMO_TEST_MOON_ENTID");
                }
            }
        }
        $client = $setup["client"];

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // CREATE
        $moon_ref01_ent = $client->Moon(null);
        $moon_ref01_data = Helpers::to_map(Vs::getprop(
            Vs::getpath($setup["data"], "new.moon"), "moon_ref01"));
        $moon_ref01_data["planet_id"] = $setup["idmap"]["planet01"];

        $moon_ref01_data_result = $moon_ref01_ent->create($moon_ref01_data, null);
        $moon_ref01_data = Helpers::to_map(is_object($moon_ref01_data_result) && method_exists($moon_ref01_data_result, 'data_get') ? $moon_ref01_data_result->data_get() : $moon_ref01_data_result);
        $this->assertNotNull($moon_ref01_data);
        $this->assertNotNull($moon_ref01_data["id"]);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $moon_ref01_match = [
            "planet_id" => $setup["idmap"]["planet01"],
        ];

        $moon_ref01_list_result = $moon_ref01_ent->list($moon_ref01_match, null);
        $this->assertIsArray($moon_ref01_list_result);

        $found_item = sdk_select(
            Runner::entity_list_to_data($moon_ref01_list_result),
            ["id" => $moon_ref01_data["id"]]);
        $this->assertNotEmpty($found_item);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // UPDATE
        $moon_ref01_data_up0_up = [
            "id" => $moon_ref01_data["id"],
            "planet_id" => $setup["idmap"]["planet_id"],
        ];

        $moon_ref01_markdef_up0_name = "kind";
        $moon_ref01_markdef_up0_value = "Mark01-moon_ref01_" . $setup["now"];
        $moon_ref01_data_up0_up[$moon_ref01_markdef_up0_name] = $moon_ref01_markdef_up0_value;

        $moon_ref01_resdata_up0_result = $moon_ref01_ent->update($moon_ref01_data_up0_up, null);
        $moon_ref01_resdata_up0 = Helpers::to_map(is_object($moon_ref01_resdata_up0_result) && method_exists($moon_ref01_resdata_up0_result, 'data_get') ? $moon_ref01_resdata_up0_result->data_get() : $moon_ref01_resdata_up0_result);
        $this->assertNotNull($moon_ref01_resdata_up0);
        $this->assertTrue(Runner::live_same_id($moon_ref01_resdata_up0["id"] ?? null, $moon_ref01_data_up0_up["id"]));
        $this->assertEquals($moon_ref01_resdata_up0[$moon_ref01_markdef_up0_name], $moon_ref01_markdef_up0_value);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LOAD
        $moon_ref01_match_dt0 = [
            "id" => $moon_ref01_data["id"],
        ];
        $moon_ref01_match_dt0["planet_id"] = is_scalar($moon_ref01_data["planet_id"] ?? null) ? $moon_ref01_data["planet_id"] : ($setup["idmap"]["planet_id"] ?? $setup["idmap"]["planet01"] ?? null);
        $moon_ref01_data_dt0_loaded = $moon_ref01_ent->load($moon_ref01_match_dt0, null);
        $moon_ref01_data_dt0_load_result = Helpers::to_map(is_object($moon_ref01_data_dt0_loaded) && method_exists($moon_ref01_data_dt0_loaded, 'data_get') ? $moon_ref01_data_dt0_loaded->data_get() : $moon_ref01_data_dt0_loaded);
        $this->assertNotNull($moon_ref01_data_dt0_load_result);
        $this->assertTrue(Runner::live_same_id($moon_ref01_data_dt0_load_result["id"] ?? null, $moon_ref01_data["id"]));

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // REMOVE
        $moon_ref01_match_rm0 = [
            "id" => $moon_ref01_data["id"],
        ];
        $moon_ref01_match_rm0["planet_id"] = $setup["idmap"]["planet_id"] ?? $setup["idmap"]["planet01"] ?? null;
        if (empty($setup["live"])) {
            $this->assertSame($moon_ref01_data["id"], Helpers::to_map($moon_ref01_ent->load($moon_ref01_match_rm0, null)->data_get())["id"] ?? null);
        }
        $moon_ref01_ent->remove($moon_ref01_match_rm0, null);
        if (empty($setup["live"])) {
            $moon_ref01_match_rm0_gone = false;
            try {
                $moon_ref01_ent->load($moon_ref01_match_rm0, null);
            } catch (\Throwable $err) {
                $moon_ref01_match_rm0_gone = method_exists($err, 'notFound') && $err->notFound();
            }
            $this->assertTrue($moon_ref01_match_rm0_gone, "the removed record must not load");
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $moon_ref01_match_rt0 = [
            "planet_id" => $setup["idmap"]["planet01"],
        ];

        $moon_ref01_list_rt0_result = $moon_ref01_ent->list($moon_ref01_match_rt0, null);
        $this->assertIsArray($moon_ref01_list_rt0_result);

        $not_found_item = sdk_select(
            Runner::entity_list_to_data($moon_ref01_list_rt0_result),
            ["id" => $moon_ref01_data["id"]]);
        $this->assertEmpty($not_found_item);

    }
}

function moon_basic_setup($extra)
{
    Runner::load_env_local();

    $entity_data_file = __DIR__ . '/../../.sdk/test/entity/moon/MoonTestData.json';
    $entity_data_source = file_get_contents($entity_data_file);
    $entity_data = json_decode($entity_data_source, true);

    $options = [];
    $options["entity"] = $entity_data["existing"];

    $client = VoxgigSolardemoSDK::test($options, Runner::atPath($extra));

    // Generate idmap.
    $idmap = [];
    foreach (["moon01", "moon02", "moon03", "planet01", "planet02", "planet03"] as $k) {
        $idmap[$k] = strtoupper($k);
    }

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    $entid_env_raw = getenv("VOXGIG_SOLARDEMO_TEST_MOON_ENTID");
    $idmap_overridden = $entid_env_raw !== false && str_starts_with(trim($entid_env_raw), "{");

    $env = Runner::env_override([
        "VOXGIG_SOLARDEMO_TEST_MOON_ENTID" => $idmap,
        "VOXGIG_SOLARDEMO_TEST_LIVE" => "FALSE",
        "VOXGIG_SOLARDEMO_TEST_EXPLAIN" => "FALSE",
    ]);

    $idmap_resolved = Helpers::to_map(
        $env["VOXGIG_SOLARDEMO_TEST_MOON_ENTID"]);
    if ($idmap_resolved === null) {
        $idmap_resolved = Helpers::to_map($idmap);
    }
    if (!isset($idmap_resolved["planet_id"])) {
        $idmap_resolved["planet_id"] = $idmap_resolved["planet01"];
    }

    if ($env["VOXGIG_SOLARDEMO_TEST_LIVE"] === "TRUE") {
        $merged_opts = Vs::merge([
            // FIRST, so the generated fields below win: sdk-test-control.json's
            // test.client.options adds to the live client, it does not redirect it.
            Runner::live_client_options(),
            [
            ],
            // ismap, not a plain "?? []" default: an empty PHP array is a
            // LIST, and a non-map later entry REPLACES the accumulated map in
            // merge - so the no-extras call discarded live_client_options()
            // and the apikey/server map above it.
            Vs::ismap($extra) ? $extra : new \stdClass(),
        ]);
        // "?? []" because merge legitimately answers with a stdClass when every
        // contributing entry is an EMPTY map - an SDK with no apikey and no
        // server variables generates an empty middle entry, so that is the
        // common case, not the edge one. to_map returns null for a non-array by
        // design, and the constructor takes a non-nullable array, so without the
        // fallback every such SDK died on "must be of type array, null given"
        // the moment live mode was switched on. Offline mode never reaches this
        // branch, which is why the offline suite stayed green.
        $client = new VoxgigSolardemoSDK(Runner::atPath(Helpers::to_map($merged_opts) ?? []));
    }

    $live = $env["VOXGIG_SOLARDEMO_TEST_LIVE"] === "TRUE";
    return [
        "client" => $client,
        "data" => $entity_data,
        "idmap" => $idmap_resolved,
        "env" => $env,
        "explain" => $env["VOXGIG_SOLARDEMO_TEST_EXPLAIN"] === "TRUE",
        "live" => $live,
        "synthetic_only" => $live && !$idmap_overridden,
        "now" => (int)(microtime(true) * 1000),
    ];
}
