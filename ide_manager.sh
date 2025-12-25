#!/bin/bash

# =============================================================================
# IDE Extensions Manager - Script Maestro
# =============================================================================
# Propósito: Punto de acceso unificado para todas las herramientas de extensiones
# Autor: Generado por Warp AI
# Fecha: 2025-12-24
# =============================================================================

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m'

# Directorio base (directorio del script)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Función para mostrar banner principal
show_main_banner() {
    echo -e "${MAGENTA}"
    echo "=================================================================="
    echo "             🎯 IDE Extensions Manager Suite"
    echo "=================================================================="
    echo -e "${NC}"
    echo -e "${CYAN}Herramientas para gestión completa de extensiones IDE${NC}"
    echo -e "${YELLOW}Ubicación: $SCRIPT_DIR${NC}"
    echo ""
}

# Función para mostrar menú principal
show_main_menu() {
    echo -e "${BLUE}📋 HERRAMIENTAS DISPONIBLES:${NC}"
    echo ""
    echo -e "${GREEN}1.${NC} 🧹 Limpiar VSCode (cleanup_vscode_extensions.sh)"
    echo -e "   ${CYAN}Elimina extensiones duplicadas y redundantes${NC}"
    echo ""
    echo -e "${GREEN}2.${NC} 🔄 Sincronizar VSCode → Antigravity (sync_extensions_to_antigravity.sh)"
    echo -e "   ${CYAN}Migra extensiones de VSCode a Antigravity${NC}"
    echo ""
    echo -e "${GREEN}3.${NC} 🛠️  Gestor Multi-Editor (extension_manager.sh)"
    echo -e "   ${CYAN}Backup, comparar y sincronizar entre cualquier IDE${NC}"
    echo ""
    echo -e "${GREEN}4.${NC} 📋 Ver Lista Original de Extensiones"
    echo -e "   ${CYAN}Consultar extensiones detectadas inicialmente${NC}"
    echo ""
    echo -e "${GREEN}5.${NC} 📖 Ver Documentación Completa"
    echo -e "   ${CYAN}README con todas las instrucciones${NC}"
    echo ""
    echo -e "${GREEN}6.${NC} 🔍 Verificar Estado de IDEs"
    echo -e "   ${CYAN}Comprobar qué editores están instalados${NC}"
    echo ""
    echo -e "${GREEN}0.${NC} ❌ Salir"
    echo ""
}

# Función para verificar herramientas disponibles
check_tools() {
    echo -e "${BLUE}🔍 Verificando herramientas disponibles...${NC}\n"
    
    # Verificar VSCode
    if command -v code &> /dev/null; then
        local vscode_count=$(code --list-extensions 2>/dev/null | wc -l || echo "0")
        echo -e "${GREEN}✅ VSCode CLI:${NC} Disponible ($vscode_count extensiones)"
    else
        echo -e "${RED}❌ VSCode CLI:${NC} No encontrado"
        echo -e "   ${YELLOW}Instalar: VSCode → Cmd+Shift+P → 'Shell Command: Install code command'${NC}"
    fi
    
    # Verificar VSCode Insider
    if command -v code-insiders &> /dev/null; then
        local insider_count=$(code-insiders --list-extensions 2>/dev/null | wc -l || echo "0")
        echo -e "${GREEN}✅ VSCode Insider CLI:${NC} Disponible ($insider_count extensiones)"
    else
        echo -e "${RED}❌ VSCode Insider CLI:${NC} No encontrado"
        echo -e "   ${YELLOW}Instalar: VSCode Insider → Cmd+Shift+P → 'Shell Command: Install code-insiders command'${NC}"
    fi
    
    # Verificar Antigravity
    if command -v antigravity &> /dev/null; then
        local ag_count=$(antigravity --list-extensions 2>/dev/null | wc -l || echo "0")
        echo -e "${GREEN}✅ Antigravity CLI:${NC} Disponible ($ag_count extensiones)"
    else
        echo -e "${RED}❌ Antigravity CLI:${NC} No encontrado"
        echo -e "   ${YELLOW}Instalar: Antigravity → Preferences → Install Shell Command${NC}"
    fi
    
    # Verificar Cursor
    if command -v cursor &> /dev/null; then
        local cursor_count=$(cursor --list-extensions 2>/dev/null | wc -l || echo "0")
        echo -e "${GREEN}✅ Cursor CLI:${NC} Disponible ($cursor_count extensiones)"
    else
        echo -e "${RED}❌ Cursor CLI:${NC} No encontrado"
        echo -e "   ${YELLOW}Instalar: Cursor → Cmd+Shift+P → 'Shell Command: Install cursor command'${NC}"
    fi
    
    # Verificar Trae AI
    if command -v trae &> /dev/null; then
        local trae_count=$(trae --list-extensions 2>/dev/null | wc -l || echo "0")
        echo -e "${GREEN}✅ Trae AI CLI:${NC} Disponible ($trae_count extensiones)"
    else
        echo -e "${RED}❌ Trae AI CLI:${NC} No encontrado"
        echo -e "   ${YELLOW}Instalar: Descargar Trae AI + Shell Command (Cmd+Shift+P)${NC}"
    fi
    
    # Verificar Windsurf
    if command -v windsurf &> /dev/null; then
        local windsurf_count=$(windsurf --list-extensions 2>/dev/null | wc -l || echo "0")
        echo -e "${GREEN}✅ Windsurf CLI:${NC} Disponible ($windsurf_count extensiones)"
    else
        echo -e "${RED}❌ Windsurf CLI:${NC} No encontrado"
        echo -e "   ${YELLOW}Instalar: Windsurf → configurar CLI desde IDE${NC}"
    fi
    
    # Verificar Kiro AI
    if command -v kiro &> /dev/null; then
        local kiro_count=$(kiro --list-extensions 2>/dev/null | wc -l || echo "0")
        echo -e "${GREEN}✅ Kiro AI CLI:${NC} Disponible ($kiro_count extensiones)"
    else
        echo -e "${RED}❌ Kiro AI CLI:${NC} No encontrado"
        echo -e "   ${YELLOW}Instalar: curl -fsSL https://kiro.dev/install | sh + configurar CLI${NC}"
    fi
    
    echo ""
}

