fx_version "cerulean"
game "gta5"

client_scripts {
    "@vrp/lib/utils.lua",
    "eleven.lua"
}

server_scripts {
    "@vrp/lib/utils.lua",
    "dustin.lua",
    "prepare.lua"
}

files {
    "web-side/*",
}

shared_scripts {
    "@vrp/lib/utils.lua",
    "config.lua",
    "prepare.lua"
}

ui_page "web-side/index.html"