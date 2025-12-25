#!/bin/bash

# =============================================================================
# VSCode Insider Extensions Sync Script
# =============================================================================
# Propósito: Sincronizar extensiones desde VSCode Insider a otros editores
# Autor: Generado por Warp AI para soporte específico de Insider
# Fecha: 2025-12-24
# =============================================================================

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Variables de configuración
INSIDER_EXTENSIONS_LIST="/tmp/vscode_insider_extensions.txt"
INSTALL_LOG="/tmp/sync_from_insider.log"
ERROR_LOG="/tmp/sync_from_insider_errors.log"

# Función para mostrar banner
show_banner() {
    echo -e "${BLUE}"
    echo "============================================================="
    echo "  VSCode Insider → Multi-Editor Sync Script"
    echo "============================================================="
    echo -e "${NC}"
}

# Función para verificar VSCode Insider
check_insider() {
    echo -e "${YELLOW}🔍 Verificando VSCode Insider...${NC}"
    
    if ! command -v code-insiders &> /dev/null; then
        echo -e "${RED}❌ VSCode Insider CLI 'code-insiders' no encontrado.${NC}"
        echo -e "${YELLOW}Instálalo desde VSCode Insider: Cmd+Shift+P → 'Shell Command: Install code-insiders command'${NC}"
        exit 1
    fi
    
    echo -e "${GREEN}✅ VSCode Insider CLI encontrado${NC}"
    echo ""
}

# Función para obtener extensiones de Insider
get_insider_extensions() {
    echo -e "${YELLOW}📋 Obteniendo extensiones de VSCode Insider...${NC}"
    
    if ! code-insiders --list-extensions > "$INSIDER_EXTENSIONS_LIST" 2>/dev/null; then
        echo -e "${RED}❌ Error al obtener extensiones de VSCode Insider${NC}"
        exit 1
    fi
    
    local count=$(wc -l < "$INSIDER_EXTENSIONS_LIST")
    echo -e "${GREEN}✅ Encontradas $count extensiones en VSCode Insider${NC}"
    echo ""
}

# Función para sincronizar a editor específico
sync_to_editor() {
    local target_editor="$1"
    local cli_command=""
    
    # Determinar comando CLI
    case $target_editor in
        "vscode")
            cli_command="code"
            ;;
        "antigravity")
            cli_command="antigravity"
            ;;
        "cursor")
            cli_command="cursor"
            ;;
        *)
            echo -e "${RED}❌ Editor no soportado: $target_editor${NC}"
            return 1
            ;;
    esac
    
    # Verificar que el editor esté disponible
    if ! command -v "$cli_command" &> /dev/null; then
        echo -e "${RED}❌ CLI '$cli_command' no encontrado para $target_editor${NC}"
        return 1
    fi
    
    echo -e "${BLUE}🚀 Sincronizando VSCode Insider → $target_editor...${NC}"
    
    # Obtener extensiones del editor destino
    "$cli_command" --list-extensions > /tmp/target_extensions.txt 2>/dev/null
    
    # Calcular diferencias
    local insider_count=$(wc -l < "$INSIDER_EXTENSIONS_LIST")
    local target_count=$(wc -l < /tmp/target_extensions.txt)
    
    comm -23 <(sort "$INSIDER_EXTENSIONS_LIST") <(sort /tmp/target_extensions.txt) > /tmp/to_install.txt
    local to_install=$(wc -l < /tmp/to_install.txt)
    
    echo -e "${CYAN}📊 Análisis:${NC}"
    echo -e "  ${YELLOW}VSCode Insider: $insider_count extensiones${NC}"
    echo -e "  ${YELLOW}$target_editor: $target_count extensiones${NC}"
    echo -e "  ${GREEN}Por instalar: $to_install extensiones${NC}"
    
    if [ $to_install -eq 0 ]; then
        echo -e "${GREEN}✅ $target_editor ya tiene todas las extensiones de VSCode Insider${NC}"
        return 0
    fi
    
    # Confirmación
    echo -e "\n${YELLOW}¿Instalar $to_install extensiones en $target_editor? (s/N)${NC}"
    read -r response
    if [[ ! "$response" =~ ^[Ss]$ ]]; then
        echo -e "${YELLOW}Sincronización cancelada${NC}"
        return 0
    fi
    
    # Limpiar logs
    > "$INSTALL_LOG"
    > "$ERROR_LOG"
    
    # Instalación con progreso
    echo -e "\n${BLUE}🚀 Instalando extensiones...${NC}"
    local current=0
    local success=0
    local failed=0
    
    while IFS= read -r extension; do
        ((current++))
        printf "\r${CYAN}[%3d%%] (%d/%d) ${NC}%s" $((current * 100 / to_install)) "$current" "$to_install" "$extension"
        
        if "$cli_command" --install-extension "$extension" --force >> "$INSTALL_LOG" 2>> "$ERROR_LOG"; then
            ((success++))
        else
            ((failed++))
        fi
        
        sleep 0.1
    done < /tmp/to_install.txt
    
    printf "\r%*s\r" 80 ""
    echo -e "${GREEN}✅ Exitosas: $success${NC}"
    if [ $failed -gt 0 ]; then
        echo -e "${RED}❌ Fallidas: $failed${NC}"
        echo -e "${YELLOW}Ver detalles en: $ERROR_LOG${NC}"
    fi
    
    # Limpieza
    rm -f /tmp/target_extensions.txt /tmp/to_install.txt
    
    echo -e "\n${GREEN}🎉 Sincronización completada${NC}"
}

