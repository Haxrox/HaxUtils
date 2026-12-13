#!/bin/bash
# Credits to: https://github.com/slomkowski/bash-full-of-colors/blob/master/bashrc.sh
# shellcheck disable=$SC2034

# Reset
NO_COLOUR=$'\e[0m'       # Text Reset

# Regular Colors
BLACK=$'\e[0;30m'        # BLACK
RED=$'\e[0;31m'          # RED
GREEN=$'\e[0;32m'        # GREEN
YELLOW=$'\e[0;33m'       # YELLOW
BLUE=$'\e[0;34m'         # BLUE
PURPLE=$'\e[0;35m'       # PURPLE
CYAN=$'\e[0;36m'         # CYAN
WHITE=$'\e[0;37m'        # WHITE

# Bold
B_BLACK=$'\e[1;30m'       # BLACK
B_RED=$'\e[1;31m'         # RED
B_GREEN=$'\e[1;32m'       # GREEN
B_YELLOW=$'\e[1;33m'      # YELLOW
B_BLUE=$'\e[1;34m'        # BLUE
B_PURPLE=$'\e[1;35m'      # PURPLE
B_CYAN=$'\e[1;36m'        # CYAN
B_WHITE=$'\e[1;37m'       # WHITE

# Underline
U_BLACK=$'\e[4;30m'       # BLACK
U_RED=$'\e[4;31m'         # RED
U_GREEN=$'\e[4;32m'       # GREEN
U_YELLOW=$'\e[4;33m'      # YELLOW
U_BLUE=$'\e[4;34m'        # BLUE
U_PURPLE=$'\e[4;35m'      # PURPLE
U_CYAN=$'\e[4;36m'        # CYAN
U_WHITE=$'\e[4;37m'       # WHITE

# Background
ON_BLACK=$'\e[40m'       # BLACK
ON_RED=$'\e[41m'         # RED
ON_GREEN=$'\e[42m'       # GREEN
ON_YELLOW=$'\e[43m'      # YELLOW
ON_BLUE=$'\e[44m'        # BLUE
ON_PURPLE=$'\e[45m'      # PURPLE
ON_CYAN=$'\e[46m'        # CYAN
ON_WHITE=$'\e[47m'       # WHITE

# High Intensity
I_BLACK=$'\e[0;90m'       # BLACK
I_RED=$'\e[0;91m'         # RED
I_GREEN=$'\e[0;92m'       # GREEN
I_YELLOW=$'\e[0;93m'      # YELLOW
I_BLUE=$'\e[0;94m'        # BLUE
I_PURPLE=$'\e[0;95m'      # PURPLE
I_CYAN=$'\e[0;96m'        # CYAN
I_WHITE=$'\e[0;97m'       # WHITE

# Bold High Intensity
BI_BLACK=$'\e[1;90m'      # BLACK
BI_RED=$'\e[1;91m'        # RED
BI_GREEN=$'\e[1;92m'      # GREEN
BI_YELLOW=$'\e[1;93m'     # YELLOW
BI_BLUE=$'\e[1;94m'       # BLUE
BI_PURPLE=$'\e[1;95m'     # PURPLE
BI_CYAN=$'\e[1;96m'       # CYAN
BI_WHITE=$'\e[1;97m'      # WHITE

# High Intensity backgrounds
ON_IBLACK=$'\e[0;100m'   # BLACK
ON_IRED=$'\e[0;101m'     # RED
ON_IGREEN=$'\e[0;102m'   # GREEN
ON_IYELLOW=$'\e[0;103m'  # YELLOW
ON_IBLUE=$'\e[0;104m'    # BLUE
ON_IPURPLE=$'\e[0;105m'  # PURPLE
ON_ICYAN=$'\e[0;106m'    # CYAN
ON_IWHITE=$'\e[0;107m'   # WHITE