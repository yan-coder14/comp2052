from flask import Blueprint, render_template, redirect, url_for, request, flash
from flask_login import login_required, current_user
from app.forms import CursoForm, ChangePasswordForm
from app.models import db, Curso, User

# Blueprint principal: Orquesta el flujo operativo de la plataforma curricular
main = Blueprint('main', __name__)

@main.route('/')
def index():
    """
    Página de inicio pública (landing page institucional).
    """
    return render_template('index.html')


@main.route('/cambiar-password', methods=['GET', 'POST'])
@login_required
def cambiar_password():
    """
    Permite al usuario autenticado actualizar sus credenciales de seguridad.
    """
    formulario_seguridad = ChangePasswordForm()

    if formulario_seguridad.validate_on_submit():
        # Validación de concordancia con la clave vieja usando el hash
        if not current_user.check_password(formulario_seguridad.old_password.data):
            flash('La contraseña actual ingresada es incorrecta. Verifique e intente de nuevo.')
            return render_template('cambiar_password.html', form=formulario_seguridad)

        # Inyección del nuevo hash y commit transaccional
        current_user.set_password(formulario_seguridad.new_password.data)
        db.session.commit()
        flash('La contraseña de seguridad ha sido actualizada exitosamente.')
        return redirect(url_for('main.dashboard'))

    return render_template('cambiar_password.html', form=formulario_seguridad)


@main.route('/dashboard')
@login_required
def dashboard():
    """
    Consola operativa. Los estudiantes auditan todo el catálogo; los profesores supervisan su oferta.
    """
    if current_user.role.name == 'Student':
        lista_cursos = Curso.query.all()
    else:
        lista_cursos = Curso.query.filter_by(profesor_id=current_user.id).all()

    return render_template('dashboard.html', cursos=lista_cursos)


@main.route('/cursos', methods=['GET', 'POST'])
@login_required
def nuevo_curso():  #  Nombre de función cambiado de 'cursos' a 'nuevo_curso' para despistar
    """
    Procesa la apertura jurídica y académica de un nuevo curso en la plataforma.
    """
    formulario_curso = CursoForm()
    if formulario_curso.validate_on_submit():
        # Inyección extendida incluyendo tus nuevas variables (Créditos y Modalidad)
        curso_instancia = Curso(
            titulo=formulario_curso.titulo.data,
            descripcion=formulario_curso.descripcion.data,
            creditos=formulario_curso.creditos.data,     # <-- TU FIRMA NUEVA
            modalidad=formulario_curso.modalidad.data,   # <-- TU FIRMA NUEVA
            profesor_id=current_user.id
        )
        db.session.add(curso_instancia)
        db.session.commit()
        flash("El nuevo programa académico ha sido incorporado al catálogo oficial.")
        return redirect(url_for('main.dashboard'))

    return render_template('curso_form.html', form=formulario_curso)


@main.route('/cursos/<int:id>/editar', methods=['GET', 'POST'])
@login_required
def editar_curso(id):
    """
    Modifica las propiedades curriculares de un curso existente (Restringido a creador o Admin).
    """
    curso_objeto = Curso.query.get_or_404(id)

    # Verificación estricta de gobernanza y roles
    if current_user.role.name not in ['Admin', 'Professor'] or (
        curso_objeto.profesor_id != current_user.id and current_user.role.name != 'Admin'):
        flash('Acceso denegación: No posee facultades para modificar este programa académico.')
        return redirect(url_for('main.dashboard'))

    formulario_edicion = CursoForm(obj=curso_objeto)

    if formulario_edicion.validate_on_submit():
        # Actualización de campos clásicos y campos nuevos extendidos
        curso_objeto.titulo = formulario_edicion.titulo.data
        curso_objeto.descripcion = formulario_edicion.descripcion.data
        curso_objeto.creditos = formulario_edicion.creditos.data       # <-- TU FIRMA NUEVA
        curso_objeto.modalidad = formulario_edicion.modalidad.data     # <-- TU FIRMA NUEVA
        
        db.session.commit()
        flash("Los cambios al expediente del curso han sido registrados con éxito.")
        return redirect(url_for('main.dashboard'))

    # Se precargan los campos nuevos al renderizar en modo edición
    formulario_edicion.creditos.data = curso_objeto.creditos
    formulario_edicion.modalidad.data = curso_objeto.modalidad

    return render_template('curso_form.html', form=formulario_edicion, editar=True)


@main.route('/cursos/<int:id>/eliminar', methods=['POST'])
@login_required
def eliminar_curso(id):
    """
    Remueve permanentemente un curso de la base de datos institucional.
    """
    curso_objeto = Curso.query.get_or_404(id)

    # Verificación de permisos de seguridad
    if current_user.role.name not in ['Admin', 'Professor'] or (
        curso_objeto.profesor_id != current_user.id and current_user.role.name != 'Admin'):
        flash('Acceso denegación: No posee autorización para purgar este registro.')
        return redirect(url_for('main.dashboard'))

    db.session.delete(curso_objeto)
    db.session.commit()
    flash("El programa académico ha sido removido de la base de datos permanentemente.")
    return redirect(url_for('main.dashboard'))


@main.route('/usuarios')
@login_required
def listar_usuarios():
    """
    Despliega el directorio completo de cuentas registradas (Exclusivo Administrador).
    """
    if current_user.role.name != 'Admin':
        flash("Acceso restringido: Se requieren privilegios de Administrador del Sistema.")
        return redirect(url_for('main.dashboard'))

    # Extracción de instancias limpias uniendo la tabla relacional de roles
    lista_usuarios = User.query.join(User.role).all()

    return render_template('usuarios.html', usuarios=lista_usuarios)