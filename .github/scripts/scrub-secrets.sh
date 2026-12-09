#!/usr/bin/env bash
# Removes tokens, the E2E tenant password and the E2E server's host name from
# the text files under the given paths, in place, before they are uploaded as
# artifacts: anyone signed in to GitHub can download the artifacts of this
# public repository, and GitHub masks secrets only in job logs, not in files.
#
# The app's own logger already masks tokens (lib/core/logger/tb_log_output.dart),
# but the reports also hold system logs (logcat, the WebView, Patrol), so every
# JWT, every accessToken/refreshToken value and the password go here too.
# Binary files, such as screenshots, are left alone.
#
# For each file with something removed, the job log gets the count and the
# first lines as they read after the removal, so it shows what logged them.
#
# Usage: scrub-secrets.sh <file or folder>...
# Environment: E2E_TENANT_PASSWORD and E2E_SERVER_URL (both optional).
set -euo pipefail

total=0
for path in "$@"; do
  [ -e "$path" ] || continue
  while IFS= read -r -d '' file; do
    # Text files only; grep -I treats binary files as not matching.
    grep -Iq . "$file" || continue
    # With -i, print writes the file; STDOUT and STDERR go to the job.
    count=$(perl -i -pe '
      BEGIN {
        $n = 0;
        $pw = $ENV{E2E_TENANT_PASSWORD} // "";
        # The host of the server URL, e.g. thingsboard.example.com.
        $host = ($ENV{E2E_SERVER_URL} // "") =~ s{^[a-z]+://}{}ir =~ s{[/:?#].*$}{}r;
      }
      my $k = 0;
      $k += s/eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+/<token>/g;
      # A value the app logger already masked (***) is not counted.
      $k += s/((?:access|refresh)Token=)(?!\*\*\*|<token>)[^&\s"<]+/$1<token>/gi;
      $k += s/\Q$pw\E/<password>/g if length $pw;
      # Replaced but not counted, and before a line is printed: GitHub masks
      # the whole secret URL in the job log, not the bare host name.
      s/\Q$host\E/<server>/gi if length $host;
      if ($k) {
        print STDERR "Secrets in $ARGV:\n" if $n == 0;
        print STDERR "  | ", substr($_, 0, 300) =~ s/\s+$//r, "\n" if $n < 3;
        $n += $k;
      }
      END { print STDOUT $n }
    ' "$file")
    if [ "$count" != "0" ]; then
      echo "  $count removed from $file"
      total=$((total + count))
    fi
    masked=$(grep -c 'Token=\*\*\*' "$file" || true)
    if [ "$masked" != "0" ]; then
      echo "  $masked lines with tokens the app logger had masked already in $file"
    fi
  done < <(find "$path" -type f -print0)
done
echo "Secrets removed: $total"
