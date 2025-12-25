#!/bin/bash

# =============================================================================
# IDE Extensions Manager - Instalador
# =============================================================================
# Propósito: Instalar y configurar la suite completa de herramientas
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

# Directorio actual (donde está este script)
INSTALL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Función para mostrar banner de instalación
show_install_banner() {
    echo -e "${MAGENTA}"
    echo "=================================================================="
    echo "        🚀 IDE Extensions Manager Suite - Instalador"
    echo "=================================================================="
    echo -e "${NC}"
    echo -e "${CYAN}Configurando herramientas para gestión de extensiones IDE${NC}"
    echo ""
}

# Función para verificar prerrequisitos
check_prerequisites() {
    echo -e "${BLUE}🔍 Verificando prerrequisitos...${NC}"
    
    local all_good=true
    
    # Verificar bash
    if [ -z "$BASH_VERSION" ]; then
        echo -e "${RED}❌ Este script requiere Bash${NC}"
        all_good=false
    else
        echo -e "${GREEN}✅ Bash versión: $BASH_VERSION${NC}"
    fi
    
    # Verificar sistema operativo
    case "$(uname -s)" in
        Darwin)
            echo -e "${GREEN}✅ Sistema operativo: macOS${NC}"
            ;;
        Linux)
            echo -e "${GREEN}✅ Sistema operativo: Linux${NC}"
            ;;
        CYGWIN*|MINGW*|MSYS*)
            echo -e "${YELLOW}⚠️  Sistema operativo: Windows (soporte limitado)${NC}"
            ;;
        *)
            echo -e "${RED}❌ Sistema operativo no soportado: $(uname -s)${NC}"
            all_good=false
            ;;
    esac
    
    # Verificar herramientas básicas
    local tools=("wc" "sort" "comm" "grep" "mkdir" "chmod")
    for tool in "${tools[@]}"; do
        if command -v "$tool" &> /dev/null; then
            echo -e "${GREEN}✅ $tool: disponible${NC}"
        else
            echo -e "${RED}❌ $tool: no encontrado${NC}"
            all_good=false
        fi
    done
    
    echo ""
    
    if [ "$all_good" = false ]; then
        echo -e "${RED}❌ No se cumplen todos los prerrequisitos${NC}"
        exit 1
    fi
    
    echo -e "${GREEN}✅ Todos los prerrequisitos están satisfechos${NC}"
    echo ""
}

# Función para verificar editores disponibles
check_editors() {
    echo -e "${BLUE}🔍 Verificando editores disponibles...${NC}"
    
    local editors_found=0
    
    # VSCode
    if command -v code &> /dev/null; then
        echo -e "${GREEN}✅ Visual Studio Code (code CLI)${NC}"
        ((editors_found++))
    else
        echo -e "${YELLOW}⚠️  Visual Studio Code CLI no encontrado${NC}"
        echo -e "   ${CYAN}Instalar: VSCode → Cmd+Shift+P → 'Shell Command: Install code command'${NC}"
    fi
    
    # VSCode Insider
    if command -v code-insiders &> /dev/null; then
        echo -e "${GREEN}✅ Visual Studio Code Insiders (code-insiders CLI)${NC}"
        ((editors_found++))
    else
        echo -e "${YELLOW}⚠️  Visual Studio Code Insiders CLI no encontrado${NC}"
        echo -e "   ${CYAN}Instalar: VSCode Insider → Cmd+Shift+P → 'Shell Command: Install code-insiders command'${NC}"
    fi
    
    # Antigravity
    if command -v antigravity &> /dev/null; then
        echo -e "${GREEN}✅ Antigravity (antigravity CLI)${NC}"
        ((editors_found++))
    else
        echo -e "${YELLOW}⚠️  Antigravity CLI no encontrado${NC}"
        echo -e "   ${CYAN}Instalar: Antigravity → Preferences → Install Shell Command${NC}"
    fi
    
    # Cursor
    if command -v cursor &> /dev/null; then
        echo -e "${GREEN}✅ Cursor (cursor CLI)${NC}"
        ((editors_found++))
    else
        echo -e "${YELLOW}⚠️  Cursor CLI no encontrado${NC}"
        echo -e "   ${CYAN}Instalar: Cursor → Cmd+Shift+P → 'Shell Command: Install cursor command'${NC}"
    fi
    
    # Trae AI
    if command -v trae &> /dev/null; then
        echo -e "${GREEN}✅ Trae AI (trae CLI)${NC}"
        ((editors_found++))
    else
        echo -e "${YELLOW}⚠️  Trae CLI no encontrado${NC}"
        echo -e "   ${CYAN}Instalar: Descargar Trae AI + configurar shell command (Cmd+Shift+P)${NC}"
    fi
    
    # Windsurf
    if command -v windsurf &> /dev/null; then
        echo -e "${GREEN}✅ Windsurf (windsurf CLI)${NC}"
        ((editors_found++))
    else
        echo -e "${YELLOW}⚠️  Windsurf CLI no encontrado${NC}"
        echo -e "   ${CYAN}Instalar: Windsurf → configurar CLI desde IDE o usar windsurf-cli${NC}"
    fi
    
    # Kiro AI
    if command -v kiro &> /dev/null; then
        echo -e "${GREEN}✅ Kiro AI (kiro CLI)${NC}"
        ((editors_found++))
    else
        echo -e "${YELLOW}⚠️  Kiro CLI no encontrado${NC}"
        echo -e "   ${CYAN}Instalar: curl -fsSL https://kiro.dev/install | sh + configurar shell${NC}"
    fi
    
    echo ""
    
    if [ $editors_found -eq 0 ]; then
        echo -e "${RED}❌ No se encontraron editores con CLI instalados${NC}"
        echo -e "${YELLOW}Puedes continuar la instalación, pero necesitarás configurar al menos un editor para usar las herramientas.${NC}"
        echo ""
        read -p "¿Continuar de todas formas? (s/N): " -r
        if [[ ! $REPLY =~ ^[Ss]$ ]]; then
            echo -e "${YELLOW}Instalación cancelada${NC}"
            exit 0
        fi
    else
        echo -e "${GREEN}✅ Se encontraron $editors_found editor(es) con CLI${NC}"
    fi
    
    echo ""
}

