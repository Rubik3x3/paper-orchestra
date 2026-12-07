# PaperOrchestra en Windows: instalación y uso

Guía paso a paso para instalar PaperOrchestra en Windows 10 u 11 y generar un borrador de paper.
La instalación se hace una sola vez y lleva unos 20 minutos.

## Antes de empezar: qué es y qué no es

- **No es una app comercial.** Es código de investigación que publicaron investigadores de Google junto
  con un paper. No tiene soporte oficial y puede dejar de funcionar si Google cambia sus modelos.
- **No investiga por vos.** Necesita la idea ya desarrollada y los resultados de los experimentos.
- **Entrega un borrador.** Hay que revisar números, tablas y citas antes de enviarlo a una conferencia.
- **Tiene costo de uso.** El programa es gratis, pero cada paper usa la API de Gemini, que Google cobra
  aparte: aproximadamente US$5 a 15 por paper (sin gráficos es más barato).

## 1. Instalar los programas necesarios

### Python 3.12
1. Descargar desde https://www.python.org/downloads/ (versión 3.12).
2. En la primera pantalla del instalador, **marcar la casilla "Add python.exe to PATH"**.
3. Clic en "Install Now".

### MiKTeX (LaTeX, para armar el PDF)
1. Descargar desde https://miktex.org/download
2. Instalar con las opciones por defecto, pero en **"Install missing packages on-the-fly" elegir "Yes"**.
   Si queda en "Ask", el programa se puede trabar esperando una confirmación.

## 2. Descargar PaperOrchestra

1. Entrar a https://github.com/Rubik3x3/paper-orchestra
2. Botón verde **"Code" → "Download ZIP"**.
3. Descomprimir el ZIP en una carpeta fácil de encontrar, por ejemplo `C:\PaperOrchestra`.
   Evitar carpetas con acentos o dentro de OneDrive.

## 3. Instalar

Dentro de la carpeta, **doble clic en `instalar.bat`**. Se abre una ventana negra que:
- crea un entorno de Python solo para este programa (no toca el resto de la computadora),
- instala las librerías (tarda unos minutos),
- crea el archivo de configuración `.env` y lo abre en el Bloc de notas.

Si Windows muestra "Windows protegió su PC", clic en "Más información" → "Ejecutar de todas formas".

## 4. Configurar las claves

### Clave de Gemini (obligatoria, se paga por uso)
1. Entrar a https://aistudio.google.com/apikey con la cuenta de Google.
2. Clic en "Create API key" y copiarla.
3. Activar la facturación: en AI Studio, "Billing" (o en https://console.cloud.google.com/billing)
   y cargar una tarjeta. Sin facturación no se puede usar el modelo Gemini 3.1 Pro.
4. **Recomendado:** en Google Cloud → Facturación → "Presupuestos y alertas", crear un presupuesto
   mensual (por ejemplo US$50) para recibir un aviso si el gasto sube.

> La suscripción de Gemini (Google AI Pro/Ultra) **no sirve** para esto: la API se paga aparte.

### Clave de Semantic Scholar (recomendada, gratis)
Sirve para buscar la bibliografía sin bloqueos. Se pide en
https://www.semanticscholar.org/product/api (puede tardar unos días en llegar).

### Cargarlas
En el archivo `.env` (se abre con el Bloc de notas), pegar las claves después del `=`, sin espacios:

```
GEMINI_API_KEY=AIza...tu_clave...
SEMANTIC_SCHOLAR_API_KEY=tu_clave
```

Guardar y cerrar. **No compartas este archivo**: tiene tus claves.

## 5. Preparar los materiales

El programa necesita dos textos. En la carpeta `materiales_plantilla` hay un modelo de cada uno con
lo que tienen que incluir:

| Archivo | Qué tiene |
|---|---|
| `idea_sparse.md` | El problema, la hipótesis, cómo funciona el método y los aportes |
| `experimental_log.md` | Datasets, métricas, comparaciones, hiperparámetros, **todas las tablas con los números reales** y observaciones |
| imágenes (opcional) | Diagramas que ya tengas, en PNG o JPG |

Se pueden escribir en español o inglés; el paper sale en inglés. Si los tenés en Word, en la interfaz
podés copiar y pegar el texto directamente. **Lo que no esté en estos textos no va a estar en el paper:**
el programa no inventa datos.

En `materiales_ejemplo` hay un caso completo (de un paper real de CVPR 2025) para ver cómo quedan.

## 6. Generar el paper

1. **Doble clic en `abrir_interfaz.bat`.** Se abre una ventana negra (no cerrarla) y, a los pocos
   segundos, el navegador en http://localhost:8501
2. En la barra de la izquierda elegir:
   - **Modelo:** `gemini-3.1-pro-preview` (mejor calidad) o `gemini-3-flash-preview` (más barato, para probar).
   - **Template:** formato de la conferencia (`cvpr2025` o `iclr2025`).
   - **Plotting:** "Yes" para que genere gráficos (más caro), "No" para usar solo tus imágenes.
   - **Email:** la interfaz lo pide para arrancar (escribirlo y "Confirm Email"). Solo manda un aviso
     si configuraste `SMTP_EMAIL` y `SMTP_PASSWORD` en `.env`; si no, se ignora.
3. **Idea:** pegar el texto o subir el archivo `.md` / `.txt`.
4. **Experimental log:** igual, pegar o subir.
5. **Figuras (opcional):** subir cada imagen con una descripción corta.
6. Iniciar. Tarda unos 30 a 40 minutos; se ve el avance de cada etapa en pantalla.
7. Al terminar aparece el botón "Download PDF". Todos los archivos (PDF y LaTeX para editar en
   Overleaf) quedan en la carpeta `demo_logs`, **al lado** de la carpeta del programa
   (por ejemplo `C:\PaperOrchestra\demo_logs` si el programa está en `C:\PaperOrchestra\paper-orchestra-main`).

### Sin interfaz (opcional)
Con los dos archivos en una carpeta:

```
generar_paper.bat C:\ruta\a\mis_materiales cvpr2025 false
```

(el último valor es `true` para generar gráficos). El resultado queda en `paper_output_<fecha>`.

## 7. Revisar el resultado

- Comparar cada número de las tablas con tus resultados.
- Revisar que las citas sean pertinentes (son papers reales, pero conviene leer las que se usan).
- Completar autores y agradecimientos al final: el borrador sale anónimo, como piden las conferencias.
- Muchas conferencias y revistas piden declarar el uso de IA en la escritura.

## Problemas comunes

| Problema | Solución |
|---|---|
| `instalar.bat` dice que no encuentra Python | Reinstalar Python marcando "Add python.exe to PATH" y reiniciar la computadora |
| Aviso "No encontré LaTeX" | Instalar MiKTeX (paso 1) y volver a ejecutar `instalar.bat` |
| Error de clave o "API key not valid" | Revisar `.env`: la clave pegada completa, sin espacios ni comillas |
| Error de facturación o "quota" | Activar la facturación en Google AI Studio (paso 4) |
| La bibliografía tarda mucho o falla | Agregar la clave de Semantic Scholar en `.env` |
| Error con el modelo de imágenes | En `.env`, cambiar `IMAGE_MODEL_NAME=gemini-3-pro-image` |
| El navegador no abre solo | Abrir a mano http://localhost:8501 |
| Se cortó a la mitad | Cerrar la ventana negra, volver a abrir `abrir_interfaz.bat` y reintentar |

Para ver cuánto se gastó: https://aistudio.google.com → "Usage" / "Billing".
