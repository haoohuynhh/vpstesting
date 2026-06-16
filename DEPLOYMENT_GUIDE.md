# Quick Deployment Guide

## 1. Development

```bash
npm install
npm run dev
```

## 2. Build for Production

```bash
npm run build
```

## 3. Deploy to Ubuntu VPS

### Using Docker Compose (Quickest Way)

```bash
# On your VPS
git clone <your-repo>
cd <project-directory>

# Install Docker (if not already installed)
curl -fsSL https://get.docker.com | sh
sudo apt install docker-compose -y

# Deploy
docker-compose up -d
```

Visit `http://your-vps-ip` in your browser.

### Using Nginx (Manual)

```bash
# On your VPS
sudo apt update
sudo apt install nginx nodejs npm -y

# Clone and build
git clone <your-repo>
cd <project-directory>
npm install
npm run build

# Deploy
sudo cp -r dist/* /var/www/html/
sudo systemctl restart nginx
```

Visit `http://your-vps-ip` in your browser.

## 4. SSL Certificate (Optional but Recommended)

```bash
sudo apt install certbot python3-certbot-nginx -y
sudo certbot --nginx -d your-domain.com
```

## 5. Custom Domain Setup

Update your domain's DNS A record to point to your VPS IP address.

## 6. Monitor and Logs

```bash
# Docker logs
docker logs persona5

# Nginx logs (manual setup)
sudo tail -f /var/log/nginx/access.log
```

## 7. Updates

To update the website:

```bash
git pull
npm run build

# For Docker
docker-compose down
docker-compose up -d

# For Nginx
sudo cp -r dist/* /var/www/html/
```
