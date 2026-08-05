-- 第 1 章 · 组合(Composition)
-- 范畴的本质是组合:箭头可以首尾相接。
import Data.List (isPrefixOf)

-- f 从 A 到 B:输入 Int,输出 String
f :: Int -> String
f n = "value is " ++ show n

-- g 从 B 到 C:输入 String,输出 Bool(判断是否以 "value is" 开头)
g :: String -> Bool
g s = "value is" `isPrefixOf` s

-- 组合:g 在 f 之后,记作 g . f,读作 "g after f"
composed :: Int -> Bool
composed = g . f

-- 展开写成 g (f x) 也一样
composedExplicit :: Int -> Bool
composedExplicit x = g (f x)
