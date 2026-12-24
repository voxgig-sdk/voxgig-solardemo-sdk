-- Generated: the operations of a group of entities, for TClean's sweep.
module TClean.Ops1 (ops) where

import VoxgigStruct (Value (..), vint)
import SdkTypes
import qualified SdkClient as C

ops :: [(String, [String], Client -> Value -> Value -> IO Value, Client -> Value -> Value -> IO [Value])]
ops =
  [ ( "moon.list", ["planet_id"]
    , (\sdk m ctrl -> do ent <- C.moon sdk VNoval; es <- eList ent m ctrl; pure (vint (length es)))
    , (\sdk m co -> do ent <- C.moon sdk VNoval; eStream ent "list" m co) )
  , ( "moon.load", ["id", "planet_id"]
    , (\sdk m ctrl -> do ent <- C.moon sdk VNoval; en <- eLoad ent m ctrl; eDataGet en)
    , (\sdk m co -> do ent <- C.moon sdk VNoval; eStream ent "load" m co) )
  , ( "moon.create", ["planet_id"]
    , (\sdk m ctrl -> do ent <- C.moon sdk VNoval; en <- eCreate ent m ctrl; eDataGet en)
    , (\sdk m co -> do ent <- C.moon sdk VNoval; eStream ent "create" m co) )
  , ( "moon.remove", ["id", "planet_id"]
    , (\sdk m ctrl -> do ent <- C.moon sdk VNoval; en <- eRemove ent m ctrl; eDataGet en)
    , (\sdk m co -> do ent <- C.moon sdk VNoval; eStream ent "remove" m co) )
  , ( "moon.update", ["id", "planet_id"]
    , (\sdk m ctrl -> do ent <- C.moon sdk VNoval; en <- eUpdate ent m ctrl; eDataGet en)
    , (\sdk m co -> do ent <- C.moon sdk VNoval; eStream ent "update" m co) )
  , ( "planet.list", []
    , (\sdk m ctrl -> do ent <- C.planet sdk VNoval; es <- eList ent m ctrl; pure (vint (length es)))
    , (\sdk m co -> do ent <- C.planet sdk VNoval; eStream ent "list" m co) )
  , ( "planet.load", ["id"]
    , (\sdk m ctrl -> do ent <- C.planet sdk VNoval; en <- eLoad ent m ctrl; eDataGet en)
    , (\sdk m co -> do ent <- C.planet sdk VNoval; eStream ent "load" m co) )
  , ( "planet.create", ["id"]
    , (\sdk m ctrl -> do ent <- C.planet sdk VNoval; en <- eCreate ent m ctrl; eDataGet en)
    , (\sdk m co -> do ent <- C.planet sdk VNoval; eStream ent "create" m co) )
  , ( "planet.remove", ["id"]
    , (\sdk m ctrl -> do ent <- C.planet sdk VNoval; en <- eRemove ent m ctrl; eDataGet en)
    , (\sdk m co -> do ent <- C.planet sdk VNoval; eStream ent "remove" m co) )
  , ( "planet.update", ["id"]
    , (\sdk m ctrl -> do ent <- C.planet sdk VNoval; en <- eUpdate ent m ctrl; eDataGet en)
    , (\sdk m co -> do ent <- C.planet sdk VNoval; eStream ent "update" m co) )
  ]
