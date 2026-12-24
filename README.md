# bones_translatorコマンド
![test](https://github.com/kokesineko/robosys2026-Assignment1/actions/workflows/test.yml/badge.svg)

- このコマンドは標準入力から読み込んだ日本語のテキストやテキストファイルに含まれる骨の和名を英名に変換し出力するコマンドです。
- ``--count``オプションをつけると各骨の出現回数を出力します。

## インストールについて
```bash
$ git clone https://github.com/kokesineko/robosys2026-Assignment1
$ cd robosys2026-Assignment1
```

## 使い方

### 骨の和名を英名に変換する場合
```bash
$ echo "大腿骨と上腕骨" | ./bones_translator
femurとhumerus
```

### 骨の出現回数を数える

```bash
$ printf "大腿骨\n大腿骨\n" | ./bones_translator --count
femur 2
```

## 必要なソフトウェア

* Python
  * テスト済みバージョン: 3.10〜3.14

## テスト環境

* Ubuntu 24.04 LTS

## 参考文献

* 骨の名前と英名の対応表を制作するにあたり、以下のページを参照しました。
 * [人間の骨の一覧 - Wikipedia]
 * (https://ja.wikipedia.org/wiki/%E4%BA%BA%E9%96%93%E3%81%AE%E9%AA%A8%E3%81%AE%E4%B8%80%E8%A6%A7)

# 著作権とLICENSEについて
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Utaka Mantani
