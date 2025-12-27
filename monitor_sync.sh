#!/bin/bash

# Monitor de progreso para sincronización de extensiones
# Uso: ./monitor_sync.sh

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}🔍 Monitor de Sincronización de Extensiones${NC}"
echo "========================================"
echo ""

# Función para obtener el conteo de extensiones
get_extension_count() {
    local editor="$1"
    case $editor in
        "vscode")
            code --list-extensions 2>/dev/null | wc -l | xargs
            ;;
        "kiro")
            kiro --list-extensions 2>/dev/null | wc -l | xargs
            ;;
        "cursor")
            cursor --list-extensions 2>/dev/null | wc -l | xargs
            ;;
        "antigravity")
            antigravity --list-extensions 2>/dev/null | wc -l | xargs
            ;;
        *)
            echo "0"
            ;;
    esac
}

# Detectar qué proceso de sincronización está corriendo
sync_process=$(ps aux | grep "extension_manager.sh sync" | grep -v grep | head -1)

if [ -z "$sync_process" ]; then
    echo -e "${RED}❌ No se detectó proceso de sincronización activo${NC}"
    echo ""
    echo "Para iniciar una sincronización:"
    echo "./extension_manager.sh sync vscode kiro"
    exit 1
fi

# Extraer editores del proceso
source_editor=$(echo "$sync_process" | awk '{for(i=1;i<=NF;i++) if($i=="sync") {print $(i+1); break}}')
target_editor=$(echo "$sync_process" | awk '{for(i=1;i<=NF;i++) if($i=="sync") {print $(i+2); break}}')
process_pid=$(echo "$sync_process" | awk '{print $2}')

echo -e "${BLUE}📊 Sincronización detectada:${NC}"
echo "  Origen: $source_editor → Destino: $target_editor"
echo "  PID del proceso: $process_pid"
echo ""

# Obtener conteos iniciales
source_count=$(get_extension_count "$source_editor")
target_initial=$(get_extension_count "$target_editor")

echo -e "${YELLOW}📈 Estado inicial:${NC}"
echo "  $source_editor: $source_count extensiones"
echo "  $target_editor: $target_initial extensiones"
echo ""

echo -e "${CYAN}🔄 Monitoreando progreso...${NC}"
echo "Presiona Ctrl+C para salir"
echo ""

# Monitor loop
counter=0
while kill -0 "$process_pid" 2>/dev/null; do
    current_count=$(get_extension_count "$target_editor")
    installed=$((current_count - target_initial))
    percentage=$((installed * 100 / (source_count - target_initial)))
    
    # Mostrar progreso cada 5 iteraciones (aproximadamente cada 10 segundos)
    if [ $((counter % 5)) -eq 0 ]; then
        echo -e "${GREEN}⏱️  $(date '+%H:%M:%S')${NC} - $target_editor: $current_count extensiones (+$installed) - ${YELLOW}${percentage}%${NC}"
        
        # Mostrar proceso de instalación actual si existe
        current_install=$(ps aux | grep "$target_editor.*install-extension" | grep -v grep | head -1)
        if [ -n "$current_install" ]; then
            extension_name=$(echo "$current_install" | grep -o -- '--install-extension [^ ]*' | cut -d' ' -f2 || echo "desconocida")
            echo -e "  ${CYAN}→${NC} Instalando: $extension_name"
        fi
        echo ""
    fi
    
    sleep 2
    counter=$((counter + 1))
done

# Proceso terminado
final_count=$(get_extension_count "$target_editor")
total_installed=$((final_count - target_initial))

echo ""
echo -e "${GREEN}✅ Sincronización completada!${NC}"
echo "========================================"
echo -e "${BLUE}📊 Resultado final:${NC}"
echo "  $target_editor: $final_count extensiones"
echo "  Extensiones instaladas: $total_installed"

if [ "$total_installed" -gt 0 ]; then
    echo -e "${GREEN}🎉 Sincronización exitosa!${NC}"
else
    echo -e "${YELLOW}⚠️  No se instalaron nuevas extensiones${NC}"
fi