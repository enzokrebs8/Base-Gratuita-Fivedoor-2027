fx_version "cerulean"
game "gta5"

client_scripts {
    "@vrp/lib/utils.lua",
    "eleven.lua",
    "jobs/lixeiro/client.lua",
    "jobs/minerador/client.lua",
    "jobs/eletricista/client.lua"
}

server_scripts {
    "@vrp/lib/utils.lua",
    "dustin.lua",
    "jobs/lixeiro/server.lua",
    "jobs/minerador/server.lua",
    "jobs/eletricista/server.lua"
}

shared_scripts { 
    "config.lua"
}

files { 
    "web-side/*",
    "web-side/**/*"
}

ui_page "web-side/index.html"