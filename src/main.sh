#!/usr/bin/env bash

readonly TOKEN_EOF=0
readonly TOKEN_UNKNOWN=1
readonly TOKEN_SEMICOLON=2

main() {
  local -A lexer=(
    [source]=";a"
    [position]=0
  )
  
  local result=$(lexer_current lexer)
  echo "$result"

  lexer_advance lexer

  local result=$(lexer_current lexer)
  echo "$result"
}


lexer_current() {
  local -n self=$1
  local pos=${self[position]}
  echo "${self[source]:$pos:1}"
}

lexer_advance() {
  local -n self=$1
  ((self[position]++))
}

main
