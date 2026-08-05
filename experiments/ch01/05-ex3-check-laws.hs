-- Ex 3(第 1 章 1.4 Challenges #3)
--
-- 题目原文:
--   Write a program that tries to test that your composition function
--   respects identity.
-- 写一个程序,尝试测试:你的组合函数满足恒等律(compose 与 identity 组合后还原原函数)。

-- 你的实现写在这里。

myID :: a -> a
myID x = x

myComposition :: (b -> c) -> (a -> b) -> (a -> c)
myComposition x y = x . y

f :: Int -> Int
f x = 2 * x + 1

samples = [1,2,3,4,5,6,7]

leftIdOk  = all (\x -> myComposition f myID x == f x) samples
rightIdOk = all (\x -> myComposition myID f x == f x) samples