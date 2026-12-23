{
module PascaLex (Token(..),TokenName(..),AlexPosn(..),getTPosn,getTLine,getTCol,getALine,getACol,scanTokens) where
}

%wrapper "posn"

tokens :-
  <0> $white+ ;
  <0> \/\* ([^\*] | \n | \*+ ([^\*\/] | \n))* \*+ \/ ;
  <0> \/\/ .*;
  <0> \; {\p _ -> TK p SEP}
  <0> \+ {\p _ -> TK p PLUS}
  <0> \- {\p _ -> TK p MOINS}
  <0> \* {\p _ -> TK p FOIS}
  <0> \/ {\p _ -> TK p DIV}
  <0> \% {\p _ -> TK p MOD}
  <0> \( {\p _ -> TK p LPAR}
  <0> \) {\p _ -> TK p RPAR}
  <0> \{ {\p _ -> TK p LACC}
  <0> \} {\p _ -> TK p RACC}
  <0> \[ {\p _ -> TK p LCRO}
  <0> \] {\p _ -> TK p RCRO}
  <0> \= {\p _ -> TK p EGAL}
  <0> let {\p _ -> TK p LET}
  <0> print {\p _ -> TK p PRINT}
  <0> input {\p _ -> TK p INPUT}
  <0> if {\p _ -> TK p IF}
  <0> else {\p _ -> TK p ELSE}
  <0> while {\p _ -> TK p WHILE}
  <0> 0 {\p _ -> TK p (INT 0)}
  <0> [1-9][0-9]* {\p s -> TK p (INT (read s))}
  <0> [a-zA-Z_][a-zA-Z_0-9]* {\p s -> TK p (NAME s)}

{
data Token = TK AlexPosn TokenName deriving (Eq,Show)

data TokenName
  = SEP
  | PLUS
  | MOINS
  | FOIS
  | DIV
  | MOD
  | LPAR
  | RPAR
  | LACC
  | RACC
  | LCRO
  | RCRO
  | EGAL
  | LET
  | PRINT
  | INPUT
  | IF
  | ELSE
  | WHILE
  | INT Integer
  | NAME String
  deriving (Eq,Show)

scanTokens = alexScanTokens

getTPosn :: Token -> AlexPosn
getTPosn (TK p _) = p

getALine :: AlexPosn -> Int
getALine (AlexPn _ l _) = l

getTLine :: Token -> Int
getTLine = getALine . getTPosn

getACol :: AlexPosn -> Int
getACol (AlexPn _ _ c) = c

getTCol :: Token -> Int
getTCol = getACol . getTPosn
}
