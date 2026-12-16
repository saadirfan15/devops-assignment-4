# Assignment No. 4: Docker Practice

A Docker image based on `ubuntu:latest` that installs NGINX and serves a custom page.

## Files

| File | Purpose |
|------|---------|
| `index.html` | The web page NGINX serves |
| `mysite.conf` | NGINX server block, copied to `/etc/nginx/conf.d/` |
| `Dockerfile` | Builds the image from `ubuntu:latest`, copies both files and runs NGINX as the entrypoint |

## Build and run

```bash
docker build -t mysite-nginx .
docker run -d --name mysite -p 8080:80 mysite-nginx
```

Open http://localhost:8080 in a browser.

## Stop and clean up

```bash
docker stop mysite
docker rm mysite
```
