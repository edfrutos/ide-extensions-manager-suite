#!/bin/bash

# =============================================================================
# Extension Manager - Gestor Avanzado de Extensiones para Editores
# =============================================================================
# Propósito: Gestión completa de extensiones entre VSCode, Antigravity y Cursor
# Autor: Generado por Warp AI
# Fecha: 2025-12-24
# 
# Funciones:
# - Backup de extensiones
# - Sincronización bidireccional
# - Comparación entre editores
# - Instalación desde archivo
# =============================================================================

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m'

# Configuración
BACKUP_DIR="$HOME/.editor_extensions_backup"
DATE_FORMAT=$(date '+%Y%m%d_%H%M%S')

# Función para mostrar banner
show_banner() {
    echo -e "${MAGENTA}"
    echo "=================================================================="
    echo "          🚀 Extension Manager - Multi-Editor Sync"
    echo "=================================================================="
    echo -e "${NC}"
}

# Función para crear directorio de backup
create_backup_dir() {
    if [ ! -d "$BACKUP_DIR" ]; then
        mkdir -p "$BACKUP_DIR"
        echo -e "${GREEN}✅ Directorio de backup creado: $BACKUP_DIR${NC}"
    fi
}

# Función para detectar editores disponibles
detect_editors() {
    local editors=()
    
    if command -v code &> /dev/null; then
        editors+=("vscode")
    fi
    
    if command -v code-insiders &> /dev/null; then
        editors+=("vscode-insiders")
    fi
    
    if command -v antigravity &> /dev/null; then
        editors+=("antigravity")
    fi
    
    if command -v cursor &> /dev/null; then
        editors+=("cursor")
    fi
    
    if command -v trae &> /dev/null; then
        editors+=("trae")
    fi
    
    if command -v windsurf &> /dev/null; then
        editors+=("windsurf")
    fi
    
    if command -v kiro &> /dev/null; then
        editors+=("kiro")
    fi
    
    echo "${editors[@]}"
}

# Función para obtener extensiones de un editor
get_extensions() {
    local editor="$1"
    local output_file="$2"
    
    case $editor in
        "vscode")
            code --list-extensions > "$output_file" 2>/dev/null
            ;;
        "vscode-insiders")
            code-insiders --list-extensions > "$output_file" 2>/dev/null
            ;;
        "antigravity")
            antigravity --list-extensions > "$output_file" 2>/dev/null
            ;;
        "cursor")
            cursor --list-extensions > "$output_file" 2>/dev/null
            ;;
        "trae")
            # Trae AI basado en VSCode OSS - soporte completo de extensiones
            trae --list-extensions > "$output_file" 2>/dev/null
            ;;
        "windsurf")
            # Windsurf usa extensiones compatibles con VSCode
            windsurf --list-extensions > "$output_file" 2>/dev/null
            ;;
        "kiro")
            # Kiro AI basado en VSCode OSS - soporte completo de extensiones
            kiro --list-extensions > "$output_file" 2>/dev/null
            ;;
        *)
            echo "Editor no soportado: $editor" >&2
            return 1
            ;;
    esac
}

# Función para instalar extensión en un editor
install_extension_to_editor() {
    local editor="$1"
    local extension="$2"
    
    case $editor in
        "vscode")
            code --install-extension "$extension" --force &> /dev/null
            ;;
        "vscode-insiders")
            code-insiders --install-extension "$extension" --force &> /dev/null
            ;;
        "antigravity")
            antigravity --install-extension "$extension" --force &> /dev/null
            ;;
        "cursor")
            cursor --install-extension "$extension" --force &> /dev/null
            ;;
        "trae")
            # Trae AI basado en VSCode OSS - soporte completo de extensiones
            trae --install-extension "$extension" --force &> /dev/null
            ;;
        "windsurf")
            # Windsurf - soporte completo de extensiones VSCode
            windsurf --install-extension "$extension" --force &> /dev/null
            ;;
        "kiro")
            # Kiro AI basado en VSCode OSS - soporte completo de extensiones
            kiro --install-extension "$extension" --force &> /dev/null
            ;;
        *)
            return 1
            ;;
    esac
}

