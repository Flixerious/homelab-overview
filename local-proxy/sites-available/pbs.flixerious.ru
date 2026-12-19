server {
    listen 443 ssl;
    listen [::]:443 ssl;
    http2 on;
    server_name pbs.flixerious.ru;

    include snippets/ssl-params.conf;

    # PBS-special
    client_max_body_size 0;
    proxy_buffering off;
    proxy_request_buffering off;
    proxy_read_timeout 3600s;
    proxy_send_timeout 3600s;

    location / {
        proxy_pass https://192.168.10.99:8007;
        include snippets/proxy-params.conf;
        proxy_ssl_verify off;
    }
}