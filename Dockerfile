# Imagen oficial Node.js LTS (enero 2026)
FROM node:22-alpine

# Crear directorio de trabajo
WORKDIR /usr/src/app

# Copiamos dependencias primero (mejor cache)
COPY package*.json ./

# Instalar dependencias
RUN npm install --production

# Copiamos el resto del proyecto
COPY . .

# Exponer el puerto de la API
EXPOSE 9090

# Variable de entorno para producción
ENV NODE_ENV=production

# Comando de arranque
CMD ["node", "app/app.js"]
