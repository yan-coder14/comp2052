from app import db, login_manager
from flask_login import UserMixin
from werkzeug.security import generate_password_hash, check_password_hash
from datetime import datetime

# Carga un usuario desde su ID para el manejo interno de sesiones de Flask-Login
@login_manager.user_loader
def cargar_sesion_usuario(user_id):
    return User.query.get(int(user_id))

# Modelo de roles del sistema administrativo (Admin, Professor, Student)
class Role(db.Model):
    __tablename__ = 'role'
    
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(64), unique=True, nullable=False)

    # Relación uno-a-muchos con la tabla de usuarios
    users = db.relationship('User', backref='role', lazy=True)


# Modelo de usuarios con control de acceso basado en roles (RBAC)
class User(UserMixin, db.Model):
    __tablename__ = 'user'
    
    id = db.Column(db.Integer, primary_key=True)
    username = db.Column(db.String(64), unique=True, nullable=False)
    email = db.Column(db.String(120), unique=True, nullable=False)
    password_hash = db.Column(db.String(256), nullable=False)
    role_id = db.Column(db.Integer, db.ForeignKey('role.id'), nullable=False)

    # Vinculación del profesor con los cursos que imparte bajo su tutela
    cursos = db.relationship('Curso', backref='profesor', lazy=True)

    def set_password(self, password: str):
        """
        Genera un cifrado seguro (hash) para la contraseña antes de almacenarla.
        """
        self.password_hash = generate_password_hash(password)

    def check_password(self, password: str) -> bool:
        """
        Compara la contraseña en texto plano contra el hash almacenado en la base de datos.
        """
        return check_password_hash(self.password_hash, password)


# Modelo extendido de Programas Académicos (Cursos) - Personalizado por Yaniel
class Curso(db.Model):
    __tablename__ = 'curso'

    id = db.Column(db.Integer, primary_key=True)
    titulo = db.Column(db.String(100), nullable=False)
    descripcion = db.Column(db.Text, nullable=False)
    
    # --- NUEVAS COLUMNAS EXCLUSIVAS (Tu firma de código) ---
    creditos = db.Column(db.Integer, default=3, nullable=False)       # Valor por defecto de 3 créditos
    modalidad = db.Column(db.String(50), default="En Línea", nullable=False)  # En Línea, Presencial, Híbrido
    cupo_maximo = db.Column(db.Integer, default=30, nullable=False)   # Límite de estudiantes admitidos
    fecha_creacion = db.Column(db.DateTime, default=datetime.utcnow)   # Registra cuándo se abrió el curso
    # -------------------------------------------------------

    profesor_id = db.Column(db.Integer, db.ForeignKey('user.id'), nullable=False)