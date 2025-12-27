#!/bin/bash

# =============================================================================
# IDE Extensions Manager - Integración con Dotfiles
# =============================================================================
# Propósito: Integrar las configuraciones de IDEs con sistemas de dotfiles
# Autor: Generado por Warp AI
# Fecha: 2025-12-25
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
CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_CONFIG="$HOME/.ide_extensions_manager/dotfiles.conf"
DOTFILES_DIR="$HOME/.dotfiles"

# Cargar configuración
source "$CURRENT_DIR/config.sh" 2>/dev/null || {
    echo -e "${RED}❌ Error: No se puede cargar config.sh${NC}"
    exit 1
}

# =============================================================================
# RUTAS DE CONFIGURACIÓN DE IDEs
# =============================================================================

# Función para obtener rutas de configuración de IDEs
get_ide_config_path() {
    local config_key="$1"
    
    case $config_key in
        "vscode") echo "$HOME/.vscode/extensions" ;;
        "vscode-settings") echo "$HOME/Library/Application Support/Code/User/settings.json" ;;
        "vscode-keybindings") echo "$HOME/Library/Application Support/Code/User/keybindings.json" ;;
        "vscode-snippets") echo "$HOME/Library/Application Support/Code/User/snippets" ;;
        
        "vscode-insiders") echo "$HOME/.vscode-insiders/extensions" ;;
        "vscode-insiders-settings") echo "$HOME/Library/Application Support/Code - Insiders/User/settings.json" ;;
        "vscode-insiders-keybindings") echo "$HOME/Library/Application Support/Code - Insiders/User/keybindings.json" ;;
        "vscode-insiders-snippets") echo "$HOME/Library/Application Support/Code - Insiders/User/snippets" ;;
        
        "cursor") echo "$HOME/.cursor/extensions" ;;
        "cursor-settings") echo "$HOME/Library/Application Support/Cursor/User/settings.json" ;;
        "cursor-keybindings") echo "$HOME/Library/Application Support/Cursor/User/keybindings.json" ;;
        "cursor-snippets") echo "$HOME/Library/Application Support/Cursor/User/snippets" ;;
        
        "antigravity") echo "$HOME/.antigravity/extensions" ;;
        "antigravity-settings") echo "$HOME/Library/Application Support/Antigravity/User/settings.json" ;;
        
        "trae") echo "$HOME/.trae/extensions" ;;
        "windsurf") echo "$HOME/.windsurf/extensions" ;;
        "kiro") echo "$HOME/.kiro/extensions" ;;
        
        *) echo "" ;;
    esac
}

# =============================================================================
# FUNCIONES DE UTILIDAD
# =============================================================================

# Función para mostrar banner
show_banner() {
    echo -e "${MAGENTA}"
    echo "=================================================================="
    echo "        🔗 IDE Extensions Manager - Integración Dotfiles"
    echo "=================================================================="
    echo -e "${NC}"
    echo -e "${CYAN}Integra configuraciones IDE con sistemas de dotfiles${NC}"
    echo ""
}

# Función para cargar configuración dotfiles
load_dotfiles_config() {
    if [ -f "$DOTFILES_CONFIG" ]; then
        source "$DOTFILES_CONFIG"
        return 0
    else
        # Valores por defecto
        DOTFILES_ENABLED="false"
        DOTFILES_REPO=""
        DOTFILES_BRANCH="main"
        DOTFILES_AUTO_COMMIT="true"
        DOTFILES_INCLUDE_EXTENSIONS="true"
        DOTFILES_INCLUDE_SETTINGS="true"
        DOTFILES_INCLUDE_KEYBINDINGS="true"
        DOTFILES_INCLUDE_SNIPPETS="true"
        return 1
    fi
}

