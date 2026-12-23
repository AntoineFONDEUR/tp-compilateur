{
module PascalParser(parseProgram,ParseResult(..),initEtat,Etat)

where

import Control.Applicative
import Control.Monad (liftM, ap)
import PascaLex

}

%name parse
%tokentype { Token }
%error { parseError }
%monad {ParseResult}

%token
  ';' {TK _ SEP}
  '+' {TK _ PLUS}
  '-' {TK _ MOINS}
  '*' {TK _ FOIS}
  '/' {TK _ DIV}
  '%' {TK _ MOD}
  '(' {TK _ LPAR}
  ')' {TK _ RPAR}
  '{' {TK _ LACC}
  '}' {TK _ RACC}
  '[' {TK _ LCRO}
  ']' {TK _ RCRO}
  '=' {TK _ EGAL}
  let {TK _ LET}
  print {TK _ PRINT}
  input {TK _ INPUT}
  while {TK _ WHILE}
  if {TK _ IF}
  else {TK _ ELSE}
  integer {TK _ (INT $$)}
  name {TK _ (NAME $$)}

%%
Program : Linst {$1 ++ "\tSTOP\n"}

Linst : Inst {$1}
  | Linst Inst {$1 ++ $2}

Inst : Print ';' {$1}
  | Decl ';' {$1}
  | Affec ';' {$1}
  | Cond {$1}
  | ';' { "" }

Print : print Expr {";/ print...\n" ++ $2 ++ "\tOUT\n"}

Decl: let name {";/ decl...\n" ++ $2 ++ "\tDS\t1\n"}
    | let name '=' Expr {";/ decl...\n" ++ $2 ++ "\tDS\t1\n" ++ "\tPUSH\t" ++ $2 ++ "\n" ++ $4 ++ "\tSTORE\n"}
    | let name '[' integer ']' {";/ decl arr...\n" ++ $2 ++ "\tDS\t" ++ (show $4) ++ "\n"}

Affec: name '=' Expr {";/ affec...\n" ++ "\tPUSH\t" ++ $1 ++ "\n" ++ $3 ++ "\tSTORE\n"}
      | name '[' Expr ']' '=' Expr {";/ affec arr...\n" ++ "\tPUSH\t" ++ $1 ++ "\n" ++ $3 ++ "\tADD\n" ++ $6 ++ "\tSTORE\n"}

Cond : if Expr '{' Linst '}' {% mkIf $2 $4}
  | if Expr '{' Linst '}' else '{' Linst '}' {% mkIfElse $2 $4 $8}
  | while Expr '{' Linst '}' {% mkWhile $2 $4}

Expr : MulExpr {$1}
  | Expr '+' MulExpr {$1 ++ $3 ++ "\tADD\n"}
  | Expr '-' MulExpr {$1 ++ $3 ++ "\tSUB\n"}
  | '-' MulExpr {"\tPUSH\t0\n" ++ $2 ++ "\tSUB\n"}

MulExpr : Term {$1}
  | MulExpr '*' Term {$1 ++ $3 ++ "\tMUL\n"}
  | MulExpr '/' Term {$1 ++ $3 ++ "\tDIV\n"}
  | MulExpr '%' Term {% mkModulo $1 $3}

Term : integer {"\tPUSH\t" ++ (show $1) ++ "\n"}
  | '(' Expr ')' {$2}
  | name {";/ use...\n" ++ "\tPUSH\t" ++ $1 ++ "\n" ++ "\tLOAD\n"}
  | name '[' Expr ']' {";/ use arr...\n" ++ "\tPUSH\t" ++ $1 ++ "\n" ++ $3 ++ "\tADD\n" ++ "\tLOAD\n"}
  | input {";/ input...\n" ++ "\tIN\n"}

