#!/bin/bash
# Open Source Manifesto Generator (Optimized)

echo "Answer three questions to generate your manifesto."
echo ""

# Input with validation
read -rp "1. Name one open-source tool you use every day: " TOOL
read -rp "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -rp "3. Name one thing you would build and share freely: " BUILD

# Check for empty inputs
if [[ -z "$TOOL" || -z "$FREEDOM" || -z "$BUILD" ]]; then
  echo "Error: All fields are required."
  exit 1
fi

DATE=$(date '+%d %B %Y')
OUTPUT="manifesto_$(whoami).txt"

# Generate manifesto
cat <<EOF > "$OUTPUT"
Open Source Manifesto
=====================

Date: $DATE
Author: $(whoami)

I use $TOOL every day, not just as a tool, but as a symbol of $FREEDOM.
To me, freedom means $FREEDOM — the ability to learn, modify, and share without restriction.

I believe in contributing back to the community. One day, I will build $BUILD
and share it freely with the world, so others can benefit, improve it, and pass it on.

This is my commitment to open source: collaboration over control,
transparency over secrecy, and community over competition.
EOF

echo "✔ Manifesto saved to $OUTPUT"
echo ""
cat "$OUTPUT"
