#!/bin/bash

MENU_TITLE="=== Docker Cleanup Tool ==="
MENU_1="Показать все образы (images)"
MENU_2="Показать все volumes"
MENU_3="Показать все контейнеры"
MENU_4="Показать использование диска Docker"
MENU_ACTIONS="--- Действия ---"
MENU_5="Удалить образы старше N дней"
MENU_6="Удалить неиспользуемые образы"
MENU_7="Удалить volumes без ссылок (LINKS=0)"
MENU_8="Удалить остановленные контейнеры"
MENU_9="Почистить build cache"
MENU_10="Полная очистка (prune all)"
MENU_11="ОПАСНО: Удалить ВСЁ неиспользуемое"
MENU_0="Выход"
MENU_PROMPT="Выбери: "

IMAGES_TITLE="=== Образы ==="
IMAGES_TOTAL="Всего образов: "
VOLUMES_TITLE="=== Volumes ==="
VOLUMES_DETAILS="Детали (первые 20):"
CONTAINERS_TITLE="=== Контейнеры ==="
CONTAINERS_TOTAL="Всего: "
CONTAINERS_RUNNING=", запущено: "
DISK_TITLE="=== Использование диска Docker ==="

CONFIRM_YES="д/да"
CONFIRM_DANGEROUS="ДА"
PRESS_ENTER="Нажми Enter для продолжения..."
CANCELLED="Отменено"
DONE="Готово!"
INVALID_CHOICE="Неверный выбор"
GOODBYE="Пока!"

OLD_IMAGES_PROMPT="Удалить образы старше скольки дней? (30/60/90): "
OLD_IMAGES_TITLE="Образы старше %s дней:"
OLD_IMAGES_CONFIRM="Удалить эти образы?"
INVALID_NUMBER="Некорректное число"

UNUSED_LABEL="неиспользуемых: "
STOPPED_LABEL="остановлено: "
EXAMPLES_IMAGES_LABEL="Примеры неиспользуемых образов (без контейнеров): "

UNUSED_IMAGES_TITLE="Неиспользуемые образы будут удалены"
UNUSED_IMAGES_CONFIRM="Удалить все неиспользуемые образы?"

UNUSED_VOLUMES_TITLE="Volumes без ссылок (неиспользуемые):"
UNUSED_VOLUMES_NONE="Неиспользуемых volumes нет"
UNUSED_VOLUMES_FOUND="Найдено неиспользуемых: "
UNUSED_VOLUMES_CONFIRM="Удалить все неиспользуемые volumes?"
UNUSED_VOLUMES_LINKS="Тома без ссылок могут быть привязаны к остановленным контейнерам. В таком случае они не будут удалены."
UNUSED_VOLUMES_NOT_DELETED_MESSAGE="Никакие тома не были удалены — они привязаны к остановленным контейнерам."

STOPPED_CONTAINERS_TITLE="Остановленные контейнеры:"
STOPPED_CONTAINERS_NONE="Остановленных контейнеров нет"
STOPPED_CONTAINERS_FOUND="Найдено остановленных: "
STOPPED_CONTAINERS_CONFIRM="Удалить все остановленные контейнеры?"

BUILD_CACHE_TITLE="Build cache:"
BUILD_CACHE_CONFIRM="Почистить весь build cache?"

PRUNE_ALL_TITLE="Полная очистка (удалит всё неиспользуемое):"
PRUNE_ALL_CONFIRM="Удалить ВСЁ неиспользуемое?"

DANGEROUS_WARNING="╔════════════════════════════════════════╗
║  ВНИМАНИЕ! ОПАСНАЯ ОПЕРАЦИЯ!           ║
╚════════════════════════════════════════╝"
DANGEROUS_WILL_DELETE="Будет удалено:"
DANGEROUS_ITEM1="  • Все неиспользуемые образы"
DANGEROUS_ITEM2="  • Все volumes без ссылок"
DANGEROUS_ITEM3="  • Весь build cache"
DANGEROUS_ITEM4="  • Все остановленные контейнеры"
DANGEROUS_CONFIRM="Подтверди удаление (введи YES или ДА)"
DANGEROUS_CLEANING="Очистка..."
DANGEROUS_DONE="Всё почищено!"

CONFIRM_PATTERN="^(д|да)$"
CONFIRM_DANGEROUS_PATTERN="^(да)$"