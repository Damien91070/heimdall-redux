# Heimdall Redux

**Heimdall, reimagined for the modern desktop.**

An unofficial community customization of [Heimdall](https://github.com/linuxserver/Heimdall), built on the [LinuxServer.io container](https://github.com/linuxserver/docker-heimdall). All credit for the original dashboard, application integrations and core architecture goes to Chris Hunt, LinuxServer.io and the Heimdall contributors. Redux is not affiliated with or endorsed by them.

## Features

- Five themes: Classic, Frosted Glass, Advanced Glass, Modern Fluent and Retro Aero.
- Ten built-in presets, custom profile library and JSON import/export.
- Adjustable blur, tint, contrast, saturation, reflections, borders and wallpaper effects.
- Experimental optical effects with CSS fallback; adaptive contrast is approximate.
- Responsive centered dashboard and themed administration menus.
- Explicit per-user NAS preference saves, revision conflict detection and loading on other browsers.
- Native Heimdall app catalog and enhanced integrations, with persistent `/config`.

## Install

After the container workflow has successfully published the image and the package is public:

```sh
docker pull ghcr.io/damien91070/heimdall-redux:1.0.0
```

Use `redux/compose.yaml` as an example. Open `https://localhost:8766` (replace localhost with your server address). For local builds:

```sh
docker build -t heimdall-redux:1.0.0 redux/
```

Use that local image in Compose instead. The base image defaults to upstream `latest`; use `--build-arg HEIMDALL_IMAGE=...` with a verified digest for reproducibility.

## Migration

Stop the old container and back up `/config`. Reuse the existing mount and port mapping, not the example paths blindly. Do not run two instances against the same live config. Existing MultiWeb 10.7.3 preferences and storage keys are intentionally retained. Export profiles before upgrading. Keep the old image for rollback; upstream database migrations may require restoring the backup.

## Security and limitations

Use native Heimdall authentication and HTTPS; do not expose an unauthenticated dashboard publicly. Server saves are explicit, not real-time. Requests are limited to 5 MB. No automatic conflict merging. The initial Redux build and registry publication still require validation. Report Redux-specific bugs in this repository; upstream bugs belong upstream.

## License and credits

MIT; see `LICENSE-Heimdall` and the upstream license. Thanks to [Heimdall](https://github.com/linuxserver/Heimdall), [Heimdall-Apps](https://github.com/linuxserver/Heimdall-Apps) and [LinuxServer.io](https://www.linuxserver.io/).
