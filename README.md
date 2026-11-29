
# AgendaTurnos - DevOps Semana 8

## 1. Descripción del proyecto

AgendaTurnos es un portal web de información y solicitud de horas
médicas para una red de centros de atención ambulatoria.

El proyecto implementa prácticas de integración continua,
despliegue controlado, monitoreo y evaluación del desempeño
mediante Docker, Nginx y GitHub Actions.

Corresponde a una aplicación estática desarrollada con fines
académicos para la asignatura DevOps de Instituto Profesional IACC.

## 2. Funcionalidades

- Visualización de especialidades médicas.
- Consulta de horarios disponibles simulados.
- Formulario demostrativo de solicitud de horas.
- Visualización del estado informativo del servicio.
- Página de verificación de disponibilidad.
- Diseño adaptable a dispositivos móviles.
- Pipeline automatizado de integración y despliegue continuo.

El formulario no realiza reservas reales ni almacena información
personal. El proyecto no utiliza bases de datos ni servicios externos.

## 3. Tecnologías utilizadas

| Tecnología | Propósito |
|---|---|
| HTML5 | Estructura del portal web |
| CSS3 | Diseño visual y adaptable |
| Nginx | Servidor web |
| Docker | Contenerización de la aplicación |
| Docker Compose | Administración del servicio |
| Git | Control de versiones |
| GitHub | Repositorio de código fuente |
| GitHub Actions | Automatización del pipeline CI/CD |
| PowerShell | Ejecución de comandos y pruebas locales |
| Visual Studio 2022 | Entorno de desarrollo |

## 4. Estructura del proyecto

```text
s8-proyecto-devops/
├── .github/
│   └── workflows/
│       └── ci-cd.yml
├── src/
│   ├── index.html
│   ├── styles.css
│   └── verificacion.html
├── evidencias/
├── .gitignore
├── Dockerfile
├── compose.yaml
└── README.md
```

## 5. Requisitos previos

- Docker Desktop instalado y ejecutándose.
- Docker Compose.
- Git.
- Navegador web.
- Puerto 8080 disponible.

## 6. Ejecución local

Desde la carpeta raíz del proyecto, ejecutar:

```bash
docker compose config
docker compose up -d --build
docker compose ps
```

Acceder al portal principal:

http://localhost:8080

Acceder a la página de verificación:

http://localhost:8080/verificacion.html

## 7. Verificación del servicio

Comprobar la respuesta HTTP desde PowerShell:

```powershell
curl.exe -I http://localhost:8080/verificacion.html
```

Comprobar el contenido esperado:

```powershell
curl.exe -s http://localhost:8080/verificacion.html |
    Select-String "SERVICIO_OK"
```

Resultados esperados:

- Código HTTP 200 OK.
- Marcador SERVICIO_OK.
- Contenedor en estado healthy.

## 8. Pipeline CI/CD

El workflow se encuentra en:

.github/workflows/ci-cd.yml

El pipeline se activa mediante eventos push y pull request.

### Build

- Descarga del código fuente.
- Validación de Docker Compose.
- Construcción de la imagen Docker.
- Exportación de la imagen como artefacto.

### Test

- Descarga de la imagen construida.
- Ejecución del contenedor.
- Validación de archivos HTML y CSS.
- Comprobación de la página principal.
- Verificación de la ruta verificacion.html.
- Consulta de logs.
- Limpieza del entorno de pruebas.

### Deploy

- Ejecución condicionada al éxito del job test.
- Activación exclusiva mediante push a la rama main.
- Despliegue simulado mediante Docker Compose.
- Comprobación del estado del contenedor.
- Verificación HTTP del servicio.
- Finalización limpia del entorno.

El despliegue se realiza en un entorno temporal de GitHub Actions.
No se publica la aplicación en un servidor externo.

## 9. Monitoreo del servicio

Consultar el estado del contenedor:

```bash
docker compose ps
```

Consultar registros:

```bash
docker logs agendaturnos-web
```

Consultar métricas de recursos:

```bash
docker stats --no-stream agendaturnos-web
```

Las métricas permiten observar:

- Consumo de CPU.
- Uso de memoria.
- Tráfico de red.
- Operaciones de entrada y salida de bloque.
- Cantidad de procesos (PIDs).

## 10. Prueba controlada de una ruta inexistente

Desde PowerShell:

```powershell
curl.exe -I http://localhost:8080/ruta-inexistente.html
```

Resultado esperado:

HTTP 404 Not Found

Consultar posteriormente los registros:

```bash
docker logs agendaturnos-web
```

## 11. Detención del servicio

```bash
docker compose down
```

Este comando detiene y elimina el contenedor y la red creada
por Docker Compose, sin eliminar el código fuente del proyecto.

## 12. Seguridad y buenas prácticas

- No se utilizan credenciales ni datos personales reales.
- El archivo .gitignore excluye archivos innecesarios y privados.
- El despliegue depende de pruebas automatizadas exitosas.
- Se utiliza un healthcheck para verificar la disponibilidad.
- Se configura la rotación de logs.
- Los entornos temporales se eliminan al finalizar el pipeline.

## 13. Información académica

- Institución: Instituto Profesional IACC.
- Asignatura: DevOps.
- Código: DEVPS1301.
- Evaluación: Semana 8.
- Unidad: Unidad 3.
- Año: 2026.
- Proyecto: AgendaTurnos.
- Versión: 1.0.0.

## 14. Estrategia de control de cambios

Los cambios del proyecto se pueden desarrollar en ramas
secundarias y validar mediante pull requests antes de su
incorporación a la rama principal.

El pipeline ejecuta los procesos de build y test para
comprobar la calidad técnica de los cambios, mientras
que el despliegue se reserva para los eventos push
sobre la rama main.