# Función para hacer backup de extensiones
backup_extensions() {
    echo -e "${BLUE}📦 Creando backup de extensiones...${NC}"
    create_backup_dir
    
    local editors=($(detect_editors))
    
    if [ ${#editors[@]} -eq 0 ]; then
        echo -e "${RED}❌ No se encontraron editores compatibles${NC}"
        return 1
    fi
    
    for editor in "${editors[@]}"; do
        local backup_file="$BACKUP_DIR/${editor}_extensions_${DATE_FORMAT}.txt"
        
        if get_extensions "$editor" "$backup_file"; then
            local count=$(wc -l < "$backup_file" 2>/dev/null || echo "0")
            echo -e "${GREEN}✅ $editor: $count extensiones guardadas en $backup_file${NC}"
        else
            echo -e "${RED}❌ Error al hacer backup de $editor${NC}"
        fi
    done
    
    echo -e "${CYAN}🎉 Backup completado en: $BACKUP_DIR${NC}"
}

# Función para mostrar comparación entre editores
compare_extensions() {
    echo -e "${BLUE}📊 Comparando extensiones entre editores...${NC}"
    
    local editors=($(detect_editors))
    
    if [ ${#editors[@]} -lt 2 ]; then
        echo -e "${RED}❌ Se necesitan al menos 2 editores para comparar${NC}"
        return 1
    fi
    
    # Crear archivos temporales para cada editor
    for editor in "${editors[@]}"; do
        get_extensions "$editor" "/tmp/${editor}_current.txt"
    done
    
    echo -e "\n${CYAN}📈 RESUMEN POR EDITOR:${NC}"
    for editor in "${editors[@]}"; do
        local count=$(wc -l < "/tmp/${editor}_current.txt" 2>/dev/null || echo "0")
        local editor_name=$(echo "$editor" | sed 's/^./\U&/')
        echo -e "  ${YELLOW}$editor_name:${NC} $count extensiones"
    done
    
    # Comparación detallada entre pares
    echo -e "\n${CYAN}🔍 COMPARACIÓN DETALLADA:${NC}"
    for ((i=0; i<${#editors[@]}; i++)); do
        for ((j=i+1; j<${#editors[@]}; j++)); do
            local editor1="${editors[i]}"
            local editor2="${editors[j]}"
            
            local common=$(comm -12 <(sort "/tmp/${editor1}_current.txt") <(sort "/tmp/${editor2}_current.txt") | wc -l)
            local only1=$(comm -23 <(sort "/tmp/${editor1}_current.txt") <(sort "/tmp/${editor2}_current.txt") | wc -l)
            local only2=$(comm -13 <(sort "/tmp/${editor1}_current.txt") <(sort "/tmp/${editor2}_current.txt") | wc -l)
            
            local editor1_name=$(echo "$editor1" | sed 's/^./\U&/')
            local editor2_name=$(echo "$editor2" | sed 's/^./\U&/')
            echo -e "\n  ${MAGENTA}$editor1_name ↔ $editor2_name:${NC}"
            echo -e "    ${GREEN}Comunes: $common${NC}"
            echo -e "    ${YELLOW}Solo en ${editor1}: $only1${NC}"
            echo -e "    ${YELLOW}Solo en ${editor2}: $only2${NC}"
            
            if [ $only1 -gt 0 ]; then
                echo -e "    ${CYAN}Extensiones solo en ${editor1}:${NC}"
                comm -23 <(sort "/tmp/${editor1}_current.txt") <(sort "/tmp/${editor2}_current.txt") | head -5 | sed 's/^/      • /'
                if [ $only1 -gt 5 ]; then
                    echo -e "      ${YELLOW}... y $((only1 - 5)) más${NC}"
                fi
            fi
            
            if [ $only2 -gt 0 ]; then
                echo -e "    ${CYAN}Extensiones solo en ${editor2}:${NC}"
                comm -13 <(sort "/tmp/${editor1}_current.txt") <(sort "/tmp/${editor2}_current.txt") | head -5 | sed 's/^/      • /'
                if [ $only2 -gt 5 ]; then
                    echo -e "      ${YELLOW}... y $((only2 - 5)) más${NC}"
                fi
            fi
        done
    done
    
    # Limpieza
    for editor in "${editors[@]}"; do
        rm -f "/tmp/${editor}_current.txt"
    done
}

# Función para sincronización avanzada
sync_extensions() {
    local source_editor="$1"
    local target_editor="$2"
    
    if [ -z "$source_editor" ] || [ -z "$target_editor" ]; then
        echo -e "${RED}❌ Debes especificar editor origen y destino${NC}"
        return 1
    fi
    
    local source_name=$(echo "$source_editor" | sed 's/^./\U&/')
    local target_name=$(echo "$target_editor" | sed 's/^./\U&/')
    echo -e "${BLUE}🔄 Sincronizando: $source_name → $target_name${NC}"
    
    # Verificar que ambos editores existan
    local editors=($(detect_editors))
    if [[ ! " ${editors[*]} " =~ " $source_editor " ]]; then
        echo -e "${RED}❌ Editor origen '$source_editor' no encontrado${NC}"
        return 1
    fi
    
    if [[ ! " ${editors[*]} " =~ " $target_editor " ]]; then
        echo -e "${RED}❌ Editor destino '$target_editor' no encontrado${NC}"
        return 1
    fi
    
    # Obtener listas de extensiones
    get_extensions "$source_editor" "/tmp/source_extensions.txt"
    get_extensions "$target_editor" "/tmp/target_extensions.txt"
    
    # Calcular diferencias
    local source_count=$(wc -l < "/tmp/source_extensions.txt")
    local target_count=$(wc -l < "/tmp/target_extensions.txt")
    
    comm -23 <(sort "/tmp/source_extensions.txt") <(sort "/tmp/target_extensions.txt") > "/tmp/to_install.txt"
    local to_install=$(wc -l < "/tmp/to_install.txt")
    
    echo -e "${CYAN}📊 Análisis:${NC}"
    echo -e "  ${YELLOW}$source_name: $source_count extensiones${NC}"
    echo -e "  ${YELLOW}$target_name: $target_count extensiones${NC}"
    echo -e "  ${GREEN}Por instalar: $to_install extensiones${NC}"
    
    if [ $to_install -eq 0 ]; then
        echo -e "${GREEN}✅ $target_name ya tiene todas las extensiones de $source_name${NC}"
        return 0
    fi
    
    # Confirmación
    echo -e "\n${YELLOW}¿Instalar $to_install extensiones en $target_name? (s/N)${NC}"
    read -r response
    if [[ ! "$response" =~ ^[Ss]$ ]]; then
        echo -e "${YELLOW}Sincronización cancelada${NC}"
        return 0
    fi
    
    # Instalación con progreso
    echo -e "\n${BLUE}🚀 Instalando extensiones...${NC}"
    local current=0
    local success=0
    local failed=0
    
    while IFS= read -r extension; do
        ((current++))
        printf "\r${CYAN}[%3d%%] (%d/%d) ${NC}%s" $((current * 100 / to_install)) "$current" "$to_install" "$extension"
        
        if install_extension_to_editor "$target_editor" "$extension"; then
            ((success++))
        else
            ((failed++))
        fi
        
        sleep 0.1
    done < "/tmp/to_install.txt"
    
    printf "\r%*s\r" 80 ""
    echo -e "${GREEN}✅ Exitosas: $success${NC}"
    if [ $failed -gt 0 ]; then
        echo -e "${RED}❌ Fallidas: $failed${NC}"
    fi
    
    # Limpieza
    rm -f "/tmp/source_extensions.txt" "/tmp/target_extensions.txt" "/tmp/to_install.txt"
    
    echo -e "\n${GREEN}🎉 Sincronización completada${NC}"
}

# Función para instalar desde archivo de backup
install_from_backup() {
    local backup_file="$1"
    local target_editor="$2"
    
    if [ ! -f "$backup_file" ]; then
        echo -e "${RED}❌ Archivo de backup no encontrado: $backup_file${NC}"
        return 1
    fi
    
    if [ -z "$target_editor" ]; then
        echo -e "${RED}❌ Debes especificar el editor destino${NC}"
        return 1
    fi
    
    local editors=($(detect_editors))
    if [[ ! " ${editors[*]} " =~ " $target_editor " ]]; then
        echo -e "${RED}❌ Editor '$target_editor' no encontrado${NC}"
        return 1
    fi
    
    local extension_count=$(wc -l < "$backup_file")
    local target_editor_name=$(echo "$target_editor" | sed 's/^./\U&/')
    echo -e "${BLUE}📦 Instalando $extension_count extensiones desde backup en $target_editor_name${NC}"
    
    echo -e "${YELLOW}¿Continuar? (s/N)${NC}"
    read -r response
    if [[ ! "$response" =~ ^[Ss]$ ]]; then
        echo -e "${YELLOW}Instalación cancelada${NC}"
        return 0
    fi
    
    local current=0
    local success=0
    local failed=0
    
    while IFS= read -r extension; do
        ((current++))
        printf "\r${CYAN}[%3d%%] (%d/%d) ${NC}%s" $((current * 100 / extension_count)) "$current" "$extension_count" "$extension"
        
        if install_extension_to_editor "$target_editor" "$extension"; then
            ((success++))
        else
            ((failed++))
        fi
        
        sleep 0.1
    done < "$backup_file"
    
    printf "\r%*s\r" 80 ""
    echo -e "${GREEN}✅ Exitosas: $success${NC}"
    if [ $failed -gt 0 ]; then
        echo -e "${RED}❌ Fallidas: $failed${NC}"
    fi
    
    echo -e "\n${GREEN}🎉 Instalación desde backup completada${NC}"
}

# Función para mostrar ayuda
show_help() {
    echo "Extension Manager - Gestor de extensiones multi-editor"
    echo ""
    echo "Uso: $0 <comando> [opciones]"
    echo ""
    echo "Comandos disponibles:"
    echo "  backup                    Crear backup de todas las extensiones"
    echo "  compare                   Comparar extensiones entre editores"
    echo "  sync <origen> <destino>   Sincronizar extensiones entre editores"
    echo "  install <archivo> <editor> Instalar desde archivo de backup"
    echo "  list                      Listar editores disponibles"
    echo ""
    echo "Editores soportados: vscode, vscode-insiders, antigravity, cursor, trae, windsurf, kiro"
    echo ""
    echo "Ejemplos:"
    echo "  $0 backup"
    echo "  $0 compare"
    echo "  $0 sync vscode antigravity"
    echo "  $0 sync antigravity cursor"
    echo "  $0 install ~/.editor_extensions_backup/vscode_extensions_20231224_120000.txt cursor"
    echo "  $0 list"
}

# Función para listar editores
list_editors() {
    echo -e "${BLUE}🔍 Editores disponibles:${NC}"
    
    local editors=($(detect_editors))
    
    if [ ${#editors[@]} -eq 0 ]; then
        echo -e "${RED}❌ No se encontraron editores compatibles${NC}"
        return 1
    fi
    
    for editor in "${editors[@]}"; do
        get_extensions "$editor" "/tmp/${editor}_temp.txt"
        local count=$(wc -l < "/tmp/${editor}_temp.txt" 2>/dev/null || echo "0")
        local editor_name=$(echo "$editor" | awk '{print toupper(substr($0,1,1)) tolower(substr($0,2))}')
        echo -e "  ${GREEN}✅ $editor_name:${NC} $count extensiones"
        rm -f "/tmp/${editor}_temp.txt"
    done
}

# Función principal
main() {
    if [ $# -eq 0 ]; then
        show_banner
        show_help
        exit 0
    fi
    
    show_banner
    
    case $1 in
        "backup")
            backup_extensions
            ;;
        "compare")
            compare_extensions
            ;;
        "sync")
            if [ $# -lt 3 ]; then
                echo -e "${RED}❌ Uso: $0 sync <origen> <destino>${NC}"
                exit 1
            fi
            sync_extensions "$2" "$3"
            ;;
        "install")
            if [ $# -lt 3 ]; then
                echo -e "${RED}❌ Uso: $0 install <archivo_backup> <editor>${NC}"
                exit 1
            fi
            install_from_backup "$2" "$3"
            ;;
        "list")
            list_editors
            ;;
        "-h"|"--help"|"help")
            show_help
            ;;
        *)
            echo -e "${RED}❌ Comando desconocido: $1${NC}"
            show_help
            exit 1
            ;;
    esac
}

# Ejecutar función principal
main "$@"