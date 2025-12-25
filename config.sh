#!/bin/bash

# =============================================================================
# IDE Extensions Manager - Configuración
# =============================================================================
# Propósito: Archivo de configuración para personalizar comportamiento
# Autor: Generado por Warp AI
# Fecha: 2025-12-24
# =============================================================================

# =============================================================================
# CONFIGURACIÓN GENERAL
# =============================================================================

# Directorio de backups (se crea automáticamente si no existe)
BACKUP_DIR="$HOME/.editor_extensions_backup"

# Tiempo de espera entre instalaciones (en segundos)
INSTALL_DELAY=0.1

# Número máximo de reintentos para instalaciones fallidas
MAX_RETRIES=3

# =============================================================================
# CONFIGURACIÓN DE LIMPIEZA VSCODE
# =============================================================================

# Temas a mantener (el resto se eliminará)
KEEP_THEMES=(
    "dracula-theme.theme-dracula"
    "zhuangtongfa.material-theme" 
    "github.github-vscode-theme"
    "akamud.vscode-theme-onedark"
)

# Asistentes IA a mantener (el resto se eliminará)
KEEP_AI_ASSISTANTS=(
    "github.copilot"
    "github.copilot-chat"
    "anthropic.claude-code"
    "openai.chatgpt"
)

# Extensiones Python oficiales a mantener
KEEP_PYTHON_EXTENSIONS=(
    "ms-python.python"
    "ms-python.debugpy"
    "ms-python.pylint"
    "ms-python.black-formatter"
    "ms-python.flake8"
    "ms-python.isort"
    "ms-python.mypy-type-checker"
    "charliermarsh.ruff"
)

# Pack de iconos a mantener
KEEP_ICON_PACKS=(
    "pkief.material-icon-theme"
)

# Extensiones Git esenciales
KEEP_GIT_EXTENSIONS=(
    "eamodio.gitlens"
    "mhutchie.git-graph"
)

# Herramientas de formateo a mantener
KEEP_FORMATTERS=(
    "esbenp.prettier-vscode"
)

# =============================================================================
# CONFIGURACIÓN DE SINCRONIZACIÓN
# =============================================================================

# Extensiones que nunca se deben sincronizar (específicas del sistema/usuario)
NEVER_SYNC=(
    "ms-vscode.remote-wsl"
    "ms-vscode-remote.remote-wsl"
    "ms-vscode.powershell"
    "ms-vscode.azure-repos"
)

# Extensiones que requieren configuración manual después de instalación
MANUAL_CONFIG_REQUIRED=(
    "wakatime.vscode-wakatime"
    "amazonwebservices.aws-toolkit-vscode"
    "ms-azuretools.vscode-azureappservice"
)

# =============================================================================
# CONFIGURACIÓN DE EDITORES
# =============================================================================

# Función para obtener el comando CLI de un editor
get_editor_cli_command() {
    local editor="$1"
    case $editor in
        "vscode") echo "code" ;;
        "vscode-insiders") echo "code-insiders" ;;
        "antigravity") echo "antigravity" ;;
        "cursor") echo "cursor" ;;
        "trae") echo "trae" ;;
        "windsurf") echo "windsurf" ;;
        "kiro") echo "kiro" ;;
        *) echo "$editor" ;;
    esac
}

# Función para obtener el nombre amigable de un editor
get_editor_display_name() {
    local editor="$1"
    case $editor in
        "vscode") echo "Visual Studio Code" ;;
        "vscode-insiders") echo "Visual Studio Code Insiders" ;;
        "antigravity") echo "Antigravity" ;;
        "cursor") echo "Cursor" ;;
        "trae") echo "Trae AI" ;;
        "windsurf") echo "Windsurf" ;;
        "kiro") echo "Kiro AI" ;;
        *) echo "$editor" ;;
    esac
}

# =============================================================================
# CONFIGURACIÓN DE LOGS
# =============================================================================

# Nivel de log (DEBUG, INFO, WARN, ERROR)
LOG_LEVEL="INFO"

# Mantener logs por X días
LOG_RETENTION_DAYS=30

# Directorio temporal para logs
TEMP_LOG_DIR="/tmp"

# =============================================================================
# CONFIGURACIÓN DE NOTIFICACIONES
# =============================================================================

# Mostrar notificaciones del sistema (requiere terminal-notifier en macOS)
ENABLE_NOTIFICATIONS=false

# Comando de notificación (personalizable por sistema)
NOTIFICATION_COMMAND="terminal-notifier"

# =============================================================================
# CONFIGURACIÓN AVANZADA
# =============================================================================

# Verificar integridad de extensiones después de instalación
VERIFY_INSTALLATION=true

# Crear backup automático antes de sincronización
AUTO_BACKUP_BEFORE_SYNC=true

# Limpiar archivos temporales automáticamente
AUTO_CLEANUP_TEMP=true

# Mostrar progreso detallado
VERBOSE_PROGRESS=true

# =============================================================================
# PERSONALIZACIÓN POR USUARIO
# =============================================================================

# Cargar configuración personalizada si existe
USER_CONFIG="$HOME/.ide_extensions_config"
if [ -f "$USER_CONFIG" ]; then
    source "$USER_CONFIG"
fi

# =============================================================================
# FUNCIONES DE CONFIGURACIÓN
# =============================================================================

