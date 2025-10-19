# Mini App estática en Docker (Nginx)

Proyecto mínimo funcional para **servir una página HTML con Nginx dentro de un contenedor Docker**, documentando el ciclo de vida del contenedor y el flujo de trabajo con Git/GitHub.

> **Autor:** Ezequiel Alejandro Romero  
> **Fecha:** 2025-10-19

---

## 🎯 Objetivos del TP
- Reforzar el manejo de **Git** y plataforma remota **GitHub**.  
- Comprender el **ciclo de vida de contenedores Docker**.  
- Integrar una **aplicación simple** en un entorno contenerizado **reproducible**.  
- Documentar el proceso y **comandos** utilizados.

## 🧱 Estructura
```
docker-mini-app/
├─ Dockerfile
├─ .dockerignore
├─ README.md
└─ public/
   └─ index.html
```

## ✅ Requisitos
- Docker Desktop o Docker Engine 24+
- Git 2.30+
- Cuenta en GitHub

---

## 1) Inicializar el repositorio
```bash
git init
git add .
git commit -m "feat: mini app estática con Docker + Nginx"
# Crear repo vacío en GitHub (vía web) llamado docker-mini-app y luego:
git branch -M main
git remote add origin https://github.com/<tu-usuario>/docker-mini-app.git
git push -u origin main
```

## 2) Construir la imagen (basada en Docker Hub: `nginx:alpine`)
```bash
docker pull nginx:alpine
docker build -t docker-mini-app:1.0 .
docker images | grep docker-mini-app
```

## 3) Ejecutar el contenedor
```bash
docker run -d --name miniapp -p 8080:80 docker-mini-app:1.0
docker ps
curl http://localhost:8080
```

Abre en el navegador: `http://localhost:8080`

## 4) Ciclo de vida básico
```bash
docker logs -f miniapp
docker inspect miniapp | less
docker stats miniapp
docker restart miniapp
docker stop miniapp
docker rm miniapp
docker rmi docker-mini-app:1.0
```

## 5) Publicar la imagen en Docker Hub (opcional)
```bash
docker login
docker tag docker-mini-app:1.0 <tu-usuario>/docker-mini-app:1.0
docker push <tu-usuario>/docker-mini-app:1.0
```

## 6) Buenas prácticas incluidas
- **Imagen base mínima** `nginx:alpine`.
- **`.dockerignore`** para evitar subir artefactos innecesarios al contexto de build.
- **Separación** de contenido estático en `public/`.
- **README claro y técnico** con todos los comandos.

## 7) Capturas o video (opcional)
Guarda en `docs/capturas/` imágenes de:
- `docker build` finalizado.
- Contenedor `miniapp` corriendo (`docker ps`).
- Página `http://localhost:8080` abierta.

---

## 🧪 One-liner de prueba
```bash
docker build -t docker-mini-app:1.0 . && docker run -d --rm --name miniapp -p 8080:80 docker-mini-app:1.0
```

## 🧹 Limpieza
```bash
docker stop miniapp && docker rm miniapp
docker image rm docker-mini-app:1.0
```
