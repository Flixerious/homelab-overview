server {
    listen 443 ssl;
    listen [::]:443 ssl;
    http2 on;
    server_name gregistry.flixerious.ru;

    include snippets/ssl-params.conf;

    #Docker-special params
    client_max_body_size 0;
    proxy_buffering off;
    proxy_request_buffering off;

    location / {
        proxy_pass http://192.168.10.31:5050;
        include snippets/proxy-params.conf;
        proxy_set_header X-Forwarded-Proto https;
    }
}