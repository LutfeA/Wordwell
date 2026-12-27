#!/usr/bin/env bash
set -eu

url="${1:-http://127.0.0.1:8000}/api.php"
body=$(mktemp)
trap 'rm -f "$body"' EXIT

check() {
    local expected=$1 query=$2 value=$3 method=${4:-GET}
    local status
    status=$(curl -sS --max-time 10 -X "$method" -o "$body" -w '%{http_code}' "$url$query")
    if [[ "$status" != "$expected" ]]; then
        echo "FAIL $method $query: expected $expected, got $status" >&2
        exit 1
    fi

    # The variables inside the quoted script belong to PHP.
    # shellcheck disable=SC2016
    if ! php -r '
        $data = json_decode(file_get_contents($argv[1]), true, 512, JSON_THROW_ON_ERROR);
        if ($argv[2] !== "200") {
            exit(($data["message"] ?? null) === $argv[3] ? 0 : 1);
        }
        $entry = $data["entry"] ?? [];
        if (empty($entry["word"]) || empty($entry["definition"]) || empty($entry["example"])
            || empty($entry["part_of_speech"]) || empty($entry["synonyms"])
            || !is_array($entry["synonyms"])) {
            exit(1);
        }
        exit($argv[3] === "*" || $entry["word"] === $argv[3] ? 0 : 1);
    ' "$body" "$expected" "$value"; then
        echo "FAIL $method $query: unexpected JSON response" >&2
        exit 1
    fi
    echo "PASS $method $query ($status)"
}

check 200 '?word=%20HaPpY%20' happy
check 200 '?word=joyful' joyful
check 200 '?word=well-known' well-known
check 200 '?word=look%20up' 'look up'
check 200 '?random=1' '*'
check 400 '' 'Enter a word to search.'
check 400 '?word=%20%20' 'Enter a word to search.'
check 400 '?word%5B%5D=happy' 'Search for one word at a time.'
check 400 '?word=happy2' 'Use English letters with a single space or hyphen between words.'
check 400 "?word=$(printf 'a%.0s' {1..51})" 'Use 50 characters or fewer.'
check 404 "?word=$(printf 'a%.0s' {1..50})" 'Word not found.'
check 404 '?word=notaword' 'Word not found.'
check 405 '?word=happy' 'Only GET requests are supported.' POST
