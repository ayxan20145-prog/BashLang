#!/usr/bin/env bash

readonly TOKEN_EOF=0
readonly TOKEN_UNKNOWN=1
readonly TOKEN_SEMICOLON=2
readonly TOKEN_VALUE=3

token_types=()
token_values=()

main() {
  local -A lexer=(
    [source]=";a"
    [position]=0
  )

  while true; do
    lexer_next_token lexer

    echo "type: ${token_types[-1]}"
    echo "value: ${token_values[-1]}"

    if [ "${token_types[-1]}" == "$TOKEN_EOF" ]; then
      break
    fi

    lexer_advance lexer
  done
}

token_create() {
  token_types+=("$1")
  token_values+=("$2")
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

lexer_next_token() {
  local -n self=$1

  while true; do
    local current=$(lexer_current "$1")
    if [ "$current" != " "  ] && [ "$current" != $'\n' ]; then
      break
    else
      lexer_advance self
    fi
  done

  local current=$(lexer_current "$1")

  if [ "$current" == "" ]; then
    token_create "$TOKEN_EOF" ""
  elif [ "$current" == ";"  ]; then
    token_create "$TOKEN_SEMICOLON" ""
  else
    token_create "$TOKEN_UNKNOWN" ""
  fi
}

main
