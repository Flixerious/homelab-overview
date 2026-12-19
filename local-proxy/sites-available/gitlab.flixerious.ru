server {
    listen 443 ssl;
    listen [::]:443 ssl;
    http2 on;
    server_name gitlab.flixerious.ru;

    include snippets/ssl-params.conf;

    location / {
        proxy_pass http://192.168.10.31:80;
        include snippets/proxy-params.conf;
    }
}