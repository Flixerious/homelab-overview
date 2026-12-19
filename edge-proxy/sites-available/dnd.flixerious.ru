server {
    listen 443 ssl;
    listen [::]:443 ssl;
    http2 on;
    server_name dnd.flixerious.ru;

    include snippets/ssl-params.conf;

    location / {
        proxy_pass http://192.168.20.50:8020;
        include snippets/proxy-params.conf;

        # Table simulator specific values
        proxy_connect_timeout 60s;
        proxy_send_timeout 60s;
        proxy_read_timeout 60s;
        client_max_body_size 100M;
    }
}


