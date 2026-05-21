import os

class Config:
    """
    Configuración global de la arquitectura de la aplicación Flask.
    Diseñada con flexibilidad para entornos de desarrollo y producción,
    manejando el ecosistema de persistencia relacional de forma dinámica.
    """

    # Clave secreta perimetral para la protección de sesiones y mitigación de ataques CSRF
    SECRET_KEY = os.environ.get('SECRET_KEY', 'seguridad-perimetral-token-flask-2026')
    SQLALCHEMY_DATABASE_URI = 'mysql+pymysql://root@localhost/gestion_cursos'

    # Identificador dinámico de la base de datos activa dentro del ecosistema (Por defecto: gestion_cursos)
    _DB_NAME = os.environ.get('ACTIVE_DB_NAME', 'gestion_cursos')

    # URI de conexión al motor de persistencia relacional (MySQL via PyMySQL)
    SQLALCHEMY_DATABASE_URI = f'mysql+pymysql://root@localhost/{_DB_NAME}'
    

    # Desactivar el rastreo de modificaciones nativo de SQLAlchemy para optimizar el rendimiento de memoria
    # y mitigar sobrecostos de procesamiento en el servidor de aplicaciones
    SQLALCHEMY_TRACK_MODIFICATIONS = False