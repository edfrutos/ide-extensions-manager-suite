#!/bin/bash

# =============================================================================
# IDE Extensions Manager - Configuraciones IDEs AI
# =============================================================================
# Propósito: Gestionar configuraciones específicas de IDEs AI-nativos
# Autor: Generado por Warp AI
# Fecha: 2025-12-26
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
AI_CONFIG_DIR="$HOME/.ide_extensions_manager/ai_configs"

# Cargar configuración
source "$CURRENT_DIR/config.sh" 2>/dev/null || {
    echo -e "${RED}❌ Error: No se puede cargar config.sh${NC}"
    exit 1
}

# =============================================================================
# RUTAS DE CONFIGURACIÓN PARA IDEs AI
# =============================================================================

# Función para obtener rutas de configuración de IDEs AI
get_ai_ide_config_paths() {
    local ide="$1"
    
    case $ide in
        "trae")
            echo "config_dir=$HOME/.config/trae"
            echo "prompts_dir=$HOME/.config/trae/prompts"
            echo "steering_files=$HOME/.config/trae/steering"
            echo "agents_config=$HOME/.config/trae/agents.json"
            echo "workspace_config=$HOME/.config/trae/workspace.json"
            ;;
        "windsurf")
            echo "config_dir=$HOME/.config/windsurf"
            echo "prompts_dir=$HOME/.config/windsurf/prompts"
            echo "cascades_config=$HOME/.config/windsurf/cascades.json"
            echo "flows_config=$HOME/.config/windsurf/flows.json"
            echo "ai_settings=$HOME/.config/windsurf/ai-settings.json"
            ;;
        "kiro")
            echo "config_dir=$HOME/.config/kiro"
            echo "specs_dir=$HOME/.config/kiro/specs"
            echo "templates_dir=$HOME/.config/kiro/templates"
            echo "kiro_config=$HOME/.config/kiro/kiro.json"
            echo "project_specs=$HOME/.config/kiro/project-specs.json"
            ;;
        *)
            echo ""
            return 1
            ;;
    esac
}

# =============================================================================
# FUNCIONES DE UTILIDAD
# =============================================================================

# Función para mostrar banner
show_banner() {
    echo -e "${MAGENTA}"
    echo "=================================================================="
    echo "       🤖 IDE Extensions Manager - Configuraciones IDEs AI"
    echo "=================================================================="
    echo -e "${NC}"
    echo -e "${CYAN}Gestiona configuraciones específicas de IDEs AI-nativos${NC}"
    echo ""
}

# Función para crear directorios de configuración
setup_ai_config_dirs() {
    mkdir -p "$AI_CONFIG_DIR"
    
    # Crear subdirectorios para cada IDE AI
    for ide in trae windsurf kiro; do
        mkdir -p "$AI_CONFIG_DIR/$ide"
        mkdir -p "$AI_CONFIG_DIR/$ide/prompts"
        mkdir -p "$AI_CONFIG_DIR/$ide/templates"
        mkdir -p "$AI_CONFIG_DIR/$ide/backups"
    done
    
    echo -e "${GREEN}✅ Directorios de configuración AI creados${NC}"
}

# Función para detectar IDEs AI instalados
detect_ai_ides() {
    echo -e "${BLUE}🔍 Detectando IDEs AI instalados...${NC}"
    echo ""
    
    local found_any=false
    
    # Trae AI
    if command -v trae &> /dev/null; then
        echo -e "${GREEN}✅ Trae AI detectado${NC}"
        local trae_version=$(trae --version 2>/dev/null | head -n1 || echo "versión desconocida")
        echo -e "   ${CYAN}Versión: $trae_version${NC}"
        
        # Verificar configuraciones existentes
        local config_paths=$(get_ai_ide_config_paths "trae")
        local config_count=0
        while IFS='=' read -r key path; do
            if [ -e "$path" ]; then
                ((config_count++))
            fi
        done <<< "$config_paths"
        echo -e "   ${CYAN}Configuraciones encontradas: $config_count${NC}"
        found_any=true
    else
        echo -e "${RED}❌ Trae AI no detectado${NC}"
    fi
    
    # Windsurf
    if command -v windsurf &> /dev/null; then
        echo -e "${GREEN}✅ Windsurf detectado${NC}"
        local windsurf_version=$(windsurf --version 2>/dev/null | head -n1 || echo "versión desconocida")
        echo -e "   ${CYAN}Versión: $windsurf_version${NC}"
        
        # Verificar configuraciones existentes
        local config_paths=$(get_ai_ide_config_paths "windsurf")
        local config_count=0
        while IFS='=' read -r key path; do
            if [ -e "$path" ]; then
                ((config_count++))
            fi
        done <<< "$config_paths"
        echo -e "   ${CYAN}Configuraciones encontradas: $config_count${NC}"
        found_any=true
    else
        echo -e "${RED}❌ Windsurf no detectado${NC}"
    fi
    
    # Kiro AI
    if command -v kiro &> /dev/null; then
        echo -e "${GREEN}✅ Kiro AI detectado${NC}"
        local kiro_version=$(kiro --version 2>/dev/null | head -n1 || echo "versión desconocida")
        echo -e "   ${CYAN}Versión: $kiro_version${NC}"
        
        # Verificar configuraciones existentes
        local config_paths=$(get_ai_ide_config_paths "kiro")
        local config_count=0
        while IFS='=' read -r key path; do
            if [ -e "$path" ]; then
                ((config_count++))
            fi
        done <<< "$config_paths"
        echo -e "   ${CYAN}Configuraciones encontradas: $config_count${NC}"
        found_any=true
    else
        echo -e "${RED}❌ Kiro AI no detectado${NC}"
    fi
    
    echo ""
    
    if [ "$found_any" = false ]; then
        echo -e "${YELLOW}⚠️  No se detectaron IDEs AI instalados${NC}"
        echo -e "${CYAN}💡 Considera instalar: Trae AI, Windsurf, o Kiro AI${NC}"
    fi
}

