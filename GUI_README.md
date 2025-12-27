# 📱 Interfaz Gráfica (GUI) - IDE Extensions Manager

## Descripción
La interfaz gráfica proporciona acceso completo a todas las funcionalidades del IDE Extensions Manager Suite a través de diálogos nativos de macOS usando AppleScript.

## 🚀 Cómo usar la GUI

### Métodos de acceso:
1. **Desde el menú principal CLI**: `./ide_manager.sh` → opción 9
2. **Comando directo**: `./ide_manager.sh gui`
3. **Script directo**: `./launch_gui.sh`

### Características:
- ✅ **Diálogos nativos de macOS** con `choose from list` e input dialogs
- ✅ **Notificaciones del sistema** para feedback
- ✅ **Manejo de errores** con alertas visuales
- ✅ **Acceso completo** a todas las 11 herramientas principales

## 📋 Funcionalidades disponibles en GUI

### 1. 🧹 Limpieza VSCode
- Ejecuta el script de limpieza de extensiones duplicadas
- Muestra progreso y resultados

### 2. 🔄 Sincronización VSCode → Antigravity  
- Opciones: normal, verificación, forzar
- Selección visual de modo

### 3. 🛠️ Gestor Multi-Editor
- Backup, comparación, sincronización
- Selector de editores de origen y destino

### 4. 📋 Perfiles de Extensiones
- Lista de perfiles disponibles: Frontend, Backend, AI, etc.
- Aplicación visual con selección de editor

### 5. ⏰ Sincronización Automática
- Configuración de programación
- Estado y control del servicio

### 6. 🔗 Integración Dotfiles
- Detección automática de sistemas
- Configuración de integraciones

### 7. 🤖 IDEs AI
- Gestión de Trae, Windsurf, Kiro
- Templates y configuraciones

### 8. 🧠 Agentes AI
- Monitoreo de agentes activos
- Invocación de agentes con contexto

## 🔧 Componentes técnicos

### Archivos principales:
- `ide_manager_gui.scpt` - Script AppleScript principal
- `launch_gui.sh` - Wrapper de lanzamiento con validaciones
- `ide_manager.sh` - Integración CLI-GUI

### Tecnologías:
- **AppleScript** - Para diálogos nativos de macOS
- **Terminal.app integration** - Para ejecución de comandos
- **System Events** - Para notificaciones del sistema

## 🔍 Estructura de la GUI

```
🏠 Menú Principal
├── 🧹 Limpieza VSCode
├── 🔄 Sincronización → Opciones [Normal|Verificar|Forzar]
├── 🛠️ Gestor Multi-Editor → Submenús específicos  
├── 📋 Perfiles → [Frontend|Backend|AI|etc.] + Editor
├── ⏰ Auto-sync → Estado y configuración
├── 🔗 Dotfiles → Detección e integración
├── 🤖 IDEs AI → Templates y sync
├── 🧠 Agentes AI → Monitoreo e invocación
├── 📄 Lista original
├── 📖 Documentación
└── 🔍 Estado IDEs
```

## 📱 Experiencia de usuario

### Diálogos interactivos:
- **Choose from list** - Para seleccionar opciones múltiples
- **Input dialogs** - Para entrada de texto/rutas
- **Alert dialogs** - Para confirmaciones y errores
- **Display notification** - Para feedback del sistema

### Flujo típico:
1. Usuario ejecuta GUI
2. Aparece menú principal con iconos
3. Selecciona opción → submenu si aplica
4. Diálogos de configuración según necesidad
5. Ejecución en Terminal con output visible
6. Notificación de completado

## 🛠️ Mantenimiento

### Logs y debugging:
- Los comandos se ejecutan en Terminal visible
- Errores se muestran en alerts
- Validación previa de scripts y dependencias

### Personalización:
- Fácil edición de menús en `ide_manager_gui.scpt`
- Extensible para nuevas funcionalidades
- Compatibilidad completa con CLI

## 📋 Requisitos
- **macOS** (para AppleScript)
- **Terminal.app** habilitado
- **Todos los scripts ejecutables** con permisos correctos

La GUI está completamente integrada con el sistema CLI y proporciona una experiencia visual consistente para usuarios que prefieren interfaces gráficas sobre línea de comandos.