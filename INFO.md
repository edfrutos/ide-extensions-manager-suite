# 🎯 IDE Extensions Manager Suite

> **Suite completa para gestión de extensiones entre editores de código**

## 🚀 Instalación Rápida

```bash
# Desde este directorio:
./install.sh
```

## ⚡ Uso Rápido

```bash
# Menú interactivo
./ide_manager.sh

# Limpiar VSCode
./ide_manager.sh cleanup

# Sincronizar VSCode → Antigravity
./ide_manager.sh sync

# Backup de extensiones
./ide_manager.sh manager backup
```

## 📂 Contenido del Directorio

### 🔧 Scripts Principales
- **`ide_manager.sh`** - Script maestro con menú interactivo
- **`cleanup_vscode_extensions.sh`** - Limpieza inteligente de VSCode
- **`sync_extensions_to_antigravity.sh`** - Sincronización VSCode → Antigravity
- **`extension_manager.sh`** - Gestor avanzado multi-editor

### ⚙️ Configuración
- **`config.sh`** - Archivo de configuración principal
- **`install.sh`** - Instalador automático

### 📖 Documentación
- **`README.md`** - Documentación completa
- **`INFO.md`** - Esta guía rápida
- **`original_extensions_list.md`** - Lista original de extensiones

## 🎯 Casos de Uso Comunes

### 1. Setup Inicial
```bash
./install.sh                    # Configurar suite
./ide_manager.sh manager backup # Hacer backup inicial
```

### 2. Limpiar VSCode Sobrecargado
```bash
./ide_manager.sh cleanup        # Limpiar extensiones redundantes
```

### 3. Migrar a Otro Editor
```bash
./ide_manager.sh sync           # VSCode → Antigravity
# o
./ide_manager.sh manager sync vscode cursor  # VSCode → Cursor
```

### 4. Comparar Setups
```bash
./ide_manager.sh manager compare
```

## 💡 Tips Útiles

- **Backup primero**: Siempre haz backup antes de cambios grandes
- **Modo verificar**: Usa `--verify` para revisar sin instalar
- **Personalizar**: Edita `config.sh` para ajustar comportamientos
- **Logs**: Revisa `/tmp/` para logs de instalación/errores

## 🔗 Enlaces Rápidos

- [📖 Documentación Completa](README.md)
- [⚙️ Configuración](config.sh)
- [🚀 Instalador](install.sh)

**¡Optimiza tu workflow de desarrollo! 🎉**