# =============================================================================
# FUNCIONES DE BACKUP
# =============================================================================

# Función para hacer backup de configuraciones AI
backup_ai_configs() {
    local ide="$1"
    local backup_timestamp=$(date +%Y%m%d_%H%M%S)
    
    if [ -z "$ide" ]; then
        echo -e "${YELLOW}¿Backup de cuál IDE AI?${NC}"
        echo -e "${GREEN}1.${NC} Trae AI"
        echo -e "${GREEN}2.${NC} Windsurf"
        echo -e "${GREEN}3.${NC} Kiro AI"
        echo -e "${GREEN}4.${NC} Todos"
        read -p "Selecciona [1-4]: " -r ide_choice
        
        case $ide_choice in
            1) ide="trae" ;;
            2) ide="windsurf" ;;
            3) ide="kiro" ;;
            4) ide="all" ;;
            *) echo -e "${RED}❌ Opción inválida${NC}"; return 1 ;;
        esac
    fi
    
    setup_ai_config_dirs
    
    if [ "$ide" = "all" ]; then
        echo -e "${BLUE}📦 Haciendo backup de todos los IDEs AI...${NC}"
        for ai_ide in trae windsurf kiro; do
            backup_single_ai_ide "$ai_ide" "$backup_timestamp"
        done
    else
        backup_single_ai_ide "$ide" "$backup_timestamp"
    fi
    
    echo -e "${GREEN}✅ Backup completado${NC}"
}

# Función para hacer backup de un IDE AI específico
backup_single_ai_ide() {
    local ide="$1"
    local timestamp="$2"
    
    if ! command -v "$ide" &> /dev/null; then
        echo -e "${YELLOW}⚠️  $ide no está instalado, saltando...${NC}"
        return 0
    fi
    
    echo -e "${CYAN}📦 Backing up $ide...${NC}"
    
    local backup_dir="$AI_CONFIG_DIR/$ide/backups/$timestamp"
    mkdir -p "$backup_dir"
    
    local config_paths=$(get_ai_ide_config_paths "$ide")
    local backed_up=0
    
    while IFS='=' read -r key path; do
        if [ -e "$path" ]; then
            local dest_name="$key"
            
            if [ -f "$path" ]; then
                cp "$path" "$backup_dir/$dest_name"
                echo -e "   ${GREEN}✅${NC} $(basename "$path")"
            elif [ -d "$path" ]; then
                cp -r "$path" "$backup_dir/$dest_name"
                local file_count=$(find "$path" -type f | wc -l)
                echo -e "   ${GREEN}✅${NC} $(basename "$path")/ ($file_count archivos)"
            fi
            ((backed_up++))
        fi
    done <<< "$config_paths"
    
    if [ $backed_up -eq 0 ]; then
        echo -e "   ${YELLOW}⚠️  No se encontraron configuraciones para $ide${NC}"
        rmdir "$backup_dir" 2>/dev/null
    else
        echo -e "   ${GREEN}✅ $ide: $backed_up elementos respaldados${NC}"
        echo -e "   ${CYAN}📁 Ubicación: $backup_dir${NC}"
    fi
}

