# lean-trial

Lean 4 を試すための Codespace

## 入っているもの

| ツール | バージョン | 場所 |
|---|---|---|
| elan (Lean toolchain manager) | 4.2.4 | `~/.elan/bin/elan` |
| Lean 4 / Lake | 4.34.0 (stable) / 5.0.0 | `~/.elan/bin/{lean,lake}` |
| VS Code 拡張 | `leanprover.lean4` | devcontainer.json で自動インストール |

セットアップは `.devcontainer/post-create.sh` で再現できます（Codespace の Rebuild 時に自動実行、手動実行も可）。

## 使い方

### Lean 4

```bash
cd lean_trial
lake build            # ライブラリと実行ファイルをビルド（定理も検証される）
lake exe lean_trial   # Hello, world!
```

`lean_trial/LeanTrial/Basic.lean` に定理のサンプルがあります。
VS Code で `.lean` ファイルを開くと Lean Infoview にゴールが表示されます。

新しいプロジェクトを作る場合:

```bash
lake new MyProject                                            # 素の Lean
lake +leanprover-community/mathlib4:lean-toolchain new MyMath math   # Mathlib 付き
```

## 参考

- Lean install: https://lean-lang.org/install/manual/