{

{-
 Un type "stupide" -- ParseResult String est un synonyme de String.
    On a envie de remplacer "ParseResult a" par "a" directement,
    mais nous l'étendrons par la suite (questions 12 et suivantes)
-}

data Etat = Etat Integer deriving (Eq, Show)

newtype ParseResult a = ParseResult (Etat -> (a, Etat))
instance Monad ParseResult where
  return a = ParseResult (\s -> (a,s))
  m >>= f = ParseResult (\s -> case m of
                                ParseResult g -> let (a,s') = g s in
                                                   case f a of ParseResult h ->
                                                                 h s')

parseProgram :: String -> ParseResult String
parseProgram = parse . scanTokens

mkModulo :: String -> String -> ParseResult String
mkModulo lhs rhs = ParseResult $ \s ->
  let temporary = "@mod_" ++ show (getCounter s)
      address = "\tPUSH\t" ++ temporary ++ "\n"
      load = address ++ "\tLOAD\n"
      save operand = address ++ operand ++ "\tSTORE\n"
      -- Keep two copies of the dividend before reusing the temporary.
      code = temporary ++ "\tDS\t1\n" ++
             save lhs ++ load ++ load ++
             save rhs ++ load ++ "\tDIV\n" ++
             load ++ "\tMUL\n\tSUB\n"
  in (code, incrCounter s)

mkIf :: String -> String -> ParseResult String
mkIf cond expr = ParseResult (\s ->
                                  let true_label = "true_" ++ show (getCounter s)
                                      s' = incrCounter s
                                      end_label = "end_" ++ show (getCounter s')
                                      s'' = incrCounter s'

                                  in (";/ if...\n" ++
                                      cond ++
                                      "\tBGZ\t" ++ true_label ++ "\n" ++
                                      "\tPUSH\t" ++ end_label ++ "\n" ++
                                      "\tGOTO\n" ++
                                      true_label ++ "\tEQU *\n" ++
                                      expr ++
                                      end_label ++ "\tEQU *\n", s''))

mkIfElse :: String -> String -> String -> ParseResult String
mkIfElse cond exprIf exprElse = ParseResult (\s ->
                                            let true_label = "true_" ++ show (getCounter s)
                                                s' = incrCounter s
                                                else_label = "else_" ++ show (getCounter s')
                                                s'' = incrCounter s'
                                                end_label = "end_" ++ show (getCounter s'')
                                                s''' = incrCounter s''

                                            in (";/ if-else...\n" ++
                                                cond ++
                                                "\tBGZ\t" ++ true_label ++ "\n" ++
                                                "\tPUSH\t" ++ else_label ++ "\n" ++
                                                "\tGOTO\n" ++
                                                true_label ++ "\tEQU *\n" ++
                                                exprIf ++
                                                "\tPUSH\t" ++ end_label ++ "\n" ++
                                                "\tGOTO\n" ++
                                                else_label ++ "\tEQU *\n" ++
                                                exprElse ++
                                                end_label ++ "\tEQU *\n", s'''))

mkWhile :: String -> String -> ParseResult String
mkWhile cond expr = ParseResult (\s ->
                                  let true_label = "true_" ++ show (getCounter s)
                                      s' = incrCounter s
                                      end_label = "end_" ++ show (getCounter s')
                                      s'' = incrCounter s'
                                      while_label = "end_" ++ show (getCounter s'')
                                      s''' = incrCounter s''

                                  in (";/ while...\n" ++
                                      while_label ++ "\tEQU *\n" ++
                                      cond ++
                                      "\tBGZ\t" ++ true_label ++ "\n" ++
                                      "\tPUSH\t" ++ end_label ++ "\n" ++
                                      "\tGOTO\n" ++
                                      true_label ++ "\tEQU *\n" ++
                                      expr ++
                                      "\tPUSH\t" ++ while_label ++ "\n" ++
                                      "\tGOTO\n" ++
                                      end_label ++ "\tEQU *\n", s'''))

instance Applicative ParseResult where
  pure = return
  (<*>) = ap
instance Functor ParseResult where
  fmap = liftM

getCounter :: Etat -> Integer
getCounter (Etat s) = s
incrCounter :: Etat -> Etat
incrCounter (Etat s) = Etat (s + 1)
initEtat :: Etat
initEtat = Etat 42

parseError :: [Token] -> ParseResult a
parseError [] = error "Parse error at the end of input"
parseError (h:_) = error $ "Parse error at line " ++ show (getTLine h) ++ ", column " ++ show (getTCol h) ++ ", on token " ++ show h
}
