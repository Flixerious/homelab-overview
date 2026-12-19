server {
    listen 443 ssl;
    listen [::]:443 ssl;
    http2 on;
    server_name ntfy.flixerious.ru;

    include snippets/ssl-params.conf;

    location / {
        proxy_pass http://192.168.20.70:2586;
        include snippets/proxy-params.conf;
        proxy_buffering off;
        proxy_read_timeout 3600s;
        client_max_body_size 10M;
    }
}