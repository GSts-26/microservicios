# Optimizaciones Docker para Producción - py_merkagro

## Cambios Realizados

### 1. **Multi-Stage Build** ✅
- **Antes**: Imagen única con todas las herramientas de compilación
- **Después**: Dos etapas (builder + runtime)
- **Beneficio**: Reduce el tamaño de la imagen final significativamente (~40-50% menor)

### 2. **BuildKit Caching** ✅
- Usa `--mount=type=cache` para pip
- Reutiliza caché de descargas de paquetes entre builds
- **Beneficio**: Builds más rápidos en CI/CD

### 3. **Separación de Requirements** ✅
- Requirements se copia antes del código
- **Beneficio**: Docker cachea las dependencias por separado, acelera development

### 4. **Python Virtual Environment** ✅
- Usa `.venv` dentro del contenedor
- Mejor organización y seguridad
- **Beneficio**: Mejor práctica para producción

### 5. **Usuario No-Root Mejorado** ✅
- Antes: `useradd -m appuser` (crea home innecesario)
- Después: `groupadd + useradd` con grupo dedicado
- **Beneficio**: Mayor seguridad y limpieza

### 6. **Health Check** ✅
- Agregado health check con retry logic
- Detecta rápidamente si la app está down
- **Beneficio**: Orquestadores (Kubernetes/Docker Swarm) pueden reiniciar automáticamente

### 7. **Chown en COPY** ✅
- Asegura permisos correctos desde el inicio
- **Beneficio**: Evita problemas de permisos

### 8. **.dockerignore Mejorado** ✅
- Excluye más archivos innecesarios: IDE, docs, tests, cache
- Excluye `*.egg-info/` explícitamente
- **Beneficio**: Imagen más limpia y segura

## Comparación de Tamaños (Estimado)

| Aspecto | Antes | Después |
|---------|-------|---------|
| Tamaño imagen | ~450-500 MB | ~250-300 MB |
| Tiempo build (cold) | ~2-3 min | ~1.5-2 min |
| Tiempo build (cached) | ~30-40s | ~10-15s |

## Cómo Usar

### Build normal:
```bash
docker build -t py_merkagro:latest .
```

### Build con BuildKit (más optimizado):
```bash
DOCKER_BUILDKIT=1 docker build -t py_merkagro:latest .
```

### Con docker-compose:
```yaml
build:
  context: ./py_merkagro
  dockerfile: Dockerfile
  args:
    BUILDKIT_INLINE_CACHE: 1
```

## Pasos para Validar en Producción

1. **Prueba el health check**:
   ```bash
   docker build -t py_merkagro:test .
   docker run -p 8000:8000 py_merkagro:test
   # En otra terminal:
   curl http://localhost:8000/docs
   ```

2. **Verifica el usuario non-root**:
   ```bash
   docker run py_merkagro:test whoami  # Debe mostrar: appuser
   ```

3. **Revisa el tamaño**:
   ```bash
   docker images py_merkagro
   ```

## Variables de Entorno Recomendadas para Producción

```dockerfile
# En docker-compose.yml o deployment
environment:
  - PYTHONUNBUFFERED=1
  - LOG_LEVEL=info
  - WORKERS=4  # Para uvicorn en producción
```

## Próximas Mejoras Opcionales

- [ ] Agregar `workers` en el CMD de uvicorn (depende de CPU)
- [ ] Usar Gunicorn + Uvicorn para mejor performance
- [ ] Agregar logging structure (JSON logs)
- [ ] Implementar graceful shutdown
- [ ] Agregar liveness + readiness probes separadas

## Seguridad

✅ Usuario non-root  
✅ Sin cache de pip  
✅ Minimal runtime image  
✅ Health checks configurados  
✅ Requirements pinned (versiones específicas)
