#!/bin/bash

# =============================================================================
# Script de Limpieza de Extensiones VSCode
# =============================================================================
# Propósito: Eliminar extensiones duplicadas, obsoletas e innecesarias
# Autor: Generado por Warp AI para optimización de VSCode
# Fecha: 2025-12-24
# 
# IMPORTANTE: Este script elimina extensiones que pueden ser útiles en casos
# específicos. Revisa cada sección antes de ejecutar.
# =============================================================================

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Función para mostrar banner
show_banner() {
    echo -e "${BLUE}"
    echo "========================================="
    echo "  VSCode Extensions Cleanup Script"
    echo "========================================="
    echo -e "${NC}"
}

# Función para confirmar acción
confirm_action() {
    local section_name="$1"
    echo -e "\n${YELLOW}¿Eliminar extensiones de la sección: ${section_name}? (s/N)${NC}"
    read -r response
    [[ "$response" =~ ^[Ss]$ ]]
}

# Función para desinstalar extensión
uninstall_extension() {
    local extension="$1"
    local reason="$2"
    
    echo -e "  ${RED}[-]${NC} Eliminando: ${extension}"
    echo -e "      ${BLUE}Razón:${NC} ${reason}"
    
    if code --uninstall-extension "$extension" &>/dev/null; then
        echo -e "      ${GREEN}✓ Eliminada exitosamente${NC}"
    else
        echo -e "      ${YELLOW}⚠ No se pudo eliminar (posiblemente ya no está instalada)${NC}"
    fi
}