# Función para configurar permisos
setup_permissions() {
    echo -e "${BLUE}🔧 Configurando permisos de ejecución...${NC}"
    
    local scripts=(
        "cleanup_vscode_extensions.sh"
        "sync_extensions_to_antigravity.sh" 
        "extension_manager.sh"
        "ide_manager.sh"
        "config.sh"
    )
    
    for script in "${scripts[@]}"; do
        local script_path="$INSTALL_DIR/$script"
        if [ -f "$script_path" ]; then
            chmod +x "$script_path"
            echo -e "${GREEN}✅ $script: permisos configurados${NC}"
        else
            echo -e "${RED}❌ $script: archivo no encontrado${NC}"
        fi
    done
    
    echo ""
}

# Función para crear directorio de backups
setup_backup_directory() {
    echo -e "${BLUE}📦 Configurando directorio de backups...${NC}"
    
    local backup_dir="$HOME/.editor_extensions_backup"
    
    if [ -d "$backup_dir" ]; then
        echo -e "${GREEN}✅ Directorio de backups ya existe: $backup_dir${NC}"
    else
        if mkdir -p "$backup_dir"; then
            echo -e "${GREEN}✅ Directorio de backups creado: $backup_dir${NC}"
        else
            echo -e "${RED}❌ Error al crear directorio de backups${NC}"
            return 1
        fi
    fi
    
    echo ""
}

# Función para crear alias y shortcuts
setup_shortcuts() {
    echo -e "${BLUE}🔗 Configurando accesos rápidos...${NC}"
    
    local shell_rc=""
    local shell_name="$(basename "$SHELL")"
    
    case "$shell_name" in
        "bash")
            shell_rc="$HOME/.bashrc"
            if [ ! -f "$shell_rc" ] && [ -f "$HOME/.bash_profile" ]; then
                shell_rc="$HOME/.bash_profile"
            fi
            ;;
        "zsh")
            shell_rc="$HOME/.zshrc"
            ;;
        "fish")
            echo -e "${YELLOW}⚠️  Shell Fish detectado - configuración manual requerida${NC}"
            echo ""
            return 0
            ;;
        *)
            echo -e "${YELLOW}⚠️  Shell no reconocido: $shell_name${NC}"
            echo -e "${CYAN}Configuración de alias manual requerida${NC}"
            echo ""
            return 0
            ;;
    esac
    
    if [ -n "$shell_rc" ]; then
        echo -e "${CYAN}¿Agregar alias al archivo de configuración del shell? ($shell_rc)${NC}"
        echo -e "${YELLOW}Esto permitirá ejecutar 'ide-manager' desde cualquier directorio${NC}"
        read -p "¿Continuar? (s/N): " -r
        
        if [[ $REPLY =~ ^[Ss]$ ]]; then
            # Crear alias
            local alias_line="alias ide-manager='$INSTALL_DIR/ide_manager.sh'"
            
            # Verificar si ya existe
            if grep -q "alias ide-manager=" "$shell_rc" 2>/dev/null; then
                echo -e "${YELLOW}⚠️  Alias 'ide-manager' ya existe en $shell_rc${NC}"
            else
                echo "" >> "$shell_rc"
                echo "# IDE Extensions Manager Suite" >> "$shell_rc"
                echo "$alias_line" >> "$shell_rc"
                echo -e "${GREEN}✅ Alias agregado a $shell_rc${NC}"
                echo -e "${CYAN}Ejecuta 'source $shell_rc' o abre una nueva terminal para usar 'ide-manager'${NC}"
            fi
        fi
    fi
    
    echo ""
}