# Función para mostrar menú de editores
show_editor_menu() {
    echo -e "${BLUE}📋 Editores disponibles para sincronización:${NC}"
    echo ""
    
    local available_editors=()
    
    if command -v code &> /dev/null; then
        echo -e "${GREEN}1.${NC} VSCode (code)"
        available_editors+=("vscode")
    fi
    
    if command -v antigravity &> /dev/null; then
        echo -e "${GREEN}2.${NC} Antigravity (antigravity)"
        available_editors+=("antigravity")
    fi
    
    if command -v cursor &> /dev/null; then
        echo -e "${GREEN}3.${NC} Cursor (cursor)"
        available_editors+=("cursor")
    fi
    
    echo -e "${GREEN}4.${NC} Todos los disponibles"
    echo -e "${GREEN}0.${NC} Salir"
    echo ""
    
    if [ ${#available_editors[@]} -eq 0 ]; then
        echo -e "${RED}❌ No hay editores de destino disponibles${NC}"
        exit 1
    fi
    
    read -p "Selecciona una opción: " -r choice
    
    case $choice in
        1)
            if [[ " ${available_editors[*]} " =~ " vscode " ]]; then
                sync_to_editor "vscode"
            else
                echo -e "${RED}❌ VSCode no disponible${NC}"
            fi
            ;;
        2)
            if [[ " ${available_editors[*]} " =~ " antigravity " ]]; then
                sync_to_editor "antigravity"
            else
                echo -e "${RED}❌ Antigravity no disponible${NC}"
            fi
            ;;
        3)
            if [[ " ${available_editors[*]} " =~ " cursor " ]]; then
                sync_to_editor "cursor"
            else
                echo -e "${RED}❌ Cursor no disponible${NC}"
            fi
            ;;
        4)
            echo -e "${BLUE}🚀 Sincronizando a todos los editores disponibles...${NC}"
            for editor in "${available_editors[@]}"; do
                echo ""
                sync_to_editor "$editor"
            done
            ;;
        0)
            echo -e "${GREEN}¡Hasta luego! 👋${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}❌ Opción inválida${NC}"
            show_editor_menu
            ;;
    esac
}

# Función para mostrar ayuda
show_help() {
    echo "VSCode Insider Extensions Sync Script"
    echo ""
    echo "Uso: $0 [editor] [opciones]"
    echo ""
    echo "Editores soportados:"
    echo "  vscode        Sincronizar a VSCode estándar"
    echo "  antigravity   Sincronizar a Antigravity"
    echo "  cursor        Sincronizar a Cursor"
    echo "  menu          Mostrar menú interactivo (por defecto)"
    echo ""
    echo "Opciones:"
    echo "  -h, --help    Mostrar esta ayuda"
    echo ""
    echo "Ejemplos:"
    echo "  $0                    # Menú interactivo"
    echo "  $0 vscode             # Sincronizar a VSCode"
    echo "  $0 antigravity        # Sincronizar a Antigravity"
}

# Función principal
main() {
    show_banner
    check_insider
    get_insider_extensions
    
    if [ $# -eq 0 ]; then
        show_editor_menu
        return 0
    fi
    
    case $1 in
        "vscode"|"antigravity"|"cursor")
            sync_to_editor "$1"
            ;;
        "menu")
            show_editor_menu
            ;;
        "-h"|"--help"|"help")
            show_help
            ;;
        *)
            echo -e "${RED}❌ Opción desconocida: $1${NC}"
            echo ""
            show_help
            exit 1
            ;;
    esac
}

# Ejecutar función principal
main "$@"