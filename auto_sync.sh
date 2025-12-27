#!/bin/bash

# =============================================================================
# IDE Extensions Manager - Sincronización Automática
# =============================================================================
# Propósito: Programar sincronización automática de extensiones entre IDEs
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
CONFIG_DIR="$HOME/.ide_extensions_manager"
SCHEDULE_CONFIG="$CONFIG_DIR/schedule.conf"
LOG_FILE="$CONFIG_DIR/auto_sync.log"
LAUNCHD_DIR="$HOME/Library/LaunchAgents"
LAUNCHD_PLIST="$LAUNCHD_DIR/com.ide-extensions-manager.auto-sync.plist"

# Cargar configuración
source "$CURRENT_DIR/config.sh" 2>/dev/null || {
    echo -e "${RED}❌ Error: No se puede cargar config.sh${NC}"
    exit 1
}

# =============================================================================
# CONFIGURACIONES DE PROGRAMACIÓN
# =============================================================================

# Configuración por defecto
DEFAULT_SCHEDULE="daily"
DEFAULT_SOURCE="vscode"
DEFAULT_TARGETS=("antigravity" "cursor")
DEFAULT_TIME="18:00"

# =============================================================================
# FUNCIONES DE UTILIDAD
# =============================================================================

# Función para crear directorio de configuración
setup_config_dir() {
    if [ ! -d "$CONFIG_DIR" ]; then
        mkdir -p "$CONFIG_DIR"
        echo -e "${GREEN}✅ Directorio de configuración creado: $CONFIG_DIR${NC}"
    fi
    
    if [ ! -d "$LAUNCHD_DIR" ]; then
        mkdir -p "$LAUNCHD_DIR"
        echo -e "${GREEN}✅ Directorio LaunchAgents creado: $LAUNCHD_DIR${NC}"
    fi
}

# Función para mostrar banner
show_banner() {
    echo -e "${MAGENTA}"
    echo "=================================================================="
    echo "        ⏰ IDE Extensions Manager - Sincronización Automática"
    echo "=================================================================="
    echo -e "${NC}"
    echo -e "${CYAN}Programa sincronización automática de extensiones${NC}"
    echo ""
}

# Función para logging
log_message() {
    local message="$1"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $message" >> "$LOG_FILE"
    echo -e "${BLUE}[$timestamp]${NC} $message"
}

# =============================================================================
# FUNCIONES DE CONFIGURACIÓN
# =============================================================================

# Función para cargar configuración existente
load_schedule_config() {
    if [ -f "$SCHEDULE_CONFIG" ]; then
        source "$SCHEDULE_CONFIG"
        return 0
    else
        # Valores por defecto
        SCHEDULE_FREQUENCY="$DEFAULT_SCHEDULE"
        SCHEDULE_SOURCE="$DEFAULT_SOURCE"
        SCHEDULE_TARGETS=(${DEFAULT_TARGETS[@]})
        SCHEDULE_TIME="$DEFAULT_TIME"
        SCHEDULE_ENABLED="false"
        return 1
    fi
}

# Función para guardar configuración
save_schedule_config() {
    cat > "$SCHEDULE_CONFIG" << EOF
# Configuración de sincronización automática
# Generado por IDE Extensions Manager
SCHEDULE_FREQUENCY="$SCHEDULE_FREQUENCY"
SCHEDULE_SOURCE="$SCHEDULE_SOURCE"
SCHEDULE_TARGETS=(${SCHEDULE_TARGETS[@]})
SCHEDULE_TIME="$SCHEDULE_TIME"
SCHEDULE_ENABLED="$SCHEDULE_ENABLED"
EOF
    
    echo -e "${GREEN}✅ Configuración guardada en $SCHEDULE_CONFIG${NC}"
}

# =============================================================================
# FUNCIONES DE PROGRAMACIÓN LAUNCHD (macOS)
# =============================================================================

# Función para generar plist de LaunchAgent
generate_launchd_plist() {
    local hour=$(echo "$SCHEDULE_TIME" | cut -d':' -f1)
    local minute=$(echo "$SCHEDULE_TIME" | cut -d':' -f2)
    
    # Determinar StartInterval para diferentes frecuencias
    local start_calendar_interval=""
    case $SCHEDULE_FREQUENCY in
        "hourly")
            start_calendar_interval="        <dict>
            <key>Minute</key>
            <integer>0</integer>
        </dict>"
            ;;
        "daily")
            start_calendar_interval="        <dict>
            <key>Hour</key>
            <integer>$hour</integer>
            <key>Minute</key>
            <integer>$minute</integer>
        </dict>"
            ;;
        "weekly")
            start_calendar_interval="        <dict>
            <key>Weekday</key>
            <integer>1</integer>
            <key>Hour</key>
            <integer>$hour</integer>
            <key>Minute</key>
            <integer>$minute</integer>
        </dict>"
            ;;
    esac
    
    cat > "$LAUNCHD_PLIST" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.ide-extensions-manager.auto-sync</string>
    <key>Program</key>
    <string>$CURRENT_DIR/auto_sync.sh</string>
    <key>ProgramArguments</key>
    <array>
        <string>$CURRENT_DIR/auto_sync.sh</string>
        <string>run</string>
    </array>
    <key>StartCalendarInterval</key>
