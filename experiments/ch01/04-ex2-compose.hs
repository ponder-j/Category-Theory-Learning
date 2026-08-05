-- Ex 2(第 1 章 1.4 Challenges #2)
--
-- 题目原文:
--   Implement the composition function in your favorite language. It takes
--   two functions as arguments and returns a function that is their composition.
-- 实现组合函数:接收两个函数作为参数,返回一个函数,即它们的组合。

-- 你的实现写在这里。

myComposition :: (b -> c) -> (a -> b) -> (a -> c)
myComposition x y = x . y