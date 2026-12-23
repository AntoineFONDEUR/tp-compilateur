module Main(main) where

import PascalParser

runState :: ParseResult a -> Etat -> (a,Etat)
runState pr init =   case pr of ParseResult f -> f init

main :: IO()
main = do
  input <- getContents
  let (compile,_) = runState (parseProgram input) initEtat
  putStrLn compile