# Función para ejecutar script con manejo de errores
run_script() {
    local script_name="$1"
    local script_path="$SCRIPT_DIR/$script_name"
    
    if [ ! -f "$script_path" ]; then
        echo -e "${RED}❌ Error: Script no encontrado: $script_path${NC}"
        return 1
    fi
    
    if [ ! -x "$script_path" ]; then
        echo -e "${YELLOW}⚠️  Haciendo script ejecutable...${NC}"
        chmod +x "$script_path"
    fi
    
    echo -e "${CYAN}🚀 Ejecutando: $script_name${NC}"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    
    "$script_path" "${@:2}"
    local exit_code=$?
    
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    
    if [ $exit_code -eq 0 ]; then
        echo -e "${GREEN}✅ Script completado exitosamente${NC}"
    else
        echo -e "${RED}❌ Script terminó con errores (código: $exit_code)${NC}"
    fi
    
    echo ""
    read -p "Presiona Enter para continuar..." -r
    return $exit_code
}

# Función para mostrar archivo
show_file() {
    local file_name="$1"
    local file_path="$SCRIPT_DIR/$file_name"
    
    if [ ! -f "$file_path" ]; then
        echo -e "${RED}❌ Error: Archivo no encontrado: $file_path${NC}"
        return 1
    fi
    
    echo -e "${CYAN}📄 Mostrando: $file_name${NC}"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    
    if command -v bat &> /dev/null; then
        bat "$file_path"
    elif command -v less &> /dev/null; then
        less "$file_path"
    else
        cat "$file_path" | head -50
        echo ""
        echo -e "${YELLOW}... (mostrando primeras 50 líneas)${NC}"
        echo -e "${CYAN}Para ver completo: cat '$file_path' | less${NC}"
    fi
    
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    read -p "Presiona Enter para continuar..." -r
}

# Función para mostrar submenu de gestor multi-editor
show_extension_manager_menu() {
    while true; do
        clear
        echo -e "${MAGENTA}🛠️  GESTOR MULTI-EDITOR${NC}"
        echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        echo ""
        echo -e "${GREEN}1.${NC} 📦 Hacer backup de extensiones"
        echo -e "${GREEN}2.${NC} 📊 Comparar extensiones entre editores"
        echo -e "${GREEN}3.${NC} 🔄 Sincronizar VSCode → Antigravity"
        echo -e "${GREEN}4.${NC} 🔄 Sincronizar VSCode → Cursor"
        echo -e "${GREEN}5.${NC} 🔄 Sincronizar Antigravity → Cursor"
        echo -e "${GREEN}6.${NC} 🔄 Sincronización personalizada"
        echo -e "${GREEN}7.${NC} 📋 Listar editores disponibles"
        echo -e "${GREEN}8.${NC} 🔧 Comando personalizado"
        echo -e "${GREEN}0.${NC} ← Volver al menú principal"
        echo ""
        
        read -p "Selecciona una opción [0-8]: " -r choice
        
        case $choice in
            1)
                run_script "extension_manager.sh" "backup"
                ;;
            2)
                run_script "extension_manager.sh" "compare"
                ;;
            3)
                run_script "extension_manager.sh" "sync" "vscode" "antigravity"
                ;;
            4)
                run_script "extension_manager.sh" "sync" "vscode" "cursor"
                ;;
            5)
                run_script "extension_manager.sh" "sync" "antigravity" "cursor"
                ;;
            6)
                echo -e "${CYAN}Editores disponibles: vscode, vscode-insiders, antigravity, cursor, trae, windsurf, kiro${NC}"
                read -p "Editor origen: " -r source_editor
                read -p "Editor destino: " -r target_editor
                run_script "extension_manager.sh" "sync" "$source_editor" "$target_editor"
                ;;
            7)
                run_script "extension_manager.sh" "list"
                ;;
            8)
                echo -e "${CYAN}Comandos disponibles: backup, compare, sync, install, list${NC}"
                echo -e "${YELLOW}Ejemplo: sync vscode cursor${NC}"
                read -p "Comando: " -r custom_command
                run_script "extension_manager.sh" $custom_command
                ;;
            0)
                break
                ;;
            *)
                echo -e "${RED}❌ Opción inválida${NC}"
                sleep 1
                ;;
        esac
    done
}

