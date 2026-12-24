fx_version "cerulean"
game "gta5"

client_scripts {
    "@vrp/lib/utils.lua",
    "client-side/*"
}

server_scripts {
    "@vrp/lib/utils.lua",
    "server-side/*"
}

shared_scripts {
    "config.lua"
}

files {
    "web-side/*",
    "web-side/**/*"
}

ui_page "web-side/index.html"