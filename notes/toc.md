# 目录 · 书内页码 ↔ PDF 页码 对照表

**换算**:书内印刷页码 + 18 ≈ PDF 页码(仅对正文有效;前言/目录是罗马数字,例外)。

| 章节 | 标题 | 书内页 | PDF页 | 主题关键词 |
|---|---|---|---|---|
| — | 前言 Preface | xi | 13 | 写作动机、约定(需懂 Haskell 但不强求) |
| **Part One** | | 2 | 20 | 范畴 → 类型 → 函子 → 自然变换 |
| 1 | Category: The Essence of Composition | 2 | 20 | 范畴=对象+箭头;组合律;恒等律;箭头即函数 |
| 2 | Types and Functions | 11 | 29 | 类型作为对象;纯函数;类型构造 |
| 3 | Categories Great and Small | 27 | 45 | 空范畴、图形、序(偏序/全序)、幺半群即范畴 |
| 4 | Kleisli Categories | 38 | 56 | Writer 范畴;返回类型是函子;Kleisli 范畴 |
| 5 | Products and Coproducts | 51 | 69 | 初始/终对象;对偶;同构;积与余积 |
| 6 | Simple Algebraic Data Types | 72 | 90 | 积类型、和类型、代数数据类型(ADT) |
| 7 | Functors | 89 | 107 | 函子=结构保持映射;Maybe/List/Reader 函子;函子组合 |
| 8 | Functoriality | 113 | 131 | 双函子;协变/逆变函子;Profunctor;Hom-函子 |
| 9 | Function Types | 134 | 152 | 泛构造;柯里化;笛卡尔闭范畴(CCC);Curry-Howard |
| 10 | Natural Transformations | 154 | 172 | 自然变换=态射间的态射;参数多态;函子范畴;2-范畴 |
| **Part Two** | | 180 | 198 | 声明式编程、极限、Yoneda |
| 11 | Declarative Programming | 180 | 198 | 声明式 vs 命令式;类型驱动设计 |
| 12 | Limits and Colimits | 188 | 206 | 极限/余极限=泛构造;乘积=极限特例 |
| 13 | Free Monoids | 211 | 229 | 自由幺半群;列表;泛性质 |
| 14 | Representable Functors | 220 | 238 | 可表函子=同构于 Hom 函子 |
| 15 | The Yoneda Lemma | 231 | 249 | Yoneda 引理;Haskell 表述;Co-Yoneda |
| 16 | Yoneda Embedding | 243 | 261 | 嵌入;预序例子;自然性 |
| **Part Three** | | 254 | 272 | 态射、伴随、Monad |
| 17 | It's All About Morphisms | 254 | 272 | 态射视角重述;Hom-集 |
| 18 | Adjunctions | 262 | 280 | 伴随函子;unit/counit;Hom-集定义;积与指数 |
| 19 | Free/Forgetful Adjunctions | 281 | 299 | 自由函子 ⊣ 遗忘函子;直觉 |
| 20 | Monads: Programmer's Definition | 289 | 307 | 程序员视角 Monad;Kleisli 范畴;do 记法;鱼类算子 |
| 21 | Monads and Effects | 301 | 319 | 副作用建模:Maybe/List/Reader/Writer/State/异常/续延 |
| 22 | Monads Categorically | 318 | 336 | 幺半范畴;Monad 即幺半群 |
| 23 | Comonads | 337 | 355 | 余单子;Stream/Store 余单子 |
| 24 | F-Algebras | 352 | 370 | F-代数;递归;catamorphism;fold |
| 25 | Algebras for Monads | 371 | 389 | T-代数;Kleisli 范畴;余代数;Lens |
| 26 | Ends and Coends | 384 | 402 | 自然变换作为 End;共端;Profunctor 复合 |
| 27 | Kan Extensions | 401 | 419 | Kan 扩张=伴随;Haskell 实现;自由函子 |
| 28 | Enriched Categories | 420 | 438 | 充实范畴;度量空间作为范畴 |
| 29 | Topoi | 434 | 452 | 子对象分类子;Topos=集合的推广 |
| 30 | Lawvere Theories | 443 | 461 | 泛代数;Lawvere 理论与 Monad |
| 31 | Monads, Monoids, and Categories | 462 | 480 | 双范畴(Bicategory)视角的 Monad |
| — | Appendices / Index | 474 | 492 | 附录、索引、后记 |

## 三条主线的建议阅读顺序(供安排学习进度)

1. **核心主线**(必读):1 → 2 → 3 → 5 → 6 → 7 → 9 → 10
2. **函数式编程进阶**:4(Kleisli)→ 8 → 11 → 12 → 13 → 20 → 21 → 23 → 24
3. **高等范畴论**:14 → 15 → 16 → 17 → 18 → 19 → 22 → 25 → 26 → 27 → 28 → 29 → 30 → 31
