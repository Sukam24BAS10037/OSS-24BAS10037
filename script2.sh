#!/bin/bash
# FOSS Package Inspector (Optimized)

PACKAGE="$1"

# Check if input is provided
if [[ -z "$PACKAGE" ]]; then
  echo "Usage: $0 <package-name>"
  exit 1
fi

# Function to check installation
check_package() {
  if rpm -q "$PACKAGE" &>/dev/null; then
    echo "✔ $PACKAGE is installed."
    rpm -qi "$PACKAGE" | grep -E 'Version|License|Summary'
  else
    echo "✘ $PACKAGE is NOT installed."
  fi
}

# Function for philosophy notes
philosophy_note() {
  case "$PACKAGE" in
    httpd)
      echo "Apache: the web server that built the open internet"
      ;;
    mysql)
      echo "MySQL: open source at the heart of millions of apps"
      ;;
    vlc)
      echo "VLC: plays anything, freedom for media lovers"
      ;;
    firefox)
      echo "Firefox: privacy-first browsing for the open web"
      ;;
    git)
      echo "Git: distributed version control empowering developers"
      ;;
    *)
      echo "FOSS: empowering users with freedom and transparency"
      ;;
  esac
}

# Run functions
check_package
philosophy_note