$start_calendar_interval
    <key>RunAtLoad</key>
    <false/>
    <key>StandardOutPath</key>
    <string>$LOG_FILE</string>
    <key>StandardErrorPath</key>
    <string>$LOG_FILE</string>
    <key>EnvironmentVariables</key>
    <dict>
        <key>PATH</key>
        <string>/usr/local/bin:/usr/bin:/bin:/Applications/Visual Studio Code.app/Contents/Resources/app/bin:/Applications/Cursor.app/Contents/Resources/app/bin</string>
    </dict>
</dict>
</plist>
EOF
    
    echo -e "${GREEN}✅ Archivo LaunchAgent generado: $LAUNCHD_PLIST${NC}"
}

# =============================================================================
# FUNCIONES DE GESTIÓN DE PROGRAMACIÓN
# =============================================================================

# Función para habilitar programación
enable_schedule() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS - usar LaunchAgents
        generate_launchd_plist
        
        # Cargar el LaunchAgent
        if launchctl load "$LAUNCHD_PLIST" 2>/dev/null; then
            echo -e "${GREEN}✅ Programación habilitada con LaunchAgent${NC}"
            SCHEDULE_ENABLED="true"
            save_schedule_config
        else
            echo -e "${YELLOW}⚠️  LaunchAgent ya está cargado o error al cargar${NC}"
            # Intentar descargar y recargar
            launchctl unload "$LAUNCHD_PLIST" 2>/dev/null
            if launchctl load "$LAUNCHD_PLIST" 2>/dev/null; then
                echo -e "${GREEN}✅ Programación recargada exitosamente${NC}"
                SCHEDULE_ENABLED="true"
                save_schedule_config
            else
                echo -e "${RED}❌ Error al habilitar programación${NC}"
                return 1
            fi
        fi
    else
        # Linux/Unix - usar cron
        setup_cron_job
    fi
}

# Función para deshabilitar programación
disable_schedule() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS - descargar LaunchAgent
        if launchctl unload "$LAUNCHD_PLIST" 2>/dev/null; then
            echo -e "${GREEN}✅ Programación deshabilitada${NC}"
        else
            echo -e "${YELLOW}⚠️  LaunchAgent no estaba cargado${NC}"
        fi
        
        # Eliminar archivo plist
        if [ -f "$LAUNCHD_PLIST" ]; then
            rm -f "$LAUNCHD_PLIST"
            echo -e "${GREEN}✅ Archivo LaunchAgent eliminado${NC}"
        fi
    else
        # Linux/Unix - remover cron job
        remove_cron_job
    fi
    
    SCHEDULE_ENABLED="false"
    save_schedule_config
}

# Función para configurar cron (Linux/Unix)
setup_cron_job() {
    local cron_schedule=""
    local hour=$(echo "$SCHEDULE_TIME" | cut -d':' -f1)
    local minute=$(echo "$SCHEDULE_TIME" | cut -d':' -f2)
    
    case $SCHEDULE_FREQUENCY in
        "hourly")
            cron_schedule="0 * * * *"
            ;;
        "daily")
            cron_schedule="$minute $hour * * *"
            ;;
        "weekly")
            cron_schedule="$minute $hour * * 1"  # Lunes
            ;;
    esac
    
    # Agregar entrada a crontab
    (crontab -l 2>/dev/null; echo "$cron_schedule $CURRENT_DIR/auto_sync.sh run >> $LOG_FILE 2>&1") | crontab -
    echo -e "${GREEN}✅ Trabajo cron configurado: $cron_schedule${NC}"
    SCHEDULE_ENABLED="true"
    save_schedule_config
}

# Función para remover trabajo cron
remove_cron_job() {
    crontab -l 2>/dev/null | grep -v "$CURRENT_DIR/auto_sync.sh" | crontab -
    echo -e "${GREEN}✅ Trabajo cron removido${NC}"
}

# =============================================================================
# FUNCIÓN DE EJECUCIÓN DE SINCRONIZACIÓN
# =============================================================================