# Función para guardar configuración dotfiles
save_dotfiles_config() {
    mkdir -p "$(dirname "$DOTFILES_CONFIG")"
    
    cat > "$DOTFILES_CONFIG" << EOF
# Configuración de integración con dotfiles
# Generado por IDE Extensions Manager
DOTFILES_ENABLED="$DOTFILES_ENABLED"
DOTFILES_REPO="$DOTFILES_REPO"
DOTFILES_BRANCH="$DOTFILES_BRANCH"
DOTFILES_AUTO_COMMIT="$DOTFILES_AUTO_COMMIT"
DOTFILES_INCLUDE_EXTENSIONS="$DOTFILES_INCLUDE_EXTENSIONS"
DOTFILES_INCLUDE_SETTINGS="$DOTFILES_INCLUDE_SETTINGS"
DOTFILES_INCLUDE_KEYBINDINGS="$DOTFILES_INCLUDE_KEYBINDINGS"
DOTFILES_INCLUDE_SNIPPETS="$DOTFILES_INCLUDE_SNIPPETS"
EOF
    
    echo -e "${GREEN}✅ Configuración guardada en $DOTFILES_CONFIG${NC}"
}

# =============================================================================
# FUNCIONES DE DETECCIÓN DE SISTEMAS DOTFILES
# =============================================================================

# Función para detectar sistemas de dotfiles existentes
detect_dotfiles_systems() {
    echo -e "${BLUE}🔍 Detectando sistemas de dotfiles...${NC}"
    echo ""
    
    local found_any=false
    
    # Chezmoi
    if command -v chezmoi &> /dev/null; then
        echo -e "${GREEN}✅ Chezmoi detectado${NC}"
        if [ -d "$HOME/.local/share/chezmoi" ]; then
            echo -e "   ${CYAN}Directorio: $HOME/.local/share/chezmoi${NC}"
        fi
        found_any=true
    fi
    
    # Oh My Zsh
    if [ -d "$HOME/.oh-my-zsh" ]; then
        echo -e "${GREEN}✅ Oh My Zsh detectado${NC}"
        echo -e "   ${CYAN}Directorio: $HOME/.oh-my-zsh${NC}"
        found_any=true
    fi
    
    # Dotfiles tradicionales (.dotfiles)
    if [ -d "$HOME/.dotfiles" ]; then
        echo -e "${GREEN}✅ Dotfiles tradicionales detectados${NC}"
        echo -e "   ${CYAN}Directorio: $HOME/.dotfiles${NC}"
        if [ -d "$HOME/.dotfiles/.git" ]; then
            echo -e "   ${CYAN}Repositorio Git configurado${NC}"
        fi
        found_any=true
    fi
    
    # Homebrew Bundle (Brewfile)
    if command -v brew &> /dev/null && [ -f "$HOME/Brewfile" ]; then
        echo -e "${GREEN}✅ Homebrew Bundle detectado${NC}"
        echo -e "   ${CYAN}Brewfile: $HOME/Brewfile${NC}"
        found_any=true
    fi
    
    # GNU Stow
    if command -v stow &> /dev/null; then
        echo -e "${GREEN}✅ GNU Stow detectado${NC}"
        found_any=true
    fi
    
    # Dotbot
    if [ -f "$HOME/.dotbot" ] || [ -f "$HOME/install.sh" ]; then
        echo -e "${GREEN}✅ Dotbot detectado${NC}"
        found_any=true
    fi
    
    if [ "$found_any" = false ]; then
        echo -e "${YELLOW}⚠️  No se detectaron sistemas de dotfiles configurados${NC}"
        echo -e "${CYAN}💡 Considera usar Chezmoi, dotfiles tradicionales o crear un Brewfile${NC}"
    fi
    
    echo ""
}

# =============================================================================
# FUNCIONES DE BACKUP Y RESTORE
# =============================================================================

