# Heimdall Redux

**Heimdall, reimagined for the modern desktop.**

[![Version](https://img.shields.io/badge/version-1.0.0-blue)](https://github.com/Damien91070/heimdall-redux/releases) [![Docker](https://img.shields.io/badge/GHCR-public-2496ED?logo=docker&logoColor=white)](https://github.com/users/Damien91070/packages/container/package/heimdall-redux) [![Build](https://github.com/Damien91070/heimdall-redux/actions/workflows/redux-image.yml/badge.svg)](https://github.com/Damien91070/heimdall-redux/actions/workflows/redux-image.yml) ![Platform](https://img.shields.io/badge/platform-linux%2Famd64-lightgrey) ![License](https://img.shields.io/badge/license-MIT-green)

[English](#english) · [Français](#français)

![Heimdall Redux dashboard — Frosted Glass theme](docs/screenshots/dashboard.webp)

*Real dashboard running Heimdall Redux with Frosted Glass and native application widgets.*

## English

Heimdall Redux is an unofficial community fork of [Heimdall](https://github.com/linuxserver/Heimdall), built on the [LinuxServer.io container](https://github.com/linuxserver/docker-heimdall). It modernizes the interface while preserving the original application catalog, authentication and enhanced integrations.

### Features

- Five themes: Classic, Frosted Glass, Advanced Glass, Modern Fluent and Retro Aero.
- Ten built-in presets, custom profile library and JSON import/export.
- Adjustable blur, tint, contrast, saturation, reflections, borders and wallpaper effects.
- Experimental optical effects with CSS fallback; adaptive contrast is approximate.
- Responsive centered dashboard and themed administration menus.
- Explicit per-user server-side preference saves, revision conflict detection and loading on other browsers.
- Persistent `/config` and native Heimdall integrations.

### Installation — Docker / Portainer

Create a stack with the following Compose configuration (Linux AMD64):

```yaml
services:
  heimdall-redux:
    image: ghcr.io/damien91070/heimdall-redux:1.0.0
    container_name: heimdall-redux
    environment:
      - PUID=1000
      - PGID=1000
      - TZ=Europe/Paris
    volumes:
      - ./config:/config
    ports:
      - "8766:443"
    restart: unless-stopped
```

Adjust UID, GID, timezone and the host configuration path to your environment. In Portainer, prefer an explicit absolute host path. Open `https://YOUR-SERVER:8766`. A self-signed certificate may trigger a browser warning.

### Migration and rollback

Stop the old container, back up `/config`, export appearance profiles and retain the previous image. Reuse the correct mount and port mapping. Never run two instances against the same live config. MultiWeb 10.7.3 preference keys are retained. Upstream database migrations may require restoring the backup for rollback.

### Versions and updates

| Tag | Purpose |
| --- | --- |
| `1.0.0` | First validated stable release |
| `latest` | Most recently promoted stable release |
| `candidate` | Testing only |

Daily upstream compatibility checks are configured. Stable releases are manually promoted by digest without rebuilding. ARM64 images are not currently provided.

### Build locally

```sh
git clone https://github.com/Damien91070/heimdall-redux.git
cd heimdall-redux
docker build -t heimdall-redux:local redux/
```

The base defaults to upstream `latest`; use `--build-arg HEIMDALL_IMAGE=...` with a verified digest for reproducibility.

## Français

Heimdall Redux est un fork communautaire non officiel de Heimdall. Il modernise le tableau de bord sans remplacer le catalogue d’applications, l’authentification ni les intégrations natives.

### Fonctionnalités

- Cinq thèmes graphiques : Classic, Frosted Glass, Advanced Glass, Modern Fluent et Retro Aero.
- Dix préréglages, bibliothèque de profils personnalisés et import/export JSON.
- Réglage du flou, des teintes, du contraste, de la saturation, des reflets, des bordures et du fond d’écran.
- Effets optiques expérimentaux avec repli CSS et contraste adaptatif approximatif.
- Grille responsive centrée et menus d’administration personnalisés.
- Sauvegarde explicite des préférences par utilisateur sur le serveur, détection des conflits de révision et chargement sur d’autres navigateurs.

### Installation

Utilisez le fichier Compose présenté ci-dessus dans Docker Compose ou dans une stack Portainer. Adaptez les identifiants, le fuseau horaire et le chemin du volume à votre serveur. Accédez ensuite à `https://ADRESSE-DU-SERVEUR:8766`.

Avant une migration, arrêtez l’ancien conteneur, sauvegardez `/config`, exportez vos profils et conservez l’ancienne image. Ne partagez jamais un volume de configuration actif entre deux conteneurs.

Les tags `1.0.0` et `latest` correspondent à la version stable initiale ; `candidate` est réservé aux tests. Les contrôles quotidiens de compatibilité upstream sont configurés, mais la promotion stable reste manuelle. Seule l’architecture Linux AMD64 est actuellement distribuée.

## Security / Sécurité

Use native Heimdall authentication and HTTPS. Do not expose an unauthenticated dashboard publicly. Preference saves are explicit, not real-time; requests are limited to 5 MB and conflicts are not merged automatically.

Utilisez l’authentification native et HTTPS. N’exposez pas publiquement un tableau de bord sans authentification. La synchronisation est explicite, limitée à 5 Mo par requête et sans fusion automatique des conflits.

## Support & credits / Crédits

Report Redux-specific issues in [GitHub Issues](https://github.com/Damien91070/heimdall-redux/issues). Report upstream issues to the original project.

All credit for the original dashboard, application integrations and core architecture goes to Chris Hunt, LinuxServer.io and the Heimdall contributors. Redux is not affiliated with or endorsed by them.

- [Heimdall](https://github.com/linuxserver/Heimdall)
- [Heimdall-Apps](https://github.com/linuxserver/Heimdall-Apps)
- [LinuxServer.io](https://www.linuxserver.io/)
- [Heimdall Redux](https://github.com/Damien91070/heimdall-redux)

MIT — see [upstream license](LICENSE) and [preserved license](redux/LICENSE-Heimdall).
