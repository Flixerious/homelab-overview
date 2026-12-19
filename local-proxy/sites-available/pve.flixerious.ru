server {
    listen 443 ssl;
    listen [::]:443 ssl;
    http2 on;
    server_name pve.flixerious.ru;

    include snippets/ssl-params.conf;

    client_max_body_size 0;
    proxy_redirect off;

    location / {
        proxy_pass https://192.168.10.4:8006;
        include snippets/proxy-params.conf;
        proxy_ssl_verify off;
    }
}