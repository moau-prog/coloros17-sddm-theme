#!/bin/bash
# Copyright (C) 2026 moau-prog
# Opens the theme in a test window, without installing it
cd "$(dirname "$0")"
sddm-greeter-qt6 --test-mode --theme "$PWD/frieren-glass"