# Función para ejecutar sincronización programada
run_sync() {
    log_message "🚀 Iniciando sincronización automática..."
    log_message "📋 Configuración: $SCHEDULE_SOURCE → ${SCHEDULE_TARGETS[*]}"
    
    # Verificar que el editor fuente esté disponible
    local source_cmd=$(get_editor_command "$SCHEDULE_SOURCE")
    if ! command -v "$source_cmd" &> /dev/null; then
        log_message "❌ Editor fuente '$SCHEDULE_SOURCE' no disponible"
        return 1
    fi
    
    local success_count=0
    local total_targets=${#SCHEDULE_TARGETS[@]}
    
    # Sincronizar con cada target
    for target in "${SCHEDULE_TARGETS[@]}"; do
        local target_cmd=$(get_editor_command "$target")
        
        if command -v "$target_cmd" &> /dev/null; then
            log_message "🔄 Sincronizando $SCHEDULE_SOURCE → $target..."
            
            if "$CURRENT_DIR/extension_manager.sh" sync "$SCHEDULE_SOURCE" "$target" >> "$LOG_FILE" 2>&1; then
                log_message "✅ Sincronización exitosa: $SCHEDULE_SOURCE → $target"
                ((success_count++))
            else
                log_message "❌ Error en sincronización: $SCHEDULE_SOURCE → $target"
            fi
        else
            log_message "⚠️  Target '$target' no disponible, saltando..."
        fi
    done
    
    log_message "📊 Sincronización completada: $success_count/$total_targets exitosas"
    
    # Enviar notificación (macOS)
    if [[ "$OSTYPE" == "darwin"* ]] && command -v osascript &> /dev/null; then
        osascript -e "display notification \"$success_count/$total_targets sincronizaciones exitosas\" with title \"IDE Extensions Manager\" subtitle \"Sync automático completado\""
    fi
    
    return 0
}

# Función para obtener comando de editor
get_editor_command() {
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
# FUNCIONES DE CONFIGURACIÓN INTERACTIVA
# =============================================================================

# Función para configurar programación
configure_schedule() {
    echo -e "${BLUE}⚙️  Configuración de Sincronización Automática${NC}"
    echo ""
    
    # Cargar configuración existente
    load_schedule_config
    
    # Configurar frecuencia
    echo -e "${CYAN}Frecuencia de sincronización:${NC}"
    echo -e "${GREEN}1.${NC} Cada hora"
    echo -e "${GREEN}2.${NC} Diariamente (recomendado)"
    echo -e "${GREEN}3.${NC} Semanalmente"
    echo ""
    read -p "Selecciona [1-3] (actual: $SCHEDULE_FREQUENCY): " -r freq_choice
    
    case $freq_choice in
        1) SCHEDULE_FREQUENCY="hourly" ;;
        2) SCHEDULE_FREQUENCY="daily" ;;
        3) SCHEDULE_FREQUENCY="weekly" ;;
        "") ;; # Mantener actual
        *) echo -e "${RED}❌ Opción inválida, manteniendo actual${NC}" ;;
    esac
    
    # Configurar hora (solo para daily/weekly)
    if [[ "$SCHEDULE_FREQUENCY" != "hourly" ]]; then
        echo ""
        read -p "Hora de sincronización [HH:MM] (actual: $SCHEDULE_TIME): " -r time_input
        if [[ -n "$time_input" && "$time_input" =~ ^[0-2][0-9]:[0-5][0-9]$ ]]; then
            SCHEDULE_TIME="$time_input"
        fi
    fi
    
    # Configurar editor fuente
    echo ""
    echo -e "${CYAN}Editor fuente para sincronización:${NC}"
    echo -e "${GREEN}1.${NC} VSCode (vscode)"
    echo -e "${GREEN}2.${NC} VSCode Insiders (vscode-insiders)"
    echo -e "${GREEN}3.${NC} Antigravity (antigravity)"
    echo -e "${GREEN}4.${NC} Cursor (cursor)"
    echo ""
    read -p "Selecciona [1-4] (actual: $SCHEDULE_SOURCE): " -r source_choice
    
    case $source_choice in
        1) SCHEDULE_SOURCE="vscode" ;;
        2) SCHEDULE_SOURCE="vscode-insiders" ;;
        3) SCHEDULE_SOURCE="antigravity" ;;
        4) SCHEDULE_SOURCE="cursor" ;;
        "") ;; # Mantener actual
        *) echo -e "${RED}❌ Opción inválida, manteniendo actual${NC}" ;;
    esac
    
    # Configurar targets
    echo ""
    echo -e "${CYAN}Editores de destino (separados por espacios):${NC}"
    echo -e "${YELLOW}Opciones: vscode, vscode-insiders, antigravity, cursor, trae, windsurf, kiro${NC}"
    echo -e "${YELLOW}Actual: ${SCHEDULE_TARGETS[*]}${NC}"
    read -p "Targets: " -r targets_input
    
    if [[ -n "$targets_input" ]]; then
        SCHEDULE_TARGETS=($targets_input)
    fi
    
    # Guardar configuración
    save_schedule_config
    
    echo ""
    echo -e "${GREEN}✅ Configuración actualizada:${NC}"
    echo -e "   ${CYAN}Frecuencia:${NC} $SCHEDULE_FREQUENCY"
    if [[ "$SCHEDULE_FREQUENCY" != "hourly" ]]; then
        echo -e "   ${CYAN}Hora:${NC} $SCHEDULE_TIME"
    fi
    echo -e "   ${CYAN}Fuente:${NC} $SCHEDULE_SOURCE"
    echo -e "   ${CYAN}Destinos:${NC} ${SCHEDULE_TARGETS[*]}"
    echo ""
}

