#!/bin/bash

# =============================================================================
# Script de Sincronización de Extensiones VSCode → Antigravity
# =============================================================================
# Propósito: Instalar en Antigravity las mismas extensiones que tienes en VSCode
# Autor: Generado por Warp AI para sincronización de entornos
# Fecha: 2025-12-24
# 
# Nota: Antigravity utiliza los mismos comandos CLI que VSCode/Cursor
# Comando base: antigravity --install-extension <extension-id>
# =============================================================================

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Variables de configuración
VSCODE_EXTENSIONS_LIST="/tmp/vscode_extensions.txt"
INSTALL_LOG="/tmp/antigravity_install.log"
ERROR_LOG="/tmp/antigravity_errors.log"

# Función para mostrar banner
show_banner() {
    echo -e "${BLUE}"
    echo "============================================================="
    echo "  VSCode → Antigravity Extensions Sync Script"
    echo "============================================================="
    echo -e "${NC}"
}

# Función para mostrar progreso
show_progress() {
    local current=$1
    local total=$2
    local extension=$3
    local percentage=$((current * 100 / total))
    printf "\r${CYAN}[%3d%%] (%d/%d) ${NC}%s" "$percentage" "$current" "$total" "$extension"
}

# Función para verificar comandos disponibles
check_commands() {
    echo -e "${YELLOW}🔍 Verificando comandos disponibles...${NC}"
    
    # Verificar VSCode CLI
    if ! command -v code &> /dev/null; then
        echo -e "${RED}❌ VSCode CLI 'code' no encontrado.${NC}"
        echo -e "${YELLOW}Instálalo desde VSCode: Cmd+Shift+P > 'Shell Command: Install code command'${NC}"
        exit 1
    fi
    echo -e "${GREEN}✅ VSCode CLI encontrado${NC}"
    
    # Verificar Antigravity CLI
    if ! command -v antigravity &> /dev/null; then
        echo -e "${RED}❌ Antigravity CLI 'antigravity' no encontrado.${NC}"
        echo -e "${YELLOW}Instálalo desde Antigravity: Preferences > Install Shell Command${NC}"
        exit 1
    fi
    echo -e "${GREEN}✅ Antigravity CLI encontrado${NC}"
    
    echo ""
}

# Función para obtener extensiones de VSCode
get_vscode_extensions() {
    echo -e "${YELLOW}📋 Obteniendo lista de extensiones de VSCode...${NC}"
    
    if ! code --list-extensions > "$VSCODE_EXTENSIONS_LIST" 2>/dev/null; then
        echo -e "${RED}❌ Error al obtener extensiones de VSCode${NC}"
        exit 1
    fi
    
    local count=$(wc -l < "$VSCODE_EXTENSIONS_LIST")
    echo -e "${GREEN}✅ Encontradas $count extensiones en VSCode${NC}"
    echo ""
}

# Función para obtener extensiones ya instaladas en Antigravity
get_antigravity_extensions() {
    echo -e "${YELLOW}📋 Verificando extensiones ya instaladas en Antigravity...${NC}"
    
    if antigravity --list-extensions > /tmp/antigravity_current.txt 2>/dev/null; then
        local count=$(wc -l < /tmp/antigravity_current.txt 2>/dev/null || echo "0")
        echo -e "${GREEN}✅ Antigravity tiene $count extensiones instaladas${NC}"
    else
        echo -e "${YELLOW}⚠️  No se pudieron listar extensiones de Antigravity (puede estar vacío)${NC}"
        touch /tmp/antigravity_current.txt
    fi
    echo ""
}

