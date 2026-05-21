# Sistema Institucional de Gestión de Cursos y Ecosistema de Persistencia Relacional

## 📌 Descripción General
Este repositorio alberga un sistema de información robusto y escalable desarrollado bajo una arquitectura web monolítica utilizando **Flask** en el backend y **MySQL** como motor de persistencia relacional. El proyecto ha sido reestructurado exhaustivamente a partir de una plantilla base para implementar un ecosistema multi-módulo que abarca desde la planificación curricular de cursos hasta sistemas independientes de soporte técnico, administración clínica, inventario valorado y gestión de publicaciones bibliográficas.

Toda la interfaz de usuario ha sido optimizada mediante hojas de estilo avanzadas para ofrecer una experiencia inmersiva en **Modo Oscuro (Dark Mode)**, garantizando una estética visual sofisticada y profesional alineada con los estándares modernos de diseño de software.

---

## 🛠️ Arquitectura y Tecnologías Utilizadas
* **Backend:** Python 3.10+ / Flask (Arquitectura basada en factorías de aplicación y contextos del sistema)
* **Persistencia de Datos:** MySQL Server (Conectado de forma eficiente a través de SQLAlchemy y PyMySQL)
* **Validación Perimetral:** Flask-WTF / WTForms (Mitigación de inyecciones de datos y aseguramiento de integridad)
* **Seguridad y Criptografía:** Werkzeug Security (Generación de hashes criptográficos para contraseñas)
* **Frontend:** HTML5 Semántico / CSS3 Personalizado (Modo Oscuro nativo sin dependencias externas pesadas)

---

## 📊 Ecosistema de Persistencia (Modelos de Datos Avanzados)
El sistema cuenta con un set de **11 bases de datos relacionales independientes** completamente normalizadas bajo la firma de diseño del proyecto. Cada esquema implementa controles de integridad estrictos (`NOT NULL`), reglas de borrado lógico / restricciones de clave foránea (`ON DELETE CASCADE` / `ON DELETE RESTRICT`) y variables del mundo real:

1. **`gestion_cursos` (Módulo Principal):** Administración de asignaturas con control extendido de créditos académicos, cupos máximos, modalidades de impartición y auditoría temporal.
2. **`gestor_biblioteca`:** Control de acervo bibliográfico con estados dinámicos del inventario y volúmenes físicos.
3. **`gestor_proyectos_freelance`:** Planificación de tiempos de desarrollo mediante horas estimadas y auditoría interna de contratos.
4. **`administrador_eventos`:** Logística de accesibilidad, taquilla y control de capacidad máxima en salas.
5. **`inventario_personal`:** Control de activos valorados con códigos de rastreo únicos y actualización automatizada por el servidor.
6. **`seguimiento_tickets`:** Sistema Helpdesk con cascada inteligente y reasignación de personal técnico ante bajas.
7. **`consultas_medicas`:** Gestión de agendas clínicas con asignación dinámica de consultorios y diagnóstico diferido.
8. **`publicacion_articulos`:** CMS editorial con flujos de revisión avanzados y analíticas de lectura nativas.
9. **`encuestas_votaciones`:** Sistema de escrutinio con métricas automatizadas de participación masiva.
10. **`recetas_culinarias`:** Registro gastronómico con categorización por complejidad técnica.
11. **`biblioteca_digital_personal`:** Portal literario interactivo con almacenamiento de progreso de lectura en tiempo real.

---

## 🚀 Guía de Despliegue Local (Puesta en Marcha)

Siga con precisión los siguientes comandos en la terminal de su entorno de desarrollo para levantar la infraestructura de la aplicación:

### 1. Inicialización del Entorno Virtual
Aísle las dependencias del sistema ejecutando el entorno virtualizado de Python:
```bash
##  Credenciales de Acceso (Modo Pruebas)

Para evaluar las funcionalidades del sistema (CRUD, gobernanza y roles), puede utilizar la siguiente cuenta con privilegios de Administrador:

* **Correo:** administracion@inter.edu
* **Contraseña:** secure_admin_2026

*(Nota: Esta cuenta otorga acceso al directorio de usuarios y a la creación/eliminación del catálogo de cursos).*
# En sistemas Windows:
.\venv\Scripts\activate