# =============================================================================
# FUNCIONES DE ESTADO Y GESTIÓN
# =============================================================================

# Función para mostrar estado actual
show_status() {
    load_schedule_config
    
    echo -e "${BLUE}📊 Estado de Sincronización Automática${NC}"
    echo ""
    
    if [[ "$SCHEDULE_ENABLED" == "true" ]]; then
        echo -e "${GREEN}✅ Estado: Habilitado${NC}"
    else
        echo -e "${RED}❌ Estado: Deshabilitado${NC}"
    fi
    
    echo -e "${CYAN}Configuración actual:${NC}"
    echo -e "   Frecuencia: $SCHEDULE_FREQUENCY"
    if [[ "$SCHEDULE_FREQUENCY" != "hourly" ]]; then
        echo -e "   Hora: $SCHEDULE_TIME"
    fi
    echo -e "   Editor fuente: $SCHEDULE_SOURCE"
    echo -e "   Editores destino: ${SCHEDULE_TARGETS[*]}"
    echo ""
    
    # Verificar disponibilidad de editores
    echo -e "${BLUE}🔍 Disponibilidad de editores:${NC}"
    local source_cmd=$(get_editor_command "$SCHEDULE_SOURCE")
    if command -v "$source_cmd" &> /dev/null; then
        echo -e "   ${GREEN}✅${NC} $SCHEDULE_SOURCE ($source_cmd)"
    else
        echo -e "   ${RED}❌${NC} $SCHEDULE_SOURCE ($source_cmd)"
    fi
    
    for target in "${SCHEDULE_TARGETS[@]}"; do
        local target_cmd=$(get_editor_command "$target")
        if command -v "$target_cmd" &> /dev/null; then
            echo -e "   ${GREEN}✅${NC} $target ($target_cmd)"
        else
            echo -e "   ${RED}❌${NC} $target ($target_cmd)"
        fi
    done
    
    echo ""
    
    # Mostrar últimas entradas del log
    if [ -f "$LOG_FILE" ]; then
        echo -e "${BLUE}📝 Últimas 5 entradas del log:${NC}"
        tail -n 5 "$LOG_FILE" | while read line; do
            echo -e "   ${YELLOW}$line${NC}"
        done
        echo ""
    fi
}

# Función para mostrar ayuda
show_help() {
    echo "Auto Sync - Sincronización automática de extensiones"
    echo ""
    echo "Uso: $0 <comando> [opciones]"
    echo ""
    echo "Comandos disponibles:"
    echo "  configure    Configurar sincronización automática"
    echo "  enable       Habilitar sincronización automática"
    echo "  disable      Deshabilitar sincronización automática"
    echo "  status       Mostrar estado actual"
    echo "  run          Ejecutar sincronización manual"
    echo "  log          Mostrar log completo"
    echo "  test         Probar configuración actual"
    echo ""
    echo "Ejemplos:"
    echo "  $0 configure     # Configurar programación"
    echo "  $0 enable        # Habilitar sincronización automática"
    echo "  $0 status        # Ver estado actual"
    echo "  $0 run           # Ejecutar sincronización manual"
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
    setup_config_dir
    
    case $1 in
        "configure")
            configure_schedule
            ;;
        "enable")
            load_schedule_config
            enable_schedule
            ;;
        "disable")
            disable_schedule
            ;;
        "status")
            show_status
            ;;
        "run")
            load_schedule_config
            run_sync
            ;;
        "log")
            if [ -f "$LOG_FILE" ]; then
                echo -e "${BLUE}📝 Log completo:${NC}"
                cat "$LOG_FILE"
            else
                echo -e "${YELLOW}⚠️  No hay log disponible${NC}"
            fi
            ;;
        "test")
            load_schedule_config
            echo -e "${BLUE}🧪 Probando configuración...${NC}"
            echo ""
            show_status
            echo ""
            echo -e "${CYAN}Ejecutando sincronización de prueba...${NC}"
            run_sync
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