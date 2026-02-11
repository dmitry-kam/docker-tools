#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

setup_colors() {
    if [ -t 1 ] && command -v tput >/dev/null 2>&1; then
        ncolors=$(tput colors 2>/dev/null)
        if [ -n "$ncolors" ] && [ "$ncolors" -ge 8 ]; then
            RED='\033[0;31m'
            GREEN='\033[0;32m'
            YELLOW='\033[1;33m'
            BLUE='\033[0;34m'
            NC='\033[0m'
            return
        fi
    fi

    RED=''
    GREEN=''
    YELLOW=''
    BLUE=''
    NC=''
}

select_language() {
    clear
    echo "Select language / Выберите язык:"
    echo "1) English"
    echo "2) Русский"
    echo -n "Choice / Выбор: "
    read lang_choice
    case $lang_choice in
        1) source "$SCRIPT_DIR/lang-en.sh" ;;
        2) source "$SCRIPT_DIR/lang-ru.sh" ;;
        *) source "$SCRIPT_DIR/lang-ru.sh" ;;
    esac
}

confirm() {
    local prompt="$1"
    local answer
    echo -n -e "${YELLOW}${prompt} ($CONFIRM_YES): ${NC}"
    read answer
    answer=$(echo "$answer" | tr '[:upper:]' '[:lower:]')
    [[ "$answer" =~ $CONFIRM_PATTERN ]]
}

confirm_dangerous() {
    local prompt="$1"
    local answer
    echo -n -e "${RED}${prompt} ($CONFIRM_DANGEROUS): ${NC}"
    read answer
    answer=$(echo "$answer" | tr '[:upper:]' '[:lower:]')
    [[ "$answer" =~ $CONFIRM_DANGEROUS_PATTERN ]]
}

show_menu() {
    echo ""
    echo -e "${GREEN}$MENU_TITLE${NC}"
    echo "1) $MENU_1"
    echo "2) $MENU_2"
    echo "3) $MENU_3"
    echo "4) $MENU_4"
    echo ""
    echo -e "${YELLOW}$MENU_ACTIONS${NC}"
    echo "5) $MENU_5"
    echo "6) $MENU_6"
    echo "7) $MENU_7"
    echo "8) $MENU_8"
    echo "9) $MENU_9"
    echo "10) $MENU_10"
    echo ""
    echo -e "${RED}11) $MENU_11${NC}"
    echo ""
    echo "0) $MENU_0"
    echo ""
    echo -n "$MENU_PROMPT"
}

show_images() {
    echo ""
    echo -e "${GREEN}$IMAGES_TITLE${NC}"
    docker images --format "table {{.Repository}}\t{{.Tag}}\t{{.Size}}\t{{.CreatedAt}}" | head -30
    echo ""
    total=$(docker images -q | wc -l)
    unused=$(docker images -f dangling=false -q | while read img; do
        [ -z "$(docker ps -a --filter ancestor=$img -q)" ] && echo $img
    done | wc -l)
    echo -e "${BLUE}$IMAGES_TOTAL$total ($UNUSED_LABEL: $unused)${NC}"
}

show_volumes() {
    echo ""
    echo -e "${GREEN}$VOLUMES_TITLE${NC}"
    echo ""
    #docker volume ls
    #echo ""
    echo -e "${BLUE}$VOLUMES_DETAILS${NC}"

    docker system df -v | sed -n '/^Local Volumes space usage:/,/^Build cache usage:/p' | head -n -1
}

show_containers() {
    echo ""
    echo -e "${GREEN}$CONTAINERS_TITLE${NC}"
    docker ps -a --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Size}}" | head -30
    echo ""
    total=$(docker ps -a -q | wc -l)
    running=$(docker ps -q | wc -l)
    stopped=$(docker ps -a -f status=exited -q | wc -l)
    echo -e "${BLUE}$CONTAINERS_TOTAL$total$CONTAINERS_RUNNING$running, $STOPPED_LABEL $stopped${NC}"
}

show_disk_usage() {
    echo ""
    echo -e "${GREEN}$DISK_TITLE${NC}"
    docker system df
}

remove_old_images() {
    echo ""
    echo -n "$OLD_IMAGES_PROMPT"
    read days
    if [[ ! "$days" =~ ^[0-9]+$ ]]; then
        echo -e "${RED}$INVALID_NUMBER${NC}"
        return
    fi
    printf "${YELLOW}$OLD_IMAGES_TITLE${NC}\n" "$days"
    docker images --format "table {{.Repository}}\t{{.Tag}}\t{{.CreatedAt}}" --filter "until=${days}d"
    echo ""
    if confirm "$OLD_IMAGES_CONFIRM"; then
        docker image prune -a --filter "until=${days}d" -f
        echo -e "${GREEN}$DONE${NC}"
    else
        echo "$CANCELLED"
    fi
}

