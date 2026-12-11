# N&G GPS

**Encuentra tu rumbo. Encuentra tu equipo.**

N&G GPS (Network & Grow, Global Partners System) conecta a personas por lo que tienen en comun y por necesidades complementarias, no por su profesion.

Ejemplo: una maestra de ingles que entiende a los padres de familia y un panadero que sabe vender a clientes mayores y quiere aprender IA. La app detecta lo que comparten, explica por que encajan y sugiere un primer paso.

## Como funciona
1. Cada persona escribe con sus palabras quien es, que sabe y que busca.
2. La app detecta temas en comun y habilidades que se complementan.
3. Sugiere conexiones con la razon y una primera accion.
4. Si ambos marcan "Me interesa", se abre la conversacion.

## Tecnologia
- Supabase: base de datos Postgres, autenticacion, Row Level Security y pgvector.
- Frontend: pagina web (`ng-gps.html`).
- Hecho en el Supabase Builder Day x Codex Community, San Salvador.

## Archivos
- `index.html`: app conectada a Supabase (login, perfiles, conexiones y match).
- `ng-gps.html`: prototipo inicial sin base de datos.
- `schema.sql`: tablas y politicas de seguridad para Supabase.

## Estado
Prototipo funcional con perfiles de ejemplo. Pendiente: conectar login y perfiles reales a Supabase, y matching con embeddings.