# =============================================================================
# PLANTILLAS Y CONFIGURACIONES PREDEFINIDAS
# =============================================================================

# Función para crear plantillas predefinidas
create_ai_templates() {
    local ide="$1"
    
    if [ -z "$ide" ]; then
        echo -e "${YELLOW}¿Para cuál IDE AI crear plantillas?${NC}"
        echo -e "${GREEN}1.${NC} Trae AI"
        echo -e "${GREEN}2.${NC} Windsurf"
        echo -e "${GREEN}3.${NC} Kiro AI"
        read -p "Selecciona [1-3]: " -r ide_choice
        
        case $ide_choice in
            1) ide="trae" ;;
            2) ide="windsurf" ;;
            3) ide="kiro" ;;
            *) echo -e "${RED}❌ Opción inválida${NC}"; return 1 ;;
        esac
    fi
    
    setup_ai_config_dirs
    
    case $ide in
        "trae")
            create_trae_templates
            ;;
        "windsurf")
            create_windsurf_templates
            ;;
        "kiro")
            create_kiro_templates
            ;;
        *)
            echo -e "${RED}❌ IDE no soportado: $ide${NC}"
            return 1
            ;;
    esac
}

# Función para crear plantillas de Trae AI
create_trae_templates() {
    echo -e "${BLUE}🎨 Creando plantillas para Trae AI...${NC}"
    
    local templates_dir="$AI_CONFIG_DIR/trae/templates"
    
    # Prompt para desarrollo web
    cat > "$templates_dir/web-development.md" << 'EOF'
# Trae AI - Web Development Prompt

Eres un experto desarrollador full-stack especializado en tecnologías web modernas.

## Contexto
- Stack preferido: React/Next.js, TypeScript, Tailwind CSS
- Backend: Node.js, Express, PostgreSQL
- Herramientas: ESLint, Prettier, Vitest

## Instrucciones
1. Siempre escribe código TypeScript con tipos explícitos
2. Usa componentes funcionales con hooks
3. Implementa responsive design con Tailwind
4. Incluye manejo de errores apropiado
5. Escribe tests unitarios cuando sea necesario

## Estilo de código
- Nombres descriptivos en camelCase
- Componentes en PascalCase
- Comentarios JSDoc para funciones complejas
EOF
    
    # Prompt para Python/Data Science
    cat > "$templates_dir/python-datascience.md" << 'EOF'
# Trae AI - Python Data Science Prompt

Eres un científico de datos experto en Python y análisis de datos.

## Contexto
- Stack: Python, pandas, numpy, matplotlib, seaborn
- ML: scikit-learn, TensorFlow/PyTorch
- Notebooks: Jupyter, análisis exploratorio

## Instrucciones
1. Usa pandas para manipulación de datos
2. Incluye visualizaciones con matplotlib/seaborn
3. Documenta el proceso de análisis
4. Valida datos antes del procesamiento
5. Usa type hints en Python 3.8+

## Best Practices
- Nombres descriptivos para variables
- Modulariza código en funciones
- Incluye docstrings con ejemplos
EOF
    
    # Configuración de agentes
    cat > "$templates_dir/agents-config.json" << 'EOF'
{
  "agents": [
    {
      "name": "web-developer",
      "prompt_file": "web-development.md",
      "temperature": 0.1,
      "model": "claude-3-sonnet",
      "max_tokens": 4000
    },
    {
      "name": "data-scientist",
      "prompt_file": "python-datascience.md", 
      "temperature": 0.2,
      "model": "gpt-4",
      "max_tokens": 4000
    }
  ]
}
EOF
    
    echo -e "${GREEN}✅ Plantillas de Trae AI creadas en $templates_dir${NC}"
}

