

import Path from 'node:path'
import * as Fs from 'node:fs'
import { createHash } from 'node:crypto'

import { test, describe, afterEach } from 'node:test'
import assert from 'node:assert'
import { createLiveTransport } from '../../live-runner'
import { runLiveEntity } from '../../live-entity'


import { VoxgigSolardemoSDK, BaseFeature, config, stdutil } from '../../..'

import {
  envOverride,
  fileContent,
  liveClientOptions,
  liveDelay,
  loadEnvLocal,
  makeCtrl,
  makeMatch,
  makeReqdata,
  makeStepData,
  makeValid,
  maybeSkipControl,
} from '../../utility'
import { atPath, credential, extendedClient } from '../../utility/index'


loadEnvLocal(__dirname + '/../../../../.env.local')


describe('MoonEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when VOXGIG_SOLARDEMO_TEST_LIVE=TRUE.
  afterEach(liveDelay('VOXGIG_SOLARDEMO_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = VoxgigSolardemoSDK.test()
    const ent = testsdk.Moon()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = VoxgigSolardemoSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.Moon().list({"planet_id":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })

  test('create-route', async () => {
    const client = VoxgigSolardemoSDK.test()
    const given: any = { planet_id: "route101" }
    const dflt = VoxgigSolardemoSDK.test(undefined, atPath({ params: given }))
    for (const [ent, data] of [[client.Moon(given), {}], [client.Moon(), given], [dflt.Moon(), {}]] as any[]) {
      const explain: any = {}
      await ent.create({ ...data }, { explain })
      for (const val of Object.values(given)) {
        assert(String(explain.fetchdef?.url).includes(String(val)), String(explain.fetchdef?.url))
      }
    }
  })

  test('direct-route', async () => {
    const given = { planet_id: "route101" }
    const fetchdef: any = await VoxgigSolardemoSDK.test(undefined, atPath({ params: given }))
      .prepare({ path: "/api/planet/{planet_id}/moon", method: 'GET' })
    for (const val of Object.values(given)) {
      assert(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef))
    }
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.VOXGIG_SOLARDEMO_TEST_LIVE
    for (const op of ['create', 'list', 'update', 'load', 'remove']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'moon.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, JSON.parse("{\"active\":true,\"alias\":{\"field\":{}},\"fields\":{\"diameter\":{\"a\":true,\"fo\":\"float\",\"h\":\"Diameter\",\"n\":\"diameter\",\"r\":true,\"t\":\"`$NUMBER`\"},\"id\":{\"a\":true,\"h\":\"Id\",\"n\":\"id\",\"r\":true,\"t\":\"`$STRING`\"},\"kind\":{\"a\":true,\"h\":\"Kind\",\"n\":\"kind\",\"r\":true,\"t\":\"`$STRING`\"},\"name\":{\"a\":true,\"h\":\"Name\",\"n\":\"name\",\"r\":true,\"t\":\"`$STRING`\"},\"planet_id\":{\"a\":true,\"h\":\"Planet Id\",\"n\":\"planet_id\",\"r\":true,\"t\":\"`$STRING`\"}},\"id\":{\"field\":\"id\",\"name\":\"id\"},\"name\":\"moon\",\"op\":{\"create\":{\"input\":\"data\",\"name\":\"create\",\"points\":[{\"a\":true,\"bf\":[\"diameter\",\"id\",\"kind\",\"name\",\"planet_id\"],\"co\":{\"id\":\"POST /api/planet/{planet_id}/moon\",\"source\":\"openapi3\",\"version\":2},\"cr\":\"none\",\"g\":{\"params\":[{\"a\":true,\"k\":\"param\",\"n\":\"planet_id\",\"or\":\"planet_id\",\"r\":true,\"t\":\"`$STRING`\"}]},\"k\":\"http\",\"m\":\"POST\",\"o\":\"/api/planet/{planet_id}/moon\",\"q\":{\"exist\":[\"planet_id\"]},\"r\":{},\"rs\":{\"kind\":\"json\",\"media\":\"application/json\"},\"s\":[{\"lit\":\"api\"},{\"lit\":\"planet\"},{\"var\":\"planet_id\"},{\"lit\":\"moon\"}],\"t\":{\"req\":\"`reqdata`\",\"res\":\"`body`\"}}]},\"list\":{\"input\":\"data\",\"name\":\"list\",\"points\":[{\"a\":true,\"co\":{\"id\":\"GET /api/planet/{planet_id}/moon\",\"source\":\"openapi3\",\"version\":2},\"cr\":\"none\",\"g\":{\"params\":[{\"a\":true,\"k\":\"param\",\"n\":\"planet_id\",\"or\":\"planet_id\",\"r\":true,\"t\":\"`$STRING`\"}]},\"k\":\"http\",\"m\":\"GET\",\"o\":\"/api/planet/{planet_id}/moon\",\"q\":{\"exist\":[\"planet_id\"]},\"r\":{},\"rs\":{\"kind\":\"json\",\"media\":\"application/json\"},\"s\":[{\"lit\":\"api\"},{\"lit\":\"planet\"},{\"var\":\"planet_id\"},{\"lit\":\"moon\"}],\"t\":{\"req\":\"`reqdata`\",\"res\":\"`body`\"}}]},\"load\":{\"input\":\"data\",\"name\":\"load\",\"points\":[{\"a\":true,\"co\":{\"id\":\"GET /api/planet/{planet_id}/moon/{moon_id}\",\"source\":\"openapi3\",\"version\":2},\"cr\":\"none\",\"g\":{\"params\":[{\"a\":true,\"k\":\"param\",\"n\":\"id\",\"or\":\"moon_id\",\"r\":true,\"t\":\"`$STRING`\"},{\"a\":true,\"k\":\"param\",\"n\":\"planet_id\",\"or\":\"planet_id\",\"r\":true,\"t\":\"`$STRING`\"}]},\"k\":\"http\",\"m\":\"GET\",\"o\":\"/api/planet/{planet_id}/moon/{moon_id}\",\"q\":{\"exist\":[\"id\",\"planet_id\"]},\"r\":{\"param\":{\"moon_id\":\"id\"}},\"rs\":{\"kind\":\"json\",\"media\":\"application/json\"},\"s\":[{\"lit\":\"api\"},{\"lit\":\"planet\"},{\"var\":\"planet_id\"},{\"lit\":\"moon\"},{\"var\":\"id\"}],\"t\":{\"req\":\"`reqdata`\",\"res\":\"`body`\"}}]},\"remove\":{\"input\":\"data\",\"name\":\"remove\",\"points\":[{\"a\":true,\"co\":{\"id\":\"DELETE /api/planet/{planet_id}/moon/{moon_id}\",\"source\":\"openapi3\",\"version\":2},\"cr\":\"none\",\"g\":{\"params\":[{\"a\":true,\"k\":\"param\",\"n\":\"id\",\"or\":\"moon_id\",\"r\":true,\"t\":\"`$STRING`\"},{\"a\":true,\"k\":\"param\",\"n\":\"planet_id\",\"or\":\"planet_id\",\"r\":true,\"t\":\"`$STRING`\"}]},\"k\":\"http\",\"m\":\"DELETE\",\"o\":\"/api/planet/{planet_id}/moon/{moon_id}\",\"q\":{\"exist\":[\"id\",\"planet_id\"]},\"r\":{\"param\":{\"moon_id\":\"id\"}},\"s\":[{\"lit\":\"api\"},{\"lit\":\"planet\"},{\"var\":\"planet_id\"},{\"lit\":\"moon\"},{\"var\":\"id\"}],\"t\":{\"req\":\"`reqdata`\",\"res\":\"`body`\"}}]},\"update\":{\"input\":\"data\",\"name\":\"update\",\"points\":[{\"a\":true,\"bf\":[\"diameter\",\"id\",\"kind\",\"name\",\"planet_id\"],\"co\":{\"id\":\"PUT /api/planet/{planet_id}/moon/{moon_id}\",\"source\":\"openapi3\",\"version\":2},\"cr\":\"none\",\"g\":{\"params\":[{\"a\":true,\"k\":\"param\",\"n\":\"id\",\"or\":\"moon_id\",\"r\":true,\"t\":\"`$STRING`\"},{\"a\":true,\"k\":\"param\",\"n\":\"planet_id\",\"or\":\"planet_id\",\"r\":true,\"t\":\"`$STRING`\"}]},\"k\":\"http\",\"m\":\"PUT\",\"o\":\"/api/planet/{planet_id}/moon/{moon_id}\",\"q\":{\"exist\":[\"id\",\"planet_id\"]},\"r\":{\"param\":{\"moon_id\":\"id\"}},\"rs\":{\"kind\":\"json\",\"media\":\"application/json\"},\"s\":[{\"lit\":\"api\"},{\"lit\":\"planet\"},{\"var\":\"planet_id\"},{\"lit\":\"moon\"},{\"var\":\"id\"}],\"t\":{\"req\":\"`reqdata`\",\"res\":\"`body`\"}}]}},\"relations\":{\"ancestors\":[[{\"entity\":\"$.main.kit.entity.planet\",\"kind\":\"param\"}]]},\"fact\":{\"desc\":{\"cell\":\"\",\"code\":\"\",\"codecell\":\"\",\"flat\":\"\",\"inline\":\"\",\"label\":\"\",\"link\":\"\",\"raw\":\"\",\"text\":\"\",\"vendor\":true}},\"name__orig\":\"moon\",\"Name\":\"Moon\",\"name_\":\"moon\",\"name-\":\"moon\",\"NAME\":\"MOON\"}"), JSON.parse("{\"active\":true,\"entity\":\"moon\",\"kind\":\"basic\",\"name\":\"BasicMoonFlow\",\"param\":{},\"step\":[{\"a\":true,\"d\":{},\"i\":{\"ref\":\"moon_ref01\"},\"m\":{\"planet_id\":\"planet01\"},\"o\":\"create\",\"s\":[],\"v\":[]},{\"a\":true,\"d\":{},\"i\":{},\"m\":{\"planet_id\":\"planet01\"},\"o\":\"list\",\"s\":[],\"v\":[{\"apply\":\"ItemExists\",\"def\":{\"ref\":\"moon_ref01\"}}]},{\"a\":true,\"d\":{\"planet_id\":\"planet01\"},\"i\":{\"ref\":\"moon_ref01\",\"srcdatavar\":\"moon_ref01_data\",\"suffix\":\"_up0\",\"textfield\":\"kind\"},\"m\":{},\"o\":\"update\",\"s\":[{\"apply\":\"TextFieldMark\",\"def\":{\"mark\":\"Mark01-moon_ref01\"}}],\"v\":[]},{\"a\":true,\"d\":{},\"i\":{\"ref\":\"moon_ref01\",\"srcdatavar\":\"moon_ref01_data\",\"suffix\":\"_dt0\"},\"m\":{\"id\":\"moon01\",\"planet_id\":\"planet01\"},\"o\":\"load\",\"s\":[],\"v\":[{\"apply\":\"TextFieldMark\",\"def\":{\"mark\":\"Mark01-moon_ref01\"}}],\"route\":\"GET /api/planet/{planet_id}/moon/{moon_id}\",\"record\":{\"planet_id\":\"planet_id\"}},{\"a\":true,\"d\":{},\"i\":{\"ref\":\"moon_ref01\",\"suffix\":\"_rm0\"},\"m\":{\"id\":\"moon01\",\"planet_id\":\"planet01\"},\"o\":\"remove\",\"s\":[],\"v\":[]},{\"a\":true,\"d\":{},\"i\":{\"suffix\":\"_rt0\"},\"m\":{\"planet_id\":\"planet01\"},\"o\":\"list\",\"s\":[],\"v\":[{\"apply\":\"ItemNotExists\",\"def\":{\"ref\":\"moon_ref01\"}}]}]}"), 'Moon', JSON.parse("{\"POST /api/planet/{planet_id}/moon\":{\"protocol\":\"http\",\"requestBody\":{\"required\":true,\"content\":{\"application/json\":{\"schema\":{\"type\":\"object\",\"required\":[\"id\",\"name\",\"planet_id\",\"kind\",\"diameter\"],\"properties\":{\"id\":{\"type\":\"string\"},\"name\":{\"type\":\"string\"},\"planet_id\":{\"type\":\"string\"},\"kind\":{\"type\":\"string\"},\"diameter\":{\"type\":\"number\",\"format\":\"float\"}},\"x-ref\":\"#/components/schemas/Moon\"}}}},\"parameters\":[{\"name\":\"planet_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}}]},\"GET /api/planet/{planet_id}/moon\":{\"protocol\":\"http\",\"parameters\":[{\"name\":\"planet_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}}]},\"GET /api/planet/{planet_id}/moon/{moon_id}\":{\"protocol\":\"http\",\"parameters\":[{\"name\":\"planet_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}},{\"name\":\"moon_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}}]},\"DELETE /api/planet/{planet_id}/moon/{moon_id}\":{\"protocol\":\"http\",\"parameters\":[{\"name\":\"planet_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}},{\"name\":\"moon_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}}]},\"PUT /api/planet/{planet_id}/moon/{moon_id}\":{\"protocol\":\"http\",\"requestBody\":{\"required\":true,\"content\":{\"application/json\":{\"schema\":{\"type\":\"object\",\"required\":[\"id\",\"name\",\"planet_id\",\"kind\",\"diameter\"],\"properties\":{\"id\":{\"type\":\"string\"},\"name\":{\"type\":\"string\"},\"planet_id\":{\"type\":\"string\"},\"kind\":{\"type\":\"string\"},\"diameter\":{\"type\":\"number\",\"format\":\"float\"}},\"x-ref\":\"#/components/schemas/Moon\"}}}},\"parameters\":[{\"name\":\"planet_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}},{\"name\":\"moon_id\",\"in\":\"path\",\"required\":true,\"schema\":{\"type\":\"string\"}}]}}"), { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"moon.create.0":"GET-only live run: needs POST /api/planet/{planet_id}/moon","moon.update.2":"GET-only live run: needs PUT /api/planet/{planet_id}/moon/{moon_id}","moon.remove.4":"GET-only live run: needs DELETE /api/planet/{planet_id}/moon/{moon_id}","moon.list.5":"GET-only live run: checks a removal this run does not make"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select


    // CREATE
    const moon_ref01_ent = client.Moon()
    let moon_ref01_data = setup.data.new.moon['moon_ref01']
    moon_ref01_data['planet_id'] = setup.idmap['planet01']

    moon_ref01_data = (await moon_ref01_ent.create(moon_ref01_data)).data()
    assert(null != moon_ref01_data.id)


    // LIST
    const moon_ref01_match: any = {}
    moon_ref01_match['planet_id'] = setup.idmap['planet01']

    const moon_ref01_list = (await moon_ref01_ent.list(moon_ref01_match)).map((e: any) => e.data())

    assert(!isempty(select(moon_ref01_list, { id: moon_ref01_data.id })))


    // UPDATE
    const moon_ref01_data_up0: any = {}
    moon_ref01_data_up0.id = moon_ref01_data.id
    moon_ref01_data_up0['planet_id'] = setup.idmap['planet_id'] ?? setup.idmap['planet01']

    const moon_ref01_markdef_up0 = { name: 'kind', value: 'Mark01-moon_ref01_' + setup.now }
    ;(moon_ref01_data_up0 as any)[moon_ref01_markdef_up0.name] = moon_ref01_markdef_up0.value

    const moon_ref01_resdata_up0 = (await moon_ref01_ent.update(moon_ref01_data_up0)).data()
    assert(moon_ref01_resdata_up0.id === moon_ref01_data_up0.id)

    assert((moon_ref01_resdata_up0 as any)[moon_ref01_markdef_up0.name] === moon_ref01_markdef_up0.value)


    // LOAD
    const moon_ref01_match_dt0: any = {}
    moon_ref01_match_dt0.id = moon_ref01_data.id
    moon_ref01_match_dt0['planet_id'] = ['string', 'number', 'boolean'].includes(typeof moon_ref01_data['planet_id']) ?
      moon_ref01_data['planet_id'] : setup.idmap['planet_id'] ?? setup.idmap['planet01']
    const moon_ref01_data_dt0 = (await moon_ref01_ent.load(moon_ref01_match_dt0)).data()
    assert(moon_ref01_data_dt0.id === moon_ref01_data.id)


    // REMOVE
    const moon_ref01_match_rm0: any = { id: moon_ref01_data.id }
    moon_ref01_match_rm0['planet_id'] = setup.idmap['planet_id'] ?? setup.idmap['planet01']
    if (!setup.live) {
      assert.strictEqual(((await moon_ref01_ent.load(moon_ref01_match_rm0)).data() as any).id, moon_ref01_data.id)
    }
    await moon_ref01_ent.remove(moon_ref01_match_rm0)
    if (!setup.live) {
      await assert.rejects(moon_ref01_ent.load(moon_ref01_match_rm0), (err: any) => true === err.notFound)
    }
  

    // LIST
    const moon_ref01_match_rt0: any = {}
    moon_ref01_match_rt0['planet_id'] = setup.idmap['planet01']

    const moon_ref01_list_rt0 = (await moon_ref01_ent.list(moon_ref01_match_rt0)).map((e: any) => e.data())

    assert(isempty(select(moon_ref01_list_rt0, { id: moon_ref01_data.id })))


  })

  // <[SLOT:file]>
})



// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const LIVE_STRICT = true

function basicSetup(extra?: any) {
  // TODO: fix test def options
  const options: any = {} // null

  // TODO: needs test utility to resolve path
  const entityDataFile =
    Path.resolve(__dirname, 
      '../../../../.sdk/test/entity/moon/MoonTestData.json')

  // TODO: file ready util needed?
  const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8')

  // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
  const entityData = JSON.parse(entityDataSource)

  options.entity = entityData.existing

  let client = VoxgigSolardemoSDK.test(options, atPath(extra))
  const struct = client.utility().struct
  const merge = struct.merge
  const transform = struct.transform

  let idmap = transform(
    ['moon01','moon02','moon03','planet01','planet02','planet03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'VOXGIG_SOLARDEMO_TEST_MOON_ENTID': idmap,
    'VOXGIG_SOLARDEMO_TEST_LIVE': 'FALSE',
    'VOXGIG_SOLARDEMO_TEST_EXPLAIN': 'FALSE',
  })

  idmap = env['VOXGIG_SOLARDEMO_TEST_MOON_ENTID']

  const live = 'TRUE' === env.VOXGIG_SOLARDEMO_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['VOXGIG_SOLARDEMO_TEST_MOON_ENTID']
    idmap = rawIds && rawIds.trim() ? JSON.parse(rawIds) : {}
    if (!idmap || Array.isArray(idmap) || typeof idmap !== 'object') {
      throw new Error('Live ENTID must be a JSON object')
    }
    client = new VoxgigSolardemoSDK(atPath(merge([
      // FIRST, so the generated fields below win: sdk-test-control.json's
      // test.client.options adds to the live client, it does not redirect it.
      liveClientOptions(),
      {
      },
      // 'extra || {}', not a bare 'extra': struct.merge returns UNDEFINED when the
      // last entry is undefined, and basicSetup is normally called with no
      // argument at all - so a bare 'extra' silently discarded the apikey
      // and server values above and handed the SDK undefined. Harmless
      // while there was nothing in that object; not harmless now.
      extra || {},
      { system: { fetch: transport.fetch } }
    ])))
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
  }

  return setup
}
  
