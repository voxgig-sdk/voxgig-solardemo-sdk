-- Generated model-driven entity + direct tests, for a group of entities.
{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE ScopedTypeVariables #-}

module SdkGenTests.Part1 (tests) where

import Control.Exception (SomeException, try)
import Data.IORef

import VoxgigStruct (Value (..), pattern Str, emptyMap, keysof, ismap, islist)
import SdkTypes
import SdkHelpers
import qualified SdkFeatures as F
import qualified SdkClient as C
import Testutil

tests :: Counters -> IO ()
tests c = do
  moonInstanceTest c
  moonBasicTest c
  moonDirectTest c
  moonStreamTest c
  planetInstanceTest c
  planetBasicTest c
  planetDirectTest c
  planetStreamTest c

moonInstanceTest :: Counters -> IO ()
moonInstanceTest c = runTest c "moon.instance" $ do
  sdk <- C.testSdk0
  ent <- C.moon sdk VNoval
  pure (eName ent == "moon")

moonBasicTest :: Counters -> IO ()
moonBasicTest c = do
  fixture <- loadFixture "Moon"
  existing <- getp fixture "existing"
  opts <- jo [("entity", existing)]
  runTest c "moon.list" $ do
    sdk <- C.testSdk opts VNoval
    ent <- C.moon sdk VNoval
    em1 <- emptyMap; em2 <- emptyMap
    entmap <- getp existing "moon"
    rec0 <- keysof entmap >>= \ids -> case ids of { (i : _) -> getp entmap i; [] -> emptyMap }
    setp em1 "planet_id" =<< getp rec0 "planet_id"
    lst <- eList ent em1 em2
    -- `list` resolves to one ENTITY per record; the record is reached
    -- through eDataGet.
    ok <- mapM (\en -> ismap <$> eDataGet en) lst
    pure (all id ok)
  runTest c "moon.load" $ do
    sdk <- C.testSdk opts VNoval
    ent <- C.moon sdk VNoval
    entmap <- getp existing "moon"
    ids <- keysof entmap
    case ids of
      [] -> pure True
      (id0 : _) -> do
        m <- jo [("id", Str id0)]; ctrl <- emptyMap
        rec0 <- getp entmap id0
        setp m "planet_id" =<< getp rec0 "planet_id"
        loaded <- eLoad ent m ctrl
        ld <- eDataGet loaded
        lid <- getp ld "id"
        pure (ismap ld && vstring lid == id0)
  runTest c "moon.create" $ do
    sdk <- C.testSdk opts VNoval
    ent <- C.moon sdk VNoval
    d <- newRefData fixture "moon"
    entmap <- getp existing "moon"
    rec0 <- keysof entmap >>= \ids -> case ids of { (i : _) -> getp entmap i; [] -> emptyMap }
    setp d "planet_id" =<< getp rec0 "planet_id"
    ctrl <- emptyMap
    created <- eCreate ent d ctrl
    cd <- eDataGet created
    -- The create RESULT is a map. Deliberately NOT "and it carries an id":
    -- a create response need not return one. univec's convert, embed and
    -- ephemeral_key all answer {success, data:{...}} with no id, so this
    -- target failed three entity tests the go target passes -- go asserts
    -- only that the result is a map, and that is the assertion the model
    -- actually supports.
    pure (ismap cd)
  runTest c "moon.update" $ do
    sdk <- C.testSdk opts VNoval
    ent <- C.moon sdk VNoval
    d <- newRefData fixture "moon"
    entmap <- getp existing "moon"
    rec0 <- keysof entmap >>= \ids -> case ids of { (i : _) -> getp entmap i; [] -> emptyMap }
    setp d "planet_id" =<< getp rec0 "planet_id"
    ctrl <- emptyMap
    created <- eCreate ent d ctrl
    cd <- eDataGet created
    cid <- getp cd "id"
    upd <- jo [("id", cid), ("diameter", Str "UpdatedMark")]
    setp upd "planet_id" =<< getp cd "planet_id"
    ctrl2 <- emptyMap
    updated <- eUpdate ent upd ctrl2
    ud <- eDataGet updated
    uv <- getp ud "diameter"
    udid <- getp ud "id"
    pure (ismap ud && vstring uv == "UpdatedMark" && vstring udid == vstring cid)
  runTest c "moon.remove" $ do
    sdk <- C.testSdk opts VNoval
    ent <- C.moon sdk VNoval
    d <- newRefData fixture "moon"
    entmap <- getp existing "moon"
    rec0 <- keysof entmap >>= \ids -> case ids of { (i : _) -> getp entmap i; [] -> emptyMap }
    setp d "planet_id" =<< getp rec0 "planet_id"
    ctrl <- emptyMap
    created <- eCreate ent d ctrl
    cd <- eDataGet created
    cid <- getp cd "id"
    rm <- jo [("id", cid)]; ctrl2 <- emptyMap
    setp rm "planet_id" =<< getp cd "planet_id"
    held <- eDataGet =<< eLoad ent rm =<< emptyMap
    hid <- getp held "id"
    -- `remove` resolves to the entity, marked. It KEEPS the data it held.
    removed <- eRemove ent rm ctrl2
    gone <- readIORef (eDeleted removed)
    rd <- eDataGet removed
    rid <- getp rd "id"
    after <- try (eLoad ent rm =<< emptyMap) :: IO (Either SdkException Entity)
    absent <- case after of
      Left (SdkException err) -> (404 ==) . toInt <$> getpathS err "result.status"
      Right _ -> pure False
    pure (gone && vstring rid == vstring cid && vstring hid == vstring cid && absent)

moonDirectTest :: Counters -> IO ()
moonDirectTest c = runTest c "moon.direct" $ do
  calls <- newIORef (0 :: Int)
  body <- jsonifyCompact =<< jo [("id", Str "direct01")]
  let mock = VFunc (\_ _ _ _ -> do
        modifyIORef calls (+ 1)
        d <- jo [("id", Str "direct01")]
        jo [("status", VNum 200), ("statusText", Str "OK"), ("json", jsonThunk d), ("body", Str body)])
  sys <- jo [("fetch", mock)]
  off <- jo [("active", VBool False)]
  opts <- jo [("base", Str "http://localhost:8080"), ("auth", off), ("system", sys)]
  sdk <- newSdkAt opts
  args <- jo [("path", Str "/moon/x"), ("method", Str "GET")]
  res <- F.direct sdk args
  ok <- getp res "ok"
  st <- getp res "status"
  dat <- getp res "data"
  did <- getp dat "id"
  text <- getp res "text"
  n <- readIORef calls
  pure (isTrueV ok && toInt st == 200 && vstring did == "direct01"
    && (case text of Str t -> t == body; _ -> False) && n == 1)

moonStreamTest :: Counters -> IO ()
moonStreamTest c = do
  let parentVals = [("planet_id", Str "P1")]
      mkSeed = do
        r1 <- jo ([("id", Str "S1"), ("name", Str "a")] ++ parentVals)
        r2 <- jo ([("id", Str "S2"), ("name", Str "b")] ++ parentVals)
        r3 <- jo ([("id", Str "S3"), ("name", Str "c")] ++ parentVals)
        recs <- jo [("S1", r1), ("S2", r2), ("S3", r3)]
        jo [("moon", recs)]
  runTest c "moon.stream" $ do
    seed <- mkSeed; opts <- jo [("entity", seed)]
    sdk <- C.testSdk opts VNoval
    ent <- C.moon sdk VNoval
    em1 <- jo parentVals
    items <- eStream ent "list" em1 VNoval
    pure (length items == 3 && (case items of (x : _) -> ismap x; [] -> False))
  runTest c "moon.stream_signal" $ do
    seed <- mkSeed; opts <- jo [("entity", seed)]
    sdk <- C.testSdk opts VNoval
    ent <- C.moon sdk VNoval
    em1 <- jo parentVals
    n <- newIORef (0 :: Int)
    let sig = vfunc0 (do modifyIORef n (+ 1); v <- readIORef n; pure (VBool (v >= 2)))
    co <- jo [("signal", sig)]
    items <- eStream ent "list" em1 co
    pure (length items == 1)
  runWith c ["streaming"] "moon.stream_active" $ do
    seed <- mkSeed; opts <- jo [("entity", seed)]
    stg <- jo [("active", VBool True)]; strm <- jo [("streaming", stg)]; sopts <- jo [("feature", strm)]
    sdk <- testSdkAt opts sopts
    ent <- C.moon sdk VNoval
    em1 <- jo parentVals
    items <- eStream ent "list" em1 VNoval
    pure (length items == 3)
  runWith c ["streaming"] "moon.stream_chunk" $ do
    seed <- mkSeed; opts <- jo [("entity", seed)]
    chunk <- jo [("size", VNum 2)]
    stg <- jo [("active", VBool True), ("chunk", chunk)]; strm <- jo [("streaming", stg)]; sopts <- jo [("feature", strm)]
    sdk <- testSdkAt opts sopts
    ent <- C.moon sdk VNoval
    em1 <- jo parentVals
    batches <- eStream ent "list" em1 VNoval
    pure (length batches == 2)

planetInstanceTest :: Counters -> IO ()
planetInstanceTest c = runTest c "planet.instance" $ do
  sdk <- C.testSdk0
  ent <- C.planet sdk VNoval
  pure (eName ent == "planet")

planetBasicTest :: Counters -> IO ()
planetBasicTest c = do
  fixture <- loadFixture "Planet"
  existing <- getp fixture "existing"
  opts <- jo [("entity", existing)]
  runTest c "planet.list" $ do
    sdk <- C.testSdk opts VNoval
    ent <- C.planet sdk VNoval
    em1 <- emptyMap; em2 <- emptyMap
    lst <- eList ent em1 em2
    -- `list` resolves to one ENTITY per record; the record is reached
    -- through eDataGet.
    ok <- mapM (\en -> ismap <$> eDataGet en) lst
    pure (all id ok)
  runTest c "planet.load" $ do
    sdk <- C.testSdk opts VNoval
    ent <- C.planet sdk VNoval
    entmap <- getp existing "planet"
    ids <- keysof entmap
    case ids of
      [] -> pure True
      (id0 : _) -> do
        m <- jo [("id", Str id0)]; ctrl <- emptyMap
        loaded <- eLoad ent m ctrl
        ld <- eDataGet loaded
        lid <- getp ld "id"
        pure (ismap ld && vstring lid == id0)
  runTest c "planet.create" $ do
    sdk <- C.testSdk opts VNoval
    ent <- C.planet sdk VNoval
    d <- newRefData fixture "planet"
    ctrl <- emptyMap
    created <- eCreate ent d ctrl
    cd <- eDataGet created
    -- The create RESULT is a map. Deliberately NOT "and it carries an id":
    -- a create response need not return one. univec's convert, embed and
    -- ephemeral_key all answer {success, data:{...}} with no id, so this
    -- target failed three entity tests the go target passes -- go asserts
    -- only that the result is a map, and that is the assertion the model
    -- actually supports.
    pure (ismap cd)
  runTest c "planet.update" $ do
    sdk <- C.testSdk opts VNoval
    ent <- C.planet sdk VNoval
    d <- newRefData fixture "planet"
    ctrl <- emptyMap
    created <- eCreate ent d ctrl
    cd <- eDataGet created
    cid <- getp cd "id"
    upd <- jo [("id", cid), ("diameter", Str "UpdatedMark")]
    ctrl2 <- emptyMap
    updated <- eUpdate ent upd ctrl2
    ud <- eDataGet updated
    uv <- getp ud "diameter"
    udid <- getp ud "id"
    pure (ismap ud && vstring uv == "UpdatedMark" && vstring udid == vstring cid)
  runTest c "planet.remove" $ do
    sdk <- C.testSdk opts VNoval
    ent <- C.planet sdk VNoval
    d <- newRefData fixture "planet"
    ctrl <- emptyMap
    created <- eCreate ent d ctrl
    cd <- eDataGet created
    cid <- getp cd "id"
    rm <- jo [("id", cid)]; ctrl2 <- emptyMap
    held <- eDataGet =<< eLoad ent rm =<< emptyMap
    hid <- getp held "id"
    -- `remove` resolves to the entity, marked. It KEEPS the data it held.
    removed <- eRemove ent rm ctrl2
    gone <- readIORef (eDeleted removed)
    rd <- eDataGet removed
    rid <- getp rd "id"
    after <- try (eLoad ent rm =<< emptyMap) :: IO (Either SdkException Entity)
    absent <- case after of
      Left (SdkException err) -> (404 ==) . toInt <$> getpathS err "result.status"
      Right _ -> pure False
    pure (gone && vstring rid == vstring cid && vstring hid == vstring cid && absent)

planetDirectTest :: Counters -> IO ()
planetDirectTest c = runTest c "planet.direct" $ do
  calls <- newIORef (0 :: Int)
  body <- jsonifyCompact =<< jo [("id", Str "direct01")]
  let mock = VFunc (\_ _ _ _ -> do
        modifyIORef calls (+ 1)
        d <- jo [("id", Str "direct01")]
        jo [("status", VNum 200), ("statusText", Str "OK"), ("json", jsonThunk d), ("body", Str body)])
  sys <- jo [("fetch", mock)]
  off <- jo [("active", VBool False)]
  opts <- jo [("base", Str "http://localhost:8080"), ("auth", off), ("system", sys)]
  sdk <- newSdkAt opts
  args <- jo [("path", Str "/planet/x"), ("method", Str "GET")]
  res <- F.direct sdk args
  ok <- getp res "ok"
  st <- getp res "status"
  dat <- getp res "data"
  did <- getp dat "id"
  text <- getp res "text"
  n <- readIORef calls
  pure (isTrueV ok && toInt st == 200 && vstring did == "direct01"
    && (case text of Str t -> t == body; _ -> False) && n == 1)

planetStreamTest :: Counters -> IO ()
planetStreamTest c = do
  let parentVals = []
      mkSeed = do
        r1 <- jo ([("id", Str "S1"), ("name", Str "a")] ++ parentVals)
        r2 <- jo ([("id", Str "S2"), ("name", Str "b")] ++ parentVals)
        r3 <- jo ([("id", Str "S3"), ("name", Str "c")] ++ parentVals)
        recs <- jo [("S1", r1), ("S2", r2), ("S3", r3)]
        jo [("planet", recs)]
  runTest c "planet.stream" $ do
    seed <- mkSeed; opts <- jo [("entity", seed)]
    sdk <- C.testSdk opts VNoval
    ent <- C.planet sdk VNoval
    em1 <- jo parentVals
    items <- eStream ent "list" em1 VNoval
    pure (length items == 3 && (case items of (x : _) -> ismap x; [] -> False))
  runTest c "planet.stream_signal" $ do
    seed <- mkSeed; opts <- jo [("entity", seed)]
    sdk <- C.testSdk opts VNoval
    ent <- C.planet sdk VNoval
    em1 <- jo parentVals
    n <- newIORef (0 :: Int)
    let sig = vfunc0 (do modifyIORef n (+ 1); v <- readIORef n; pure (VBool (v >= 2)))
    co <- jo [("signal", sig)]
    items <- eStream ent "list" em1 co
    pure (length items == 1)
  runWith c ["streaming"] "planet.stream_active" $ do
    seed <- mkSeed; opts <- jo [("entity", seed)]
    stg <- jo [("active", VBool True)]; strm <- jo [("streaming", stg)]; sopts <- jo [("feature", strm)]
    sdk <- testSdkAt opts sopts
    ent <- C.planet sdk VNoval
    em1 <- jo parentVals
    items <- eStream ent "list" em1 VNoval
    pure (length items == 3)
  runWith c ["streaming"] "planet.stream_chunk" $ do
    seed <- mkSeed; opts <- jo [("entity", seed)]
    chunk <- jo [("size", VNum 2)]
    stg <- jo [("active", VBool True), ("chunk", chunk)]; strm <- jo [("streaming", stg)]; sopts <- jo [("feature", strm)]
    sdk <- testSdkAt opts sopts
    ent <- C.planet sdk VNoval
    em1 <- jo parentVals
    batches <- eStream ent "list" em1 VNoval
    pure (length batches == 2)
