#!/bin/bash
# SPDX-FileCopyrightText: 2026 Ginta Uchiyama
# SPDX-License-Identifier: BSD-3-Clause

CMD="python3 unpush"

ng() {
    echo "${1}行目が違う"
    res=1
}

res=0

echo "テスト1: push済みファイル"
out=$(echo "README.md" | $CMD)
status=$?
[ "$status" = 0 ] || ng "$LINENO"
echo "$out" | grep -q "GitHubにpush済みです。" || ng "$LINENO"