remove_unused_images() {
    echo ""
    echo -e "${YELLOW}$UNUSED_IMAGES_TITLE${NC}"
    docker system df
    echo ""
    echo -e "${BLUE}$EXAMPLES_IMAGES_LABEL${NC}"
    docker images --format "{{.Repository}}:{{.Tag}}" | head -20 | while read img; do
        if [ -z "$(docker ps -a --filter ancestor="$img" -q)" ]; then
            docker images --format "table {{.Repository}}\t{{.Tag}}\t{{.Size}}" --filter "reference=$img"
        fi
    done | head -11
    echo ""
    if confirm "$UNUSED_IMAGES_CONFIRM"; then
        docker image prune -a -f
        echo -e "${GREEN}$DONE${NC}"
        echo ""
        docker system df
    else
        echo "$CANCELLED"
    fi
}

remove_unused_volumes() {
    echo ""
    echo -e "${YELLOW}$UNUSED_VOLUMES_TITLE${NC}"
    unused=$(docker volume ls -qf dangling=true | wc -l)
    if [ "$unused" -eq 0 ]; then
        echo -e "${GREEN}$UNUSED_VOLUMES_NONE${NC}"
        return
    fi

    echo ""
    echo -e "${BLUE}$UNUSED_VOLUMES_LINKS${NC}"

    docker volume ls -f dangling=true
    echo ""
    echo -e "${BLUE}$UNUSED_VOLUMES_FOUND$unused${NC}"

    if confirm "$UNUSED_VOLUMES_CONFIRM"; then
        result=$(docker volume prune -f 2>&1)
        echo "$result"

        if echo "$result" | grep -q "Total reclaimed space: 0B"; then
            echo -e "${YELLOW}$UNUSED_VOLUMES_NOT_DELETED_MESSAGE${NC}"
        else
            echo -e "${GREEN}$DONE${NC}"
        fi
    else
        echo "$CANCELLED"
    fi
}

remove_stopped_containers() {
    echo ""
    echo -e "${YELLOW}$STOPPED_CONTAINERS_TITLE${NC}"
    stopped=$(docker ps -a -f status=exited -q | wc -l)
    if [ "$stopped" -eq 0 ]; then
        echo -e "${GREEN}$STOPPED_CONTAINERS_NONE${NC}"
        return
    fi
    docker ps -a -f status=exited --format "table {{.Names}}\t{{.Image}}\t{{.Status}}"
    echo ""
    echo -e "${BLUE}$STOPPED_CONTAINERS_FOUND$stopped${NC}"
    if confirm "$STOPPED_CONTAINERS_CONFIRM"; then
        docker container prune -f
        echo -e "${GREEN}$DONE${NC}"
    else
        echo "$CANCELLED"
    fi
}

clean_build_cache() {
    echo ""
    echo -e "${YELLOW}$BUILD_CACHE_TITLE${NC}"
    docker builder df
    echo ""
    if confirm "$BUILD_CACHE_CONFIRM"; then
        docker builder prune -a -f
        echo -e "${GREEN}$DONE${NC}"
    else
        echo "$CANCELLED"
    fi
}

prune_all() {
    echo ""
    echo -e "${YELLOW}$PRUNE_ALL_TITLE${NC}"
    docker system df
    echo ""
    if confirm "$PRUNE_ALL_CONFIRM"; then
        docker system prune -a --volumes -f
        echo -e "${GREEN}$DONE${NC}"
        docker system df
    else
        echo "$CANCELLED"
    fi
}

dangerous_cleanup() {
    echo ""
    echo -e "${RED}$DANGEROUS_WARNING${NC}"
    echo ""
    echo "$DANGEROUS_WILL_DELETE"
    echo "$DANGEROUS_ITEM1"
    echo "$DANGEROUS_ITEM2"
    echo "$DANGEROUS_ITEM3"
    echo "$DANGEROUS_ITEM4"
    echo ""
    docker system df
    echo ""
    if confirm_dangerous "$DANGEROUS_CONFIRM"; then
        echo -e "${YELLOW}$DANGEROUS_CLEANING${NC}"
        docker system prune -a --volumes -f
        docker builder prune -a -f
        echo ""
        echo -e "${GREEN}$DANGEROUS_DONE${NC}"
        echo ""
        docker system df
    else
        echo "$CANCELLED"
    fi
}

setup_colors
select_language

while true; do
    show_menu
    read choice
    case $choice in
        1) show_images ;;
        2) show_volumes ;;
        3) show_containers ;;
        4) show_disk_usage ;;
        5) remove_old_images ;;
        6) remove_unused_images ;;
        7) remove_unused_volumes ;;
        8) remove_stopped_containers ;;
        9) clean_build_cache ;;
        10) prune_all ;;
        11) dangerous_cleanup ;;
        0) echo "$GOODBYE"; exit 0 ;;
        *) echo -e "${RED}$INVALID_CHOICE${NC}" ;;
    esac
    echo ""
    echo -n "$PRESS_ENTER"
    read
    clear
done