#!/bin/bash

# =============================================================================
# IDE Extensions Manager - Sistema de Perfiles
# =============================================================================
# Propósito: Gestionar perfiles de extensiones para diferentes tipos de desarrollo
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
PROFILES_DIR="$HOME/.ide_profiles"
CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Cargar configuración
source "$CURRENT_DIR/config.sh" 2>/dev/null || {
    echo -e "${RED}❌ Error: No se puede cargar config.sh${NC}"
    exit 1
}

# =============================================================================
# DEFINICIÓN DE PERFILES
# =============================================================================

# Función para definir perfiles predefinidos
define_profiles() {
    # Frontend Development
    FRONTEND_EXTENSIONS=(
        "esbenp.prettier-vscode"
        "bradlc.vscode-tailwindcss" 
        "formulahendry.auto-rename-tag"
        "christian-kohler.path-intellisense"
        "ms-vscode.vscode-typescript-next"
        "angular.ng-template"
        "vue.volar"
        "ms-vscode.vscode-json"
        "stylelint.vscode-stylelint"
        "bradlc.vscode-tailwindcss"
        "ms-vscode.live-server"
        "ritwickdey.liveserver"
    )
    
    # Backend Development
    BACKEND_EXTENSIONS=(
        "ms-python.python"
        "ms-python.black-formatter"
        "ms-python.flake8"
        "charliermarsh.ruff"
        "golang.go"
        "rust-lang.rust-analyzer"
        "ms-dotnettools.csharp"
        "redhat.java"
        "ms-vscode.PowerShell"
        "ms-azuretools.vscode-docker"
        "ms-kubernetes-tools.vscode-kubernetes-tools"
        "humao.rest-client"
    )
    
    # Full-Stack Development
    FULLSTACK_EXTENSIONS=(
        # Combina frontend y backend
        "esbenp.prettier-vscode"
        "ms-python.python"
        "ms-vscode.vscode-typescript-next"
        "ms-azuretools.vscode-docker"
        "ms-vscode.vscode-json"
        "bradlc.vscode-tailwindcss"
        "formulahendry.auto-rename-tag"
        "ms-kubernetes-tools.vscode-kubernetes-tools"
        "humao.rest-client"
        "ms-vscode.live-server"
    )
    
    # Data Science
    DATASCIENCE_EXTENSIONS=(
        "ms-python.python"
        "ms-python.black-formatter"
        "ms-toolsai.jupyter"
        "ms-toolsai.jupyter-keymap"
        "ms-toolsai.jupyter-renderers"
        "ms-toolsai.vscode-jupyter-cell-tags"
        "ms-toolsai.vscode-jupyter-slideshow"
        "quarto.quarto"
        "redhat.vscode-yaml"
        "yzhang.markdown-all-in-one"
        "ms-vscode.hexeditor"
    )
    
    # DevOps/SysAdmin
    DEVOPS_EXTENSIONS=(
        "ms-azuretools.vscode-docker"
        "ms-kubernetes-tools.vscode-kubernetes-tools"
        "hashicorp.terraform"
        "redhat.ansible"
        "ms-vscode.powershell"
        "redhat.vscode-yaml"
        "ms-azuretools.vscode-azureterraform"
        "ms-vscode-remote.remote-ssh"
        "ms-vscode.remote-explorer"
        "ms-vscode.azure-account"
        "amazonwebservices.aws-toolkit-vscode"
    )
    
    # AI Development
    AI_DEVELOPMENT_EXTENSIONS=(
        "github.copilot"
        "github.copilot-chat"
        "anthropic.claude-code"
        "ms-python.python"
        "ms-toolsai.jupyter"
        "ms-python.black-formatter"
        "charliermarsh.ruff"
        "ms-vscode.hexeditor"
        "redhat.vscode-yaml"
        "yzhang.markdown-all-in-one"
    )
    
    # Mobile Development
    MOBILE_EXTENSIONS=(
        "dart-code.dart-code"
        "dart-code.flutter"
        "ms-vscode.vscode-typescript-next"
        "formulahendry.react-native-tools"
        "ms-vscode.vscode-json"
        "bradlc.vscode-tailwindcss"
        "ms-vscode.hexeditor"
    )
    
    # Minimal Setup (Solo lo esencial)
    MINIMAL_EXTENSIONS=(
        "pkief.material-icon-theme"
        "esbenp.prettier-vscode"
        "ms-vscode.vscode-json"
        "christian-kohler.path-intellisense"
    )
}

