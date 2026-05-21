import os
from app import create_app

# Inicializar la instancia de la aplicación Flask mediante el patrón de Factoría
app = create_app()

# Punto de entrada principal para la ejecución del servidor de aplicaciones
if __name__ == '__main__':
    # Extraer el identificador de la base de datos activa para la auditoría de arranque
    db_activa = os.environ.get('ACTIVE_DB_NAME', 'gestion_cursos')
    
    print("\n" + "="*60)
    print("🚀 ARRANQUE DE LA ARQUITECTURA CORE SISTÉMICA")
    print(f"📦 Persistencia Activa: [ {db_activa} ]")
    print("🔒 Entorno: Desarrollo Seguro / Control Perimetral Activo")
    print("="*60 + "\n")

    # Ejecución del servidor web local en modo de desarrollo y depuración activa
    # El parámetro host='0.0.0.0' habilita la accesibilidad perimetral en la red local
    app.run(
        debug=True, 
        host='0.0.0.0', 
        port=5000
    )