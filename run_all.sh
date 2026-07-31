#!/usr/bin/env bash
# Run every Hello World program whose toolchain is installed.
set -uo pipefail
cd "$(dirname "$0")"
mkdir -p bin
EXPECTED="Hello, World!"
pass=0; fail=0; skip=0

check() { # name tool command...
  local name=$1 tool=$2; shift 2
  if ! command -v "$tool" >/dev/null 2>&1; then
    printf 'SKIP %-12s (%s not found)\n' "$name" "$tool"; skip=$((skip+1)); return
  fi
  local out
  out=$("$@" 2>&1)
  if [ "$out" = "$EXPECTED" ]; then
    printf 'PASS %-12s\n' "$name"; pass=$((pass+1))
  else
    printf 'FAIL %-12s got: %s\n' "$name" "$out"; fail=$((fail+1))
  fi
}

compile_run() { # name tool  -- compiles then runs binary
  local name=$1 tool=$2 out=$3; shift 3
  if ! command -v "$tool" >/dev/null 2>&1; then
    printf 'SKIP %-12s (%s not found)\n' "$name" "$tool"; skip=$((skip+1)); return
  fi
  if ! "$@" >/dev/null 2>&1; then
    printf 'FAIL %-12s (compile error)\n' "$name"; fail=$((fail+1)); return
  fi
  check "$name" "$out" "$out"
}

compile_run C          cc   bin/hello-c   cc c/hello.c -o bin/hello-c
compile_run C++        c++  bin/hello-cpp c++ cpp/hello.cpp -o bin/hello-cpp
compile_run Rust       rustc bin/hello-rs rustc rust/hello.rs -o bin/hello-rs
check Python   python3 python3 python/hello.py
check JavaScript node  node   javascript/hello.js
check Go       go      go     run go/hello.go
check Ruby     ruby    ruby   ruby/hello.rb
check PHP      php     php    php/hello.php
check Perl     perl    perl   perl/hello.pl
check Lua      lua     lua    lua/hello.lua
check R        Rscript Rscript r/hello.R
check Haskell  runghc  runghc haskell/hello.hs
check Elixir   elixir  elixir elixir/hello.exs
if command -v java >/dev/null 2>&1 && java -version >/dev/null 2>&1; then
  check Java   java   java  java/Main.java
else
  printf 'SKIP %-12s (no working java runtime)\n' Java; skip=$((skip+1))
fi
check Swift    swift   swift  swift/hello.swift
check Dart     dart    dart   run dart/hello.dart
check Scala    scala   scala  scala/hello.scala
check "C#"     dotnet  dotnet run --project csharp
check Bash     bash    bash   bash/hello.sh
check TypeScript tsx   tsx    typescript/hello.ts
if command -v kotlinc >/dev/null 2>&1; then
  if kotlinc kotlin/hello.kt -include-runtime -d bin/hello.jar >/dev/null 2>&1; then
    check Kotlin java java -jar bin/hello.jar
  else
    printf 'FAIL %-12s (compile error)\n' Kotlin; fail=$((fail+1))
  fi
else
  printf 'SKIP %-12s (kotlinc not found)\n' Kotlin; skip=$((skip+1))
fi

printf '\n%d passed, %d failed, %d skipped\n' "$pass" "$fail" "$skip"
[ "$fail" -eq 0 ]
