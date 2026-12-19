server {
    listen 443 ssl;
    listen [::]:443 ssl;
    http2 on;
    server_name cloud.flixerious.ru;

    include snippets/ssl-params.conf;

    location / {
        proxy_pass http://192.168.20.200:11000;
        include snippets/proxy-params.conf;

        proxy_connect_timeout 30s;
        proxy_send_timeout 3600s;
        proxy_read_timeout 3600s;
        proxy_buffering off;
        client_max_body_size 10G;
    }
}