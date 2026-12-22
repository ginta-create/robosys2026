#!/bin/bash
# SPDX-FileCopyrightText: 2026 Ginta Uchiyama
# SPDX-License-Identifier: BSD-3-Clause

CMD="python3 unpush"

ng() {
    echo "${1}行目が違う"
    res=1
}

res=0
TEMP_UNTRACKED="temp_untracked_test.txt"

echo "テスト1: push済みファイル"
out=$(echo "README.md" | $CMD)
status=$?
[ "$status" = 0 ] || ng "$LINENO"
echo "$out" | grep -Fxq "$(printf 'README.md\tPUSHED')" || ng "$LINENO"

echo "テスト2: Gitに追跡されていないファイル"
touch "$TEMP_UNTRACKED"
out=$(echo "$TEMP_UNTRACKED" | $CMD)
status=$?
[ "$status" = 0 ] || ng "$LINENO"
echo "$out" | grep -Fxq "$(printf '%s\tUNTRACKED' "$TEMP_UNTRACKED")" || ng "$LINENO"
rm -f "$TEMP_UNTRACKED"

echo "テスト3: 複数ファイルの同時入力"
touch "$TEMP_UNTRACKED"
out=$(printf "README.md\n%s\n" "$TEMP_UNTRACKED" | $CMD)
status=$?
[ "$status" = 0 ] || ng "$LINENO"
echo "$out" | grep -Fxq "$(printf 'README.md\tPUSHED')" || ng "$LINENO"
echo "$out" | grep -Fxq "$(printf '%s\tUNTRACKED' "$TEMP_UNTRACKED")" || ng "$LINENO"
rm -f "$TEMP_UNTRACKED"

echo "テスト4: 標準入力が空"
out=$(printf "" | $CMD 2>&1)
status=$?
[ "$status" = 1 ] || ng "$LINENO"
echo "$out" | grep -q "エラー: 標準入力にファイル名を指定してください。" || ng "$LINENO"

echo "テスト5: 空白行のみ"
out=$(printf "   \n\n" | $CMD 2>&1)
status=$?
[ "$status" = 1 ] || ng "$LINENO"
echo "$out" | grep -q "エラー: 標準入力にファイル名を指定してください。" || ng "$LINENO"

echo "テスト6: 存在しないファイル"
out=$(echo "not_exist_file_12345.txt" | $CMD 2>&1)
status=$?
[ "$status" = 1 ] || ng "$LINENO"
echo "$out" | grep -q "エラー: ファイル 'not_exist_file_12345.txt' が見つかりません。" || ng "$LINENO"

# 結果判定
[ "$res" = 0 ] && echo "OK"
exit $res
