# hello-world-polyglot

"Hello, World!" implemented in 21 languages, one directory per language.

## Layout

```
c/  cpp/  csharp/  dart/  elixir/  go/  haskell/  java/  javascript/  kotlin/
lua/  perl/  php/  python/  r/  ruby/  rust/  scala/  swift/  typescript/  bash/
```

Every program prints exactly `Hello, World!` followed by a newline.

## Build / run

| Language | Command |
|---|---|
| C | `cc c/hello.c -o bin/hello-c && bin/hello-c` |
| C++ | `c++ cpp/hello.cpp -o bin/hello-cpp && bin/hello-cpp` |
| C# | `dotnet run --project csharp` (or `csc csharp/Program.cs`) |
| Dart | `dart run dart/hello.dart` |
| Elixir | `elixir elixir/hello.exs` |
| Go | `go run go/hello.go` |
| Haskell | `runghc haskell/hello.hs` (or `ghc haskell/hello.hs -o bin/hello-hs`) |
| Java | `java java/Main.java` (JDK 11+ single-file mode) |
| JavaScript | `node javascript/hello.js` |
| Kotlin | `kotlinc kotlin/hello.kt -include-runtime -d bin/hello.jar && java -jar bin/hello.jar` |
| Lua | `lua lua/hello.lua` |
| Perl | `perl perl/hello.pl` |
| PHP | `php php/hello.php` |
| Python | `python3 python/hello.py` |
| R | `Rscript r/hello.R` |
| Ruby | `ruby ruby/hello.rb` |
| Rust | `rustc rust/hello.rs -o bin/hello-rs && bin/hello-rs` |
| Scala | `scala scala/hello.scala` (Scala 3) |
| Swift | `swift swift/hello.swift` |
| TypeScript | `npx tsx typescript/hello.ts` (or `tsc` then `node`) |
| Bash | `bash bash/hello.sh` |

Compiled outputs go to `bin/`, which is gitignored. Create it first: `mkdir -p bin`.

## Run everything available

```bash
./run_all.sh
```

`run_all.sh` skips any language whose toolchain is not installed and prints a
PASS / FAIL / SKIP summary. Output is verified against the exact string
`Hello, World!`.

## Requirements

Nothing is required globally — install only the toolchains you care about.
The script detects each compiler/interpreter with `command -v` before running.