# Función para verificar si una extensión está en la lista de mantener
is_extension_to_keep() {
    local extension="$1"
    local category="$2"
    
    case $category in
        "themes")
            for keep_theme in "${KEEP_THEMES[@]}"; do
                if [[ "$extension" == "$keep_theme" ]]; then
                    return 0
                fi
            done
            ;;
        "ai")
            for keep_ai in "${KEEP_AI_ASSISTANTS[@]}"; do
                if [[ "$extension" == "$keep_ai" ]]; then
                    return 0
                fi
            done
            ;;
        "python")
            for keep_python in "${KEEP_PYTHON_EXTENSIONS[@]}"; do
                if [[ "$extension" == "$keep_python" ]]; then
                    return 0
                fi
            done
            ;;
        "icons")
            for keep_icon in "${KEEP_ICON_PACKS[@]}"; do
                if [[ "$extension" == "$keep_icon" ]]; then
                    return 0
                fi
            done
            ;;
        "git")
            for keep_git in "${KEEP_GIT_EXTENSIONS[@]}"; do
                if [[ "$extension" == "$keep_git" ]]; then
                    return 0
                fi
            done
            ;;
        "formatters")
            for keep_formatter in "${KEEP_FORMATTERS[@]}"; do
                if [[ "$extension" == "$keep_formatter" ]]; then
                    return 0
                fi
            done
            ;;
    esac
    
    return 1
}

# Función para verificar si una extensión no se debe sincronizar
should_skip_sync() {
    local extension="$1"
    
    for skip_extension in "${NEVER_SYNC[@]}"; do
        if [[ "$extension" == "$skip_extension" ]]; then
            return 0
        fi
    done
    
    return 1
}

# Función para verificar si una extensión requiere configuración manual
requires_manual_config() {
    local extension="$1"
    
    for manual_extension in "${MANUAL_CONFIG_REQUIRED[@]}"; do
        if [[ "$extension" == "$manual_extension" ]]; then
            return 0
        fi
    done
    
    return 1
}


# Función para crear configuración personalizada del usuario
create_user_config() {
    cat > "$USER_CONFIG" << 'EOF'
#!/bin/bash

# =============================================================================
# Configuración Personal de IDE Extensions Manager
# =============================================================================
# Este archivo se carga automáticamente y permite personalizar comportamientos
# sin modificar los archivos principales.
#
# Ejemplo de personalizaciones:
# =============================================================================

# Cambiar directorio de backups
# BACKUP_DIR="$HOME/mis_backups_extensiones"

# Agregar más temas a mantener
# KEEP_THEMES+=("mi-tema-favorito.theme")

# Cambiar tiempo de espera entre instalaciones
# INSTALL_DELAY=0.5

# Habilitar notificaciones
# ENABLE_NOTIFICATIONS=true

# Agregar extensiones que no se deben sincronizar
# NEVER_SYNC+=("mi-extension-local.extension")

# Personalizar nivel de log
# LOG_LEVEL="DEBUG"

# =============================================================================
# Agregar aquí tus personalizaciones...
# =============================================================================

EOF
    
    echo "Archivo de configuración personal creado en: $USER_CONFIG"
    echo "Edítalo para personalizar comportamientos."
}

# Función para mostrar configuración actual
show_current_config() {
    echo "=== CONFIGURACIÓN ACTUAL ==="
    echo "Directorio de backups: $BACKUP_DIR"
    echo "Delay entre instalaciones: ${INSTALL_DELAY}s"
    echo "Reintentos máximos: $MAX_RETRIES"
    echo "Nivel de log: $LOG_LEVEL"
    echo "Auto-backup: $AUTO_BACKUP_BEFORE_SYNC"
    echo "Notificaciones: $ENABLE_NOTIFICATIONS"
    echo ""
    echo "Temas a mantener: ${#KEEP_THEMES[@]} configurados"
    echo "Asistentes IA a mantener: ${#KEEP_AI_ASSISTANTS[@]} configurados"
    echo "Extensiones Python a mantener: ${#KEEP_PYTHON_EXTENSIONS[@]} configurados"
    echo ""
    echo "Configuración personal: $([ -f "$USER_CONFIG" ] && echo "Existe" || echo "No existe")"
}

# =============================================================================
# VALIDACIÓN DE CONFIGURACIÓN
# =============================================================================

# Función para validar configuración al cargar
validate_config() {
    local valid=true
    
    # Validar directorio de backups
    if [ ! -d "$BACKUP_DIR" ]; then
        mkdir -p "$BACKUP_DIR" 2>/dev/null || {
            echo "ERROR: No se puede crear directorio de backups: $BACKUP_DIR" >&2
            valid=false
        }
    fi
    
    # Validar valores numéricos
    if ! [[ "$INSTALL_DELAY" =~ ^[0-9]*\.?[0-9]+$ ]]; then
        echo "ERROR: INSTALL_DELAY debe ser un número válido" >&2
        valid=false
    fi
    
    if ! [[ "$MAX_RETRIES" =~ ^[0-9]+$ ]]; then
        echo "ERROR: MAX_RETRIES debe ser un número entero" >&2
        valid=false
    fi
    
    # Validar nivel de log
    case "$LOG_LEVEL" in
        DEBUG|INFO|WARN|ERROR) ;;
        *)
            echo "ERROR: LOG_LEVEL debe ser DEBUG, INFO, WARN o ERROR" >&2
            valid=false
            ;;
    esac
    
    $valid
}

# Validar configuración al cargar este archivo
if ! validate_config; then
    echo "ERROR: Configuración inválida detectada" >&2
    exit 1
fi