# Función para crear plantillas de Windsurf
create_windsurf_templates() {
    echo -e "${BLUE}🎨 Creando plantillas para Windsurf...${NC}"
    
    local templates_dir="$AI_CONFIG_DIR/windsurf/templates"
    
    # Configuración de flujos
    cat > "$templates_dir/development-flows.json" << 'EOF'
{
  "flows": [
    {
      "name": "code-review",
      "description": "Flujo de revisión de código automatizada",
      "steps": [
        {
          "type": "analyze",
          "focus": ["security", "performance", "best-practices"]
        },
        {
          "type": "suggest",
          "improvements": true
        },
        {
          "type": "document",
          "generate_comments": true
        }
      ]
    },
    {
      "name": "bug-fix",
      "description": "Flujo para identificar y corregir bugs",
      "steps": [
        {
          "type": "identify",
          "scan_errors": true
        },
        {
          "type": "analyze",
          "root_cause": true
        },
        {
          "type": "fix",
          "generate_tests": true
        }
      ]
    }
  ]
}
EOF
    
    # Configuración de cascadas
    cat > "$templates_dir/cascades-config.json" << 'EOF'
{
  "cascades": [
    {
      "name": "full-stack-setup",
      "description": "Setup completo de aplicación full-stack",
      "triggers": ["new-project"],
      "actions": [
        "create-frontend-structure",
        "setup-backend-api",
        "configure-database",
        "setup-testing",
        "create-deployment-config"
      ]
    },
    {
      "name": "feature-development",
      "description": "Desarrollo completo de nueva feature",
      "triggers": ["feature-request"],
      "actions": [
        "analyze-requirements",
        "design-architecture",
        "implement-backend",
        "implement-frontend",
        "write-tests",
        "update-documentation"
      ]
    }
  ]
}
EOF
    
    echo -e "${GREEN}✅ Plantillas de Windsurf creadas en $templates_dir${NC}"
}

# Función para crear plantillas de Kiro AI
create_kiro_templates() {
    echo -e "${BLUE}🎨 Creando plantillas para Kiro AI...${NC}"
    
    local templates_dir="$AI_CONFIG_DIR/kiro/templates"
    
    # Especificación de proyecto web
    cat > "$templates_dir/web-app-spec.json" << 'EOF'
{
  "project": {
    "name": "Modern Web Application",
    "type": "web-app",
    "description": "Aplicación web moderna con stack full-stack"
  },
  "architecture": {
    "frontend": {
      "framework": "React",
      "language": "TypeScript",
      "styling": "Tailwind CSS",
      "state_management": "Zustand",
      "routing": "React Router"
    },
    "backend": {
      "runtime": "Node.js",
      "framework": "Express",
      "database": "PostgreSQL",
      "auth": "JWT",
      "api": "REST"
    }
  },
  "features": [
    "user-authentication",
    "responsive-design",
    "real-time-updates",
    "data-persistence",
    "error-handling"
  ],
  "requirements": {
    "performance": "< 3s page load",
    "accessibility": "WCAG 2.1 AA",
    "browser_support": ["Chrome", "Firefox", "Safari"],
    "mobile": "responsive"
  }
}
EOF
    
    # Especificación de API
    cat > "$templates_dir/api-spec.json" << 'EOF'
{
  "api": {
    "name": "RESTful API Service",
    "version": "1.0.0",
    "description": "API service with CRUD operations"
  },
  "endpoints": [
    {
      "path": "/api/users",
      "methods": ["GET", "POST"],
      "auth_required": true,
      "rate_limit": "100/hour"
    },
    {
      "path": "/api/users/:id",
      "methods": ["GET", "PUT", "DELETE"],
      "auth_required": true,
      "rate_limit": "200/hour"
    }
  ],
  "middleware": [
    "cors",
    "helmet",
    "rate-limiter",
    "auth-validator",
    "error-handler"
  ],
  "database": {
    "type": "PostgreSQL",
    "migrations": true,
    "seeders": true,
    "backup_strategy": "daily"
  }
}
EOF
    
    echo -e "${GREEN}✅ Plantillas de Kiro AI creadas en $templates_dir${NC}"
}

# =============================================================================
# FUNCIONES DE SINCRONIZACIÓN
# =============================================================================

