# robosys2026-Assignment1
- このリポジトリはロボットシステム学の課題で制作したリポジトリです。

# bones_translatorコマンド
![test](https://github.com/kokesineko/robosys2026-Assignment1/actions/workflows/test.yml/badge.svg)

- このコマンドは標準入力から読み込んだ日本語のテキストやテキストファイルに含まれる骨の和名を英名に変換し出力するコマンドです。
- '--count'オプションをつけると各骨の出現回数を出力します。

## インストールについて
```bash
\\(git clone https://github.com/kokesineko/robosys2026-Assignment1\\)
\\cd robosys2026-Assignment1
```

## 使い方

### 骨の和名を英名に変換する場合
```bash
\$ echo "大腿骨と上腕骨" | ./bones_translator
femurとhumerus
```

### 骨の出現回数を数える

```bash
\$ printf "大腿骨\n大腿骨\n" | ./bones_translator --count
femur 2
```

## 必要なソフトウェア

* Python
  * テスト済みバージョン: 3.10〜3.14

## テスト環境

* Ubuntu 24.04 LTS
# 著作権とLICENSEについて
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Utaka Mantani
