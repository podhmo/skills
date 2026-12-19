# CLI起動時間の計測メモ

- 日付: 2026-01-15
- status: done
- 関連: [CLI応答性の設計メモ](../../design/cli-responsiveness.md)

## 目的

`example-cli` の起動直後の応答時間が、対話的な利用で許容できる範囲かを確かめる。レンダリング後の処理時間やネットワーク時間は対象外。

## 結論

空入力で `--help` を表示するまでの中央値は 18 ms だった。30 ms を切っているので起動時の初期化分割は今回不要。一方、プラグイン探索を毎回行う構成では 52 ms まで悪化したため、探索結果のcacheだけは残りの設計論点として扱う。

## 方法

対象は `example-cli` commit `<commit>`。Linux x86_64、Go 1.22、ページキャッシュ warm 後に各20回実行し、wall time の中央値を取った。

```sh
hyperfine --warmup 3 --runs 20 \
  './example-cli --help' \
  './example-cli --help --plugin-scan'
```

## 観測

| 条件 | median | min | max |
| --- | ---: | ---: | ---: |
| plugin scanなし | 18.2 ms | 16.9 ms | 22.4 ms |
| plugin scanあり | 52.7 ms | 49.1 ms | 61.0 ms |

## 解釈

起動時間の差は初期化そのものよりplugin探索に出ている。ただしこれは `--help` だけの測定であり、実際のコマンド実行まで含む体験を示すものではない。cache導入は UX improvement としては有力だが、invalidationルールが未決なので実装判断にはまだ足りない。

## 残っていること

- cache invalidationの選択は open question へ移した。
- cache方式が決まったら実装タスクを TODO.md へ追加する。
- この文書は決定後も規範にはせず、設計メモから根拠として参照する。
