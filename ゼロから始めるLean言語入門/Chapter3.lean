/-
  命題（proposition）：真偽が定まるような主張、自由変数がない
  述語（predicate）：命題への関数
-/

#check Prop

/- これは命題 -/
#check (1 + 1 = 3 : Prop)

/- これは命題への関数 -/
/- ラムダ式、無名関数 -/
#check (fun n => n + 3 = 39 : Nat -> Prop)

#check True
#check False

/- True は何も主張していないので、何もなくても示せる -/
example : True := by trivial

/- （明示的な）引数 -/
/- P は命題である（P : Prop）-/
/- h は P の証明である（h : P）-/
/- ローカルコンテキスト -/
/- exact タクティク -/
example (P : Prop) (h : P) : P := by
  exact h

/- assumption タクティク -/
example (P : Prop) (h : P) : P := by
  assumption

/- 矛盾からは何でも示せる -/
example (h : False) : ∀ x y z n : Nat,
    n >= 3 -> x ^ n + y ^ n = z ^ n -> x * y * z = 0 := by
  trivial

/- 含意（implication）「PならばQが成り立つ」という命題を対応させる関数 -/
example (P Q R : Prop) : (P -> Q -> R) = (P -> (Q -> R)) := by
  rfl

/- True/False 命題、true/false Bool型の項 -/

#eval True -> True

#eval True -> False

#eval False -> True

#eval False -> False

/-
  apply タクティク
  P -> Qが成り立つことが分かっていて、示したいことがQであるとき
  「よってPを示せばよい」という推論

  exact と重複しており、証明を読みやすくするため、
  exact を使うのがいいとされている
-/
example (P Q : Prop) (h : P -> Q) (hp : P) : Q := by
  -- P -> Q が成り立つので、Qを示すにはPを示せばいい
  apply h

  -- Pの成立は分かっているので、証明終わり
  apply hp

/-
  intro タクティク
  「PならばQ」を示したいとき、「Pを仮定してQを証明する」
-/
example (P Q : Prop) (hq : Q) : P -> Q := by
  -- P -> Q を示したいので P であると仮定する
  -- ゴール P -> Q の前半部分である P が、仮定 hp : P として取り出される
  intro hp

  -- 後は Q を示せばよいが、これは仮定されていたのであった
  exact hq

#eval ¬ True

#eval ¬ False