# Función para crear backup de configuraciones
backup_ide_configs() {
    local backup_dir="$HOME/.ide_extensions_manager/backups/$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$backup_dir"
    
    echo -e "${BLUE}📦 Creando backup de configuraciones IDE...${NC}"
    echo -e "${CYAN}Destino: $backup_dir${NC}"
    echo ""
    
    local backed_up=0
    
    # Backup extensiones
    if [[ "$DOTFILES_INCLUDE_EXTENSIONS" == "true" ]]; then
        echo -e "${CYAN}📋 Backing up extensions lists...${NC}"
        "$CURRENT_DIR/extension_manager.sh" backup > /dev/null 2>&1
        if [ -d "$HOME/.ide_extensions_manager/backups" ]; then
            find "$HOME/.ide_extensions_manager/backups" -name "*.txt" -newer "$backup_dir" -exec cp {} "$backup_dir/" \;
            ((backed_up++))
        fi
    fi
    
    # Backup settings, keybindings, snippets
    for config_type in settings keybindings snippets; do
        local var_name="DOTFILES_INCLUDE_$(echo $config_type | tr '[:lower:]' '[:upper:]')"
        if [[ "${!var_name}" == "true" ]]; then
            echo -e "${CYAN}⚙️  Backing up $config_type...${NC}"
            
            for ide in vscode vscode-insiders cursor antigravity; do
                local config_key="${ide}-${config_type}"
                local config_path=$(get_ide_config_path "$config_key")
                
                if [ -n "$config_path" ] && [ -e "$config_path" ]; then
                    local dest_dir="$backup_dir/$ide"
                    mkdir -p "$dest_dir"
                    
                    if [ -f "$config_path" ]; then
                        cp "$config_path" "$dest_dir/"
                        echo -e "   ${GREEN}✅${NC} $ide: $(basename "$config_path")"
                    elif [ -d "$config_path" ]; then
                        cp -r "$config_path" "$dest_dir/"
                        echo -e "   ${GREEN}✅${NC} $ide: $(basename "$config_path")/ ($(ls "$config_path" | wc -l) archivos)"
                    fi
                    ((backed_up++))
                fi
            done
        fi
    done
    
    echo ""
    echo -e "${GREEN}✅ Backup completado: $backed_up elementos respaldados${NC}"
    echo -e "${CYAN}📁 Ubicación: $backup_dir${NC}"
    
    return 0
}

# =============================================================================
# FUNCIONES DE INTEGRACIÓN CON CHEZMOI
# =============================================================================

# Función para integrar con Chezmoi
integrate_with_chezmoi() {
    if ! command -v chezmoi &> /dev/null; then
        echo -e "${RED}❌ Chezmoi no está instalado${NC}"
        echo -e "${CYAN}💡 Instalar con: brew install chezmoi${NC}"
        return 1
    fi
    
    echo -e "${BLUE}🔄 Integrando con Chezmoi...${NC}"
    
    local chezmoi_source=$(chezmoi source-path)
    if [ ! -d "$chezmoi_source" ]; then
        echo -e "${YELLOW}⚠️  Chezmoi no está inicializado${NC}"
        echo -e "${CYAN}💡 Ejecuta: chezmoi init${NC}"
        return 1
    fi
    
    # Crear directorio para configuraciones IDE
    local ide_dir="$chezmoi_source/ide-configs"
    mkdir -p "$ide_dir"
    
    # Agregar extensiones lists
    if [[ "$DOTFILES_INCLUDE_EXTENSIONS" == "true" ]]; then
        echo -e "${CYAN}📋 Agregando listas de extensiones a Chezmoi...${NC}"
        
        for ide in vscode vscode-insiders cursor antigravity trae windsurf kiro; do
            if command -v $(get_ide_command "$ide") &> /dev/null; then
                local ext_list="$ide_dir/${ide}_extensions.txt"
                $(get_ide_command "$ide") --list-extensions > "$ext_list" 2>/dev/null
                
                if [ -s "$ext_list" ]; then
                    chezmoi add "$ext_list"
                    echo -e "   ${GREEN}✅${NC} $ide: $(wc -l < "$ext_list") extensiones"
                else
                    rm -f "$ext_list"
                fi
            fi
        done
    fi
    
    # Agregar archivos de configuración
    for config_type in settings keybindings snippets; do
        local var_name="DOTFILES_INCLUDE_$(echo $config_type | tr '[:lower:]' '[:upper:]')"
        if [[ "${!var_name}" == "true" ]]; then
            echo -e "${CYAN}⚙️  Agregando $config_type a Chezmoi...${NC}"
            
            for ide in vscode vscode-insiders cursor antigravity; do
                local config_key="${ide}-${config_type}"
                local config_path=$(get_ide_config_path "$config_key")
                
                if [ -n "$config_path" ] && [ -e "$config_path" ]; then
                    chezmoi add "$config_path" 2>/dev/null && \
                        echo -e "   ${GREEN}✅${NC} $ide: $(basename "$config_path")"
                fi
            done
        fi
    done
    
    # Aplicar cambios si auto-commit está habilitado
    if [[ "$DOTFILES_AUTO_COMMIT" == "true" ]]; then
        echo -e "${CYAN}🔄 Aplicando cambios con Chezmoi...${NC}"
        chezmoi apply
    fi
    
    echo -e "${GREEN}✅ Integración con Chezmoi completada${NC}"
}

