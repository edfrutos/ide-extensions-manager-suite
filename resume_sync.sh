#!/bin/bash

# Script para reanudar sincronización VSCode → Kiro con manejo de timeouts
# Uso: ./resume_sync.sh

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}🔄 Resumiendo sincronización VSCode → Kiro${NC}"
echo "============================================="
echo ""

# Terminar procesos atascados
echo -e "${YELLOW}🛑 Terminando procesos atascados...${NC}"
pkill -f "extension_manager.sh sync vscode kiro" 2>/dev/null
pkill -f "kiro.*install-extension" 2>/dev/null
sleep 3

# Estado actual
echo -e "${BLUE}📊 Estado actual:${NC}"
vscode_count=$(code --list-extensions 2>/dev/null | wc -l | xargs)
kiro_count=$(kiro --list-extensions 2>/dev/null | wc -l | xargs)
echo "  VSCode: $vscode_count extensiones"
echo "  Kiro: $kiro_count extensiones"
echo ""

# Calcular extensiones faltantes
echo -e "${YELLOW}🔍 Calculando diferencias...${NC}"

# Crear archivos temporales para comparación
vscode_extensions=$(mktemp)
kiro_extensions=$(mktemp)

code --list-extensions > "$vscode_extensions"
kiro --list-extensions > "$kiro_extensions"

# Encontrar extensiones faltantes
missing_extensions=$(mktemp)
grep -v -F -f "$kiro_extensions" "$vscode_extensions" > "$missing_extensions"

missing_count=$(wc -l < "$missing_extensions" | xargs)
echo "  Extensiones por instalar: $missing_count"

if [ "$missing_count" -eq 0 ]; then
    echo -e "${GREEN}✅ ¡Sincronización ya completa!${NC}"
    rm -f "$vscode_extensions" "$kiro_extensions" "$missing_extensions"
    exit 0
fi

echo ""
echo -e "${CYAN}🚀 Continuando instalación con timeouts...${NC}"

# Función para instalar con timeout
install_with_timeout() {
    local extension="$1"
    local timeout_seconds=60
    
    echo -e "${YELLOW}→${NC} Instalando: $extension"
    
    # Usar timeout para evitar que se cuelgue
    if timeout $timeout_seconds kiro --install-extension "$extension" --force >/dev/null 2>&1; then
        echo -e "${GREEN}  ✅ Instalado: $extension${NC}"
        return 0
    else
        echo -e "${RED}  ❌ Falló/Timeout: $extension${NC}"
        return 1
    fi
}

# Instalar extensiones faltantes una por una
successful_installs=0
failed_installs=0
total_extensions=$missing_count
current=0

echo "Comenzando instalación de $total_extensions extensiones..."
echo ""

while IFS= read -r extension; do
    if [ -n "$extension" ]; then
        current=$((current + 1))
        percentage=$((current * 100 / total_extensions))
        echo -e "${BLUE}[$current/$total_extensions - ${percentage}%]${NC}"
        
        if install_with_timeout "$extension"; then
            successful_installs=$((successful_installs + 1))
        else
            failed_installs=$((failed_installs + 1))
        fi
        echo ""
        
        # Breve pausa entre instalaciones
        sleep 1
    fi
done < "$missing_extensions"

# Resultados finales
echo "============================================="
echo -e "${GREEN}📊 Resumen de instalación:${NC}"
echo "  ✅ Exitosas: $successful_installs"
echo "  ❌ Fallidas: $failed_installs"
echo "  📦 Total procesadas: $((successful_installs + failed_installs))"
echo ""

# Estado final
final_kiro_count=$(kiro --list-extensions 2>/dev/null | wc -l | xargs)
echo -e "${BLUE}📈 Estado final:${NC}"
echo "  Kiro extensiones: $final_kiro_count (era $kiro_count)"
echo "  Nuevas instaladas: $((final_kiro_count - kiro_count))"

if [ "$failed_installs" -gt 0 ]; then
    echo ""
    echo -e "${YELLOW}⚠️  Algunas extensiones fallaron. Esto puede ser normal si:${NC}"
    echo "  - La extensión no está disponible en OpenVSX"
    echo "  - Hay problemas de conectividad temporales"
    echo "  - La extensión no es compatible con Kiro"
fi

# Limpiar archivos temporales
rm -f "$vscode_extensions" "$kiro_extensions" "$missing_extensions"

echo ""
if [ "$successful_installs" -gt 0 ]; then
    echo -e "${GREEN}🎉 Sincronización completada con éxito!${NC}"
else
    echo -e "${RED}❌ No se pudieron instalar extensiones${NC}"
fi