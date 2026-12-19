server {
    listen 443 ssl default_server;
    listen [::]:443 ssl default_server;
    http2 on;
    server_name flixerious.ru;

    include snippets/ssl-params.conf;

    location / {
        proxy_pass http://192.168.20.9:5984;
        include snippets/proxy-params.conf;

        # CouchDB specific
        proxy_connect_timeout 60s;
        proxy_send_timeout 3600s;
        proxy_read_timeout 3600s;
        proxy_buffering off;
        client_max_body_size 100M;
    }
}