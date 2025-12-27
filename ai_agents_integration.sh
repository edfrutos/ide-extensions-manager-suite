#!/bin/bash

# =============================================================================
# IDE Extensions Manager - Integración con Agentes AI Nativos
# =============================================================================
# Propósito: Crear hooks e integraciones para trabajar con agentes AI de cada IDE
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
HOOKS_DIR="$HOME/.ide_extensions_manager/ai_hooks"
AGENTS_CONFIG="$HOME/.ide_extensions_manager/agents.conf"

# Cargar configuración
source "$CURRENT_DIR/config.sh" 2>/dev/null || {
    echo -e "${RED}❌ Error: No se puede cargar config.sh${NC}"
    exit 1
}

# =============================================================================
# DEFINICIÓN DE AGENTES AI POR IDE
# =============================================================================

# Función para obtener información de agentes AI
get_ai_agent_info() {
    local ide="$1"
    
    case $ide in
        "trae")
            echo "name=Trae_AI_Agent"
            echo "type=autonomous_agent"
            echo "capabilities=code_generation,refactoring,debugging,documentation"
            echo "api_endpoint=http://localhost:8080/api/agent"
            echo "config_file=$HOME/.config/trae/agent.json"
            echo "log_file=$HOME/.config/trae/agent.log"
            ;;
        "windsurf")
            echo "name=Windsurf_Cascade_Agent"
            echo "type=workflow_agent"
            echo "capabilities=project_scaffolding,feature_development,testing,deployment"
            echo "api_endpoint=http://localhost:3000/windsurf/agent"
            echo "config_file=$HOME/.config/windsurf/cascade-agent.json"
            echo "log_file=$HOME/.config/windsurf/cascade.log"
            ;;
        "kiro")
            echo "name=Kiro_Spec_Agent"
            echo "type=specification_agent"
            echo "capabilities=requirement_analysis,architecture_design,code_generation"
            echo "api_endpoint=http://localhost:9000/kiro/agent"
            echo "config_file=$HOME/.config/kiro/spec-agent.json"
            echo "log_file=$HOME/.config/kiro/agent.log"
            ;;
        "cursor")
            echo "name=Cursor_Copilot_Agent"
            echo "type=copilot_agent"
            echo "capabilities=code_completion,chat_assistance,code_explanation"
            echo "api_endpoint=internal"
            echo "config_file=$HOME/.cursor/copilot.json"
            echo "log_file=$HOME/.cursor/copilot.log"
            ;;
        *)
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
    echo "      🧠 IDE Extensions Manager - Integración Agentes AI"
    echo "=================================================================="
    echo -e "${NC}"
    echo -e "${CYAN}Hooks e integraciones para agentes AI nativos de IDEs${NC}"
    echo ""
}

# Función para crear directorios de hooks
setup_hooks_dirs() {
    mkdir -p "$HOOKS_DIR"
    mkdir -p "$HOOKS_DIR/pre-hooks"
    mkdir -p "$HOOKS_DIR/post-hooks"
    mkdir -p "$HOOKS_DIR/event-handlers"
    mkdir -p "$HOOKS_DIR/templates"
    
    for ide in trae windsurf kiro cursor; do
        mkdir -p "$HOOKS_DIR/$ide"
    done
    
    echo -e "${GREEN}✅ Directorios de hooks creados${NC}"
}

# =============================================================================
# FUNCIONES DE DETECCIÓN DE AGENTES
# =============================================================================

