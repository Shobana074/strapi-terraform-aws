terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

provider "local" {}

resource "local_file" "strapi_config" {
  content  = <<EOT
# Simulated Strapi config
database: sqlite
host: localhost
port: 1337
EOT
  filename = "${path.module}/strapi_config.txt"
}

resource "local_file" "strapi_db" {
  content  = <<EOT
# Simulated Strapi database
type: sqlite
path: ${path.module}/strapi_db.sqlite
EOT
  filename = "${path.module}/strapi_db.txt"
}

resource "local_file" "strapi_uploads" {
  content  = <<EOT
# Simulated Strapi uploads folder
path: ${path.module}/uploads
EOT
  filename = "${path.module}/strapi_uploads.txt"
}
# Simulate Strapi folders
resource "local_file" "strapi_api_folder" {
  content  = "# Simulated Strapi API folder"
  filename = "${path.module}/api/.keep"
}

resource "local_file" "strapi_components_folder" {
  content  = "# Simulated Strapi components folder"
  filename = "${path.module}/components/.keep"
}

resource "local_file" "strapi_plugins_folder" {
  content  = "# Simulated Strapi plugins folder"
  filename = "${path.module}/plugins/.keep"
}
# Simulated Strapi environment variables
resource "local_file" "strapi_env" {
  content  = <<EOT
# Strapi environment variables
DATABASE_CLIENT=sqlite
DATABASE_NAME=strapi_db.sqlite
DATABASE_HOST=localhost
DATABASE_PORT=1337
ADMIN_EMAIL=admin@example.com
ADMIN_PASSWORD=admin123
UPLOADS_PATH=./uploads
EOT
  filename = "${path.module}/.env"
}
resource "local_file" "strapi_start_script" {
  content = <<EOT
#!/bin/bash
echo "Starting Strapi server..."
echo "Using database: strapi_db.sqlite"
echo "Admin email: admin@example.com"
echo "Uploads path: ./uploads"
echo "Strapi server is now running (simulated)!"
EOT
  filename = "${path.module}/start-strapi.sh"
}
# Simulated API endpoints
resource "local_file" "strapi_api_users" {
  content  = "{ \"id\": 1, \"username\": \"admin\" }"
  filename = "${path.module}/api/users.json"
}

resource "local_file" "strapi_api_articles" {
  content  = "[{ \"id\": 1, \"title\": \"Hello World\" }]"
  filename = "${path.module}/api/articles.json"
}
# Simulated Strapi plugins
resource "local_file" "strapi_plugin_email" {
  content  = "{ \"plugin\": \"email\", \"enabled\": true }"
  filename = "${path.module}/plugins/email.json"
}

resource "local_file" "strapi_plugin_upload" {
  content  = "{ \"plugin\": \"upload\", \"enabled\": true }"
  filename = "${path.module}/plugins/upload.json"
}
# Simulated Strapi components
resource "local_file" "strapi_component_text" {
  content  = "{ \"component\": \"text\", \"type\": \"string\" }"
  filename = "${path.module}/components/text.json"
}

resource "local_file" "strapi_component_image" {
  content  = "{ \"component\": \"image\", \"type\": \"file\" }"
  filename = "${path.module}/components/image.json"
}
# =======================================
# Offline Strapi Project Simulation
# =======================================

terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.3"
    }
  }
}

provider "local" {}

# -----------------------------
# Config, DB, Uploads
# -----------------------------
resource "local_file" "strapi_config" {
  content  = "# Simulated Strapi config\ndatabase: sqlite\nhost: localhost\nport: 1337"
  filename = "${path.module}/strapi_config.txt"
}

resource "local_file" "strapi_db" {
  content  = "# Simulated Strapi database\ntype: sqlite\npath: ./strapi_db.sqlite"
  filename = "${path.module}/strapi_db.txt"
}

resource "local_file" "strapi_uploads" {
  content  = "# Simulated Strapi uploads folder\npath: ./uploads"
  filename = "${path.module}/strapi_uploads.txt"
}

# -----------------------------
# Environment Variables
# -----------------------------
resource "local_file" "strapi_env" {
  content  = <<EOT
# Strapi environment variables
DATABASE_CLIENT=sqlite
DATABASE_NAME=strapi_db.sqlite
DATABASE_HOST=localhost
DATABASE_PORT=1337
ADMIN_EMAIL=admin@example.com
ADMIN_PASSWORD=admin123
UPLOADS_PATH=./uploads
EOT
  filename = "${path.module}/.env"
}

