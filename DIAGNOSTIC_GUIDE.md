# 🛠️ Guía Rápida: Herramientas de Diagnóstico

## 📋 Resumen

Las herramientas de diagnóstico están diseñadas para resolver problemas comunes durante las sincronizaciones de extensiones entre IDEs, especialmente cuando los procesos se atascan o fallan.

## 🚀 Acceso Rápido

### Menú Interactivo
```bash
./ide_manager.sh diagnostic
```
Abre un menú completo con 6 opciones de diagnóstico.

### Comandos CLI Directos
```bash
./ide_manager.sh monitor            # Monitor en tiempo real
./ide_manager.sh resume vscode kiro # Reanudar sincronización específica
./ide_manager.sh clean-processes    # Limpiar procesos atascados
```

## 🔧 Herramientas Disponibles

### 1. 📊 Monitor de Sincronización
**Uso**: Supervisar progreso de sincronizaciones activas
- Detecta automáticamente procesos corriendo
- Muestra progreso en tiempo real
- Identifica extensiones que se están instalando
- **Comando**: `./ide_manager.sh monitor`

### 2. 🔄 Reanudación con Timeouts
**Uso**: Continuar sincronizaciones interrumpidas de forma robusta
- Calcula diferencias entre editores
- Instala extensiones con timeout de 60 segundos
- Evita procesos colgados
- **Comando**: `./ide_manager.sh resume <origen> <destino>`

### 3. 🔍 Diagnóstico de Procesos
**Uso**: Detectar y terminar procesos atascados
- Lista procesos de sincronización activos  
- Muestra instalaciones de extensiones en progreso
- Permite terminar procesos selectivamente
- **Acceso**: Opción 3 del menú diagnostic

### 4. 📈 Comparación de Estados
**Uso**: Analizar diferencias entre editores
- Cuenta extensiones en cada IDE
- Identifica extensiones faltantes
- Muestra listas de diferencias
- **Acceso**: Opción 4 del menú diagnostic

### 5. 🧹 Limpieza de Procesos
**Uso**: Terminar TODOS los procesos de instalación
- Limpieza completa de procesos atascados
- Abarca todos los IDEs soportados
- **Comando**: `./ide_manager.sh clean-processes`

### 6. 📋 Estado Detallado
**Uso**: Análisis completo del sistema
- Conteo de extensiones por IDE
- Procesos activos de sincronización
- Vista general del estado actual
- **Acceso**: Opción 6 del menú diagnostic

## 🆘 Casos de Uso Comunes

### Problema: Sincronización Atascada
```bash
# 1. Ver qué está pasando
./ide_manager.sh monitor

# 2. Si no hay progreso, limpiar procesos
./ide_manager.sh clean-processes

# 3. Reanudar con timeouts automáticos
./ide_manager.sh resume vscode kiro
```

### Problema: ¿Cuántas extensiones faltan?
```bash
# Abrir menú y usar opción 4 (Comparar Estados)
./ide_manager.sh diagnostic
```

### Problema: Verificar que todo funciona
```bash
# Ejecutar prueba completa
./test_diagnostic.sh
```

## 📊 Scripts Especializados

### `monitor_sync.sh`
- Monitor autónomo de sincronización
- Ejecutable independiente
- Detecta automáticamente procesos activos

### `resume_sync.sh`
- Reanudación robusta con timeouts
- Se puede personalizar para cualquier par de editores
- Maneja errores automáticamente

### `test_diagnostic.sh`
- Verificación completa de funcionalidades
- Prueba de comandos CLI
- Estado de todos los IDEs

## 🔗 Integración

Todas las herramientas están completamente integradas:
- **CLI**: Comandos directos disponibles
- **Menú interactivo**: Opción 13 del menú principal
- **GUI**: Accesible desde interfaz gráfica (próximamente)

## 💡 Consejos

1. **Siempre usar el monitor** antes de abortar procesos
2. **El comando resume es más robusto** que el sync original
3. **La limpieza de procesos es segura** y se puede usar frecuentemente
4. **Los timeouts de 60 segundos** previenen la mayoría de problemas

---
**🎯 Las herramientas de diagnóstico convierten problemas complejos en soluciones de un comando.**