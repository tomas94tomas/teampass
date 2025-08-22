job "teampass" {
  region      = "global"
  namespace   = "RND-apps"
  datacenters = ["flt-rnd-dev"]
  type        = "service"

  group "WebApp" {
    network {
      port "http" { to = 80 }
    }

    volume "teampass_data" {
      type      = "host"
      source    = "teampass_volume_dev" # host path /opt/teampass-dev
      read_only = false
    }

    task "teampass" {
      driver = "docker"

    config {
      image      = "rnd-repository.fltechnics.com/teampass-runtime:IMAGE_TAG_PLACEHOLDER"
      force_pull = true
      ports      = ["http"]
    }

      volume_mount {
        volume      = "teampass_data"
        destination = "/var/www/html"
        read_only   = false
      }

      env {
        MYSQL_HOST          = "{{ with secret \"secret/data/security/teampass\" }}{{ .Data.data.MYSQL_HOST }}{{ end }}"
        MYSQL_PORT          = "{{ with secret \"secret/data/security/teampass\" }}{{ .Data.data.MYSQL_PORT }}{{ end }}"
        MYSQL_DATABASE      = "{{ with secret \"secret/data/security/teampass\" }}{{ .Data.data.MYSQL_DATABASE }}{{ end }}"
        MYSQL_USER          = "{{ with secret \"secret/data/security/teampass\" }}{{ .Data.data.MYSQL_USER }}{{ end }}"
        MYSQL_PASSWORD      = "{{ with secret \"secret/data/security/teampass\" }}{{ .Data.data.MYSQL_PASSWORD }}{{ end }}"
        TEAMPASS_VERSION    = "3.1.4.5"
      }

      resources {
        cpu    = 1000
        memory = 1024
      }

      service {
        name = "teampass"
        port = "http"
        tags = [
          "traefik.tags=trk",
          "traefik.http.routers.teampass.entrypoints=https",
          "traefik.http.routers.teampass.rule=Host(`teampass-dev.fltechnics.com`)",
          "traefik.http.routers.teampass.tls=true",
          "traefik.http.services.teampass.loadbalancer.server.scheme=http"
        ]
      }
    }
  }
}