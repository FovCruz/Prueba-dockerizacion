# Imagen base adecuada (Ubuntu 20.04)
FROM ubuntu:20.04

# Establecer directorio de trabajo dentro del contenedor
WORKDIR /app

# Instalar dependencias (para el ejemplo, Python)
RUN apt-get update && \
    apt-get install -y python3 python3-pip

# Copiar código de la aplicación al contenedor
COPY . /app

# Instalar dependencias Python (si tienes requirements.txt)
# RUN pip3 install -r requirements.txt

# Comando para iniciar la aplicación
CMD ["python3", "app.py"]
