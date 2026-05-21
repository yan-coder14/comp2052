from flask_wtf import FlaskForm
from wtforms import StringField, PasswordField, SubmitField, TextAreaField, SelectField, IntegerField
from wtforms.validators import DataRequired, Email, EqualTo, Length, NumberRange

# Formulario para el control de acceso de usuarios
class LoginForm(FlaskForm):
    email = StringField('Correo Electrónico', validators=[
        DataRequired(message="El correo electrónico es mandatorio."), 
        Email(message="Ingrese un formato de correo válido (ejemplo@inter.edu).")
    ])
    password = PasswordField('Contraseña de Acceso', validators=[
        DataRequired(message="La contraseña es requerida.")
    ])
    submit = SubmitField('Autenticar Acceso')


# Formulario para el alta de nuevos usuarios en el sistema (RBAC)
class RegisterForm(FlaskForm):
    username = StringField('Nombre de Usuario (Id)', validators=[
        DataRequired(message="El nombre de usuario es mandatorio.")
    ])
    email = StringField('Correo Electrónico Institucional', validators=[
        DataRequired(message="El correo es requerido."), 
        Email(message="Ingrese un formato de correo electrónico válido.")
    ])
    password = PasswordField('Clave de Seguridad', validators=[
        DataRequired(message="La clave es mandatoria."),
        Length(min=6, message="La contraseña debe contener al menos 6 caracteres.")
    ])
    confirm_password = PasswordField('Confirmar Clave de Seguridad', validators=[
        DataRequired(message="Debe confirmar su clave."), 
        EqualTo('password', message='Las contraseñas ingresadas no coinciden.')
    ])
    
    # Campo de selección de rol con opciones adaptadas
    role = SelectField(
        'Asignación de Rol Académico',
        choices=[('Student', 'Estudiante Universitario'), ('Professor', 'Personal Docente / Profesor')],
        validators=[DataRequired(message="Debe seleccionar un rol para el registro.")]
    )

    submit = SubmitField('Crear Expediente de Usuario')


# Formulario para la actualización de contraseñas por seguridad
class ChangePasswordForm(FlaskForm):
    old_password = PasswordField('Contraseña Actual', validators=[
        DataRequired(message="Se requiere la contraseña actual para validar su identidad.")
    ])
    new_password = PasswordField('Nueva Contraseña Segura', validators=[
        DataRequired(message="Defina la nueva contraseña."), 
        Length(min=6, message="Por seguridad, la nueva clave debe tener al menos 6 caracteres.")
    ])
    confirm_password = PasswordField('Confirmar Nueva Contraseña', validators=[
        DataRequired(message="Confirme la nueva contraseña."), 
        EqualTo('new_password', message='La confirmación no coincide con la nueva contraseña.')
    ])
    submit = SubmitField('Modificar Credenciales')


# Formulario Expandido para la Creación y Modificación de Cursos (Personalizado por Yaniel)
class CursoForm(FlaskForm):
    titulo = StringField('Título Oficial del Curso', validators=[
        DataRequired(message="El título del programa académico es obligatorio.")
    ])
    descripcion = TextAreaField('Sinopsis / Descripción Curricular', validators=[
        DataRequired(message="Debe proveer un extracto o descripción de los temas del curso.")
    ])
    
    # --- NUEVOS CAMPOS FORMULARIO (Alineados con tus columnas de models.py) ---
    creditos = IntegerField('Unidades de Crédito', default=3, validators=[
        DataRequired(message="Especifique los créditos de la asignatura."),
        NumberRange(min=1, max=6, message="Los créditos deben estar en un rango de 1 a 6.")
    ])
    modalidad = SelectField(
        'Modalidad de Instrucción',
        choices=[('En Línea', 'Completamente En Línea (Online)'), 
                 ('Presencial', 'Presencial Regular'), 
                 ('Híbrido', 'Formato Híbrido Semipresencial')],
        validators=[DataRequired()]
    )
    # ------------------------------------------------------------------------
    
    submit = SubmitField('Almacenar Cambios en Catálogo')