# Función para filtrar extensiones ya instaladas
filter_extensions() {
    echo -e "${YELLOW}🔄 Filtrando extensiones ya instaladas...${NC}"
    
    # Crear lista de extensiones a instalar (que no estén ya en Antigravity)
    if [ -f /tmp/antigravity_current.txt ]; then
        comm -23 <(sort "$VSCODE_EXTENSIONS_LIST") <(sort /tmp/antigravity_current.txt) > /tmp/extensions_to_install.txt
    else
        cp "$VSCODE_EXTENSIONS_LIST" /tmp/extensions_to_install.txt
    fi
    
    local total_vscode=$(wc -l < "$VSCODE_EXTENSIONS_LIST")
    local to_install=$(wc -l < /tmp/extensions_to_install.txt)
    local already_installed=$((total_vscode - to_install))
    
    echo -e "${GREEN}✅ $already_installed extensiones ya están instaladas${NC}"
    echo -e "${CYAN}📦 $to_install extensiones por instalar${NC}"
    echo ""
}

# Función para instalar una extensión
install_extension() {
    local extension="$1"
    local log_prefix="[$(date '+%H:%M:%S')]"
    
    if antigravity --install-extension "$extension" --force >> "$INSTALL_LOG" 2>> "$ERROR_LOG"; then
        echo "$log_prefix SUCCESS: $extension" >> "$INSTALL_LOG"
        return 0
    else
        echo "$log_prefix FAILED: $extension" >> "$ERROR_LOG"
        return 1
    fi
}

# Función principal de instalación
install_extensions() {
    local extensions_file="/tmp/extensions_to_install.txt"
    
    if [ ! -s "$extensions_file" ]; then
        echo -e "${GREEN}🎉 ¡Todas las extensiones ya están sincronizadas!${NC}"
        return 0
    fi
    
    local total=$(wc -l < "$extensions_file")
    echo -e "${BLUE}🚀 Iniciando instalación de $total extensiones...${NC}"
    echo -e "${YELLOW}📝 Logs: $INSTALL_LOG${NC}"
    echo -e "${YELLOW}❌ Errores: $ERROR_LOG${NC}"
    echo ""
    
    # Limpiar logs anteriores
    > "$INSTALL_LOG"
    > "$ERROR_LOG"
    
    local current=0
    local success=0
    local failed=0
    
    while IFS= read -r extension; do
        ((current++))
        show_progress "$current" "$total" "$extension"
        
        if install_extension "$extension"; then
            ((success++))
        else
            ((failed++))
        fi
        
        # Pequeña pausa para no saturar
        sleep 0.1
    done < "$extensions_file"
    
    # Limpiar línea de progreso
    printf "\r%*s\r" 80 ""
    
    echo -e "${GREEN}✅ Instalaciones exitosas: $success${NC}"
    if [ $failed -gt 0 ]; then
        echo -e "${RED}❌ Instalaciones fallidas: $failed${NC}"
        echo -e "${YELLOW}Ver detalles en: $ERROR_LOG${NC}"
    fi
    echo ""
}

# Función para mostrar resumen detallado
show_detailed_summary() {
    echo -e "${BLUE}📊 RESUMEN DETALLADO${NC}"
    echo -e "${BLUE}===================${NC}"
    
    # Contar extensiones actuales en ambos editores
    local vscode_total=$(wc -l < "$VSCODE_EXTENSIONS_LIST" 2>/dev/null || echo "0")
    local antigravity_total=$(antigravity --list-extensions 2>/dev/null | wc -l || echo "0")
    
    echo -e "${CYAN}VSCode:${NC} $vscode_total extensiones"
    echo -e "${CYAN}Antigravity:${NC} $antigravity_total extensiones"
    
    # Mostrar errores si los hay
    if [ -f "$ERROR_LOG" ] && [ -s "$ERROR_LOG" ]; then
        echo -e "\n${RED}⚠️  EXTENSIONES CON ERRORES:${NC}"
        grep "FAILED:" "$ERROR_LOG" | sed 's/.*FAILED: /  ❌ /' | head -10
        
        local error_count=$(grep -c "FAILED:" "$ERROR_LOG")
        if [ $error_count -gt 10 ]; then
            echo -e "  ${YELLOW}... y $((error_count - 10)) más (ver $ERROR_LOG)${NC}"
        fi
    fi
    
    echo ""
}