# Función para detectar agentes AI activos
detect_active_agents() {
    echo -e "${BLUE}🔍 Detectando agentes AI activos...${NC}"
    echo ""
    
    local found_any=false
    
    # Trae AI Agent
    if command -v trae &> /dev/null; then
        echo -e "${GREEN}🤖 Trae AI detectado${NC}"
        
        # Verificar si el agente está corriendo
        if pgrep -f "trae.*agent" > /dev/null 2>&1; then
            echo -e "   ${GREEN}✅ Agente activo${NC}"
            local pid=$(pgrep -f "trae.*agent" | head -n1)
            echo -e "   ${CYAN}PID: $pid${NC}"
        else
            echo -e "   ${YELLOW}⚠️  Agente inactivo${NC}"
        fi
        
        # Verificar configuración del agente
        local agent_info=$(get_ai_agent_info "trae")
        local config_file=$(echo "$agent_info" | grep "config_file=" | cut -d'=' -f2)
        if [ -f "$config_file" ]; then
            echo -e "   ${CYAN}Configuración: Encontrada${NC}"
        else
            echo -e "   ${YELLOW}Configuración: No encontrada${NC}"
        fi
        
        found_any=true
    fi
    
    # Windsurf Cascade Agent
    if command -v windsurf &> /dev/null; then
        echo -e "${GREEN}🌊 Windsurf detectado${NC}"
        
        # Verificar proceso de Windsurf
        if pgrep -f "windsurf" > /dev/null 2>&1; then
            echo -e "   ${GREEN}✅ IDE activo${NC}"
            
            # Verificar si hay cascades corriendo
            local cascade_count=0
            if [ -f "$HOME/.config/windsurf/active-cascades.json" ]; then
                cascade_count=$(jq '.active_cascades | length' "$HOME/.config/windsurf/active-cascades.json" 2>/dev/null || echo "0")
            fi
            echo -e "   ${CYAN}Cascades activos: $cascade_count${NC}"
        else
            echo -e "   ${YELLOW}⚠️  IDE inactivo${NC}"
        fi
        
        found_any=true
    fi
    
    # Kiro Spec Agent
    if command -v kiro &> /dev/null; then
        echo -e "${GREEN}🎯 Kiro AI detectado${NC}"
        
        # Verificar proceso de Kiro
        if pgrep -f "kiro" > /dev/null 2>&1; then
            echo -e "   ${GREEN}✅ IDE activo${NC}"
            
            # Verificar specs activos
            if [ -d "$HOME/.config/kiro/active-specs" ]; then
                local spec_count=$(find "$HOME/.config/kiro/active-specs" -name "*.json" | wc -l)
                echo -e "   ${CYAN}Specs activos: $spec_count${NC}"
            fi
        else
            echo -e "   ${YELLOW}⚠️  IDE inactivo${NC}"
        fi
        
        found_any=true
    fi
    
    # Cursor Copilot
    if command -v cursor &> /dev/null; then
        echo -e "${GREEN}🔮 Cursor detectado${NC}"
        
        # Verificar proceso de Cursor
        if pgrep -f "cursor" > /dev/null 2>&1; then
            echo -e "   ${GREEN}✅ IDE activo${NC}"
            
            # Verificar si Copilot está habilitado
            local copilot_config="$HOME/.cursor/User/settings.json"
            if [ -f "$copilot_config" ]; then
                if grep -q '"github.copilot.enable": true' "$copilot_config" 2>/dev/null; then
                    echo -e "   ${GREEN}✅ Copilot habilitado${NC}"
                else
                    echo -e "   ${YELLOW}⚠️  Copilot no habilitado${NC}"
                fi
            fi
        else
            echo -e "   ${YELLOW}⚠️  IDE inactivo${NC}"
        fi
        
        found_any=true
    fi
    
    echo ""
    
    if [ "$found_any" = false ]; then
        echo -e "${YELLOW}⚠️  No se detectaron IDEs con agentes AI${NC}"
    fi
}

# =============================================================================
# FUNCIONES DE HOOKS
# =============================================================================

# Función para crear hooks predefinidos
create_ai_hooks() {
    local ide="$1"
    
    if [ -z "$ide" ]; then
        echo -e "${YELLOW}¿Para cuál IDE crear hooks?${NC}"
        echo -e "${GREEN}1.${NC} Trae AI"
        echo -e "${GREEN}2.${NC} Windsurf"
        echo -e "${GREEN}3.${NC} Kiro AI"
        echo -e "${GREEN}4.${NC} Cursor"
        echo -e "${GREEN}5.${NC} Todos"
        read -p "Selecciona [1-5]: " -r ide_choice
        
        case $ide_choice in
            1) ide="trae" ;;
            2) ide="windsurf" ;;
            3) ide="kiro" ;;
            4) ide="cursor" ;;
            5) ide="all" ;;
            *) echo -e "${RED}❌ Opción inválida${NC}"; return 1 ;;
        esac
    fi
    
    setup_hooks_dirs
    
    if [ "$ide" = "all" ]; then
        for ai_ide in trae windsurf kiro cursor; do
            create_hooks_for_ide "$ai_ide"
        done
    else
        create_hooks_for_ide "$ide"
    fi
    
    echo -e "${GREEN}✅ Hooks creados exitosamente${NC}"
}

