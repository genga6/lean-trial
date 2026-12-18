/-- 自前で実装した自然数 -/
inductive MyNat where
  /-- ゼロ -/
  | zero
  /-- 後者関数（n に対して n + 1 を返す関数）-/
  | succ (n : MyNat)

-- データ型は「帰納型」　MyNat
-- zero, succ　コンストラクタ

#check MyNat.zero
#check MyNat.succ

/-- 自前で定義した 1 -/
def MyNat.one := MyNat.succ .zero

/-- 自前で定義した 2 -/
def MyNat.two := MyNat.succ .one

/-- MyNat 同士の足し算 -/
def MyNat.add (m n : MyNat) : MyNat :=
  match n with
  | .zero => m
  | .succ n => MyNat.succ (MyNat.add m n)

-- #check コマンドなどの結果表示をカスタマイズするための設定
-- ファイルを跨ぐと効果が消える
set_option pp.fieldNotation.generalized false

#check MyNat.add .one .one = .two

#reduce MyNat.add .one .one

#reduce MyNat.two

/-- 1 + 1 = 2 の MyNat における証明 -/
-- example or theorem
-- rfl：タクティク
example : MyNat.add .one .one = .two := by
  rfl
