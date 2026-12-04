#!/usr/bin/env bash
# Push the cart suggestions carousel to a theme. Code only: settings_data.json
# is left alone, so pick the products in the theme editor
# (Theme settings > Cart Suggestions) after the push.
# Usage: qa/golive-2026-11-24/push-cart-suggest.sh dev|live
set -euo pipefail
case "${1:-}" in
  dev)  THEME_ID=159869010142; LIVE_FLAG="" ;;
  live) THEME_ID=160822984926; LIVE_FLAG="--allow-live" ;;
  *) echo "usage: $0 dev|live"; exit 1 ;;
esac
cd "$(dirname "$0")/../../theme-dev"
shopify theme push --store first-cup-coffee-co.myshopify.com --theme "$THEME_ID" $LIVE_FLAG --nodelete \
  --only=assets/cart-suggest.js \
  --only=snippets/fc-cart-suggest.liquid \
  --only=config/settings_schema.json \
  --only=templates/cart.liquid \
  --only=sections/navbar.liquid
