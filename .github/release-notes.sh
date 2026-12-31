#!/bin/sh
# Prints what CHANGELOG.md says about a version, for its GitHub release:
#   sh .github/release-notes.sh 0.2.0 [file]
# Fails if the version has no section with a date, no entries or no link of its
# own, or if there are entries that are still under no version.
set -eu

awk -v version="$1" '
  /^```/ { is_code = !is_code }
  !is_code && /^#+ *\[/ && !/^## \[/ { odd = $0 }
  !is_code && /^## / {
    is_new = index($0, "## [Unreleased]") == 1
    is_in = index($0, "## [" version "] - ") == 1
    if (is_in) {
      found++
      date = substr($0, length("## [" version "] - ") + 1)
    }
    next
  }
  # The links of the versions are at the end of the file.
  !is_code && /^\[(Unreleased|[0-9][^]]*)\]: / {
    is_in = is_new = 0
    if (index($0, "[" version "]: ") == 1) link = $2
    next
  }
  is_new && NF && !/^#/ { waiting++ }
  is_in && (NF || text) { text = text $0 "\n" }
  is_in && NF && !/^#/ { entries++ }
  function fail(what) {
    print "CHANGELOG.md: " what " for " version > "/dev/stderr"
    exit 1
  }
  END {
    if (odd) fail("an odd heading, " odd ",")
    if (is_code) fail("code without an end")
    if (found != 1) fail((found + 0) " sections")
    if (date !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/) fail("no date")
    if (!entries) fail("no entries")
    if (waiting) fail("entries under Unreleased, which are not")
    if (!link) fail("no link")
    end = "v" version
    if (substr(link, length(link) - length(end) + 1) != end) fail("a wrong link")
    sub(/\n+$/, "", text)
    print text "\n\n**Full changelog:** " link
  }
' "${2:-CHANGELOG.md}"