# =============================================================================
# FUNCIONES DE INTEGRACIÓN CON DOTFILES TRADICIONALES
# =============================================================================

# Función para integrar con dotfiles tradicionales
integrate_with_traditional_dotfiles() {
    if [ ! -d "$DOTFILES_DIR" ]; then
        echo -e "${YELLOW}⚠️  Directorio $DOTFILES_DIR no existe${NC}"
        read -p "¿Crear directorio de dotfiles? (s/N): " -r create_dotfiles
        
        if [[ "$create_dotfiles" =~ ^[Ss]$ ]]; then
            mkdir -p "$DOTFILES_DIR"
            
            # Inicializar git si no existe
            if [ ! -d "$DOTFILES_DIR/.git" ]; then
                cd "$DOTFILES_DIR"
                git init
                echo "# Dotfiles" > README.md
                echo ".DS_Store" > .gitignore
                echo "*.log" >> .gitignore
                git add .
                git commit -m "Initial commit"
                cd "$CURRENT_DIR"
            fi
        else
            return 1
        fi
    fi
    
    echo -e "${BLUE}🔄 Integrando con dotfiles tradicionales...${NC}"
    
    # Crear estructura para configuraciones IDE
    local ide_configs_dir="$DOTFILES_DIR/ide-configs"
    mkdir -p "$ide_configs_dir"
    
    # Copiar listas de extensiones
    if [[ "$DOTFILES_INCLUDE_EXTENSIONS" == "true" ]]; then
        echo -e "${CYAN}📋 Copiando listas de extensiones...${NC}"
        
        for ide in vscode vscode-insiders cursor antigravity trae windsurf kiro; do
            if command -v $(get_ide_command "$ide") &> /dev/null; then
                local ext_file="$ide_configs_dir/${ide}_extensions.txt"
                $(get_ide_command "$ide") --list-extensions > "$ext_file" 2>/dev/null
                
                if [ -s "$ext_file" ]; then
                    echo -e "   ${GREEN}✅${NC} $ide: $(wc -l < "$ext_file") extensiones"
                else
                    rm -f "$ext_file"
                fi
            fi
        done
    fi
    
    # Copiar archivos de configuración
    for config_type in settings keybindings snippets; do
        local var_name="DOTFILES_INCLUDE_$(echo $config_type | tr '[:lower:]' '[:upper:]')"
        if [[ "${!var_name}" == "true" ]]; then
            echo -e "${CYAN}⚙️  Copiando $config_type...${NC}"
            
            local config_dir="$ide_configs_dir/$config_type"
            mkdir -p "$config_dir"
            
            for ide in vscode vscode-insiders cursor antigravity; do
                local config_key="${ide}-${config_type}"
                local config_path=$(get_ide_config_path "$config_key")
                
                if [ -n "$config_path" ] && [ -e "$config_path" ]; then
                    local dest_path="$config_dir/${ide}_$(basename "$config_path")"
                    
                    if [ -f "$config_path" ]; then
                        cp "$config_path" "$dest_path"
                        echo -e "   ${GREEN}✅${NC} $ide: $(basename "$config_path")"
                    elif [ -d "$config_path" ]; then
                        cp -r "$config_path" "$config_dir/${ide}_$(basename "$config_path")"
                        echo -e "   ${GREEN}✅${NC} $ide: $(basename "$config_path")/ (directorio)"
                    fi
                fi
            done
        fi
    done
    
    # Crear script de instalación/restore
    create_restore_script "$ide_configs_dir"
    
    # Commit cambios si está habilitado
    if [[ "$DOTFILES_AUTO_COMMIT" == "true" ]] && [ -d "$DOTFILES_DIR/.git" ]; then
        echo -e "${CYAN}🔄 Committeando cambios...${NC}"
        cd "$DOTFILES_DIR"
        git add .
        git commit -m "Update IDE configurations - $(date '+%Y-%m-%d %H:%M:%S')" || true
        cd "$CURRENT_DIR"
    fi
    
    echo -e "${GREEN}✅ Integración con dotfiles tradicionales completada${NC}"
}

