#!/bin/sh
set -eu

resolvers=""
while read -r key value _; do
  if [ "$key" = "nameserver" ] && [ -n "$value" ]; then
    case "$value" in
      *:*) resolvers="$resolvers [$value]" ;;
      *) resolvers="$resolvers $value" ;;
    esac
  fi
done < /etc/resolv.conf

resolvers=$(echo "$resolvers" | xargs)
if [ -z "$resolvers" ]; then
  resolvers="127.0.0.11"
fi

printf 'resolver %s valid=10s;\n' "$resolvers" > /etc/nginx/resolver.conf
