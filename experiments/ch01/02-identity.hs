-- 第 1 章 · 恒等(Identity)
-- 每个对象 A 都有一个恒等箭头 id_A,它是组合的单位元。
-- 在 Haskell 里就是 Prelude 自带的 id。

-- 自己实现一个恒等函数(和 Prelude 里的 id 等价)
myId :: a -> a
myId x = x

-- 检查恒等律(书中给的伪代码,f . id == f / id . f == f)
-- 函数之间没有 Eq 实例,所以"相等"要靠代值验证,而不是直接比较函数。

-- 例:f 输入 Int 输出 String
f :: Int -> String
f n = "n=" ++ show n

-- f . id 与 id . f 在任意输入上给出相同结果
checkLeft  :: Int -> Bool
checkLeft  x = (f . myId) x == f x

checkRight :: Int -> Bool
checkRight x = (myId . f) x == f x
