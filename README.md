# hello-world-polyglot

"Hello, World!" implemented in 38 languages, one directory per language.

## Layout

```
applescript/  awk/     bash/    c/       cpp/     csharp/  dart/    elixir/
erlang/       expect/  fortran/ go/      haskell/ java/    javascript/
kotlin/       lisp/    lua/     m4/      make/    nim/     objc/    ocaml/
perl/         php/     python/  r/       ruby/    rust/    scala/   scheme/
sed/          sql/     swift/   tcl/     typescript/  zig/  zsh/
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
| Zig | `zig run zig/hello.zig` |
| Nim | `nim r --hints:off nim/hello.nim` |
| Fortran | `gfortran fortran/hello.f90 -o bin/hello-f90 && bin/hello-f90` |
| Objective-C | `clang -framework Foundation objc/hello.m -o bin/hello-objc && bin/hello-objc` |
| OCaml | `ocaml ocaml/hello.ml` |
| Common Lisp | `sbcl --script lisp/hello.lisp` |
| Scheme | `guile --no-auto-compile -q scheme/hello.scm` |
| Erlang | `escript erlang/hello.erl` |
| Tcl | `tclsh tcl/hello.tcl` |
| Awk | `awk -f awk/hello.awk /dev/null` |
| Zsh | `zsh zsh/hello.zsh` |
| SQL (SQLite) | `sqlite3 :memory: ".read sql/hello.sql"` |
| Make | `make -s -C make` |
| M4 | `m4 m4/hello.m4` |
| Expect | `expect -f expect/hello.exp` |
| AppleScript | `osascript applescript/hello.applescript` (macOS only) |
| sed | `echo x \| sed -f sed/hello.sed` |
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
