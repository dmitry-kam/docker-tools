#!/bin/bash

MENU_TITLE="=== Docker Cleanup Tool ==="
MENU_1="Show all images"
MENU_2="Show all volumes"
MENU_3="Show all containers"
MENU_4="Show Docker disk usage"
MENU_ACTIONS="--- Actions ---"
MENU_5="Remove images older than N days"
MENU_6="Remove unused images"
MENU_7="Remove unused volumes (LINKS=0)"
MENU_8="Remove stopped containers"
MENU_9="Clean build cache"
MENU_10="Full cleanup (prune all)"
MENU_11="DANGER: Remove ALL unused"
MENU_0="Exit"
MENU_PROMPT="Choose: "

IMAGES_TITLE="=== Images ==="
IMAGES_TOTAL="Total images: "
VOLUMES_TITLE="=== Volumes ==="
VOLUMES_DETAILS="Details (first 20):"
CONTAINERS_TITLE="=== Containers ==="
CONTAINERS_TOTAL="Total: "
CONTAINERS_RUNNING=", running: "
DISK_TITLE="=== Docker Disk Usage ==="

CONFIRM_YES="y/yes"
CONFIRM_DANGEROUS="YES"
PRESS_ENTER="Press Enter to continue..."
CANCELLED="Cancelled"
DONE="✓ Done!"
INVALID_CHOICE="Invalid choice"
GOODBYE="Goodbye!"

OLD_IMAGES_PROMPT="Remove images older than how many days? (30/60/90): "
OLD_IMAGES_TITLE="Images older than %s days:"
OLD_IMAGES_CONFIRM="Remove these images?"
INVALID_NUMBER="Invalid number"

UNUSED_LABEL="unused: "
STOPPED_LABEL="stopped: "
EXAMPLES_IMAGES_LABEL="Unused images examples (without containers): "

UNUSED_IMAGES_TITLE="Unused images will be removed"
UNUSED_IMAGES_CONFIRM="Remove all unused images?"

UNUSED_VOLUMES_TITLE="Unused volumes (dangling):"
UNUSED_VOLUMES_NONE="No unused volumes"
UNUSED_VOLUMES_FOUND="Found unused: "
UNUSED_VOLUMES_CONFIRM="Remove all unused volumes?"
UNUSED_VOLUMES_LINKS="Unlinked volumes can be attached to stopped containers. In this case, they will not be deleted."
UNUSED_VOLUMES_NOT_DELETED_MESSAGE="Volumes are not deleted - they're attached to stopped containers."

STOPPED_CONTAINERS_TITLE="Stopped containers:"
STOPPED_CONTAINERS_NONE="No stopped containers"
STOPPED_CONTAINERS_FOUND="Found stopped: "
STOPPED_CONTAINERS_CONFIRM="Remove all stopped containers?"

BUILD_CACHE_TITLE="Build cache:"
BUILD_CACHE_CONFIRM="Clean all build cache?"

PRUNE_ALL_TITLE="Full cleanup (will remove all unused):"
PRUNE_ALL_CONFIRM="Remove ALL unused?"

DANGEROUS_WARNING="╔════════════════════════════════════════╗
║  WARNING! DANGEROUS OPERATION!         ║
╚════════════════════════════════════════╝"
DANGEROUS_WILL_DELETE="Will be deleted:"
DANGEROUS_ITEM1="  • All unused images"
DANGEROUS_ITEM2="  • All unused volumes"
DANGEROUS_ITEM3="  • All build cache"
DANGEROUS_ITEM4="  • All stopped containers"
DANGEROUS_CONFIRM="Confirm deletion (type YES)"
DANGEROUS_CLEANING="Cleaning..."
DANGEROUS_DONE="✓ All cleaned!"

CONFIRM_PATTERN="^(y|yes)$"
CONFIRM_DANGEROUS_PATTERN="^(yes)$"