# =============================================================================
# FUNCIONES DE GESTIÓN DE PERFILES
# =============================================================================

# Función para crear directorio de perfiles
setup_profiles_dir() {
    if [ ! -d "$PROFILES_DIR" ]; then
        mkdir -p "$PROFILES_DIR"
        echo -e "${GREEN}✅ Directorio de perfiles creado: $PROFILES_DIR${NC}"
    fi
}

# Función para mostrar banner
show_banner() {
    echo -e "${MAGENTA}"
    echo "=================================================================="
    echo "           📋 IDE Extensions Manager - Perfiles"
    echo "=================================================================="
    echo -e "${NC}"
    echo -e "${CYAN}Gestiona perfiles de extensiones para diferentes tipos de desarrollo${NC}"
    echo ""
}

# Función para listar perfiles disponibles
list_profiles() {
    echo -e "${BLUE}📋 Perfiles predefinidos disponibles:${NC}"
    echo ""
    echo -e "${GREEN}1.${NC} ${YELLOW}frontend${NC}     - Desarrollo Frontend (React, Vue, Angular, CSS, HTML)"
    echo -e "${GREEN}2.${NC} ${YELLOW}backend${NC}      - Desarrollo Backend (Python, Go, Rust, C#, Java, APIs)"
    echo -e "${GREEN}3.${NC} ${YELLOW}fullstack${NC}    - Desarrollo Full-Stack (Frontend + Backend)"
    echo -e "${GREEN}4.${NC} ${YELLOW}datascience${NC}  - Data Science (Python, Jupyter, ML, Analytics)"
    echo -e "${GREEN}5.${NC} ${YELLOW}devops${NC}       - DevOps/SysAdmin (Docker, K8s, Terraform, AWS)"
    echo -e "${GREEN}6.${NC} ${YELLOW}ai${NC}           - AI Development (Copilot, Claude, Python, ML)"
    echo -e "${GREEN}7.${NC} ${YELLOW}mobile${NC}       - Mobile Development (Flutter, React Native)"
    echo -e "${GREEN}8.${NC} ${YELLOW}minimal${NC}      - Setup Mínimo (Solo extensiones esenciales)"
    echo ""
    
    # Mostrar perfiles personalizados si existen
    if [ -d "$PROFILES_DIR" ] && [ "$(ls -A "$PROFILES_DIR" 2>/dev/null)" ]; then
        echo -e "${BLUE}📁 Perfiles personalizados:${NC}"
        for profile_file in "$PROFILES_DIR"/*.profile; do
            if [ -f "$profile_file" ]; then
                local profile_name=$(basename "$profile_file" .profile)
                local count=$(wc -l < "$profile_file" 2>/dev/null || echo "0")
                echo -e "   ${CYAN}• $profile_name${NC} ($count extensiones)"
            fi
        done
        echo ""
    fi
}

# Función para obtener extensiones de un perfil
get_profile_extensions() {
    local profile_name="$1"
    define_profiles
    
    case $profile_name in
        "frontend")
            echo "${FRONTEND_EXTENSIONS[@]}"
            ;;
        "backend")
            echo "${BACKEND_EXTENSIONS[@]}"
            ;;
        "fullstack")
            echo "${FULLSTACK_EXTENSIONS[@]}"
            ;;
        "datascience")
            echo "${DATASCIENCE_EXTENSIONS[@]}"
            ;;
        "devops")
            echo "${DEVOPS_EXTENSIONS[@]}"
            ;;
        "ai")
            echo "${AI_DEVELOPMENT_EXTENSIONS[@]}"
            ;;
        "mobile")
            echo "${MOBILE_EXTENSIONS[@]}"
            ;;
        "minimal")
            echo "${MINIMAL_EXTENSIONS[@]}"
            ;;
        *)
            # Buscar perfil personalizado
            local profile_file="$PROFILES_DIR/$profile_name.profile"
            if [ -f "$profile_file" ]; then
                cat "$profile_file"
            else
                echo ""
                return 1
            fi
            ;;
    esac
}

# Función para aplicar un perfil a un editor
apply_profile() {
    local profile_name="$1"
    local target_editor="$2"
    
    if [ -z "$profile_name" ] || [ -z "$target_editor" ]; then
        echo -e "${RED}❌ Uso: apply_profile <perfil> <editor>${NC}"
        return 1
    fi
    
    echo -e "${BLUE}📋 Aplicando perfil '$profile_name' a $target_editor...${NC}"
    
    # Obtener extensiones del perfil
    local extensions=($(get_profile_extensions "$profile_name"))
    
    if [ ${#extensions[@]} -eq 0 ]; then
        echo -e "${RED}❌ Perfil '$profile_name' no encontrado o vacío${NC}"
        return 1
    fi
    
    echo -e "${CYAN}📊 Extensiones en el perfil: ${#extensions[@]}${NC}"
    
    # Confirmar instalación
    echo -e "${YELLOW}¿Instalar ${#extensions[@]} extensiones del perfil '$profile_name' en $target_editor? (s/N)${NC}"
    read -r response
    if [[ ! "$response" =~ ^[Ss]$ ]]; then
        echo -e "${YELLOW}Aplicación cancelada${NC}"
        return 0
    fi
    
    # Instalar extensiones usando extension_manager.sh
    local temp_file=$(mktemp)
    printf '%s\n' "${extensions[@]}" > "$temp_file"
    
    echo -e "${BLUE}🚀 Instalando extensiones...${NC}"
    "$CURRENT_DIR/extension_manager.sh" install "$temp_file" "$target_editor"
    local result=$?
    
    rm -f "$temp_file"
    
    if [ $result -eq 0 ]; then
        echo -e "${GREEN}✅ Perfil '$profile_name' aplicado exitosamente a $target_editor${NC}"
    else
        echo -e "${RED}❌ Error al aplicar perfil${NC}"
    fi
    
    return $result
}

# Función para crear perfil personalizado
create_custom_profile() {
    local profile_name="$1"
    local source_editor="$2"
    
    if [ -z "$profile_name" ]; then
        echo -e "${YELLOW}Nombre del perfil personalizado:${NC}"
        read -r profile_name
    fi
    
    if [ -z "$profile_name" ]; then
        echo -e "${RED}❌ Nombre de perfil requerido${NC}"
        return 1
    fi
    
    setup_profiles_dir
    
    local profile_file="$PROFILES_DIR/$profile_name.profile"
    
    if [ -n "$source_editor" ]; then
        # Crear perfil desde editor existente
        echo -e "${BLUE}📦 Creando perfil '$profile_name' desde extensiones de $source_editor...${NC}"
        
        local temp_file=$(mktemp)
        "$CURRENT_DIR/extension_manager.sh" > /dev/null 2>&1
        source "$CURRENT_DIR/extension_manager.sh"
        
        if get_extensions "$source_editor" "$temp_file"; then
            cp "$temp_file" "$profile_file"
            local count=$(wc -l < "$profile_file")
            echo -e "${GREEN}✅ Perfil '$profile_name' creado con $count extensiones${NC}"
        else
            echo -e "${RED}❌ Error al obtener extensiones de $source_editor${NC}"
            rm -f "$temp_file"
            return 1
        fi
        
        rm -f "$temp_file"
    else
        # Crear perfil vacío para edición manual
        touch "$profile_file"
        echo -e "${GREEN}✅ Perfil vacío '$profile_name' creado${NC}"
        echo -e "${CYAN}Edita $profile_file para agregar extensiones (una por línea)${NC}"
    fi
}

# Función para eliminar perfil personalizado
delete_profile() {
    local profile_name="$1"
    
    if [ -z "$profile_name" ]; then
        echo -e "${YELLOW}Nombre del perfil a eliminar:${NC}"
        read -r profile_name
    fi
    
    local profile_file="$PROFILES_DIR/$profile_name.profile"
    
    if [ ! -f "$profile_file" ]; then
        echo -e "${RED}❌ Perfil '$profile_name' no encontrado${NC}"
        return 1
    fi
    
    echo -e "${YELLOW}¿Eliminar perfil '$profile_name'? (s/N)${NC}"
    read -r response
    if [[ "$response" =~ ^[Ss]$ ]]; then
        rm -f "$profile_file"
        echo -e "${GREEN}✅ Perfil '$profile_name' eliminado${NC}"
    else
        echo -e "${YELLOW}Eliminación cancelada${NC}"
    fi
}

# Función para mostrar contenido de un perfil
show_profile() {
    local profile_name="$1"
    
    if [ -z "$profile_name" ]; then
        echo -e "${YELLOW}Nombre del perfil a mostrar:${NC}"
        read -r profile_name
    fi
    
    local extensions=($(get_profile_extensions "$profile_name"))
    
    if [ ${#extensions[@]} -eq 0 ]; then
        echo -e "${RED}❌ Perfil '$profile_name' no encontrado${NC}"
        return 1
    fi
    
    echo -e "${BLUE}📋 Contenido del perfil '$profile_name' (${#extensions[@]} extensiones):${NC}"
    echo ""
    
    for ext in "${extensions[@]}"; do
        echo -e "  ${GREEN}•${NC} $ext"
    done
    echo ""
}

# Función para mostrar ayuda
show_help() {
    echo "Profiles Manager - Gestión de perfiles de extensiones"
    echo ""
    echo "Uso: $0 <comando> [opciones]"
    echo ""
    echo "Comandos disponibles:"
    echo "  list                       Listar perfiles disponibles"
    echo "  show <perfil>             Mostrar contenido de un perfil"
    echo "  apply <perfil> <editor>   Aplicar perfil a un editor"
    echo "  create <nombre> [editor]  Crear perfil personalizado"
    echo "  delete <nombre>           Eliminar perfil personalizado"
    echo ""
    echo "Perfiles predefinidos:"
    echo "  frontend, backend, fullstack, datascience, devops, ai, mobile, minimal"
    echo ""
    echo "Editores soportados:"
    echo "  vscode, vscode-insiders, antigravity, cursor, trae, windsurf, kiro"
    echo ""
    echo "Ejemplos:"
    echo "  $0 list"
    echo "  $0 apply frontend vscode"
    echo "  $0 create my-profile vscode"
    echo "  $0 show datascience"
}

# =============================================================================
# FUNCIÓN PRINCIPAL
# =============================================================================

main() {
    if [ $# -eq 0 ]; then
        show_banner
        list_profiles
        echo ""
        show_help
        return 0
    fi
    
    show_banner
    
    case $1 in
        "list")
            list_profiles
            ;;
        "show")
            show_profile "$2"
            ;;
        "apply")
            if [ $# -lt 3 ]; then
                echo -e "${RED}❌ Uso: $0 apply <perfil> <editor>${NC}"
                return 1
            fi
            apply_profile "$2" "$3"
            ;;
        "create")
            create_custom_profile "$2" "$3"
            ;;
        "delete")
            delete_profile "$2"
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