# Función principal del menú interactivo
interactive_menu() {
    while true; do
        clear
        show_main_banner
        check_tools
        show_main_menu
        
        read -p "Selecciona una opción [0-6]: " -r choice
        
        case $choice in
            1)
                run_script "cleanup_vscode_extensions.sh"
                ;;
            2)
                echo -e "${CYAN}Opciones de sincronización:${NC}"
                echo -e "${GREEN}1.${NC} Sincronización normal (solo extensiones faltantes)"
                echo -e "${GREEN}2.${NC} Solo verificar (no instalar)"
                echo -e "${GREEN}3.${NC} Forzar reinstalación completa"
                echo ""
                read -p "Selecciona [1-3]: " -r sync_option
                
                case $sync_option in
                    1)
                        run_script "sync_extensions_to_antigravity.sh"
                        ;;
                    2)
                        run_script "sync_extensions_to_antigravity.sh" "--verify"
                        ;;
                    3)
                        run_script "sync_extensions_to_antigravity.sh" "--force"
                        ;;
                    *)
                        echo -e "${RED}❌ Opción inválida${NC}"
                        sleep 1
                        ;;
                esac
                ;;
            3)
                show_extension_manager_menu
                ;;
            4)
                show_file "original_extensions_list.md"
                ;;
            5)
                show_file "README.md"
                ;;
            6)
                check_tools
                read -p "Presiona Enter para continuar..." -r
                ;;
            0)
                echo -e "${GREEN}¡Hasta luego! 👋${NC}"
                exit 0
                ;;
            *)
                echo -e "${RED}❌ Opción inválida${NC}"
                sleep 1
                ;;
        esac
    done
}

# Función para mostrar ayuda rápida
show_quick_help() {
    echo "IDE Extensions Manager Suite"
    echo ""
    echo "Uso: $0 [comando] [opciones]"
    echo ""
    echo "Comandos directos:"
    echo "  cleanup               Ejecutar limpieza de VSCode"
    echo "  sync [--verify|--force] Sincronizar VSCode → Antigravity"
    echo "  manager <cmd>         Ejecutar comando del gestor multi-editor"
    echo "  menu                  Abrir menú interactivo (por defecto)"
    echo ""
    echo "Ejemplos:"
    echo "  $0                    # Menú interactivo"
    echo "  $0 cleanup            # Limpiar VSCode"
    echo "  $0 sync               # Sincronizar a Antigravity"
    echo "  $0 sync --verify      # Solo verificar sincronización"
    echo "  $0 manager backup     # Hacer backup de extensiones"
    echo "  $0 manager compare    # Comparar entre editores"
    echo ""
}

# Función principal
main() {
    # Si no hay argumentos, mostrar menú interactivo
    if [ $# -eq 0 ]; then
        interactive_menu
        return 0
    fi
    
    # Procesar comandos directos
    case $1 in
        "cleanup")
            run_script "cleanup_vscode_extensions.sh"
            ;;
        "sync")
            if [ "$2" = "--verify" ]; then
                run_script "sync_extensions_to_antigravity.sh" "--verify"
            elif [ "$2" = "--force" ]; then
                run_script "sync_extensions_to_antigravity.sh" "--force"
            else
                run_script "sync_extensions_to_antigravity.sh"
            fi
            ;;
        "manager")
            run_script "extension_manager.sh" "${@:2}"
            ;;
        "menu")
            interactive_menu
            ;;
        "-h"|"--help"|"help")
            show_quick_help
            ;;
        *)
            echo -e "${RED}❌ Comando desconocido: $1${NC}"
            echo ""
            show_quick_help
            exit 1
            ;;
    esac
}

# Ejecutar función principal con todos los argumentos
main "$@"