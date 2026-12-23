#!/bin/bash
# Practica: IAM Custom Roles (Google Skills, GSP190)
# Se ejecuta en Cloud Shell. $DEVSHELL_PROJECT_ID ya viene definido ahi.
# Conviene correr los comandos de uno en uno para ver cada resultado.

# --- 1. Ver los permisos de un rol ---
gcloud iam roles describe roles/viewer

# --- 2. Ver los roles que se pueden asignar en el proyecto ---
gcloud iam list-grantable-roles //cloudresourcemanager.googleapis.com/projects/$DEVSHELL_PROJECT_ID

# --- 3. Crear un rol personalizado con un archivo YAML ---
cat > role-definition.yaml <<'EOF'
title: "Role Editor"
description: "Edit access for App Versions"
stage: "ALPHA"
includedPermissions:
- appengine.versions.create
- appengine.versions.delete
EOF
gcloud iam roles create editor --project $DEVSHELL_PROJECT_ID --file role-definition.yaml

# --- 4. Crear un rol personalizado con flags ---
gcloud iam roles create viewer --project $DEVSHELL_PROJECT_ID \
  --title "Role Viewer" --description "Custom role description." \
  --permissions compute.instances.get,compute.instances.list --stage ALPHA

# --- 5. Listar roles ---
gcloud iam roles list --project $DEVSHELL_PROJECT_ID   # personalizados del proyecto
gcloud iam roles list                                   # predefinidos

# --- 6. Actualizar un rol con YAML (el archivo debe llevar el etag actual) ---
gcloud iam roles describe editor --project $DEVSHELL_PROJECT_ID > new-role-definition.yaml
sed -i '/appengine.versions.delete/a - storage.buckets.get\n- storage.buckets.list' new-role-definition.yaml
cat new-role-definition.yaml
gcloud iam roles update editor --project $DEVSHELL_PROJECT_ID --file new-role-definition.yaml

# --- 7. Actualizar un rol con flags ---
gcloud iam roles update viewer --project $DEVSHELL_PROJECT_ID \
  --add-permissions storage.buckets.get,storage.buckets.list

# --- 8. Deshabilitar un rol ---
gcloud iam roles update viewer --project $DEVSHELL_PROJECT_ID --stage DISABLED

# --- 9. Borrar un rol (se puede restaurar durante 7 dias) ---
gcloud iam roles delete viewer --project $DEVSHELL_PROJECT_ID

# --- 10. Restaurar un rol ---
gcloud iam roles undelete viewer --project $DEVSHELL_PROJECT_ID
