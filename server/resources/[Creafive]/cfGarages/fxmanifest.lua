fx_version "cerulean"
game "gta5"

client_scripts {
    "@vrp/lib/utils.lua",
    "eleven.lua"
}

server_scripts {
    "@vrp/lib/vehicles.lua",
    "@vrp/lib/utils.lua",
    "dustin.lua"
}

files {
    "web-side/*",
    "web-side/**/*"
}

ui_page "web-side/index.html"
