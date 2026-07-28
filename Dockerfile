FROM node:20-alpine

# Crear usuario y grupo (explicado después)
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# Establecer la carpeta de trabajo
WORKDIR /app

# Cambiar dueño de /app al nuevo usuario
RUN chown -R appuser:appgroup /app

# Cambiar al usuario normal
USER appuser

# Copiar archivos de dependencias
COPY --chown=appuser:appgroup package*.json ./

# Instalar dependencias (ahora como appuser)
RUN npm install

#  Crear la carpeta que Vite necesita con los permisos correctos
RUN mkdir -p /app/node_modules/.vite && chmod 755 /app/node_modules/.vite

# Copiar el resto del código
COPY --chown=appuser:appgroup . .

#Decirle a Vite que use /tmp para caché
ENV VITE_CACHE_DIR=/tmp/vite-cache

# Puerto de Vite
EXPOSE 5173

# Comando para correr la app    
CMD ["npm", "run", "dev"]