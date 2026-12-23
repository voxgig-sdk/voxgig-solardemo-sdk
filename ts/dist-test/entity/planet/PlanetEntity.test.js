"use strict";
var __createBinding = (this && this.__createBinding) || (Object.create ? (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    var desc = Object.getOwnPropertyDescriptor(m, k);
    if (!desc || ("get" in desc ? !m.__esModule : desc.writable || desc.configurable)) {
      desc = { enumerable: true, get: function() { return m[k]; } };
    }
    Object.defineProperty(o, k2, desc);
}) : (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    o[k2] = m[k];
}));
var __setModuleDefault = (this && this.__setModuleDefault) || (Object.create ? (function(o, v) {
    Object.defineProperty(o, "default", { enumerable: true, value: v });
}) : function(o, v) {
    o["default"] = v;
});
var __importStar = (this && this.__importStar) || (function () {
    var ownKeys = function(o) {
        ownKeys = Object.getOwnPropertyNames || function (o) {
            var ar = [];
            for (var k in o) if (Object.prototype.hasOwnProperty.call(o, k)) ar[ar.length] = k;
            return ar;
        };
        return ownKeys(o);
    };
    return function (mod) {
        if (mod && mod.__esModule) return mod;
        var result = {};
        if (mod != null) for (var k = ownKeys(mod), i = 0; i < k.length; i++) if (k[i] !== "default") __createBinding(result, mod, k[i]);
        __setModuleDefault(result, mod);
        return result;
    };
})();
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const node_path_1 = __importDefault(require("node:path"));
const Fs = __importStar(require("node:fs"));
const node_test_1 = require("node:test");
const node_assert_1 = __importDefault(require("node:assert"));
const live_runner_1 = require("../../live-runner");
const live_entity_1 = require("../../live-entity");
const __1 = require("../../..");
const utility_1 = require("../../utility");
const index_1 = require("../../utility/index");
(0, utility_1.loadEnvLocal)(__dirname + '/../../../../.env.local');
(0, node_test_1.describe)('PlanetEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when VOXGIG_SOLARDEMO_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('VOXGIG_SOLARDEMO_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.VoxgigSolardemoSDK.test();
        const ent = testsdk.Planet();
        (0, node_assert_1.default)(null != ent);
    });
    class FailHook extends __1.BaseFeature {
        name = 'failhook';
        version = '0.0.1';
        active = true;
        unexpected = 0;
        init() { }
        PreSpec() { throw new Error('planet hook failed'); }
        PreUnexpected() { this.unexpected++; }
    }
    (0, node_test_1.test)('stream-error', async () => {
        const offline = { net: { offline: true } };
        await node_assert_1.default.rejects(async () => {
            for await (const _item of __1.VoxgigSolardemoSDK.test(offline).Planet().stream('list')) { }
        }, /offline/);
        for await (const _item of __1.VoxgigSolardemoSDK.test(offline).Planet()
            .stream('list', undefined, { ctrl: { throw: false } })) { }
        if (null != __1.config.feature?.rbac) {
            const denied = __1.VoxgigSolardemoSDK.test(undefined, (0, index_1.atPath)({ feature: { rbac: { active: true, deny: true } } }));
            await node_assert_1.default.rejects(async () => {
                for await (const _item of denied.Planet().stream('list')) { }
            }, (err) => 'rbac_denied' === err.code);
        }
    });
    (0, node_test_1.test)('stream-ctrl', async () => {
        const explain = {};
        const ctrl = { explain };
        for await (const _item of __1.VoxgigSolardemoSDK.test().Planet().stream('list', undefined, { ctrl })) { }
        node_assert_1.default.deepStrictEqual(Object.keys(ctrl), ['explain']);
        (0, node_assert_1.default)(explain === ctrl.explain && 0 < Object.keys(explain).length);
    });
    (0, node_test_1.test)('unexpected', async () => {
        const hook = new FailHook();
        const client = (0, index_1.extendedClient)({ feature: { test: { active: true } }, extend: [hook] });
        await node_assert_1.default.rejects(client.Planet().list(), /hook failed/);
        (0, node_assert_1.default)(0 < hook.unexpected);
        const fired = hook.unexpected;
        node_assert_1.default.strictEqual(await client.Planet().list(undefined, { throw: false }), undefined);
        (0, node_assert_1.default)(fired < hook.unexpected);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.VoxgigSolardemoSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Planet().list({ "diameter": "x" }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.VOXGIG_SOLARDEMO_TEST_LIVE;
        for (const op of ['create', 'list', 'update', 'load', 'remove']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'planet.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, JSON.parse("{\"active\":true,\"alias\":{\"field\":{}},\"fields\":{\"diameter\":{\"a\":true,\"fo\":\"float\",\"h\":\"Diameter\",\"n\":\"diameter\",\"r\":true,\"t\":\"`$NUMBER`\"},\"forbidReason\":{\"a\":true,\"h\":\"Forbid Reason\",\"n\":\"forbidReason\",\"r\":false,\"ro\":true,\"sh\":\"Why the planet is forbidden, carried from the forbid action's `why`.\",\"t\":\"`$STRING`\"},\"forbidState\":{\"a\":true,\"h\":\"Forbid State\",\"n\":\"forbidState\",\"r\":false,\"ro\":true,\"sh\":\"Set by the forbid action, and absent until it first runs.\",\"t\":\"`$STRING`\"},\"id\":{\"a\":true,\"h\":\"Id\",\"n\":\"id\",\"r\":true,\"t\":\"`$STRING`\"},\"kind\":{\"a\":true,\"h\":\"Kind\",\"n\":\"kind\",\"r\":true,\"t\":\"`$STRING`\"},\"name\":{\"a\":true,\"h\":\"Name\",\"n\":\"name\",\"r\":true,\"t\":\"`$STRING`\"},\"terraformState\":{\"a\":true,\"h\":\"Terraform State\",\"n\":\"terraformState\",\"r\":false,\"ro\":true,\"sh\":\"Set by the terraform action, and absent until it first runs.\",\"t\":\"`$STRING`\"}},\"id\":{\"field\":\"id\",\"name\":\"id\"},\"name\":\"planet\",\"op\":{\"create\":{\"input\":\"data\",\"name\":\"create\",\"points\":[{\"a\":true,\"bf\":[\"forbid\",\"why\"],\"co\":{\"id\":\"POST /api/planet/{planet_id}/forbid\",\"source\":\"openapi3\",\"version\":2},\"cr\":\"none\",\"g\":{\"params\":[{\"a\":true,\"k\":\"param\",\"n\":\"id\",\"or\":\"planet_id\",\"r\":true,\"t\":\"`$STRING`\"}]},\"k\":\"http\",\"m\":\"POST\",\"o\":\"/api/planet/{planet_id}/forbid\",\"q\":{\"$action\":\"forbid\",\"exist\":[\"id\"]},\"r\":{\"param\":{\"planet_id\":\"id\"}},\"rs\":{\"kind\":\"json\",\"media\":\"application/json\"},\"s\":[{\"lit\":\"api\"},{\"lit\":\"planet\"},{\"var\":\"id\"},{\"lit\":\"forbid\"}],\"t\":{\"req\":\"`reqdata`\",\"res\":\"`body`\"}},{\"a\":true,\"bf\":[\"start\",\"stop\"],\"co\":{\"id\":\"POST /api/planet/{planet_id}/terraform\",\"source\":\"openapi3\",\"version\":2},\"cr\":\"none\",\"g\":{\"params\":[{\"a\":true,\"k\":\"param\",\"n\":\"id\",\"or\":\"planet_id\",\"r\":true,\"t\":\"`$STRING`\"}]},\"k\":\"http\",\"m\":\"POST\",\"o\":\"/api/planet/{planet_id}/terraform\",\"q\":{\"$action\":\"terraform\",\"exist\":[\"id\"]},\"r\":{\"param\":{\"planet_id\":\"id\"}},\"rs\":{\"kind\":\"json\",\"media\":\"application/json\"},\"s\":[{\"lit\":\"api\"},{\"lit\":\"planet\"},{\"var\":\"id\"},{\"lit\":\"terraform\"}],\"t\":{\"req\":\"`reqdata`\",\"res\":\"`body`\"}},{\"a\":true,\"bf\":[\"diameter\",\"id\",\"kind\",\"name\"],\"co\":{\"id\":\"POST /api/planet\",\"source\":\"openapi3\",\"version\":2},\"cr\":\"none\",\"g\":{},\"k\":\"http\",\"m\":\"POST\",\"o\":\"/api/planet\",\"q\":{},\"r\":{},\"rs\":{\"kind\":\"json\",\"media\":\"application/json\"},\"s\":[{\"lit\":\"api\"},{\"lit\":\"planet\"}],\"t\":{\"req\":\"`reqdata`\",\"res\":\"`body`\"}}]},\"list\":{\"input\":\"data\",\"name\":\"list\",\"points\":[{\"a\":true,\"co\":{\"id\":\"GET /api/planet\",\"source\":\"openapi3\",\"version\":2},\"cr\":\"none\",\"g\":{},\"k\":\"http\",\"m\":\"GET\",\"o\":\"/api/planet\",\"q\":{},\"r\":{},\"rs\":{\"kind\":\"json\",\"media\":\"application/json\"},\"s\":[{\"lit\":\"api\"},{\"lit\":\"planet\"}],\"t\":{\"req\":\"`reqdata`\",\"res\":\"`body`\"}}]},\"load\":{\"input\":\"data\",\"name\":\"load\",\"points\":[{\"a\":true,\"co\":{\"id\":\"GET /api/planet/{planet_id}\",\"source\":\"openapi3\",\"version\":2},\"cr\":\"none\",\"g\":{\"params\":[{\"a\":true,\"k\":\"param\",\"n\":\"id\",\"or\":\"planet_id\",\"r\":true,\"t\":\"`$STRING`\"}]},\"k\":\"http\",\"m\":\"GET\",\"o\":\"/api/planet/{planet_id}\",\"q\":{\"exist\":[\"id\"]},\"r\":{\"param\":{\"planet_id\":\"id\"}},\"rs\":{\"kind\":\"json\",\"media\":\"application/json\"},\"s\":[{\"lit\":\"api\"},{\"lit\":\"planet\"},{\"var\":\"id\"}],\"t\":{\"req\":\"`reqdata`\",\"res\":\"`body`\"}}]},\"remove\":{\"input\":\"data\",\"name\":\"remove\",\"points\":[{\"a\":true,\"co\":{\"id\":\"DELETE /api/planet/{planet_id}\",\"source\":\"openapi3\",\"version\":2},\"cr\":\"none\",\"g\":{\"params\":[{\"a\":true,\"k\":\"param\",\"n\":\"id\",\"or\":\"planet_id\",\"r\":true,\"t\":\"`$STRING`\"}]},\"k\":\"http\",\"m\":\"DELETE\",\"o\":\"/api/planet/{planet_id}\",\"q\":{\"exist\":[\"id\"]},\"r\":{\"param\":{\"planet_id\":\"id\"}},\"s\":[{\"lit\":\"api\"},{\"lit\":\"planet\"},{\"var\":\"id\"}],\"t\":{\"req\":\"`reqdata`\",\"res\":\"`body`\"}}]},\"update\":{\"input\":\"data\",\"name\":\"update\",\"points\":[{\"a\":true,\"bf\":[\"diameter\",\"id\",\"kind\",\"name\"],\"co\":{\"id\":\"PUT /api/planet/{planet_id}\",\"source\":\"openapi3\",\"version\":2},\"cr\":\"none\",\"g\":{\"params\":[{\"a\":true,\"k\":\"param\",\"n\":\"id\",\"or\":\"planet_id\",\"r\":true,\"t\":\"`$STRING`\"}]},\"k\":\"http\",\"m\":\"PUT\",\"o\":\"/api/planet/{planet_id}\",\"q\":{\"exist\":[\"id\"]},\"r\":{\"param\":{\"planet_id\":\"id\"}},\"rs\":{\"kind\":\"json\",\"media\":\"application/json\"},\"s\":[{\"lit\":\"api\"},{\"lit\":\"planet\"},{\"var\":\"id\"}],\"t\":{\"req\":\"`reqdata`\",\"res\":\"`body`\"}}]}},\"relations\":{\"ancestors\":[]},\"fact\":{\"desc\":{\"cell\":\"\",\"code\":\"\",\"codecell\":\"\",\"flat\":\"\",\"inline\":\"\",\"label\":\"\",\"link\":\"\",\"raw\":\"\",\"text\":\"\",\"vendor\":true}},\"name__orig\":\"planet\",\"Name\":\"Planet\",\"name_\":\"planet\",\"name-\":\"planet\",\"NAME\":\"PLANET\"}"), JSON.parse("{\"active\":true,\"entity\":\"planet\",\"kind\":\"basic\",\"name\":\"BasicPlanetFlow\",\"param\":{},\"step\":[{\"a\":true,\"d\":{},\"i\":{\"ref\":\"planet_ref01\"},\"m\":{},\"o\":\"create\",\"s\":[],\"v\":[]},{\"a\":true,\"d\":{},\"i\":{},\"m\":{},\"o\":\"list\",\"s\":[],\"v\":[{\"apply\":\"ItemExists\",\"def\":{\"ref\":\"planet_ref01\"}}]},{\"a\":true,\"d\":{},\"i\":{\"ref\":\"planet_ref01\",\"srcdatavar\":\"planet_ref01_data\",\"suffix\":\"_up0\",\"textfield\":\"kind\"},\"m\":{},\"o\":\"update\",\"s\":[{\"apply\":\"TextFieldMark\",\"def\":{\"mark\":\"Mark01-planet_ref01\"}}],\"v\":[]},{\"a\":true,\"d\":{},\"i\":{\"ref\":\"planet_ref01\",\"srcdatavar\":\"planet_ref01_data\",\"suffix\":\"_dt0\"},\"m\":{\"id\":\"planet01\"},\"o\":\"load\",\"s\":[],\"v\":[{\"apply\":\"TextFieldMark\",\"def\":{\"mark\":\"Mark01-planet_ref01\"}}],\"route\":\"GET /api/planet/{planet_id}\",\"record\":{}},{\"a\":true,\"d\":{},\"i\":{\"ref\":\"planet_ref01\",\"suffix\":\"_rm0\"},\"m\":{\"id\":\"planet01\"},\"o\":\"remove\",\"s\":[],\"v\":[]},{\"a\":true,\"d\":{},\"i\":{\"suffix\":\"_rt0\"},\"m\":{},\"o\":\"list\",\"s\":[],\"v\":[{\"apply\":\"ItemNotExists\",\"def\":{\"ref\":\"planet_ref01\"}}]}]}"), 'Planet', JSON.parse("{\"POST /api/planet/{planet_id}/forbid\":{\"protocol\":\"http\",\"requestBody\":{\"required\":true,\"content\":{\"application/json\":{\"schema\":{\"type\":\"object\",\"properties\":{\"forbid\":{\"type\":\"boolean\"},\"why\":{\"type\":\"string\"}}}}}},\"parameters\":[{\"name\":\"planet_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}}]},\"POST /api/planet/{planet_id}/terraform\":{\"protocol\":\"http\",\"requestBody\":{\"required\":true,\"content\":{\"application/json\":{\"schema\":{\"type\":\"object\",\"properties\":{\"start\":{\"type\":\"boolean\"},\"stop\":{\"type\":\"boolean\"}}}}}},\"parameters\":[{\"name\":\"planet_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}}]},\"POST /api/planet\":{\"protocol\":\"http\",\"requestBody\":{\"required\":true,\"content\":{\"application/json\":{\"schema\":{\"type\":\"object\",\"required\":[\"id\",\"name\",\"kind\",\"diameter\"],\"properties\":{\"id\":{\"type\":\"string\"},\"name\":{\"type\":\"string\"},\"kind\":{\"type\":\"string\"},\"diameter\":{\"type\":\"number\",\"format\":\"float\"},\"terraformState\":{\"type\":\"string\",\"readOnly\":true,\"description\":\"Set by the terraform action, and absent until it first runs. One of idle, terraforming or complete.\"},\"forbidState\":{\"type\":\"string\",\"readOnly\":true,\"description\":\"Set by the forbid action, and absent until it first runs. One of allowed or forbidden.\"},\"forbidReason\":{\"type\":\"string\",\"readOnly\":true,\"description\":\"Why the planet is forbidden, carried from the forbid action's `why`. Absent while the planet is allowed.\"}},\"x-ref\":\"#/components/schemas/Planet\"}}}},\"parameters\":[]},\"GET /api/planet\":{\"protocol\":\"http\",\"parameters\":[]},\"GET /api/planet/{planet_id}\":{\"protocol\":\"http\",\"parameters\":[{\"name\":\"planet_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}}]},\"DELETE /api/planet/{planet_id}\":{\"protocol\":\"http\",\"parameters\":[{\"name\":\"planet_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}}]},\"PUT /api/planet/{planet_id}\":{\"protocol\":\"http\",\"requestBody\":{\"required\":true,\"content\":{\"application/json\":{\"schema\":{\"type\":\"object\",\"required\":[\"id\",\"name\",\"kind\",\"diameter\"],\"properties\":{\"id\":{\"type\":\"string\"},\"name\":{\"type\":\"string\"},\"kind\":{\"type\":\"string\"},\"diameter\":{\"type\":\"number\",\"format\":\"float\"},\"terraformState\":{\"type\":\"string\",\"readOnly\":true,\"description\":\"Set by the terraform action, and absent until it first runs. One of idle, terraforming or complete.\"},\"forbidState\":{\"type\":\"string\",\"readOnly\":true,\"description\":\"Set by the forbid action, and absent until it first runs. One of allowed or forbidden.\"},\"forbidReason\":{\"type\":\"string\",\"readOnly\":true,\"description\":\"Why the planet is forbidden, carried from the forbid action's `why`. Absent while the planet is allowed.\"}},\"x-ref\":\"#/components/schemas/Planet\"}}}},\"parameters\":[{\"name\":\"planet_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}}]}}"), { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "planet.create.0": "GET-only live run: needs POST /api/planet/{planet_id}/forbid", "planet.update.2": "GET-only live run: needs PUT /api/planet/{planet_id}", "planet.remove.4": "GET-only live run: needs DELETE /api/planet/{planet_id}", "planet.list.5": "GET-only live run: checks a removal this run does not make" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const planet_ref01_ent = client.Planet();
        let planet_ref01_data = setup.data.new.planet['planet_ref01'];
        planet_ref01_data = (await planet_ref01_ent.create(planet_ref01_data)).data();
        (0, node_assert_1.default)(null != planet_ref01_data.id);
        // LIST
        const planet_ref01_match = {};
        const planet_ref01_list = (await planet_ref01_ent.list(planet_ref01_match)).map((e) => e.data());
        (0, node_assert_1.default)(!isempty(select(planet_ref01_list, { id: planet_ref01_data.id })));
        // UPDATE
        const planet_ref01_data_up0 = {};
        planet_ref01_data_up0.id = planet_ref01_data.id;
        const planet_ref01_markdef_up0 = { name: 'kind', value: 'Mark01-planet_ref01_' + setup.now };
        planet_ref01_data_up0[planet_ref01_markdef_up0.name] = planet_ref01_markdef_up0.value;
        const planet_ref01_resdata_up0 = (await planet_ref01_ent.update(planet_ref01_data_up0)).data();
        (0, node_assert_1.default)(planet_ref01_resdata_up0.id === planet_ref01_data_up0.id);
        (0, node_assert_1.default)(planet_ref01_resdata_up0[planet_ref01_markdef_up0.name] === planet_ref01_markdef_up0.value);
        // LOAD
        const planet_ref01_match_dt0 = {};
        planet_ref01_match_dt0.id = planet_ref01_data.id;
        const planet_ref01_data_dt0 = (await planet_ref01_ent.load(planet_ref01_match_dt0)).data();
        (0, node_assert_1.default)(planet_ref01_data_dt0.id === planet_ref01_data.id);
        // REMOVE
        const planet_ref01_match_rm0 = { id: planet_ref01_data.id };
        if (!setup.live) {
            node_assert_1.default.strictEqual((await planet_ref01_ent.load(planet_ref01_match_rm0)).data().id, planet_ref01_data.id);
        }
        await planet_ref01_ent.remove(planet_ref01_match_rm0);
        if (!setup.live) {
            await node_assert_1.default.rejects(planet_ref01_ent.load(planet_ref01_match_rm0), (err) => true === err.notFound);
        }
        // LIST
        const planet_ref01_match_rt0 = {};
        const planet_ref01_list_rt0 = (await planet_ref01_ent.list(planet_ref01_match_rt0)).map((e) => e.data());
        (0, node_assert_1.default)(isempty(select(planet_ref01_list_rt0, { id: planet_ref01_data.id })));
    });
    // <[SLOT:file]>
});
// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const LIVE_STRICT = true;
function basicSetup(extra) {
    // TODO: fix test def options
    const options = {}; // null
    // TODO: needs test utility to resolve path
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/planet/PlanetTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.VoxgigSolardemoSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['planet01', 'planet02', 'planet03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'VOXGIG_SOLARDEMO_TEST_PLANET_ENTID': idmap,
        'VOXGIG_SOLARDEMO_TEST_LIVE': 'FALSE',
        'VOXGIG_SOLARDEMO_TEST_EXPLAIN': 'FALSE',
    });
    idmap = env['VOXGIG_SOLARDEMO_TEST_PLANET_ENTID'];
    const live = 'TRUE' === env.VOXGIG_SOLARDEMO_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['VOXGIG_SOLARDEMO_TEST_PLANET_ENTID'];
        idmap = rawIds && rawIds.trim() ? JSON.parse(rawIds) : {};
        if (!idmap || Array.isArray(idmap) || typeof idmap !== 'object') {
            throw new Error('Live ENTID must be a JSON object');
        }
        client = new __1.VoxgigSolardemoSDK((0, index_1.atPath)(merge([
            // FIRST, so the generated fields below win: sdk-test-control.json's
            // test.client.options adds to the live client, it does not redirect it.
            (0, utility_1.liveClientOptions)(),
            {},
            // 'extra || {}', not a bare 'extra': struct.merge returns UNDEFINED when the
            // last entry is undefined, and basicSetup is normally called with no
            // argument at all - so a bare 'extra' silently discarded the apikey
            // and server values above and handed the SDK undefined. Harmless
            // while there was nothing in that object; not harmless now.
            extra || {},
            { system: { fetch: transport.fetch } }
        ])));
    }
    const setup = {
        idmap,
        env,
        options,
        client,
        struct,
        data: entityData,
        explain: 'TRUE' === env.VOXGIG_SOLARDEMO_TEST_EXPLAIN,
        live,
        transport,
        now: Date.now(),
    };
    return setup;
}
//# sourceMappingURL=PlanetEntity.test.js.map