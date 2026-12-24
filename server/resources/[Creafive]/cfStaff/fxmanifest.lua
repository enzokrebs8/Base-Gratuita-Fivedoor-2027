fx_version 'cerulean'
game 'gta5'

ui_page 'web-side/index.html'

client_scripts {
    '@vrp/lib/utils.lua',
    '@vrp/lib/itemlist.lua',
    '@vrp/lib/vehicles.lua',
    'client-side/*'
}

server_scripts {
    '@vrp/lib/utils.lua',
    '@vrp/lib/itemlist.lua',
    '@vrp/lib/vehicles.lua',
    'server-side/*'
}

shared_scripts {
    "config.lua"
}

files {
    "web-side/*"
}