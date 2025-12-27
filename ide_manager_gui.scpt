-- IDE Extensions Manager - GUI (AppleScript)
-- Interfaz gráfica para gestionar extensiones IDE

-- Configuración
property scriptPath : (path to me as text)
property parentFolder : ""
property bashScript : ""

-- Inicializar rutas
on run
    set scriptPath to POSIX path of (path to me)
    set parentFolder to do shell script "dirname " & quoted form of scriptPath
    set bashScript to parentFolder & "/ide_manager.sh"
    
    showMainMenu()
end run

-- Mostrar menú principal
on showMainMenu()
    set menuChoice to choose from list ¬
        {"🧹 Limpiar VSCode", ¬
            "🔄 Sincronizar VSCode → Antigravity", ¬
            "🛠️ Gestor Multi-Editor", ¬
            "📋 Perfiles de Extensiones", ¬
            "⏰ Sincronización Automática", ¬
            "🔗 Integración Dotfiles", ¬
            "🤖 Configuraciones IDEs AI", ¬
            "🧠 Integración Agentes AI", ¬
            "🔍 Verificar IDEs"} ¬
        with title "IDE Extensions Manager Suite" ¬
        with prompt "Selecciona una opción:" ¬
        default items {"🛠️ Gestor Multi-Editor"}
    
    if menuChoice is false then return
    
    set selectedOption to item 1 of menuChoice
    
    if selectedOption is "🧹 Limpiar VSCode" then
        executeCommand("cleanup")
    else if selectedOption is "🔄 Sincronizar VSCode → Antigravity" then
        executeSyncMenu()
    else if selectedOption is "🛠️ Gestor Multi-Editor" then
        showMultiEditorMenu()
    else if selectedOption is "📋 Perfiles de Extensiones" then
        showProfilesMenu()
    else if selectedOption is "⏰ Sincronización Automática" then
        showAutoSyncMenu()
    else if selectedOption is "🔗 Integración Dotfiles" then
        showDotfilesMenu()
    else if selectedOption is "🤖 Configuraciones IDEs AI" then
        showAIIDEsMenu()
    else if selectedOption is "🧠 Integración Agentes AI" then
        showAIAgentsMenu()
    else if selectedOption is "🔍 Verificar IDEs" then
        executeCommand("")
    end if
    
    delay 1
    showMainMenu()
end showMainMenu

-- Menú de sincronización
on executeSyncMenu()
    set syncChoice to choose from list ¬
        {"Normal", "Solo verificar", "Forzar reinstalación"} ¬
        with title "Tipo de Sincronización"
    
    if syncChoice is false then return
    
    set selectedSync to item 1 of syncChoice
    set syncFlag to ""
    
    if selectedSync is "Solo verificar" then
        set syncFlag to "--verify"
    else if selectedSync is "Forzar reinstalación" then
        set syncFlag to "--force"
    end if
    
    executeCommand("sync " & syncFlag)
end executeSyncMenu

-- Menú gestor multi-editor
on showMultiEditorMenu()
    set multiChoice to choose from list ¬
        {"Backup extensiones", "Comparar editores", "Sync VSCode→Antigravity", "Sync VSCode→Cursor", "Sync personalizado"} ¬
        with title "Gestor Multi-Editor"
    
    if multiChoice is false then return
    
    set selectedAction to item 1 of multiChoice
    
    if selectedAction is "Backup extensiones" then
        executeCommand("manager backup")
    else if selectedAction is "Comparar editores" then
        executeCommand("manager compare")
    else if selectedAction is "Sync VSCode→Antigravity" then
        executeCommand("manager sync vscode antigravity")
    else if selectedAction is "Sync VSCode→Cursor" then
        executeCommand("manager sync vscode cursor")
    else if selectedAction is "Sync personalizado" then
        showCustomSyncDialog()
    end if
end showMultiEditorMenu

-- Diálogo sync personalizado
on showCustomSyncDialog()
    set editorList to {"vscode", "cursor", "antigravity", "trae", "windsurf", "kiro"}
    
    set sourceEditor to choose from list editorList ¬
        with title "Editor Origen" ¬
        default items {"vscode"}
    
    if sourceEditor is false then return
    
    set targetEditor to choose from list editorList ¬
        with title "Editor Destino" ¬
        default items {"cursor"}
    
    if targetEditor is false then return
    
    executeCommand("manager sync " & (item 1 of sourceEditor) & " " & (item 1 of targetEditor))
end showCustomSyncDialog

-- Menú perfiles
on showProfilesMenu()
    set profileChoice to choose from list ¬
        {"Listar perfiles", "Aplicar Frontend", "Aplicar Backend", "Aplicar AI", "Aplicar Fullstack"} ¬
        with title "Perfiles de Extensiones"
    
    if profileChoice is false then return
    
    set selectedProfile to item 1 of profileChoice
    
    if selectedProfile is "Listar perfiles" then
        executeCommand("profiles list")
    else if selectedProfile contains "Aplicar" then
        set profileName to ""
        if selectedProfile is "Aplicar Frontend" then
            set profileName to "frontend"
        else if selectedProfile is "Aplicar Backend" then
            set profileName to "backend"
        else if selectedProfile is "Aplicar AI" then
            set profileName to "ai"
        else if selectedProfile is "Aplicar Fullstack" then
            set profileName to "fullstack"
        end if
        
        set targetEditor to choose from list {"vscode", "cursor", "antigravity"} ¬
            with title "Editor Destino" ¬
            default items {"vscode"}
        
        if targetEditor is not false then
            executeCommand("profiles apply " & profileName & " " & (item 1 of targetEditor))
        end if
    end if
