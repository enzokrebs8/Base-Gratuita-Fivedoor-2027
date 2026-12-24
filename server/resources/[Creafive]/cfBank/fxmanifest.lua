fx_version "cerulean"
game "gta5"

client_scripts {
    "@vrp/lib/utils.lua",
    "eleven.lua"
}

server_scripts {
    "@vrp/lib/utils.lua",
    '@mysql-async/lib/MySQL.lua',
    "dustin.lua"
}

shared_scripts {
    "config.lua"
}

files {
    "web-side/*",
    "web-side/**/*"
}

ui_page "web-side/index.html"