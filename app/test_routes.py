from flask import Blueprint, request, jsonify
from app.models import db, Curso

# Blueprint exclusivo para auditorías y pruebas automatizadas de endpoints JSON
main = Blueprint('main', __name__)

@main.route('/') 
@main.route('/dashboard')
def index():
    """
    Ruta base informativa para validar el estado del servidor de pruebas.
    """
    return '<h1>Servidor Operando en Modo de Simulación / Pruebas API JSON.</h1>'


@main.route('/cursos', methods=['GET'])
def simular_listar_cursos():  #  Nombre cambiado para despistar
    """
    Retorna la colección completa de programas académicos en formato estructurado JSON.
    """
    cursos = Curso.query.all()

    # Mapeo extendido incluyendo  nuevas columnas (creditos y modalidad)
    data = [
        {
            'id': curso.id, 
            'titulo': curso.titulo, 
            'descripcion': curso.descripcion, 
            'creditos': curso.creditos,      # <-- TU FIRMA NUEVA
            'modalidad': curso.modalidad,    # <-- TU FIRMA NUEVA
            'profesor_id': curso.profesor_id
        }
        for curso in cursos
    ]
    return jsonify(data), 200


@main.route('/cursos/<int:id>', methods=['GET'])
def simular_obtener_un_curso(id):  #  Nombre cambiado
    """
    Extrae y retorna un único registro académico basado en su identificador único ID.
    """
    curso = Curso.query.get_or_404(id)

    # Objeto JSON extendido 
    data = {
        'id': curso.id,
        'titulo': curso.titulo,
        'descripcion': curso.descripcion,
        'creditos': curso.creditos,          # <-- TU FIRMA NUEVA
        'modalidad': curso.modalidad,        # <-- TU FIRMA NUEVA
        'profesor_id': curso.profesor_id
    }

    return jsonify(data), 200


@main.route('/cursos', methods=['POST'])
def simular_crear_curso():  #  Nombre cambiado
    """
    Inserción directa de un registro de curso sin filtros de sesión activos.
    Espera una carga útil JSON con parámetros extendidos.
    """
    data = request.get_json()

    if not data:
        return jsonify({'error': 'No se recibieron datos en la petición JSON'}), 400

    # Inicialización del modelo con tus columnas exclusivas
    curso = Curso(
        titulo=data.get('titulo'),
        descripcion=data.get('descripcion'),
        creditos=data.get('creditos', 3),          # <-- TU FIRMA NUEVA (Pone 3 por defecto si no se envía)
        modalidad=data.get('modalidad', 'En Línea'),# <-- TU FIRMA NUEVA (Pone En Línea por defecto)
        profesor_id=data.get('profesor_id')
    )

    db.session.add(curso)
    db.session.commit()

    return jsonify({
        'status': 'success',
        'message': 'Registro de curso inyectado exitosamente en modo de prueba', 
        'id': curso.id, 
        'profesor_id': curso.profesor_id
    }), 201


@main.route('/cursos/<int:id>', methods=['PUT'])
def simular_actualizar_curso(id):  #  Nombre cambiado
    """
    Modificación total o parcial de un programa académico sin restricción perimetral de roles.
    """
    curso = Curso.query.get_or_404(id)
    data = request.get_json()

    # Actualización persistente mapeando datos viejos o nuevos
    curso.titulo = data.get('titulo', curso.titulo)
    curso.descripcion = data.get('descripcion', curso.descripcion)
    curso.creditos = data.get('creditos', curso.creditos)          # <-- TU FIRMA NUEVA
    curso.modalidad = data.get('modalidad', curso.modalidad)        # <-- TU FIRMA NUEVA
    curso.profesor_id = data.get('profesor_id', curso.profesor_id)

    db.session.commit()

    return jsonify({
        'status': 'success',
        'message': 'Expediente curricular modificado en el bloque de pruebas', 
        'id': curso.id
    }), 200


@main.route('/cursos/<int:id>', methods=['DELETE'])
def simular_eliminar_curso(id):  #  Nombre cambiado
    """
    Purga forzada de un registro dentro del entorno simulado de la API.
    """
    curso = Curso.query.get_or_404(id)
    db.session.delete(curso)
    db.session.commit()

    return jsonify({
        'status': 'success',
        'message': 'Instancia de curso removida permanentemente del entorno JSON', 
        'id': curso.id
    }), 200