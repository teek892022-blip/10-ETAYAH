# 10-ETAYAH (逆疾風 / Reverse Gale)

**A USI-compatible shogi engine that tries to play the worst moves.**

10-ETAYAH is an experimental variant of [HAYATE-01](https://github.com/teek892022-blip/HAYATE-01). It retains HAYATE's evaluation function—material, piece placement, attacks, king safety, and piece support—but adjusts the search objective to seek unfavorable positions.

Instead of deliberately making illegal moves, disconnecting, or immediately resigning, it tries to play badly within the rules of shogi. The aim is to explore reversed evaluation, not to prove the game-theoretically worst move.

Created with assistance from ChatGPT.

[日本語の説明・詳しい使用方法](README.txt)

## Getting started

1. Download and extract the entire ZIP archive.
2. Install **Node.js 22 or later** and make sure `node.exe` is on your PATH.
3. Register `10-ETAYAH.exe` in a USI-compatible GUI such as Shogidokoro.
4. Keep `etayah.cjs` in the same directory as the EXE. The engine's USI name is `10-ETAYAH`.

The EXE is an unsigned Windows x64 launcher for Node.js, not a standalone native engine. No npm packages or Python installation are required to run the engine.

For manual USI testing, use `10-ETAYAH.bat` or run:

```sh
node etayah.cjs
```

Type `usi` to check for `usiok`, and `quit` to exit.

## Search modes

| Mode | Behavior |
| --- | --- |
| `Worst` (default) | Selects the root move that minimizes its normal evaluation, assuming that both sides play normally in subsequent moves. |
| `Reverse` | Negates evaluation and terminal scores throughout a conventional negamax search, modeling both players as seeking unfavorable outcomes. |

In **Worst** mode, a depth-1 search chooses the worst move according to the evaluation after each legal move. At depth 2, it considers the opponent's best reply. At greater depths, it assumes conventional best play by both sides after the root move. This seeks a move that leads to a bad position even if the engine subsequently tries to recover.

A deeper search does not necessarily make 10-ETAYAH weaker in actual games.

| USI option | Default | Range |
| --- | ---: | --- |
| Mode | Worst | Worst / Reverse |
| DepthLimit | 3 | 1–8 |
| MaxThinkMs | 10000 ms | 10–600000 ms |

The engine uses iterative deepening and standard alpha-beta pruning. It returns the deepest completed result and performs a full one-ply scan as a fallback for early stops. That scan is outside the search node budget and can exceed very small time limits.

Legal move generation includes optional non-promotion, and excludes double pawn drops, pawn-drop mate, and moves that leave the engine's own king in check. Repetition and perpetual check are considered. USI scores use the normal perspective of the engine (negative is unfavorable), while the `reverse-score` diagnostic uses the reversed objective (higher is preferred). Dedicated mate solving, entering-king declaration, pondering, and MultiPV are not implemented.

## Verification

| Test | Result |
| --- | --- |
| Evaluator parity and exhaustive one-ply worst-move selection | 64 positions passed |
| Independent exhaustive depth-2 comparison | 12 positions passed |
| Literal reversal mode | Passed |
| USI, stop, and SFEN handling | Passed |
| Independent replay | 4 games, 82 plies passed |

In four local matches against HAYATE-01 (two with each color), 10-ETAYAH lost all four games by mate in **20, 21, 20, and 21 plies**. Each engine had a per-move limit of 4000 nodes and 200 ms, with depth limits of 3 for 10-ETAYAH and 5 for HAYATE-01.

The games with the same starting position and color may be identical. These tests verify the intended behavior, rather than providing a statistically meaningful estimate of playing strength.

Records are in [results.json](results.json). The normal HAYATE-01 reference evaluator is included in `tests/hayate-reference.cjs`.

Run tests with `Test.bat` or the following commands:

```sh
node tests/test.cjs
node tests/smoke.cjs
node tests/verify.cjs
```

The JavaScript engine has been tested on Linux. The included Windows launcher was rebuilt byte-for-byte from its source, but Windows execution was not tested in this review. Launcher build sources are in `launcher/`.

## Intended use

10-ETAYAH is intended for local experiments and debugging. Do not use it in rated public games unless the service explicitly permits intentionally weak or reversed-play engines.

## License

[MIT License](LICENSE).