# Función para sincronizar configuraciones entre proyectos
sync_ai_configs() {
    local source_project="$1"
    local target_project="$2"
    
    if [ -z "$source_project" ] || [ -z "$target_project" ]; then
        echo -e "${YELLOW}Sincronización de configuraciones AI entre proyectos${NC}"
        echo ""
        read -p "Proyecto origen: " -r source_project
        read -p "Proyecto destino: " -r target_project
    fi
    
    if [ ! -d "$source_project" ]; then
        echo -e "${RED}❌ Proyecto origen no existe: $source_project${NC}"
        return 1
    fi
    
    if [ ! -d "$target_project" ]; then
        echo -e "${RED}❌ Proyecto destino no existe: $target_project${NC}"
        return 1
    fi
    
    echo -e "${BLUE}🔄 Sincronizando configuraciones AI...${NC}"
    echo -e "${CYAN}Origen: $source_project${NC}"
    echo -e "${CYAN}Destino: $target_project${NC}"
    echo ""
    
    local synced=0
    
    # Sincronizar configuraciones de Trae AI
    if [ -d "$source_project/.trae" ] && command -v trae &> /dev/null; then
        echo -e "${CYAN}📋 Sincronizando Trae AI...${NC}"
        cp -r "$source_project/.trae"/* "$target_project/.trae/" 2>/dev/null && {
            echo -e "   ${GREEN}✅ Trae AI configurado${NC}"
            ((synced++))
        }
    fi
    
    # Sincronizar configuraciones de Windsurf
    if [ -d "$source_project/.windsurf" ] && command -v windsurf &> /dev/null; then
        echo -e "${CYAN}🌊 Sincronizando Windsurf...${NC}"
        cp -r "$source_project/.windsurf"/* "$target_project/.windsurf/" 2>/dev/null && {
            echo -e "   ${GREEN}✅ Windsurf configurado${NC}"
            ((synced++))
        }
    fi
    
    # Sincronizar configuraciones de Kiro AI
    if [ -d "$source_project/.kiro" ] && command -v kiro &> /dev/null; then
        echo -e "${CYAN}🎯 Sincronizando Kiro AI...${NC}"
        cp -r "$source_project/.kiro"/* "$target_project/.kiro/" 2>/dev/null && {
            echo -e "   ${GREEN}✅ Kiro AI configurado${NC}"
            ((synced++))
        }
    fi
    
    echo ""
    if [ $synced -eq 0 ]; then
        echo -e "${YELLOW}⚠️  No se encontraron configuraciones AI para sincronizar${NC}"
    else
        echo -e "${GREEN}✅ $synced configuraciones AI sincronizadas${NC}"
    fi
}

# =============================================================================
# FUNCIONES DE GESTIÓN
# =============================================================================

# Función para mostrar estado de IDEs AI
show_ai_status() {
    echo -e "${BLUE}📊 Estado de IDEs AI${NC}"
    echo ""
    
    detect_ai_ides
    
    # Mostrar plantillas disponibles
    echo -e "${BLUE}🎨 Plantillas disponibles:${NC}"
    for ide in trae windsurf kiro; do
        local templates_dir="$AI_CONFIG_DIR/$ide/templates"
        if [ -d "$templates_dir" ]; then
            local template_count=$(find "$templates_dir" -type f | wc -l)
            if [ $template_count -gt 0 ]; then
                echo -e "   ${GREEN}$ide:${NC} $template_count plantillas"
            fi
        fi
    done
    echo ""
    
    # Mostrar backups disponibles
    echo -e "${BLUE}💾 Backups disponibles:${NC}"
    for ide in trae windsurf kiro; do
        local backups_dir="$AI_CONFIG_DIR/$ide/backups"
        if [ -d "$backups_dir" ]; then
            local backup_count=$(find "$backups_dir" -mindepth 1 -maxdepth 1 -type d | wc -l)
            if [ $backup_count -gt 0 ]; then
                local latest_backup=$(find "$backups_dir" -mindepth 1 -maxdepth 1 -type d | sort | tail -n1)
                echo -e "   ${GREEN}$ide:${NC} $backup_count backups (último: $(basename "$latest_backup"))"
            fi
        fi
    done
}

# Función para mostrar ayuda
show_help() {
    echo "AI IDEs Config - Gestión de configuraciones para IDEs AI"
    echo ""
    echo "Uso: $0 <comando> [opciones]"
    echo ""
    echo "Comandos disponibles:"
    echo "  detect           Detectar IDEs AI instalados"
    echo "  status           Mostrar estado de IDEs AI"
    echo "  backup [ide]     Hacer backup de configuraciones"
    echo "  templates [ide]  Crear plantillas predefinidas"
    echo "  sync <src> <dst> Sincronizar configuraciones entre proyectos"
    echo ""
    echo "IDEs soportados: trae, windsurf, kiro"
    echo ""
    echo "Ejemplos:"
    echo "  $0 detect               # Detectar IDEs AI"
    echo "  $0 backup trae          # Backup de Trae AI"
    echo "  $0 templates windsurf   # Crear plantillas Windsurf"
    echo "  $0 sync ./proj1 ./proj2 # Sincronizar configuraciones"
}

# =============================================================================
# FUNCIÓN PRINCIPAL
# =============================================================================

main() {
    if [ $# -eq 0 ]; then
        show_banner
        show_ai_status
        echo ""
        show_help
        return 0
    fi
    
    show_banner
    
    case $1 in
        "detect")
            detect_ai_ides
            ;;
        "status")
            show_ai_status
            ;;
        "backup")
            backup_ai_configs "$2"
            ;;
        "templates")
            create_ai_templates "$2"
            ;;
        "sync")
            if [ $# -lt 3 ]; then
                sync_ai_configs
            else
                sync_ai_configs "$2" "$3"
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