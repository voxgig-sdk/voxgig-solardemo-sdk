-- Generated model-driven entity + direct tests, a module for each group of
-- entities.

module SdkGenTests (genTests) where

import qualified TReadmeExamples
import qualified SdkGenTests.Part1
import Testutil (Counters)

genTests :: Counters -> IO ()
genTests c = do
  TReadmeExamples.tests c
  SdkGenTests.Part1.tests c
