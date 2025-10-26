# 🤖 Sistema de Automatización RPA - Análisis de Productos

## 📋 Descripción General

Automatización robótica de procesos (RPA) desarrollada con PIX Studio que implementa un flujo end-to-end para:

- Consumo de API REST (Fake Store API)
- Procesamiento y análisis de datos
- Almacenamiento en base de datos SQLite
- Generación de reportes Excel con estadísticas
- Integración con Microsoft OneDrive
- Envío automatizado mediante formulario web

---

## 🎯 Objetivos del Proyecto

Demostrar competencias en:

- **Integración de APIs REST**
- **Manipulación de bases de datos**
- **Generación dinámica de reportes**
- **Integración con servicios cloud (OneDrive)**
- **Automatización web**

---

## 🏗️ Arquitectura del Sistema

```
┌─────────────────┐
│   Fake Store    │
│      API        │
└────────┬────────┘
         │ GET /products
         ▼
┌─────────────────┐
│   PIX Studio    │
│   Automation    │
└────────┬────────┘
         │
         ├──► 📄 JSON Local (Logs/)
         │
         ├──► 💾 SQLite Database (Database/productos.db)
         │
         ├──► 📊 Excel Report (Reportes/)
         │         ├─ Hoja 1: Datos completos
         │         └─ Hoja 2: Estadísticas
         │
         ├──► ☁️  OneDrive (JSON + Excel)
         │
         └──► 🌐 Google Forms
```

---

## 📦 Estructura del Proyecto

```
📁 PruebaRPA_Yomar_Suarez/
├── 📁 Database/
│   └── 📄 productos.db              # Base de datos SQLite
├── 📁 Logs/
│   └── 📄 Productos_YYYY-MM-DD.json # Respuesta API en JSON
├── 📁 Reportes/
│   └── 📄 Reporte_Productos_YYYY-MM-DD.xlsx
├── 📁 Evidencias/
│   └── 📄 formulario_confirmacion.png
└── 📄 Main.pix                       # Flujo principal
```

---

## ⚙️ Tecnologías Utilizadas

| Tecnología              | Propósito                     |
| ----------------------- | ----------------------------- |
| **PIX Studio**          | Plataforma RPA principal      |
| **Microsoft Graph API** | Integración con OneDrive      |
| **SQLite**              | Base de datos local           |
| **Excel Interop**       | Generación de reportes        |
| **Google Forms**        | Formulario de envío           |
| **REST API**            | Consumo de Fake Store API     |
| **C# / .NET**           | Scripting y lógica de negocio |

---

## 🔄 Flujo del Proceso

### **Fase 1: Obtención de Datos**

