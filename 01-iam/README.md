# IAM Custom Roles en Google Cloud

Práctica de **roles personalizados de IAM** hecha con `gcloud` en Cloud Shell, dentro del laboratorio *IAM Custom Roles (GSP190)* de Google Skills.

Forma parte de mi ruta de estudio para la certificación **Associate Cloud Engineer** (Módulo 1: Fundamentos e Identidad).

## Qué aprendí

- Qué es **IAM**: decidir *quién* (principal) puede hacer *qué* (rol) sobre *qué recurso*.
- Diferencia entre **permiso** (una acción, p. ej. `compute.instances.get`) y **rol** (un grupo de permisos).
- Tipos de roles: **básicos** (Owner, Editor, Viewer), **predefinidos** y **personalizados**.
- **Mínimo privilegio**: dar solo los permisos necesarios.
- Qué es el **etag** de un rol y por qué sirve: evita que dos cambios simultáneos se sobrescriban.
- Un rol borrado se puede **restaurar durante 7 días**.

## Qué hice, paso a paso

| # | Tarea | Comando principal |
|---|-------|-------------------|
| 1 | Ver los permisos de un rol | `gcloud iam roles describe roles/viewer` |
| 2 | Ver los roles que se pueden asignar en el proyecto | `gcloud iam list-grantable-roles ...` |
| 3 | Crear un rol personalizado con un archivo YAML | `gcloud iam roles create editor --file ...` |
| 4 | Crear un rol personalizado con flags | `gcloud iam roles create viewer --permissions ...` |
| 5 | Listar roles personalizados y predefinidos | `gcloud iam roles list` |
| 6 | Actualizar un rol con YAML (usando el etag) | `gcloud iam roles update editor --file ...` |
| 7 | Actualizar un rol con flags | `gcloud iam roles update viewer --add-permissions ...` |
| 8 | Deshabilitar un rol | `gcloud iam roles update viewer --stage DISABLED` |
| 9 | Borrar un rol | `gcloud iam roles delete viewer` |
| 10 | Restaurar un rol | `gcloud iam roles undelete viewer` |

Todos los comandos, en orden y listos para copiar, están en [`comandos.sh`](comandos.sh).
La definición del rol está en [`role-definition.yaml`](role-definition.yaml).

## Notas y errores que encontré

- **Error al actualizar con YAML**: `expected a single document in the stream`. Pasó porque el archivo tenía contenido pegado de más (más de un documento YAML). Lo resolví regenerando el archivo directo con `describe > archivo.yaml` y agregando los permisos con `sed`, sin pegar a mano.
- **Variable `$DEVSHELL_PROJECT_ID`**: Cloud Shell ya la trae con el ID del proyecto. Un error de dedo (`$DEVSHEL_...`) hace que el comando falle.
- **Barra invertida `\`**: debe ir al final de la línea, sin espacios ni texto después.
- Los laboratorios usan una cuenta temporal que **se borra al terminar el tiempo**, por eso conviene guardar los comandos.

## Herramientas

- Google Cloud Shell
- `gcloud` CLI
- Google Skills (laboratorios guiados)

## Siguientes pasos

- [ ] Lab: Manage Access Control with IAM
- [ ] Lab: Configuring IAM Permissions with gcloud
- [ ] Challenge Lab: Configure Service Accounts and IAM Roles
- [ ] Módulo 2: Redes (VPC)