# Función principal
main() {
    show_banner
    
    echo -e "${YELLOW}Este script eliminará extensiones duplicadas e innecesarias de VSCode.${NC}"
    echo -e "${YELLOW}Se procesarán las extensiones en secciones para que puedas elegir qué eliminar.${NC}"
    echo -e "\n${RED}ADVERTENCIA: Algunas extensiones eliminadas podrían ser útiles en casos específicos.${NC}"
    echo -e "${BLUE}Puedes reinstalar cualquier extensión desde el Marketplace si la necesitas.${NC}\n"
    
    read -p "¿Continuar? (s/N): " -r
    if [[ ! $REPLY =~ ^[Ss]$ ]]; then
        echo "Operación cancelada."
        exit 0
    fi

    # =================================================================
    # SECCIÓN 1: TEMAS REDUNDANTES
    # =================================================================
    # Mantenemos solo 3-4 temas populares: Dracula, Material, GitHub, One Dark
    # El resto son redundantes y solo ocupan espacio
    
    if confirm_action "TEMAS REDUNDANTES"; then
        echo -e "\n${BLUE}=== ELIMINANDO TEMAS REDUNDANTES ===${NC}"
        echo -e "${YELLOW}Mantenemos: dracula-theme, zhuangtongfa.material-theme, github.github-vscode-theme, akamud.vscode-theme-onedark${NC}\n"
        
        uninstall_extension "ahmadawais.shades-of-purple" "Tema redundante - Similar funcionalidad a Dracula"
        uninstall_extension "azemoh.one-monokai" "Tema redundante - Tenemos One Dark que es similar"
        uninstall_extension "arcticicestudio.nord-visual-studio-code" "Tema redundante - Funcionalidad cubierta por otros temas"
        uninstall_extension "eliverlara.andromeda" "Tema redundante - Poco popular, funcionalidad cubierta"
        uninstall_extension "enkia.tokyo-night" "Tema redundante - Similar a otros temas oscuros"
        uninstall_extension "fabiospampinato.vscode-monokai-night" "Tema redundante - Monokai cubierto por Material"
        uninstall_extension "gerane.theme-flatlandmonokai" "Tema redundante - Variante innecesaria de Monokai"
        uninstall_extension "jaakko.black" "Tema redundante - Funcionalidad básica cubierta por otros"
        uninstall_extension "pawelborkar.jellyfish" "Tema redundante - Tema nicho poco utilizado"
        uninstall_extension "robbowen.synthwave-vscode" "Tema redundante - Tema novelty, no para uso diario"
        uninstall_extension "sdras.night-owl" "Tema redundante - Similar a otros temas oscuros"
        uninstall_extension "teabyii.ayu" "Tema redundante - Funcionalidad cubierta por Material"
        uninstall_extension "whizkydee.material-palenight-theme" "Tema redundante - Material oficial es suficiente"
    fi

    # =================================================================
    # SECCIÓN 2: ICONOS REDUNDANTES
    # =================================================================
    # Mantenemos solo Material Icon Theme que es el más completo
    
    if confirm_action "ICONOS REDUNDANTES"; then
        echo -e "\n${BLUE}=== ELIMINANDO PACKS DE ICONOS REDUNDANTES ===${NC}"
        echo -e "${YELLOW}Mantenemos: pkief.material-icon-theme (el más completo)${NC}\n"
        
        uninstall_extension "miguelsolorio.fluent-icons" "Iconos redundantes - Material Icon Theme es más completo"
        uninstall_extension "miguelsolorio.symbols" "Iconos redundantes - Funcionalidad incluida en Material"
        uninstall_extension "wayou.vscode-icons-mac" "Iconos redundantes - Material Icon Theme tiene mejor soporte"
        uninstall_extension "vscode-icons-team.vscode-icons" "Iconos redundantes - Material es más actualizado"
    fi

    # =================================================================
    # SECCIÓN 3: ASISTENTES IA REDUNDANTES
    # =================================================================
    # Mantenemos GitHub Copilot (el mejor) y Claude (especializado)
    # El resto son redundantes o de menor calidad
    
    if confirm_action "ASISTENTES IA REDUNDANTES"; then
        echo -e "\n${BLUE}=== ELIMINANDO ASISTENTES IA REDUNDANTES ===${NC}"
        echo -e "${YELLOW}Mantenemos: github.copilot, github.copilot-chat, anthropic.claude-code${NC}\n"
        
        uninstall_extension "aminer.codegeex" "IA redundante - Copilot es superior en calidad"
        uninstall_extension "bito.bito" "IA redundante - Funcionalidad cubierta por Copilot"
        uninstall_extension "blackboxapp.blackboxagent" "IA redundante - Calidad inferior a Copilot"
        uninstall_extension "codium.codium" "IA redundante - Funcionalidad cubierta por mejores alternativas"
        uninstall_extension "danielsanmedium.dscodegpt" "IA redundante - ChatGPT oficial es mejor"
        uninstall_extension "genieai.chatgpt-vscode" "IA redundante - ChatGPT oficial disponible"
        uninstall_extension "marscode.marscode-extension" "IA redundante - Nuevo, sin ventajas claras"
        uninstall_extension "google.geminicodeassist" "IA redundante - Copilot es más maduro"
        uninstall_extension "openai.openai-chatgpt-adhoc" "IA redundante - openai.chatgpt es la versión principal"
        uninstall_extension "amazonwebservices.amazon-q-vscode" "IA redundante - Solo útil si usas AWS intensivamente"
    fi

    # =================================================================
    # SECCIÓN 4: PYTHON DUPLICADOS
    # =================================================================
    # Mantenemos las extensiones oficiales de Microsoft que son las mejores
    
    if confirm_action "EXTENSIONES PYTHON DUPLICADAS"; then
        echo -e "\n${BLUE}=== ELIMINANDO EXTENSIONES PYTHON DUPLICADAS ===${NC}"
        echo -e "${YELLOW}Mantenemos: ms-python.python y todas las oficiales de Microsoft${NC}\n"
        
        uninstall_extension "mikoz.black-py" "Python duplicado - ms-python.black-formatter es oficial"
        uninstall_extension "magicstack.magicpython" "Python duplicado - Funcionalidad incluida en ms-python.python"
        uninstall_extension "ericsia.pythonsnippets3" "Python duplicado - Snippets incluidos en extensión oficial"
        uninstall_extension "tushortz.python-extended-snippets" "Python duplicado - Snippets redundantes"
        uninstall_extension "kevinrose.vsc-python-indent" "Python duplicado - Indentación manejada por extensión oficial"
        uninstall_extension "mgesbert.python-path" "Python duplicado - Path management incluido en oficial"
        uninstall_extension "littlefoxteam.vscode-python-test-adapter" "Python duplicado - Testing incluido en oficial"
    fi

    # =================================================================
    # SECCIÓN 5: GIT DUPLICADOS
    # =================================================================
    # GitLens es la extensión de Git más completa, incluye la funcionalidad del resto
    
    if confirm_action "EXTENSIONES GIT DUPLICADAS"; then
        echo -e "\n${BLUE}=== ELIMINANDO EXTENSIONES GIT DUPLICADAS ===${NC}"
        echo -e "${YELLOW}Mantenemos: eamodio.gitlens (incluye toda la funcionalidad necesaria)${NC}\n"
        
        uninstall_extension "donjayamanne.githistory" "Git duplicado - GitLens incluye historial más completo"
        uninstall_extension "waderyan.gitblame" "Git duplicado - GitLens incluye blame con más funciones"
        uninstall_extension "donjayamanne.git-extension-pack" "Git duplicado - Pack innecesario con GitLens"
        uninstall_extension "felipecaputo.git-project-manager" "Git duplicado - Funcionalidad cubierta por GitLens"
    fi

    # =================================================================
    # SECCIÓN 6: FORMATEO DUPLICADO
    # =================================================================
    # Prettier es el estándar de facto para formateo web
    
    if confirm_action "HERRAMIENTAS DE FORMATEO DUPLICADAS"; then
        echo -e "\n${BLUE}=== ELIMINANDO HERRAMIENTAS DE FORMATEO DUPLICADAS ===${NC}"
        echo -e "${YELLOW}Mantenemos: esbenp.prettier-vscode (estándar de industria)${NC}\n"
        
        uninstall_extension "mblode.pretty-formatter" "Formateo duplicado - Prettier es más completo"
        uninstall_extension "rifi2k.format-html-in-php" "Formateo duplicado - Prettier maneja HTML mejor"
        uninstall_extension "mohd-akram.vscode-html-format" "Formateo duplicado - Prettier es más configurable"
    fi

    # =================================================================
    # SECCIÓN 7: LENGUAJES NO UTILIZADOS
    # =================================================================
    # Estas extensiones son para lenguajes que probablemente no usas regularmente
    
    if confirm_action "SOPORTE DE LENGUAJES NO UTILIZADOS"; then
        echo -e "\n${BLUE}=== ELIMINANDO SOPORTE DE LENGUAJES NO UTILIZADOS ===${NC}"
        echo -e "${YELLOW}Solo elimina si NO usas estos lenguajes${NC}\n"
        
        uninstall_extension "dart-code.dart-code" "Lenguaje específico - Solo necesario si desarrollas en Dart"
        uninstall_extension "dart-code.flutter" "Lenguaje específico - Solo necesario para desarrollo Flutter"
        uninstall_extension "golang.go" "Lenguaje específico - Solo necesario si desarrollas en Go"
        uninstall_extension "oracle.oracle-java" "Lenguaje específico - Solo necesario para Java"
        uninstall_extension "redhat.java" "Lenguaje específico - Duplica funcionalidad Java"
        uninstall_extension "rust-lang.rust-analyzer" "Lenguaje específico - Solo necesario si desarrollas en Rust"
        uninstall_extension "shopify.ruby-lsp" "Lenguaje específico - Solo necesario para Ruby"
        uninstall_extension "reditorsupport.r" "Lenguaje específico - Solo necesario para R"
        uninstall_extension "reditorsupport.r-syntax" "Lenguaje específico - Solo necesario para R"
    fi

    # =================================================================
    # SECCIÓN 8: HERRAMIENTAS DE CONTAINERIZACIÓN
    # =================================================================
    # Solo mantener si usas Docker/Kubernetes regularmente
    
    if confirm_action "HERRAMIENTAS DE CONTAINERIZACIÓN"; then
        echo -e "\n${BLUE}=== ELIMINANDO HERRAMIENTAS DE CONTAINERIZACIÓN ===${NC}"
        echo -e "${YELLOW}Solo elimina si NO usas Docker/Kubernetes regularmente${NC}\n"
        
        uninstall_extension "ms-azuretools.vscode-containers" "Containerización - Solo necesario si usas contenedores"
        uninstall_extension "ms-azuretools.vscode-docker" "Containerización - Duplica docker.docker"
        uninstall_extension "ms-kubernetes-tools.vscode-kubernetes-tools" "Containerización - Solo para desarrollo Kubernetes"
        uninstall_extension "docker.docker-vscode-extension" "Containerización - docker.docker es suficiente"
    fi

    # =================================================================
    # SECCIÓN 9: EXTENSIONES ESPECIALIZADAS POCO USADAS
    # =================================================================
    # Extensiones muy específicas que la mayoría no usa regularmente
    
    if confirm_action "EXTENSIONES ESPECIALIZADAS POCO USADAS"; then
        echo -e "\n${BLUE}=== ELIMINANDO EXTENSIONES ESPECIALIZADAS POCO USADAS ===${NC}\n"
        
        uninstall_extension "aquilalabs.superflex" "Especializada - Funcionalidad muy específica"
        uninstall_extension "auxly.auxly-extension" "Especializada - Herramienta nicho"
        uninstall_extension "ban.spellright" "Duplicada - code-spell-checker es mejor"
        uninstall_extension "celianriboulet.webvalidator" "Especializada - Validación cubierta por otras herramientas"
        uninstall_extension "codeque.codeque" "Especializada - Funcionalidad nicho"
        uninstall_extension "codeviz.codeviz" "Especializada - Visualización específica"
        uninstall_extension "firefox-devtools.vscode-firefox-debug" "Especializada - Solo para debugging Firefox"
        uninstall_extension "gitpod.gitpod-desktop" "Especializada - Solo para usuarios Gitpod"
        uninstall_extension "gitpod.gitpod-remote-ssh" "Especializada - Solo para usuarios Gitpod"
        uninstall_extension "jerrygoyal.shortcut-menu-bar" "Especializada - Funcionalidad innecesaria"
        uninstall_extension "kisstkondoros.vscode-gutter-preview" "Especializada - Funcionalidad nicho"
        uninstall_extension "log-formatter.log-formatter" "Especializada - Uso muy específico"
        uninstall_extension "meshintelligenttechnologiesinc.pieces-vscode" "Especializada - Herramienta específica"
        uninstall_extension "mintlify.document" "Especializada - Documentación automática específica"
        uninstall_extension "ms-vscode.brackets-keybindings" "Especializada - Keybindings específicos de Brackets"
        uninstall_extension "ms-vscode.serial-monitor" "Especializada - Solo para desarrollo embebido"
        uninstall_extension "mushan.vscode-paste-image" "Especializada - Funcionalidad muy específica"
        uninstall_extension "pflannery.vscode-versionlens" "Especializada - Información de versiones específica"
        uninstall_extension "pkosta2005.heroku-command" "Especializada - Solo para usuarios Heroku"
        uninstall_extension "pnp.polacode" "Especializada - Screenshots de código específicos"
        uninstall_extension "postman.postman-for-vscode" "Especializada - Solo si usas Postman intensivamente"
        uninstall_extension "rapidapi.vscode-rapidapi-client" "Especializada - Cliente API específico"
        uninstall_extension "rapidapi.vscode-services" "Especializada - Servicios específicos RapidAPI"
        uninstall_extension "rangav.vscode-thunder-client" "Especializada - Cliente REST específico"
        uninstall_extension "rogalmic.bash-debug" "Especializada - Debug Bash específico"
        uninstall_extension "ryu1kn.partial-diff" "Especializada - Diff específico"
        uninstall_extension "shinhwagk.mkstring" "Especializada - Funcionalidad muy específica"
        uninstall_extension "stateful.runme" "Especializada - Herramienta específica"
        uninstall_extension "swimm.swimm" "Especializada - Documentación específica"
        uninstall_extension "vsls-contrib.codetour" "Especializada - Tours de código específicos"
        uninstall_extension "wakatime.vscode-wakatime" "Especializada - Tracking tiempo específico"
        uninstall_extension "wallabyjs.console-ninja" "Especializada - Debugging JavaScript específico"
        uninstall_extension "wallabyjs.quokka-vscode" "Especializada - Playground JavaScript específico"
        uninstall_extension "wallabyjs.wallaby-vscode" "Especializada - Testing específico"
        uninstall_extension "wscats.cors-browser" "Especializada - CORS específico"
        uninstall_extension "wscats.eno" "Especializada - Funcionalidad muy específica"
        uninstall_extension "yrm.type-challenges" "Especializada - Challenges TypeScript específicos"
        uninstall_extension "ziyasal.vscode-open-in-github" "Especializada - GitHub específico cubierto por GitLens"
    fi

    # =================================================================
    # SECCIÓN 10: SNIPPETS Y AUTOCOMPLETE DUPLICADOS
    # =================================================================
    # Muchas extensiones duplican funcionalidad de autocompletado
    
    if confirm_action "SNIPPETS Y AUTOCOMPLETE DUPLICADOS"; then
        echo -e "\n${BLUE}=== ELIMINANDO SNIPPETS Y AUTOCOMPLETE DUPLICADOS ===${NC}\n"
        
        uninstall_extension "burkeholland.simple-react-snippets" "Snippets duplicados - dsznajder.es7-react-js-snippets es más completo"
        uninstall_extension "anderseandersen.html-class-suggestions" "Autocomplete duplicado - ecmel.vscode-html-css es más completo"
        uninstall_extension "solnurkarim.html-to-css-autocompletion" "Autocomplete duplicado - Funcionalidad cubierta por otras"
        uninstall_extension "zignd.html-css-class-completion" "Autocomplete duplicado - ecmel.vscode-html-css es mejor"
        uninstall_extension "steoates.autoimport" "Autocomplete duplicado - Funcionalidad incluida en extensiones de lenguaje"
    fi

    # =================================================================
    # RESUMEN FINAL
    # =================================================================
    echo -e "\n${GREEN}========================================="
    echo -e "  LIMPIEZA COMPLETADA"
    echo -e "=========================================${NC}"
    echo -e "${BLUE}Beneficios esperados:${NC}"
    echo -e "  • Inicio más rápido de VSCode"
    echo -e "  • Menor uso de memoria"
    echo -e "  • Menos conflictos entre extensiones"
    echo -e "  • Interfaz más limpia"
    echo -e "  • Mejor rendimiento general"
    echo -e "\n${YELLOW}Nota: Puedes reinstalar cualquier extensión desde Extensions > Search${NC}"
    echo -e "${BLUE}Para ver extensiones instaladas: code --list-extensions${NC}\n"
}

# Verificar que code CLI está disponible
if ! command -v code &> /dev/null; then
    echo -e "${RED}Error: VSCode CLI 'code' no encontrado.${NC}"
    echo -e "${YELLOW}Instálalo desde VSCode: Cmd+Shift+P > 'Shell Command: Install code command'${NC}"
    exit 1
fi

# Ejecutar función principal
main "$@"