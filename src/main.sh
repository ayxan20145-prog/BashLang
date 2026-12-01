#!/usr/bin/env bash

readonly TOKEN_EOF=0
readonly TOKEN_SEMICOLON=1

main() {
  local -A lexer=(
    [source]=";"
    [position]=0
  )
  
  local result=$(lexer_current lexer)
  echo "$result"
}


lexer_current() {
  local -n self=$1
  local pos=${self[position]}
  echo "${self[source]:$pos:1}"
}

main
