# Fix: Error de Validación de Teléfono

## Problema
Error: "Error al añadir candidato: Datos inválidos: Error: Invalid phone"

## Causa
La validación del teléfono era muy estricta:
- Requería exactamente 9 dígitos
- Debía empezar con 6, 7 o 9
- No aceptaba espacios, guiones u otros caracteres
- No manejaba correctamente cadenas vacías

## Solución Aplicada

### 1. Backend - Validación Mejorada (`validator.ts`)
- Ahora acepta cadenas vacías (el teléfono es opcional)
- Normaliza el teléfono removiendo espacios, guiones y paréntesis antes de validar
- Maneja correctamente valores null/undefined

### 2. Backend - Normalización en Servicio (`candidateService.ts`)
- Normaliza el teléfono antes de la validación
- Convierte cadenas vacías a null

### 3. Frontend - Mejoras en el Formulario (`AddCandidateForm.js`)
- Limpia automáticamente el teléfono mientras el usuario escribe (remueve espacios, guiones)
- Agrega placeholder con ejemplo del formato esperado
- Agrega texto de ayuda explicando el formato

## Formato de Teléfono Válido

- **Formato**: 9 dígitos empezando con 6, 7 o 9
- **Ejemplos válidos**: 
  - `612345678`
  - `712345678`
  - `912345678`
- **Campo opcional**: Puede dejarse vacío

## Para Aplicar los Cambios

1. **Reiniciar el backend**:
   ```bash
   # Detener el backend actual
   lsof -ti:3010 | xargs kill
   
   # Recompilar
   cd backend
   npm run build
   
   # Iniciar de nuevo
   npm start
   ```

2. **Recargar el frontend** (si está corriendo):
   - Simplemente recarga la página en el navegador (F5 o Cmd+R)

## Pruebas

Ahora deberías poder:
- ✅ Dejar el teléfono vacío
- ✅ Ingresar teléfono con espacios: "612 345 678"
- ✅ Ingresar teléfono con guiones: "612-345-678"
- ✅ Ingresar teléfono sin formato: "612345678"

Todos estos formatos serán aceptados y normalizados automáticamente.

