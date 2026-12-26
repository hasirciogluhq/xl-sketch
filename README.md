# xl-sketch

Quantiles (p50, p95, p99) of many values, for [xlang](https://github.com/hasirciogluhq/xlang). The values are not kept: they are
counted in buckets that grow with the value, after [DDSketch](https://arxiv.org/abs/1908.10693). A quantile is within a relative error
(1% unless said otherwise) of the true one, and sketches of parts of the data add up to the sketch of the whole.

## Install

```bash
xl pkg add github.com/hasirciogluhq/xl-sketch
xl pkg install
```

## Usage

```xlang
from "std" import println
from "github.com/hasirciogluhq/xl-sketch" import Sketch

@entry fn main() -> i32 {
    local s = Sketch(0.01)
    for ms in [12.0, 15.0, 11.0, 240.0] { s.add(*ms) }
    s.addRange(0.0, 100.0, 50.0)        // a bucket of a histogram
    println("p50 {} p99 {}", s.quantile(0.5), s.quantile(0.99))
    return 0
}
```

| | |
|---|---|
| `Sketch(accuracy)` | a sketch; `accuracy`, such as 0.01, is the largest relative error of a quantile |
| `add(v)`, `addMany(v, count)` | counts a value; NaN is passed over |
| `addRange(lower, upper, count)` | counts values spread evenly over a range, as a histogram bucket says |
| `merge(&other) -> bool` | adds another sketch of the same accuracy |
| `quantile(q)` | the value at the share `q`, by the nearest rank; 0 when empty |
| `count()`, `sum()`, `min()`, `max()`, `isEmpty()` | |

## Limits

- Values closer to zero than `1e-9` count as zero, those beyond `1e18` as `1e18`.
- Each sign has at most 4096 buckets. With 1% that covers 35 orders of magnitude; past that the values nearest to zero share one bucket.
- A range that holds 0 and reaches far spreads most of its count over large values, as the histogram bucket says.

## Not built

- Counting distinct values.
- Writing a sketch to bytes.

## Development

```bash
xl test          # the inline tests
test/run.sh      # what CI runs
```

Releases are made by [release-please](https://github.com/googleapis/release-please) from
[Conventional Commits](https://www.conventionalcommits.org/) on `main`.

## License

Apache 2.0