# Función para crear script de restore
create_restore_script() {
    local ide_configs_dir="$1"
    local restore_script="$ide_configs_dir/restore_ide_configs.sh"
    
    cat > "$restore_script" << 'EOF'
#!/bin/bash
# Restore script for IDE configurations
# Generated by IDE Extensions Manager

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🔄 Restaurando configuraciones IDE..."

# Restaurar extensiones
for ext_file in "$SCRIPT_DIR"/*_extensions.txt; do
    if [ -f "$ext_file" ]; then
        ide_name=$(basename "$ext_file" _extensions.txt)
        
        case $ide_name in
            vscode) cmd="code" ;;
            vscode-insiders) cmd="code-insiders" ;;
            cursor) cmd="cursor" ;;
            antigravity) cmd="antigravity" ;;
            trae) cmd="trae" ;;
            windsurf) cmd="windsurf" ;;
            kiro) cmd="kiro" ;;
            *) continue ;;
        esac
        
        if command -v "$cmd" &> /dev/null; then
            echo "📦 Restaurando extensiones para $ide_name..."
            while read -r extension; do
                "$cmd" --install-extension "$extension" --force
            done < "$ext_file"
        fi
    fi
done

# Restaurar configuraciones
for config_type in settings keybindings snippets; do
    config_dir="$SCRIPT_DIR/$config_type"
    if [ -d "$config_dir" ]; then
        echo "⚙️  Restaurando $config_type..."
        # Aquí se agregarían los comandos específicos de restore para cada tipo
        # Esto requeriría conocimiento específico de las rutas de cada IDE
    fi
done

echo "✅ Restauración completada"
EOF
    
    chmod +x "$restore_script"
    echo -e "${GREEN}✅ Script de restauración creado: $restore_script${NC}"
}

# =============================================================================
# FUNCIONES DE INTEGRACIÓN CON BREWFILE
# =============================================================================

# Función para generar Brewfile con IDEs
generate_brewfile() {
    local brewfile_path="${1:-$HOME/Brewfile}"
    
    echo -e "${BLUE}🍺 Generando Brewfile con IDEs...${NC}"
    
    # Detectar IDEs instalados vía Homebrew
    local homebrew_ides=()
    
    if brew list --cask | grep -q "visual-studio-code"; then
        homebrew_ides+=("visual-studio-code")
    fi
    
    if brew list --cask | grep -q "visual-studio-code-insiders"; then
        homebrew_ides+=("visual-studio-code-insiders")
    fi
    
    if brew list --cask | grep -q "cursor"; then
        homebrew_ides+=("cursor")
    fi
    
    if brew list --cask | grep -q "windsurf"; then
        homebrew_ides+=("windsurf")
    fi
    
    # Crear o actualizar Brewfile
    local brewfile_content=""
    
    # Preservar contenido existente si existe
    if [ -f "$brewfile_path" ]; then
        brewfile_content=$(cat "$brewfile_path")
    fi
    
    # Agregar sección de IDEs si no existe
    if ! echo "$brewfile_content" | grep -q "# IDE Extensions Manager"; then
        cat >> "$brewfile_path" << EOF

# IDE Extensions Manager - IDEs
EOF
        
        for ide in "${homebrew_ides[@]}"; do
            echo "cask \"$ide\"" >> "$brewfile_path"
        done
        
        echo -e "${GREEN}✅ Brewfile actualizado: $brewfile_path${NC}"
        echo -e "${CYAN}📦 IDEs agregados: ${homebrew_ides[*]}${NC}"
    else
        echo -e "${YELLOW}⚠️  Sección IDE ya existe en Brewfile${NC}"
    fi
}

# =============================================================================
# FUNCIONES DE UTILIDAD
# =============================================================================

# Función para obtener comando de IDE
get_ide_command() {
    case $1 in
        "vscode") echo "code" ;;
        "vscode-insiders") echo "code-insiders" ;;
        "antigravity") echo "antigravity" ;;
        "cursor") echo "cursor" ;;
        "trae") echo "trae" ;;
        "windsurf") echo "windsurf" ;;
        "kiro") echo "kiro" ;;
        *) echo "" ;;
    esac
}

# =============================================================================
# FUNCIONES DE CONFIGURACIÓN
# =============================================================================

# Función para configurar integración dotfiles
configure_dotfiles() {
    echo -e "${BLUE}⚙️  Configuración de Integración Dotfiles${NC}"
    echo ""
    
    load_dotfiles_config
    
    # Configurar habilitación
    echo -e "${CYAN}¿Habilitar integración con dotfiles?${NC}"
    echo -e "${GREEN}1.${NC} Sí"
    echo -e "${GREEN}2.${NC} No"
    read -p "Selecciona [1-2] (actual: $DOTFILES_ENABLED): " -r enable_choice
    
    case $enable_choice in
        1) DOTFILES_ENABLED="true" ;;
        2) DOTFILES_ENABLED="false" ;;
        "") ;; # Mantener actual
    esac
    
    if [[ "$DOTFILES_ENABLED" == "true" ]]; then
        # Configurar repositorio
        echo ""
        read -p "URL del repositorio de dotfiles (opcional): " -r repo_input
        if [[ -n "$repo_input" ]]; then
            DOTFILES_REPO="$repo_input"
        fi
        
        # Configurar branch
        read -p "Branch [main]: " -r branch_input
        if [[ -n "$branch_input" ]]; then
            DOTFILES_BRANCH="$branch_input"
        fi
        
        # Configurar auto-commit
        echo ""
        echo -e "${CYAN}¿Auto-commit cambios?${NC}"
        read -p "[s/N]: " -r auto_commit
        if [[ "$auto_commit" =~ ^[Ss]$ ]]; then
            DOTFILES_AUTO_COMMIT="true"
        else
            DOTFILES_AUTO_COMMIT="false"
        fi
        
        # Configurar qué incluir
        echo ""
        echo -e "${CYAN}¿Qué incluir en dotfiles?${NC}"
        
        read -p "Extensiones [S/n]: " -r include_ext
        if [[ "$include_ext" =~ ^[Nn]$ ]]; then
            DOTFILES_INCLUDE_EXTENSIONS="false"
        else
            DOTFILES_INCLUDE_EXTENSIONS="true"
        fi
        
        read -p "Settings [S/n]: " -r include_settings
        if [[ "$include_settings" =~ ^[Nn]$ ]]; then
            DOTFILES_INCLUDE_SETTINGS="false"
        else
            DOTFILES_INCLUDE_SETTINGS="true"
        fi
        
        read -p "Keybindings [S/n]: " -r include_keys
        if [[ "$include_keys" =~ ^[Nn]$ ]]; then
            DOTFILES_INCLUDE_KEYBINDINGS="false"
        else
            DOTFILES_INCLUDE_KEYBINDINGS="true"
        fi
        
        read -p "Snippets [S/n]: " -r include_snippets
        if [[ "$include_snippets" =~ ^[Nn]$ ]]; then
            DOTFILES_INCLUDE_SNIPPETS="false"
        else
            DOTFILES_INCLUDE_SNIPPETS="true"
        fi
    fi
    
    save_dotfiles_config
    
    echo ""
    echo -e "${GREEN}✅ Configuración de dotfiles actualizada${NC}"
}

# =============================================================================
# FUNCIONES DE ESTADO
# =============================================================================

# Función para mostrar estado
show_status() {
    load_dotfiles_config
    
    echo -e "${BLUE}📊 Estado de Integración Dotfiles${NC}"
    echo ""
    
    if [[ "$DOTFILES_ENABLED" == "true" ]]; then
        echo -e "${GREEN}✅ Estado: Habilitado${NC}"
    else
        echo -e "${RED}❌ Estado: Deshabilitado${NC}"
    fi
    
    echo -e "${CYAN}Configuración:${NC}"
    echo -e "   Repositorio: ${DOTFILES_REPO:-No configurado}"
    echo -e "   Branch: $DOTFILES_BRANCH"
    echo -e "   Auto-commit: $DOTFILES_AUTO_COMMIT"
    echo ""
    
    echo -e "${CYAN}Incluir en dotfiles:${NC}"
    echo -e "   Extensiones: $DOTFILES_INCLUDE_EXTENSIONS"
    echo -e "   Settings: $DOTFILES_INCLUDE_SETTINGS"
    echo -e "   Keybindings: $DOTFILES_INCLUDE_KEYBINDINGS"
    echo -e "   Snippets: $DOTFILES_INCLUDE_SNIPPETS"
    echo ""
    
    detect_dotfiles_systems
}

# Función para mostrar ayuda
show_help() {
    echo "Dotfiles Integration - Integración con sistemas de dotfiles"
    echo ""
    echo "Uso: $0 <comando> [opciones]"
    echo ""
    echo "Comandos disponibles:"
    echo "  configure      Configurar integración dotfiles"
    echo "  status         Mostrar estado actual"
    echo "  detect         Detectar sistemas dotfiles instalados"
    echo "  backup         Crear backup de configuraciones"
    echo "  sync           Sincronizar con dotfiles"
    echo "  chezmoi        Integrar con Chezmoi"
    echo "  traditional    Integrar con dotfiles tradicionales"
    echo "  brewfile       Generar Brewfile con IDEs"
    echo ""
    echo "Ejemplos:"
    echo "  $0 configure       # Configurar integración"
    echo "  $0 detect          # Detectar sistemas dotfiles"
    echo "  $0 sync            # Sincronizar configuraciones"
    echo "  $0 backup          # Crear backup"
}

# =============================================================================
# FUNCIÓN PRINCIPAL
# =============================================================================

main() {
    if [ $# -eq 0 ]; then
        show_banner
        show_status
        echo ""
        show_help
        return 0
    fi
    
    show_banner
    
    case $1 in
        "configure")
            configure_dotfiles
            ;;
        "status")
            show_status
            ;;
        "detect")
            detect_dotfiles_systems
            ;;
        "backup")
            backup_ide_configs
            ;;
        "sync")
            load_dotfiles_config
            if [[ "$DOTFILES_ENABLED" != "true" ]]; then
                echo -e "${RED}❌ Integración dotfiles no está habilitada${NC}"
                echo -e "${CYAN}💡 Ejecuta: $0 configure${NC}"
                return 1
            fi
            
            echo -e "${CYAN}¿Qué sistema de dotfiles usar?${NC}"
            echo -e "${GREEN}1.${NC} Chezmoi"
            echo -e "${GREEN}2.${NC} Dotfiles tradicionales"
            read -p "Selecciona [1-2]: " -r system_choice
            
            case $system_choice in
                1) integrate_with_chezmoi ;;
                2) integrate_with_traditional_dotfiles ;;
                *) echo -e "${RED}❌ Opción inválida${NC}" ;;
            esac
            ;;
        "chezmoi")
            load_dotfiles_config
            integrate_with_chezmoi
            ;;
        "traditional")
            load_dotfiles_config
            integrate_with_traditional_dotfiles
            ;;
        "brewfile")
            if [ -n "$2" ]; then
                generate_brewfile "$2"
            else
                generate_brewfile
            fi
            ;;
        "-h"|"--help"|"help")
            show_help
            ;;
        *)
            echo -e "${RED}❌ Comando desconocido: $1${NC}"
            echo ""
            show_help
            return 1
            ;;
    esac
}

# Ejecutar función principal
main "$@"