# Función para crear configuración personal
setup_user_config() {
    echo -e "${BLUE}⚙️  Configuración personal...${NC}"
    
    local user_config="$HOME/.ide_extensions_config"
    
    if [ -f "$user_config" ]; then
        echo -e "${GREEN}✅ Configuración personal ya existe: $user_config${NC}"
    else
        echo -e "${CYAN}¿Crear archivo de configuración personal?${NC}"
        echo -e "${YELLOW}Esto te permitirá personalizar comportamientos sin modificar los scripts${NC}"
        read -p "¿Continuar? (s/N): " -r
        
        if [[ $REPLY =~ ^[Ss]$ ]]; then
            # Cargar funciones de configuración
            source "$INSTALL_DIR/config.sh"
            create_user_config
            echo -e "${GREEN}✅ Archivo de configuración personal creado${NC}"
        fi
    fi
    
    echo ""
}

# Función para ejecutar test básico
run_basic_test() {
    echo -e "${BLUE}🧪 Ejecutando test básico...${NC}"
    
    # Test del script maestro
    if "$INSTALL_DIR/ide_manager.sh" --help &> /dev/null; then
        echo -e "${GREEN}✅ Script maestro: funcionando${NC}"
    else
        echo -e "${RED}❌ Script maestro: error${NC}"
        return 1
    fi
    
    # Test del gestor multi-editor
    if "$INSTALL_DIR/extension_manager.sh" --help &> /dev/null; then
        echo -e "${GREEN}✅ Gestor multi-editor: funcionando${NC}"
    else
        echo -e "${RED}❌ Gestor multi-editor: error${NC}"
        return 1
    fi
    
    # Test de configuración
    if source "$INSTALL_DIR/config.sh"; then
        echo -e "${GREEN}✅ Archivo de configuración: válido${NC}"
    else
        echo -e "${RED}❌ Archivo de configuración: error${NC}"
        return 1
    fi
    
    echo ""
    echo -e "${GREEN}✅ Todos los tests básicos pasaron${NC}"
    echo ""
}

# Función para mostrar resumen de instalación
show_installation_summary() {
    echo -e "${GREEN}🎉 INSTALACIÓN COMPLETADA${NC}"
    echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
    echo ""
    echo -e "${CYAN}📂 Ubicación de herramientas:${NC} $INSTALL_DIR"
    echo -e "${CYAN}📦 Directorio de backups:${NC} $HOME/.editor_extensions_backup"
    echo -e "${CYAN}⚙️  Configuración personal:${NC} $HOME/.ide_extensions_config"
    echo ""
    echo -e "${YELLOW}🚀 CÓMO USAR:${NC}"
    echo ""
    echo -e "${GREEN}1. Menú interactivo:${NC}"
    echo -e "   $INSTALL_DIR/ide_manager.sh"
    if grep -q "alias ide-manager=" "$HOME/.zshrc" 2>/dev/null || grep -q "alias ide-manager=" "$HOME/.bashrc" 2>/dev/null; then
        echo -e "   ${CYAN}o simplemente: ${NC}ide-manager"
    fi
    echo ""
    echo -e "${GREEN}2. Comandos directos:${NC}"
    echo -e "   $INSTALL_DIR/ide_manager.sh cleanup          # Limpiar VSCode"
    echo -e "   $INSTALL_DIR/ide_manager.sh sync             # Sincronizar"
    echo -e "   $INSTALL_DIR/ide_manager.sh manager backup   # Hacer backup"
    echo ""
    echo -e "${GREEN}3. Scripts individuales:${NC}"
    echo -e "   $INSTALL_DIR/cleanup_vscode_extensions.sh"
    echo -e "   $INSTALL_DIR/sync_extensions_to_antigravity.sh"
    echo -e "   $INSTALL_DIR/extension_manager.sh"
    echo ""
    echo -e "${YELLOW}📖 Ver documentación completa:${NC}"
    echo -e "   cat $INSTALL_DIR/README.md"
    echo ""
    echo -e "${CYAN}¡Disfruta de tu setup de desarrollo optimizado! 🎯${NC}"
}

# Función principal de instalación
main() {
    show_install_banner
    
    echo -e "${YELLOW}Esta instalación configurará las herramientas para gestión de extensiones IDE${NC}"
    echo -e "${YELLOW}Ubicación: $INSTALL_DIR${NC}"
    echo ""
    
    read -p "¿Continuar con la instalación? (s/N): " -r
    if [[ ! $REPLY =~ ^[Ss]$ ]]; then
        echo -e "${YELLOW}Instalación cancelada${NC}"
        exit 0
    fi
    
    echo ""
    
    # Ejecutar pasos de instalación
    check_prerequisites
    check_editors
    setup_permissions
    setup_backup_directory
    setup_shortcuts
    setup_user_config
    run_basic_test
    
    show_installation_summary
}

# Ejecutar instalación
main "$@"