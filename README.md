# Persona 5 Royal Introduction Website

A modern React website showcasing the popular game Persona 5 Royal, built with React, TypeScript, Vite, and Tailwind CSS.

## Features

- **Responsive Design**: Mobile-friendly UI using Tailwind CSS
- **Character Showcase**: Display of the main Phantom Thieves characters with their personas
- **Game Synopsis**: Overview of the game's storyline
- **Trailer Integration**: Embedded official game trailer
- **Modern Stack**: Built with React 18, TypeScript, and Vite for optimal performance

## Project Structure

```
├── src/
│   ├── components/
│   │   ├── Header.tsx
│   │   ├── Footer.tsx
│   │   ├── Characters.tsx
│   │   ├── CharacterCard.tsx
│   │   ├── Synopsis.tsx
│   │   └── Trailer.tsx
│   ├── data/
│   │   └── characters.json
│   ├── App.tsx
│   ├── App.css
│   ├── main.tsx
│   └── index.css
├── public/
├── dist/
├── Dockerfile
├── docker-compose.yml
├── nginx.conf
├── vite.config.ts
├── tailwind.config.js
├── postcss.config.js
└── package.json
```

## Development

### Prerequisites

- Node.js 18+
- npm or yarn

### Installation

```bash
npm install
```

### Development Server

```bash
npm run dev
```

The development server will start at `http://localhost:5173/`

### Build for Production

```bash
npm run build
```

The production-ready files will be in the `dist/` directory.

## Deployment on Ubuntu VPS

### Option 1: Using Docker and Docker Compose (Recommended)

#### Prerequisites on Ubuntu

```bash
# Update system packages
sudo apt update && sudo apt upgrade -y

# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Install Docker Compose
sudo apt install docker-compose -y

# Add your user to docker group (optional, to run without sudo)
sudo usermod -aG docker $USER
newgrp docker
```

#### Deploy with Docker Compose

```bash
# Clone or upload your project to the VPS
git clone <your-repo-url>
cd <project-directory>

# Build and run with Docker Compose
docker-compose up -d

# The website will be available at http://your-vps-ip
```

#### Stopping and Removing Containers

```bash
docker-compose down
```

### Option 2: Manual Nginx Setup

#### Prerequisites

```bash
sudo apt update && sudo apt upgrade -y
sudo apt install nginx -y
sudo apt install nodejs npm -y
```

#### Setup Steps

1. **Build the project:**
   ```bash
   npm install
   npm run build
   ```

2. **Copy files to Nginx:**
   ```bash
   sudo mkdir -p /var/www/persona5
   sudo cp -r dist/* /var/www/persona5/
   sudo chown -R www-data:www-data /var/www/persona5
   ```

3. **Configure Nginx:**
   ```bash
   sudo cp nginx.conf /etc/nginx/sites-available/persona5
   sudo ln -s /etc/nginx/sites-available/persona5 /etc/nginx/sites-enabled/
   sudo rm /etc/nginx/sites-enabled/default
   ```

4. **Test and restart Nginx:**
   ```bash
   sudo nginx -t
   sudo systemctl restart nginx
   ```

5. **Access the website:**
   - Open your browser and go to `http://your-vps-ip`

### Setting Up SSL with Let's Encrypt (Recommended)

```bash
sudo apt install certbot python3-certbot-nginx -y
sudo certbot certonly --nginx -d your-domain.com

# Update nginx.conf with SSL settings
sudo certbot renew --dry-run  # Test auto-renewal
```

### Environment Variables

Create a `.env` file if you need to configure API endpoints or other settings:

```env
VITE_API_URL=https://your-api-url
```

## Build and Deployment Commands

### Build Production Docker Image

```bash
docker build -t persona5-website:latest .
```

### Run Docker Container

```bash
docker run -d -p 80:80 --name persona5 persona5-website:latest
```

### View Logs

```bash
# For Docker
docker logs persona5

# For Nginx (if manual setup)
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log
```

## Troubleshooting

### Docker Issues

- **Permission denied**: Add user to docker group: `sudo usermod -aG docker $USER`
- **Port already in use**: Change port in `docker-compose.yml` or `nginx.conf`

### Nginx Issues

- **502 Bad Gateway**: Check if the backend service is running
- **Connection refused**: Ensure Nginx is running: `sudo systemctl status nginx`

### Build Issues

- **Module not found**: Run `npm install`
- **Port 5173 in use**: Kill the process or use a different port

## Performance Optimization

- Static files are served through Nginx with proper caching headers
- Production build includes code splitting and minification
- Tailwind CSS is optimized with tree-shaking for minimal CSS

## License

© 2024 Atlus. Persona 5 Royal is a trademark of Atlus.

## Support

For issues or questions, please refer to the project documentation or contact the development team.