1. Consumo de API REST (GET https://fakestoreapi.com/products)
2. Validación de respuesta exitosa (HTTP 200)
3. Deserialización de JSON

### **Fase 2: Almacenamiento Local**

4. Guardado de JSON en `/Logs/Productos_[fecha].json`
5. Creación de base de datos SQLite si no existe
6. Inserción de registros en tabla `productos`

### **Fase 3: Subida a OneDrive**

7. Autenticación con Microsoft Graph API
8. Creación de carpeta `/RPA/` en OneDrive
9. Subida de archivo JSON

### **Fase 4: Generación de Reporte**

10. Creación de libro Excel con 2 hojas:
    - **Hoja "Productos"**: Datos completos (ID, Título, Precio, Categoría)
    - **Hoja "Resumen"**: Estadísticas agregadas por categoría
11. Guardado en `/Reportes/`

### **Fase 5: Subida de Reporte a OneDrive**

12. Creación de carpeta `/RPA/Reportes/`
13. Subida de archivo Excel
14. Mensaje de confirmación con estado

### **Fase 6: Envío por Formulario Web**

15. Apertura de navegador (Firefox)
16. Completado de campos del formulario:
    - Nombre del colaborador
    - Fecha de generación
    - Comentarios (con resumen de ejecución)
17. Cierre de navegador

---

## 📊 Características del Reporte Excel

### **Hoja 1: Productos**

- ID del producto
- Título completo
- Precio
- Categoría

### **Hoja 2: Resumen Estadístico**

Incluye por cada categoría:

- Cantidad de productos
- Precio promedio
- Precio mínimo
- Precio máximo
- Total de ventas proyectado

**Ejemplo de salida:**

| Categoría   | Cantidad | Precio Promedio | Min     | Max     | Total     |
| ----------- | -------- | --------------- | ------- | ------- | --------- |
| Electronics | 8        | $250.50         | $109.95 | $999.99 | $2,004.00 |
| Jewelery    | 5        | $150.20         | $55.99  | $350.00 | $751.00   |

---

## 🔐 Configuración de Autenticación

### **Microsoft Graph API (OneDrive)**

El proyecto utiliza autenticación de aplicación con las siguientes credenciales:

```
Tenant ID: xxxxxxxxxxxxxxxxxxxxxxx
Client ID: xxxxxxxxxxxxxxxxxxxxxxx
Client Secret: [Almacenado de forma segura]
```

**Permisos requeridos:**

- `Files.ReadWrite.All`

**Endpoint de autenticación:**

```
POST https://login.microsoftonline.com/{tenant}/oauth2/v2.0/token
```

---

## 🛠️ Instalación y Configuración

### **Requisitos Previos**

- PIX Studio instalado
- .NET Framework 4.7.2+
- Navegador Firefox o Chrome
- Conexión a internet

### **Configuración**

1. Clonar o descargar el proyecto
2. Abrir `Main.pix` en PIX Studio
3. Configurar credenciales de Microsoft Graph (si es necesario)
4. Verificar permisos de escritura en carpetas locales
5. Ejecutar el flujo

---

## ⚠️ Desafíos Técnicos y Soluciones

### **1. Integración con OneDrive**

**Desafío:** Autenticación OAuth y manejo de tokens de acceso.

**Solución:** Implementación de flujo de credenciales de cliente con renovación automática de tokens.

### **2. Generación de Excel con Interop**

**Desafío:** Excel Interop presenta errores RPC ocasionales debido a la naturaleza COM.

**Solución:**

- Uso de tiempos de espera extendidos (2-4 segundos)
- Configuración de Excel en modo visible
- Cierre apropiado de recursos

### **3. Carga de Archivos en Google Forms**

**Desafío:** Google Forms usa diálogo personalizado de Google Drive, no `<input type="file">` estándar.

**Solución implementada:**

- Completado de todos los campos del formulario
- Documentación de la ruta del archivo en comentarios

**Soluciones intentadas:**

1. ✅ Web automation con XPath y selectores CSS
2. ✅ Inyección de JavaScript para manipulación del DOM
3. ✅ Desktop automation con UIAutomation
4. ⚠️ Coordenadas fijas (Pendiente de resolución)

**Recomendación para producción:**

- Usar Jotform o Typeform (mejor soporte para automatización)
- Implementar API directa de Google Forms con OAuth
- Utilizar Selenium WebDriver con manejo de diálogos nativos

---

## 📈 Métricas del Proyecto

- **Líneas de código:** ~90 actividades PIX
- **APIs integradas:** 2 (Fake Store API + Microsoft Graph)
- **Tiempo de ejecución promedio:** 45-60 segundos
- **Productos procesados:** 20
- **Categorías analizadas:** 4

---

## 🎥 Video Demostrativo

Adjunto al correo.

Duración: 5 minutos

**Contenido:**

- Explicación del flujo de automatización
- Ejecución en tiempo real
- Revisión de resultados generados
- Discusión de desafíos técnicos

---

## 🔗 Enlaces Importantes

- **Repositorio GitHub:** https://github.com/yomarsuarez/RPA_PROJECT_PIX_STUDIO
- **Video demostrativo:** https://www.youtube.com/watch?v=AdfzOKsk8z0
- **Formulario utilizado:** https://forms.gle/MRzL2cat9AW3NxRLA

---

## 🚀 Mejoras Futuras

1. **Escalabilidad**

   - Procesamiento por lotes para múltiples endpoints
   - Paralelización de tareas independientes

2. **Notificaciones**

   - Envío de emails al completar el proceso
   - Alertas en caso de errores

3. **Dashboard**

   - Panel web para visualización de estadísticas
   - Historial de ejecuciones

4. **Integración adicional**

   - Power BI para análisis avanzado
   - Webhook para notificaciones en tiempo real

5. **Robustez**
   - Implementación de reintentos automáticos
   - Sistema de logging más detallado
   - Validaciones adicionales de datos

---

## 📝 Notas Importantes

### **Timestamps Dinámicos**

Todos los archivos generados incluyen timestamp:

```
Productos_2025-10-25.json
Reporte_Productos_2025-10-25.xlsx
```

Esto permite:

- Trazabilidad de ejecuciones
- Historial de reportes
- No sobrescritura de archivos anteriores

---

## 👨‍💻 Autor

**Yomar Alveiro Suarez Rozo**

- Email: yomaralveiro.suarez@gmail.com
- Proyecto: Prueba técnica RPA

---

## 📄 Licencia

Este proyecto fue desarrollado como parte de una prueba técnica.

---

## 🙏 Agradecimientos

- **PIX Studio** por la plataforma RPA
- **Fake Store API** por el endpoint público de pruebas
- **Microsoft Graph API** por la documentación clara

---

## 📞 Soporte

Para preguntas o comentarios sobre este proyecto, contactar a:

- Email: yomaralveiro.suarez@gmail.com

---

**Última actualización:** Octubre 25, 2025

**Versión:** 1.0