end showProfilesMenu

-- Menú auto-sync
on showAutoSyncMenu()
    set autoChoice to choose from list ¬
        {"Ver estado", "Configurar", "Habilitar", "Deshabilitar", "Ejecutar manual"} ¬
        with title "Sincronización Automática"
    
    if autoChoice is false then return
    
    set selectedAuto to item 1 of autoChoice
    
    if selectedAuto is "Ver estado" then
        executeCommand("auto-sync status")
    else if selectedAuto is "Configurar" then
        executeCommand("auto-sync configure")
    else if selectedAuto is "Habilitar" then
        executeCommand("auto-sync enable")
    else if selectedAuto is "Deshabilitar" then
        executeCommand("auto-sync disable")
    else if selectedAuto is "Ejecutar manual" then
        executeCommand("auto-sync run")
    end if
end showAutoSyncMenu

-- Menú dotfiles
on showDotfilesMenu()
    set dotChoice to choose from list ¬
        {"Detectar sistemas", "Ver estado", "Sincronizar", "Backup configs"} ¬
        with title "Integración Dotfiles"
    
    if dotChoice is false then return
    
    set selectedDot to item 1 of dotChoice
    
    if selectedDot is "Detectar sistemas" then
        executeCommand("dotfiles detect")
    else if selectedDot is "Ver estado" then
        executeCommand("dotfiles status")
    else if selectedDot is "Sincronizar" then
        executeCommand("dotfiles sync")
    else if selectedDot is "Backup configs" then
        executeCommand("dotfiles backup")
    end if
end showDotfilesMenu

-- Menú AI IDEs
on showAIIDEsMenu()
    set aiChoice to choose from list ¬
        {"Detectar IDEs AI", "Ver estado", "Crear plantillas", "Backup configs"} ¬
        with title "Configuraciones IDEs AI"
    
    if aiChoice is false then return
    
    set selectedAI to item 1 of aiChoice
    
    if selectedAI is "Detectar IDEs AI" then
        executeCommand("ai-ides detect")
    else if selectedAI is "Ver estado" then
        executeCommand("ai-ides status")
    else if selectedAI is "Crear plantillas" then
        executeCommand("ai-ides templates")
    else if selectedAI is "Backup configs" then
        executeCommand("ai-ides backup")
    end if
end showAIIDEsMenu

-- Menú AI Agents
on showAIAgentsMenu()
    set agentChoice to choose from list ¬
        {"Detectar agentes", "Ver estado", "Crear hooks", "Probar conectividad"} ¬
        with title "Integración Agentes AI"
    
    if agentChoice is false then return
    
    set selectedAgent to item 1 of agentChoice
    
    if selectedAgent is "Detectar agentes" then
        executeCommand("ai-agents detect")
    else if selectedAgent is "Ver estado" then
        executeCommand("ai-agents status")
    else if selectedAgent is "Crear hooks" then
        executeCommand("ai-agents create-hooks")
    else if selectedAgent is "Probar conectividad" then
        executeCommand("ai-agents test-connectivity")
    end if
end showAIAgentsMenu

-- Ejecutar comando
on executeCommand(command)
    display notification "Ejecutando..." with title "IDE Extensions Manager"
    
    try
        if command is "" then
            -- Abrir terminal con el menú principal
            tell application "Terminal"
                activate
                do script "cd " & quoted form of parentFolder & " && " & quoted form of bashScript
            end tell
        else
            -- Para comandos específicos, intentar ejecución directa primero
            if command contains "backup" or command contains "compare" or command contains "list" then
                -- Comandos que pueden ejecutarse directamente
                try
                    set result to do shell script "cd " & quoted form of parentFolder & " && " & quoted form of bashScript & " " & command & " 2>&1"
                    
                    if result is not "" then
                        display dialog result with title "Resultado - " & command buttons {"OK"} default button "OK"
                    else
                        display notification "Comando ejecutado exitosamente" with title "IDE Extensions Manager"
                    end if
                on error
                    -- Si falla la ejecución directa, abrir en terminal
                    tell application "Terminal"
                        activate
                        do script "cd " & quoted form of parentFolder & " && " & quoted form of bashScript & " " & command
                    end tell
                end try
            else
                -- Comandos interactivos siempre en terminal
                tell application "Terminal"
                    activate
                    do script "cd " & quoted form of parentFolder & " && " & quoted form of bashScript & " " & command
                end tell
            end if
        end if
        
    on error errMsg
        display alert "Error" message errMsg as critical
    end try
end executeCommand
