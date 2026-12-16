#import "/components.typ": *

#title[ベンチマーク]

Core には 2 種類の測定があります。再読み込みの確認は Core 自身のものです。起動と常駐の確認は、Bar、Launcher、Screen Capture がリリースごとに実行する共有コードです。

= 再読み込み時のメモリ

`benchmark/reload_memory.py` は、`remyad` が再読み込みのたびに増やし続けるメモリを探します。再読み込みのたびに増えるデーモンは、1 回のアイドルサンプルには現れません。

スクリプトは何もビルドしません。`remyad` と `remya` のリリースビルドを指してください（既定は `target/release`）。各実行は、一時的なホームで `dbus-run-session` の中にデーモンを起動するため、実際の設定は読み書きしません。`remya reload` を 1 回実行して温め、`/proc/<pid>/smaps_rollup` から PSS、匿名 PSS、ファイル PSS を読み、その後 `remya reload` を繰り返して再び読みます。

既定はウォームアップ後に 3 回の再読み込みです。PSS の増加が 5120 KiB（5 MiB）に達すると、実行は失敗します。`--trend` は代わりに再読み込みごとの系列を出力します。再読み込みは 16 回で、間隔は 0.7 秒です。`--json` は比較用にサンプルを出力します。

#raw("cargo build --release\npython benchmark/reload_memory.py --runs 3", block: true, lang: "fish")

この確認には、バージョン付きの結果ファイルはありません。公開されるアイドル予算ではなく、増加の上限に対する合格か不合格です。GUI アプリは各自の結果を公開します。#link("/docs/bar/benchmark")[Bar]、#link("/docs/launcher/benchmark")[Launcher]、#link("/docs/screen-capture/benchmark")[Screen Capture] を参照してください。

= 共有の起動と常駐のコード

`tool/benchmark/` は、それらのアプリが取り込むものです。仕事は 2 つです。

- *起動。* アプリのレイヤーサーフェスがマップされ、Flutter のサブサーフェスが設定されたサイズのバッファを持つまで、Wayland のデバッグログを解析します。時計はプロセス起動の前に始まり、そのコミットで止まります。コンポジターの表示遅延は含みません。各モードの最初の 1 回は捨てます。報告する時間は、続く 10 回の中央値です。
- *常駐。* 動作中の systemd ユーザーユニットについて、メインプロセスとその子の PSS を合計します（ダンプを拒む子は常駐セットサイズ）。CPU は同じ区間における cgroup の `cpu.stat` 使用量を、忙しい 1 コアが 100% になるように割った値です。サンプルの途中でユニットが再起動すると、実行は失敗します。

各アプリの `benchmark/run.py` が、コマンド、systemd ユニット、上限、要約の文を選びます。そのバンドルの合格結果がなければ、リリース候補は公開されません。方法と現在の数値は、各アプリのベンチマークページにあります。
