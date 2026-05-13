fx_version 'cerulean'
game 'gta5'

author 'Alivemonstor'

shared_scripts {
    '@ox_lib/init.lua',
    '@PolyZone/client.lua',
    '@PolyZone/BoxZone.lua',
    '@PolyZone/CircleZone.lua',
    '@PolyZone/ComboZone.lua',
    '@PolyZone/EntityZone.lua',
    'config.lua',
}

client_script {'client.lua'}
server_scripts {'server.lua'}

lua54 'yes'

files {
	'stream/mw_props.ytyp'
}

data_file 'DLC_ITYP_REQUEST' 'stream/mw_props.ytyp'