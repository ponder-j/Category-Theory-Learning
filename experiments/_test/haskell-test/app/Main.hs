module Main where

import Prelude

main :: IO ()
main = do
  -- 第 1 章:恒等函数 id
  print (id 42)
  -- 第 1 章:函数组合 g . f(先 f 后 g)
  let f x = x + 1
      g x = x * 2
  print (g . f $ 5)
  -- 恒等律:(id . f) == f
  print (id . f $ 3)
