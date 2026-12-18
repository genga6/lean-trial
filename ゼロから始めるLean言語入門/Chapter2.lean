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
