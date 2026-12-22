# unpushコマンド
[![test](https://github.com/ginta-create/robosys2026/actions/workflows/test.yml/badge.svg)](https://github.com/ginta-create/robosys2026/actions/workflows/test.yml)

## 概要
標準入力からファイル名を受け取り、各ファイルがGitHubにpush済みかどうかを確認するコマンドです。

## 使用準備
- リポジトリをクローン
```bash
$ git clone https://github.com/ginta-create/robosys2026.git
```
- ディレクトリをrobosys2026に移動
```bash
$ cd robosys2026
```
- 実行権限をつける
```bash
$ chmod +x unpush
```

## 使用方法
- plusというファイルを確認したいとき
```bash
$ echo "plus" |./unpush
'plus'はGitHubにpush済みです。
```

- 複数ファイルをまとめて確認するとき
```bash
$ tourch temp.txt
$ printf "README.md\ntemp.txt\n" | ./unpush
'README.md'はGitHubにpush済みです。
'temp.txtはGitに追跡されていません。
$ rm temp.txt
```
 
- 存在しないファイル名をしてした場合
```bash
$ echo "not_exist.txt" | ./unpush
エラー: ファイル 'not_exist.txt' が見つかりません。
$ echo$?
1
```

## 判定メッセージ
| 状態 | 出力メッセージ |
| :--- | :--- |
| push 済み | `'<ファイル名>' はGitHubにpush済みです。` |
| コミット済み・未 push | `'<ファイル名>' はコミットされていますが、まだGitHubにpushされていません。` |
| 未コミットの変更あり | `'<ファイル名>' には未コミットの変更があります。` |
| Git 未追跡 | `'<ファイル名>' はGitに追跡されていません。` |

## 必要なソフトウェア
- Python
  - テスト済みバージョン: 3.10〜3.14
- Git

## テスト環境
- Ubuntu 24.04 LTS

## ライセンス
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Ginta Uchiyama

