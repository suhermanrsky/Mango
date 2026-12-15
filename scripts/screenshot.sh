#!/bin/bash
wayfreeze --after-freeze-cmd 'grim -g "$(slurp)" - | swappy -f -'
