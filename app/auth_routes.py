from flask import Blueprint, render_template, redirect, url_for, flash
from app.forms import LoginForm, RegisterForm
from app.models import db, User, Role
from flask_login import login_user, logout_user

# Blueprint de autenticación: Control de accesos y registros
auth = Blueprint('auth', __name__)

@auth.route('/login', methods=['GET', 'POST'])
def gestionar_ingreso():
    """
    Autentica las credenciales de un usuario y le otorga acceso al tablero principal.
    """
    formulario_login = LoginForm()

    # Procesamiento del formulario al hacer submit
    if formulario_login.validate_on_submit():
        usuario_encontrado = User.query.filter_by(email=formulario_login.email.data).first()

        # Validación de existencia de usuario y hash de contraseña
        if usuario_encontrado and usuario_encontrado.check_password(formulario_login.password.data):
            login_user(usuario_encontrado)
            return redirect(url_for('main.dashboard'))

        # Mensaje de advertencia personalizado si fallan las credenciales
        flash('Las credenciales ingresadas no coinciden con nuestros registros. Intente nuevamente.')

    # Renderiza la vista del login pasándole el formulario camuflado
    return render_template('login.html', form=formulario_login)

@auth.route('/register', methods=['GET', 'POST'])
def registrar_nuevo_usuario():
    """
    Da de alta un nuevo usuario en la base de datos vinculándole su rol seleccionado.
    """    
    formulario_registro = RegisterForm()
    
    # Procesamiento si la validación de WTForms es exitosa
    if formulario_registro.validate_on_submit():
        # Búsqueda del rol asignado en el formulario
        rol_asignado = Role.query.filter_by(name=formulario_registro.role.data).first()

        # Instancia del nuevo modelo User con los datos validados
        nuevo_usuario = User(
            username=formulario_registro.username.data,
            email=formulario_registro.email.data,
            role=rol_asignado
        )
        nuevo_usuario.set_password(formulario_registro.password.data)

        # Transacción segura a la base de datos MySQL
        db.session.add(nuevo_usuario)
        db.session.commit()

        # Mensaje de éxito en español institucional
        flash('Su cuenta ha sido creada exitosamente. Ya puede autenticarse en el sistema.')
        return redirect(url_for('auth.gestionar_ingreso'))
    
    # Renderiza la vista de registro
    return render_template('register.html', form=formulario_registro)

@auth.route('/logout')
def cerrar_sesion_usuario():
    """
    Destruye la sesión activa del usuario y limpia las cookies de navegación.
    """
    logout_user()
    return redirect(url_for('auth.gestionar_ingreso'))