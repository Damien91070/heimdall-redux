#!/bin/sh
set -eu
layout=$(find /app /var/www -type f -path '*/resources/views/layouts/app.blade.php' 2>/dev/null | head -n 1)
[ -n "$layout" ] || { echo 'Heimdall layout not found' >&2; exit 1; }
root=${layout%/resources/views/layouts/app.blade.php}
[ -d "$root/public/css" ] && [ -d "$root/public/js" ]
cp /tmp/multiweb/multiweb.css "$root/public/css/multiweb.css"
cp /tmp/multiweb/multiweb.js "$root/public/js/multiweb.js"
# Preserve upstream template, auth checks and custom settings.
for layout in "$root/resources/views/layouts/app.blade.php" "$root/resources/views/layouts/users.blade.php"; do
grep -q '<div class="content">' "$layout"
sed -i '/<\/head>/i\        <meta name="mw-csrf" content="{{ csrf_token() }}"><meta name="mw-sync" content="{{ url('\''multiweb/preferences'\'') }}"><link id="mw-style" rel="stylesheet" href="{{ asset('\''css/multiweb.css?v=1.0.0'\'') }}">\n        <script src="{{ asset('\''js/multiweb.js?v=1.0.0'\'') }}"></script>' "$layout"
sed -i '/<div class="content">/a\                <div class="mw-header"><a class="mw-brand" href="{{ route('\''dash'\'', []) }}">Heimdall <span>Redux</span></a><span class="mw-sub">COMMUNITY EDITION</span><div class="mw-tools"><button type="button" id="mw-theme">Frosted Glass</button><button type="button" id="mw-density">Confort</button><button type="button" id="mw-settings">Apparence</button></div></div>' "$layout"
grep -q 'id="mw-theme"' "$layout"
done
tail -n +2 /tmp/multiweb/sync.php >> "$root/routes/web.php"
settings="$root/resources/views/settings/list.blade.php"
grep -q '@foreach ($group->settings as $setting)' "$settings"
sed -i '/@foreach ($group->settings as $setting)/i\                        @if($index === 0)\n                        <tr><td>Heimdall Redux</td><td>1.0.0 · <a href="https://github.com/Damien91070/heimdall-redux" target="_blank" rel="noopener noreferrer">GitHub</a> · <a href="https://github.com/linuxserver/Heimdall" target="_blank" rel="noopener noreferrer">Original project</a></td><td></td></tr>\n                        @endif' "$settings"
echo "Heimdall Redux applied to $root"
