#!/bin/bash

# =============================================================================
# IDE Extensions Manager - Launcher GUI
# =============================================================================
# Propósito: Lanzar la interfaz gráfica de IDE Extensions Manager
# Autor: Generado por Warp AI
# Fecha: 2025-12-26
# =============================================================================

# Configuración
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GUI_SCRIPT="$SCRIPT_DIR/ide_manager_gui.scpt"

# Colores para output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}🚀 Lanzando IDE Extensions Manager GUI...${NC}"

# Verificar que el archivo AppleScript existe
if [ ! -f "$GUI_SCRIPT" ]; then
    echo -e "${RED}❌ Error: No se encontró el archivo GUI: $GUI_SCRIPT${NC}"
    exit 1
fi

# Verificar que el script principal existe
if [ ! -f "$SCRIPT_DIR/ide_manager.sh" ]; then
    echo -e "${RED}❌ Error: No se encontró ide_manager.sh${NC}"
    exit 1
fi

# Ejecutar la interfaz gráfica
echo -e "${GREEN}✅ Abriendo interfaz gráfica...${NC}"
osascript "$GUI_SCRIPT"

echo -e "${BLUE}👋 GUI cerrada. ¡Hasta luego!${NC}"