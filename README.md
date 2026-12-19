S1 – Implementación de infraestructura reproducible con Bicep

Estudiante: Evelyn Valencia
Proyecto: Comercial Andina
Actividad: Tarea 1 – Infraestructura como Código (IaC)
Tecnología: Microsoft Azure Bicep
Región: Brazil South (brazilsouth)

1. Descripción del proyecto

El presente proyecto tiene como objetivo implementar una solución de Infraestructura como Código (IaC) utilizando Azure Bicep para la empresa Comercial Andina.

La solución permite proteger los documentos almacenados en Azure Blob Storage mediante la funcionalidad de eliminación temporal de blobs (Soft Delete), facilitando la recuperación de archivos eliminados accidentalmente.

Se utiliza una plantilla Bicep reutilizable y parametrizada para gestionar los entornos de desarrollo (dev) y pruebas (test), manteniendo las configuraciones de seguridad.

2. Objetivos
Crear una cuenta de almacenamiento en Azure.
Crear un contenedor privado de Blob Storage.
Habilitar la eliminación temporal de blobs.
Parametrizar el período de retención.
Reutilizar una misma plantilla para diferentes entornos.
Validar las plantillas mediante compilación y linting.
Utilizar Bicep Snapshot para detectar y controlar cambios.
Mantener la trazabilidad mediante Git y GitHub.
3. Estructura del proyecto
text
Valencia_Evelyn_Tarea1/
│
├── infra/
│   ├── main.bicep
│   ├── modules/
│   │   └── storage.bicep
│   └── parameters/
│       ├── dev.bicepparam
│       └── test.bicepparam
│
├── snapshots/
│
├── evidence/
│
├── video/
│
└── README.md

4. Arquitectura de la solución

La solución utiliza los siguientes recursos y configuraciones:

Azure Storage Account.
Azure Blob Storage.
Contenedor privado para documentos.
Soft Delete habilitado.
Período de retención parametrizado.
Acceso público a blobs deshabilitado.
Conexiones HTTPS obligatorias.
TLS 1.2 como versión mínima.
Región Brazil South.

La plantilla principal main.bicep recibe los parámetros y utiliza el módulo storage.bicep para crear los recursos.

5. Configuración inicial

Se establecieron los siguientes períodos de retención:

Entorno	Región	Retención inicial
dev	Brazil South	7 días
test	Brazil South	14 días

Los valores se encuentran definidos en los archivos .bicepparam, permitiendo reutilizar la misma plantilla para ambos entornos.

6. Nueva solicitud empresarial

Comercial Andina solicitó ampliar el período de retención del entorno de pruebas de 14 a 30 días, manteniendo sin modificaciones el entorno de desarrollo.

Para cumplir este requerimiento se modificó únicamente el parámetro retentionDays del archivo test.bicepparam.

7. Configuración final
Entorno	Retención inicial	Retención final
dev	7 días	7 días
test	14 días	30 días

El cambio se aplicó exclusivamente al entorno test.

8. Validaciones realizadas

Se realizaron las siguientes comprobaciones:

Compilación de las plantillas mediante az bicep build.
Validación de archivos de parámetros mediante az bicep build-params.
Ejecución del linter mediante az bicep lint.
Generación de Snapshots iniciales para dev y test.
Comparación de Snapshots antes de actualizar la referencia.
Comprobación de que dev mantiene sus 7 días.
Detección del cambio de 14 a 30 días en test.
Actualización únicamente del Snapshot de test.
Validación final de ambos entornos.
9. Resultados obtenidos

La solución permite gestionar dos entornos mediante una misma plantilla Bicep.

Se comprobó mediante Bicep Snapshot que el cambio solicitado afecta únicamente al entorno test, mientras que el entorno dev conserva su configuración original.

Los Snapshots permiten mantener una referencia de la infraestructura declarada y detectar modificaciones inesperadas.

Nota: Las comprobaciones locales se realizaron sin necesidad de desplegar recursos en Azure.

10. Control de versiones

Se utilizó Git para registrar las diferentes etapas del proyecto.

Commits principales:

feat: implementacion de infraestructura Bicep
feat: agrega snapshots iniciales de dev y test
feat: actualiza retencion de test a 30 dias
11. Evidencias

En la carpeta evidence/ se incluyen las capturas correspondientes a:

Compilación de Bicep.
Validación de parámetros.
Resultados del linter.
Snapshots iniciales.
Comparación de Snapshots.
Validación final de los entornos.
Historial de commits de Git.
12. Video demostrativo

Enlace al video de demostración (máximo 1 minuto):

https://drive.google.com/file/d/1cl5wZFG66KT3nEeLJUM1D5wwfZYJL1QM/view?usp=sharing

13. Documentación oficial
Azure Blob Services en Bicep
Contenedores Blob en Bicep
Documentación de Bicep
Bicep CLI
Operación What-if

Proyecto académico – Infraestructura como Código con Azure Bicep.