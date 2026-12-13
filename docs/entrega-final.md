# Presentación escrita de TaskFlow

## 1. Proyecto
- Repositorio: https://github.com/Jbello18/TaskFlow-JohnBello
- APK: archivo `app-release.apk` (generado desde `build/app/outputs/flutter-apk/app-release.apk` y adjuntado en la entrega de la plataforma).
- Problema que resuelve: permite a los estudiantes organizar sus actividades académicas semanales en un solo lugar, priorizar entregas y distinguir rápidamente entre tareas pendientes y completadas, incluso ante fallos temporales de conectividad.
- Usuario objetivo: estudiante universitario que necesita planificar y dar seguimiento a sus tareas y entregas semanales desde Android.
- Historial: el repositorio muestra al menos 16 commits del curso.

## 2. Resultado de la aplicación

![Listado remoto de tareas](capturas/01-lista.png)
Muestra la pantalla principal con las tareas obtenidas desde la API, su prioridad, estado y los controles para buscar por título o filtrar solo pendientes.

![Detalle de una tarea](capturas/02-detalle.png)
Muestra la vista individual de una tarea seleccionada, permitiendo marcarla como completada, editar su título o eliminarla con confirmación.

![Formulario y validación](capturas/03-formulario.png)
Muestra el formulario de creación de tareas con validación de título obligatorio, selección de prioridad y fecha límite opcional.

![Error recuperable y Reintentar](capturas/04-error.png)
Muestra el mensaje controlado cuando falla la conexión con el servidor y el botón **Reintentar** para recuperar el listado sin cerrar la aplicación.

## 3. Cómo funciona
- Arquitectura: View → ViewModel → Repository → TaskApiService → API.
- API y endpoint utilizado: `https://jsonplaceholder.typicode.com` mediante los endpoints `GET /todos?userId=2`, `POST /todos`, `PATCH /todos/:id` y `DELETE /todos/:id`.
- Flujo comprobado: carga remota del listado (`GET`), apertura de detalle por identificador (`/task/:id`), creación (`POST`), edición (`PATCH`) y eliminación (`DELETE`) de tareas, filtrado local y recuperación ante errores de red.
- Pruebas: `flutter analyze` finaliza sin advertencias (`No issues found!`) y `flutter test` aprueba todas las pruebas unitarias y de widgets (`All tests passed!`).
- Limitación conocida: JSONPlaceholder simula las operaciones de escritura (`POST`, `PATCH` y `DELETE` devuelven éxito HTTP y actualizan el estado en memoria durante la sesión), pero no persiste los cambios en el servidor al recargar desde la API.