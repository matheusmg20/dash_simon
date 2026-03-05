# 1. Usar uma imagem base de Node.js (Debian Bullseye)
FROM node:20-bullseye

WORKDIR /app

# 2. Configurações de sistema (SQL Server + SSL + Timezone)
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    gnupg2 \
    sed && \
    # Ajuste para SQL Server 2008 (TLSv1 e SECLEVEL=0)
    sed -i '/\[system_default_sect\]/!b;n;cMinProtocol = TLSv1' /etc/ssl/openssl.cnf && \
    sed -i '/MinProtocol = TLSv1/!b;n;cCipherString = DEFAULT:@SECLEVEL=0' /etc/ssl/openssl.cnf && \
    # Instalar Driver SQL Server
    curl https://packages.microsoft.com/keys/microsoft.asc | apt-key add - && \
    curl https://packages.microsoft.com/config/debian/11/prod.list > /etc/apt/sources.list.d/mssql-release.list && \
    apt-get update && \
    ACCEPT_EULA=Y apt-get install -y msodbcsql17 mssql-tools && \
    # Fuso Horário
    ln -snf /usr/share/zoneinfo/America/Fortaleza /etc/localtime && echo "America/Fortaleza" > /etc/timezone && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# 3. Adicionar ferramentas do MSSQL ao PATH
ENV PATH="$PATH:/opt/mssql-tools/bin" \
    TZ=America/Fortaleza \
    NODE_ENV=development

# 4. Instalar dependências (Otimizado com Cache)
# Nota: Removi os mounts de cache do 'uv' pois o uv é para Python.
# Para Node, usamos a estratégia padrão de copiar os arquivos de package primeiro.
COPY package.json package-lock.json* ./

RUN npm install

# 5. Copiar o restante do código
COPY . .

# 6. Expor a porta padrão do Next.js
EXPOSE 3000

# 7. Comando de inicialização
CMD ["npm", "run", "dev"]
