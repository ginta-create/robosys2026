# unpushコマンド
[![test](https://github.com/ginta-create/robosys2026/actions/workflows/test.yml/badge.svg)](https://github.com/ginta-create/robosys2026/actions/workflows/test.yml)

## 概要
指定したファイルが現在のリポジトリにおいて、以下のどの状態にあるかを自動で判定してくれるコマンド。
- まだコミットされていない。
- コミット済みだがまだGitHubにプッシュされていない。
- すでにGitHubにプッシュ済みである。
- ファイルが存在していない。

## 使用準備
- リポジトリをクローン
```bash
git clone https://github.com/ginta-create/robosys2026.git
```
- ディレクトリをrobosys2026に移動
```bash
cd robosys2026
```
- 実行権限をつける
```bash
chmod +x unpush
```

## 使用方法
- plusというファイルを確認したいとき
```bash
$echo "plus" |./unpush
'plus'はGitHubにpush済みです。
```

- 複数ファイルをまとめて確認するとき
```bash
$tourch temp.txt
$printf "README.md\ntemp.txt\n" | ./unpush
'README.md'はGitHubにpush済みです。
'temp.txtはGitに追跡されていません。
$rm temp.txt
'''
 
- 存在しないファイル名をしてした場合

## 必要なソフトウェア
- Python
  - テスト済みバージョン: 3.10〜3.14
- Git

## テスト環境
- Ubuntu 24.04 LTS

## ライセンス
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Ginta Uchiyama