# Función para verificar sincronización
verify_sync() {
    echo -e "${YELLOW}🔍 Verificando sincronización final...${NC}"
    
    # Obtener listas actuales
    code --list-extensions > /tmp/vscode_final.txt 2>/dev/null
    antigravity --list-extensions > /tmp/antigravity_final.txt 2>/dev/null
    
    # Comparar
    local vscode_count=$(wc -l < /tmp/vscode_final.txt 2>/dev/null || echo "0")
    local antigravity_count=$(wc -l < /tmp/antigravity_final.txt 2>/dev/null || echo "0")
    local missing=$(comm -23 <(sort /tmp/vscode_final.txt) <(sort /tmp/antigravity_final.txt) | wc -l)
    
    if [ $missing -eq 0 ]; then
        echo -e "${GREEN}✅ ¡Sincronización completa! Ambos editores tienen las mismas extensiones.${NC}"
    else
        echo -e "${YELLOW}⚠️  Quedan $missing extensiones sin sincronizar.${NC}"
        echo -e "${YELLOW}Ejecuta el script nuevamente o revisa los logs de errores.${NC}"
    fi
    echo ""
}

# Función para limpiar archivos temporales
cleanup() {
    echo -e "${YELLOW}🧹 Limpiando archivos temporales...${NC}"
    rm -f /tmp/vscode_extensions.txt
    rm -f /tmp/antigravity_current.txt  
    rm -f /tmp/extensions_to_install.txt
    rm -f /tmp/vscode_final.txt
    rm -f /tmp/antigravity_final.txt
    echo -e "${GREEN}✅ Limpieza completada${NC}"
}

# Función de ayuda
show_help() {
    echo "Uso: $0 [opciones]"
    echo ""
    echo "Opciones:"
    echo "  -h, --help     Mostrar esta ayuda"
    echo "  -v, --verify   Solo verificar sincronización sin instalar"
    echo "  -f, --force    Forzar reinstalación de todas las extensiones"
    echo ""
    echo "Ejemplos:"
    echo "  $0              # Sincronizar extensiones"
    echo "  $0 --verify     # Solo verificar estado"
    echo "  $0 --force      # Reinstalar todas"
}

# Función principal
main() {
    local verify_only=false
    local force_install=false
    
    # Procesar argumentos
    while [[ $# -gt 0 ]]; do
        case $1 in
            -h|--help)
                show_help
                exit 0
                ;;
            -v|--verify)
                verify_only=true
                shift
                ;;
            -f|--force)
                force_install=true
                shift
                ;;
            *)
                echo "Opción desconocida: $1"
                show_help
                exit 1
                ;;
        esac
    done
    
    show_banner
    
    # Verificaciones iniciales
    check_commands
    get_vscode_extensions
    get_antigravity_extensions
    
    if [ "$verify_only" = true ]; then
        verify_sync
        cleanup
        exit 0
    fi
    
    if [ "$force_install" = true ]; then
        echo -e "${YELLOW}⚠️  Modo forzado: Reinstalando todas las extensiones${NC}"
        cp "$VSCODE_EXTENSIONS_LIST" /tmp/extensions_to_install.txt
    else
        filter_extensions
    fi
    
    # Confirmación del usuario
    local to_install=$(wc -l < /tmp/extensions_to_install.txt)
    if [ $to_install -gt 0 ]; then
        echo -e "${YELLOW}¿Continuar con la instalación de $to_install extensiones? (s/N)${NC}"
        read -r response
        if [[ ! "$response" =~ ^[Ss]$ ]]; then
            echo -e "${YELLOW}Operación cancelada.${NC}"
            cleanup
            exit 0
        fi
    fi
    
    # Instalación
    install_extensions
    
    # Resumen y verificación
    show_detailed_summary
    verify_sync
    
    # Limpieza
    cleanup
    
    echo -e "${GREEN}🎉 ¡Sincronización completada!${NC}"
    echo -e "${BLUE}Reinicia Antigravity para asegurar que todas las extensiones estén activas.${NC}"
}

# Trap para limpieza en caso de interrupción
trap cleanup EXIT

# Ejecutar función principal con todos los argumentos
main "$@"