# Función para crear hooks específicos para un IDE
create_hooks_for_ide() {
    local ide="$1"
    
    echo -e "${CYAN}🔗 Creando hooks para $ide...${NC}"
    
    local ide_hooks_dir="$HOOKS_DIR/$ide"
    
    case $ide in
        "trae")
            create_trae_hooks "$ide_hooks_dir"
            ;;
        "windsurf")
            create_windsurf_hooks "$ide_hooks_dir"
            ;;
        "kiro")
            create_kiro_hooks "$ide_hooks_dir"
            ;;
        "cursor")
            create_cursor_hooks "$ide_hooks_dir"
            ;;
    esac
    
    echo -e "   ${GREEN}✅ Hooks de $ide creados${NC}"
}

# Función para crear hooks de Trae AI
create_trae_hooks() {
    local hooks_dir="$1"
    
    # Hook pre-generación de código
    cat > "$hooks_dir/pre-code-generation.sh" << 'EOF'
#!/bin/bash
# Pre-hook para generación de código en Trae AI

echo "🔄 Pre-procesando solicitud de generación de código..."

# Validar contexto del proyecto
if [ -f "package.json" ]; then
    echo "📦 Proyecto Node.js detectado"
    # Analizar dependencias
    npm list --depth=0 2>/dev/null | grep -E "(react|vue|angular|svelte)" && echo "⚛️  Framework frontend detectado"
fi

if [ -f "requirements.txt" ] || [ -f "pyproject.toml" ]; then
    echo "🐍 Proyecto Python detectado"
fi

# Preparar contexto para el agente
export TRAE_PROJECT_TYPE=$(detect_project_type)
export TRAE_CONTEXT_PATH=$(pwd)

echo "✅ Contexto preparado para Trae AI Agent"
EOF
    
    # Hook post-generación de código
    cat > "$hooks_dir/post-code-generation.sh" << 'EOF'
#!/bin/bash
# Post-hook para después de generación de código en Trae AI

echo "🔍 Post-procesando código generado..."

# Ejecutar linting si está disponible
if [ -f ".eslintrc.js" ] || [ -f ".eslintrc.json" ]; then
    echo "🔧 Ejecutando ESLint..."
    npm run lint 2>/dev/null || eslint . --fix 2>/dev/null
fi

if [ -f "pyproject.toml" ] && command -v ruff &> /dev/null; then
    echo "🔧 Ejecutando Ruff (Python)..."
    ruff check . --fix
fi

# Ejecutar tests automáticamente
if [ -f "package.json" ] && grep -q '"test"' package.json; then
    echo "🧪 Ejecutando tests..."
    npm test 2>/dev/null
fi

echo "✅ Post-procesamiento completado"
EOF
    
    # Event handler para cambios de archivos
    cat > "$hooks_dir/file-change-handler.sh" << 'EOF'
#!/bin/bash
# Handler para cambios de archivos en Trae AI

FILE_PATH="$1"
CHANGE_TYPE="$2"

echo "📝 Archivo modificado: $FILE_PATH ($CHANGE_TYPE)"

# Notificar al agente de Trae sobre el cambio
if command -v curl &> /dev/null; then
    curl -s -X POST "http://localhost:8080/api/agent/file-changed" \
        -H "Content-Type: application/json" \
        -d "{\"file\": \"$FILE_PATH\", \"type\": \"$CHANGE_TYPE\"}" \
        2>/dev/null
fi
EOF
    
    chmod +x "$hooks_dir"/*.sh
}

# Función para crear hooks de Windsurf
create_windsurf_hooks() {
    local hooks_dir="$1"
    
    # Hook para iniciar cascade
    cat > "$hooks_dir/cascade-start.sh" << 'EOF'
#!/bin/bash
# Hook para iniciar cascade en Windsurf

CASCADE_NAME="$1"
PROJECT_PATH="${2:-$(pwd)}"

echo "🌊 Iniciando cascade: $CASCADE_NAME"
echo "📁 Proyecto: $PROJECT_PATH"

# Preparar entorno para cascade
export WINDSURF_CASCADE_NAME="$CASCADE_NAME"
export WINDSURF_PROJECT_PATH="$PROJECT_PATH"

# Crear directorio temporal para el cascade
mkdir -p "/tmp/windsurf-cascade-$CASCADE_NAME"

# Notificar inicio
if [ -f "$HOME/.config/windsurf/webhook.json" ]; then
    WEBHOOK_URL=$(jq -r '.webhook_url' "$HOME/.config/windsurf/webhook.json" 2>/dev/null)
    if [ "$WEBHOOK_URL" != "null" ]; then
        curl -s -X POST "$WEBHOOK_URL" \
            -H "Content-Type: application/json" \
            -d "{\"event\": \"cascade_started\", \"cascade\": \"$CASCADE_NAME\"}" \
            2>/dev/null
    fi
fi

echo "✅ Cascade preparado"
EOF
    
    # Hook para finalizar cascade
    cat > "$hooks_dir/cascade-complete.sh" << 'EOF'
#!/bin/bash
# Hook para completar cascade en Windsurf

CASCADE_NAME="$1"
STATUS="$2"

echo "🏁 Cascade completado: $CASCADE_NAME (Status: $STATUS)"

# Limpiar archivos temporales
rm -rf "/tmp/windsurf-cascade-$CASCADE_NAME" 2>/dev/null

# Generar reporte
REPORT_DIR="$HOME/.windsurf/cascade-reports"
mkdir -p "$REPORT_DIR"

cat > "$REPORT_DIR/$CASCADE_NAME-$(date +%Y%m%d_%H%M%S).json" << EOL
{
    "cascade_name": "$CASCADE_NAME",
    "status": "$STATUS",
    "completed_at": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
    "project_path": "$(pwd)"
}
EOL

echo "📊 Reporte generado en $REPORT_DIR"
EOF
    
    chmod +x "$hooks_dir"/*.sh
}

# Función para crear hooks de Kiro AI
create_kiro_hooks() {
    local hooks_dir="$1"
    
    # Hook para análisis de especificaciones
    cat > "$hooks_dir/spec-analysis.sh" << 'EOF'
#!/bin/bash
# Hook para análisis de especificaciones en Kiro AI

SPEC_FILE="$1"

echo "🎯 Analizando especificación: $SPEC_FILE"

if [ ! -f "$SPEC_FILE" ]; then
    echo "❌ Archivo de especificación no encontrado"
    exit 1
fi

# Validar formato JSON
if ! jq empty "$SPEC_FILE" 2>/dev/null; then
    echo "❌ Formato JSON inválido"
    exit 1
fi

# Extraer información clave
PROJECT_NAME=$(jq -r '.project.name // "Unknown"' "$SPEC_FILE")
PROJECT_TYPE=$(jq -r '.project.type // "Unknown"' "$SPEC_FILE")

echo "📋 Proyecto: $PROJECT_NAME"
echo "🏗️  Tipo: $PROJECT_TYPE"

# Preparar entorno
export KIRO_SPEC_FILE="$SPEC_FILE"
export KIRO_PROJECT_NAME="$PROJECT_NAME"
export KIRO_PROJECT_TYPE="$PROJECT_TYPE"

echo "✅ Especificación analizada"
EOF
    
    # Hook para generación de código
    cat > "$hooks_dir/code-generation.sh" << 'EOF'
#!/bin/bash
# Hook para generación de código en Kiro AI

OUTPUT_DIR="$1"
SPEC_FILE="${2:-$KIRO_SPEC_FILE}"

echo "🔨 Generando código desde especificación..."
echo "📁 Directorio de salida: $OUTPUT_DIR"

mkdir -p "$OUTPUT_DIR"

# Crear estructura base según el tipo de proyecto
if [ -n "$KIRO_PROJECT_TYPE" ]; then
    case "$KIRO_PROJECT_TYPE" in
        "web-app")
            mkdir -p "$OUTPUT_DIR/src/components"
            mkdir -p "$OUTPUT_DIR/src/pages"
            mkdir -p "$OUTPUT_DIR/src/utils"
            ;;
        "api")
            mkdir -p "$OUTPUT_DIR/src/routes"
            mkdir -p "$OUTPUT_DIR/src/models"
            mkdir -p "$OUTPUT_DIR/src/middleware"
            ;;
    esac
fi

echo "✅ Estructura de código preparada"
EOF
    
    chmod +x "$hooks_dir"/*.sh
}

# Función para crear hooks de Cursor
create_cursor_hooks() {
    local hooks_dir="$1"
    
    # Hook para interacción con Copilot
    cat > "$hooks_dir/copilot-suggestion.sh" << 'EOF'
#!/bin/bash
# Hook para sugerencias de Copilot en Cursor

CONTEXT="$1"
FILE_TYPE="${2:-$(basename "$PWD")}"

echo "🔮 Procesando sugerencia de Copilot..."
echo "📄 Contexto: $CONTEXT"
echo "📝 Tipo de archivo: $FILE_TYPE"

# Guardar contexto para análisis
CONTEXT_DIR="$HOME/.cursor/contexts"
mkdir -p "$CONTEXT_DIR"

echo "$CONTEXT" > "$CONTEXT_DIR/last-context-$(date +%Y%m%d_%H%M%S).txt"

# Preparar contexto mejorado
export CURSOR_CONTEXT="$CONTEXT"
export CURSOR_FILE_TYPE="$FILE_TYPE"

echo "✅ Contexto preparado para Copilot"
EOF
    
    # Hook para chat con AI
    cat > "$hooks_dir/ai-chat-handler.sh" << 'EOF'
#!/bin/bash
# Hook para manejar chat con AI en Cursor

CHAT_MESSAGE="$1"
CHAT_TYPE="${2:-general}"

echo "💬 Mensaje de chat: $CHAT_MESSAGE"
echo "🏷️  Tipo: $CHAT_TYPE"

# Registrar conversación
CHAT_LOG="$HOME/.cursor/chat-history.log"
echo "[$(date)] [$CHAT_TYPE] $CHAT_MESSAGE" >> "$CHAT_LOG"

# Rotar log si es muy grande
if [ -f "$CHAT_LOG" ] && [ $(wc -l < "$CHAT_LOG") -gt 1000 ]; then
    tail -500 "$CHAT_LOG" > "$CHAT_LOG.tmp"
    mv "$CHAT_LOG.tmp" "$CHAT_LOG"
fi

echo "✅ Chat procesado"
EOF
    
    chmod +x "$hooks_dir"/*.sh
}

# =============================================================================
# FUNCIONES DE INTEGRACIÓN API
# =============================================================================

# Función para probar conectividad con agentes
test_agent_connectivity() {
    echo -e "${BLUE}🔗 Probando conectividad con agentes AI...${NC}"
    echo ""
    
    # Trae AI
    if command -v trae &> /dev/null; then
        echo -e "${CYAN}🤖 Probando Trae AI...${NC}"
        if curl -s --max-time 3 "http://localhost:8080/api/health" > /dev/null 2>&1; then
            echo -e "   ${GREEN}✅ API disponible${NC}"
        else
            echo -e "   ${YELLOW}⚠️  API no disponible${NC}"
        fi
    fi
    
    # Windsurf
    if command -v windsurf &> /dev/null; then
        echo -e "${CYAN}🌊 Probando Windsurf...${NC}"
        if curl -s --max-time 3 "http://localhost:3000/windsurf/status" > /dev/null 2>&1; then
            echo -e "   ${GREEN}✅ API disponible${NC}"
        else
            echo -e "   ${YELLOW}⚠️  API no disponible${NC}"
        fi
    fi
    
    # Kiro AI
    if command -v kiro &> /dev/null; then
        echo -e "${CYAN}🎯 Probando Kiro AI...${NC}"
        if curl -s --max-time 3 "http://localhost:9000/kiro/ping" > /dev/null 2>&1; then
            echo -e "   ${GREEN}✅ API disponible${NC}"
        else
            echo -e "   ${YELLOW}⚠️  API no disponible${NC}"
        fi
    fi
    
    echo ""
}

# Función para invocar agente AI
invoke_ai_agent() {
    local ide="$1"
    local task="$2"
    local context="$3"
    
    if [ -z "$ide" ] || [ -z "$task" ]; then
        echo -e "${RED}❌ Uso: invoke_ai_agent <ide> <task> [context]${NC}"
        return 1
    fi
    
    echo -e "${BLUE}🚀 Invocando agente $ide para tarea: $task${NC}"
    
    case $ide in
        "trae")
            invoke_trae_agent "$task" "$context"
            ;;
        "windsurf")
            invoke_windsurf_agent "$task" "$context"
            ;;
        "kiro")
            invoke_kiro_agent "$task" "$context"
            ;;
        *)
            echo -e "${RED}❌ IDE no soportado: $ide${NC}"
            return 1
            ;;
    esac
}

# Función para invocar agente de Trae AI
invoke_trae_agent() {
    local task="$1"
    local context="$2"
    
    local payload="{\"task\": \"$task\", \"context\": \"$context\", \"timestamp\": \"$(date -u +%Y-%m-%dT%H:%M:%SZ)\"}"
    
    if curl -s -X POST "http://localhost:8080/api/agent/invoke" \
        -H "Content-Type: application/json" \
        -d "$payload" 2>/dev/null; then
        echo -e "${GREEN}✅ Tarea enviada a Trae AI Agent${NC}"
    else
        echo -e "${RED}❌ Error al comunicarse con Trae AI Agent${NC}"
    fi
}

# Función para invocar agente de Windsurf
invoke_windsurf_agent() {
    local task="$1"
    local context="$2"
    
    local cascade_config="{\"name\": \"auto-$task\", \"task\": \"$task\", \"context\": \"$context\"}"
    
    if curl -s -X POST "http://localhost:3000/windsurf/cascade/create" \
        -H "Content-Type: application/json" \
        -d "$cascade_config" 2>/dev/null; then
        echo -e "${GREEN}✅ Cascade creado en Windsurf${NC}"
    else
        echo -e "${RED}❌ Error al crear cascade en Windsurf${NC}"
    fi
}

# Función para invocar agente de Kiro AI
invoke_kiro_agent() {
    local task="$1"
    local context="$2"
    
    local spec_request="{\"task\": \"$task\", \"context\": \"$context\", \"generate_spec\": true}"
    
    if curl -s -X POST "http://localhost:9000/kiro/spec/generate" \
        -H "Content-Type: application/json" \
        -d "$spec_request" 2>/dev/null; then
        echo -e "${GREEN}✅ Especificación solicitada a Kiro AI${NC}"
    else
        echo -e "${RED}❌ Error al comunicarse con Kiro AI${NC}"
    fi
}

# =============================================================================
# FUNCIONES DE CONFIGURACIÓN
# =============================================================================

# Función para configurar integración de agentes
configure_agents_integration() {
    echo -e "${BLUE}⚙️  Configuración de Integración con Agentes AI${NC}"
    echo ""
    
    # Crear archivo de configuración si no existe
    if [ ! -f "$AGENTS_CONFIG" ]; then
        cat > "$AGENTS_CONFIG" << 'EOF'
# Configuración de integración con agentes AI
# Generado por IDE Extensions Manager

# Habilitar integración por IDE
TRAE_INTEGRATION_ENABLED=true
WINDSURF_INTEGRATION_ENABLED=true
KIRO_INTEGRATION_ENABLED=true
CURSOR_INTEGRATION_ENABLED=true

# URLs de API
TRAE_API_URL=http://localhost:8080/api
WINDSURF_API_URL=http://localhost:3000/windsurf
KIRO_API_URL=http://localhost:9000/kiro

# Configuración de hooks
HOOKS_ENABLED=true
AUTO_INVOKE_HOOKS=true
LOG_HOOK_EXECUTION=true

# Configuración de monitoreo
MONITOR_AGENT_HEALTH=true
HEALTH_CHECK_INTERVAL=60
EOF
        echo -e "${GREEN}✅ Archivo de configuración creado${NC}"
    fi
    
    echo -e "${CYAN}Configuración actual:${NC}"
    cat "$AGENTS_CONFIG" | grep -E "^[A-Z].*=" | while read line; do
        echo -e "   ${YELLOW}$line${NC}"
    done
    
    echo ""
    echo -e "${YELLOW}¿Deseas modificar la configuración? (s/N)${NC}"
    read -r modify_config
    
    if [[ "$modify_config" =~ ^[Ss]$ ]]; then
        ${EDITOR:-nano} "$AGENTS_CONFIG"
        echo -e "${GREEN}✅ Configuración actualizada${NC}"
    fi
}

# =============================================================================
# FUNCIONES DE MONITOREO
# =============================================================================

# Función para monitorear agentes AI
monitor_ai_agents() {
    echo -e "${BLUE}📊 Iniciando monitoreo de agentes AI...${NC}"
    echo -e "${YELLOW}Presiona Ctrl+C para detener${NC}"
    echo ""
    
    while true; do
        clear
        echo -e "${MAGENTA}🧠 Monitor de Agentes AI - $(date '+%Y-%m-%d %H:%M:%S')${NC}"
        echo "=================================================================="
        echo ""
        
        detect_active_agents
        
        echo "=================================================================="
        echo -e "${CYAN}Actualizando en 10 segundos...${NC}"
        
        sleep 10
    done
}

# =============================================================================
# FUNCIONES DE ESTADO Y AYUDA
# =============================================================================

# Función para mostrar estado de integración
show_agents_status() {
    echo -e "${BLUE}📊 Estado de Integración con Agentes AI${NC}"
    echo ""
    
    detect_active_agents
    
    echo -e "${BLUE}🔗 Hooks disponibles:${NC}"
    if [ -d "$HOOKS_DIR" ]; then
        for ide in trae windsurf kiro cursor; do
            if [ -d "$HOOKS_DIR/$ide" ]; then
                local hook_count=$(find "$HOOKS_DIR/$ide" -name "*.sh" | wc -l)
                if [ $hook_count -gt 0 ]; then
                    echo -e "   ${GREEN}$ide:${NC} $hook_count hooks"
                fi
            fi
        done
    else
        echo -e "   ${YELLOW}No hay hooks configurados${NC}"
    fi
    
    echo ""
    
    if [ -f "$AGENTS_CONFIG" ]; then
        echo -e "${BLUE}⚙️  Configuración:${NC}"
        grep -E "^[A-Z].*_ENABLED=true" "$AGENTS_CONFIG" | while read line; do
            ide=$(echo "$line" | cut -d'_' -f1 | tr '[:upper:]' '[:lower:]')
            echo -e "   ${GREEN}✅ $ide integración habilitada${NC}"
        done
    fi
}

# Función para mostrar ayuda
show_help() {
    echo "AI Agents Integration - Integración con agentes AI nativos"
    echo ""
    echo "Uso: $0 <comando> [opciones]"
    echo ""
    echo "Comandos disponibles:"
    echo "  detect                     Detectar agentes AI activos"
    echo "  status                     Mostrar estado de integración"
    echo "  configure                  Configurar integración"
    echo "  create-hooks [ide]         Crear hooks para IDE específico"
    echo "  test-connectivity          Probar conectividad con agentes"
    echo "  invoke <ide> <task> [ctx]  Invocar agente AI"
    echo "  monitor                    Monitorear agentes en tiempo real"
    echo ""
    echo "IDEs soportados: trae, windsurf, kiro, cursor"
    echo ""
    echo "Ejemplos:"
    echo "  $0 detect                           # Detectar agentes activos"
    echo "  $0 create-hooks trae                # Crear hooks para Trae AI"
    echo "  $0 invoke trae 'generate component' # Invocar agente Trae"
    echo "  $0 monitor                          # Monitorear agentes"
}

# =============================================================================
# FUNCIÓN PRINCIPAL
# =============================================================================

main() {
    if [ $# -eq 0 ]; then
        show_banner
        show_agents_status
        echo ""
        show_help
        return 0
    fi
    
    show_banner
    
    case $1 in
        "detect")
            detect_active_agents
            ;;
        "status")
            show_agents_status
            ;;
        "configure")
            configure_agents_integration
            ;;
        "create-hooks")
            create_ai_hooks "$2"
            ;;
        "test-connectivity")
            test_agent_connectivity
            ;;
        "invoke")
            if [ $# -lt 3 ]; then
                echo -e "${RED}❌ Uso: $0 invoke <ide> <task> [context]${NC}"
                return 1
            fi
            invoke_ai_agent "$2" "$3" "$4"
            ;;
        "monitor")
            monitor_ai_agents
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