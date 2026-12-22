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
- `README.md`を確認したいとき
```bash
$ echo "README.md" |./unpush
'README.md' PUSHED
```

- 複数ファイルをまとめて確認するとき

```bash
$ touch temp.txt
$ printf "README.md\ntemp.txt\n" | ./unpush
README.md	PUSHED
temp.txt	UNTRACKED
$ rm temp.txt
```

- 出力をほかのコマンドに渡して絞り込むとき

```bash
$ touch temp.txt
$ ls | ./unpush | grep 'UNTRACKED$' | cut -f1
temp.txt
$ rm temp.txt
```

- 存在しないファイル名を指定した場合

```bash
$ echo "not_exist.txt" | ./unpush
エラー: ファイル 'not_exist.txt' が見つかりません。
$ echo $?
1
```

## 出力形式

標準出力には、各ファイルごとに `<ファイル名>\t<状態>` の形式で1行ずつ出力します（`\t` はタブ文字）。

| 状態 | 出力される状態コード | 出力例 |
| :--- | :--- | :--- |
| push済み | `PUSHED` | `README.md\tPUSHED` |
| コミット済み・未push | `UNPUSHED` | `README.md\tUNPUSHED` |
| 未コミットの変更あり | `UNCOMMITTED` | `README.md\tUNCOMMITTED` |
| Git未追跡 | `UNTRACKED` | `temp.txt\tUNTRACKED` |

エラー発生時は標準エラー出力へエラーメッセージを出力し、終了コード `1` で終了します。

## 必要なソフトウェア
- Python
  - テスト済みバージョン: 3.10〜3.14
- Git

## テスト環境
- Ubuntu 24.04 LTS

## ライセンス
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Ginta Uchiyama

