# Registro de Importación de Vehículos

## 1. Análisis del Enunciado
Una empresa de importación recibe vehículos agrupados en lotes, cada lote proviene de un país y se asigna a diferentes concesionarios.  
Cada vehículo cuenta con datos técnicos y económicos, y se relaciona tanto con un lote como con un concesionario.

## 2. Entidades, Atributos y Claves Primarias

### 2.1 Lote
- **codigo_lote**: SERIAL, clave primaria  
- **fecha_llegada**: DATE, no nulo  
- **pais_origen**: VARCHAR(50), no nulo  

### 2.2 Concesionario
- **codigo_concesionario**: SERIAL, clave primaria  
- **nombre_comercial**: VARCHAR(100), no nulo  
- **direccion**: VARCHAR(150), no nulo  
- **persona_contacto**: VARCHAR(100), no nulo  

### 2.3 Vehículo
- **numero_serie**: VARCHAR(50), clave primaria  
- **modelo**: VARCHAR(50), no nulo  
- **marca**: VARCHAR(50), no nulo  
- **anio_fabricacion**: INT, restricción >= 1900  
- **velocidad_maxima**: INT, restricción > 0  
- **precio_declarado**: NUMERIC(12,2), no nulo  
- **codigo_lote**: INT, clave foránea a **Lote**  
- **codigo_concesionario**: INT, clave foránea a **Concesionario**  

## 3. Scripts SQL
El archivo `script.sql` contiene:  
- Creación de tablas con claves primarias y foráneas.  
- Inserción de datos de prueba.  
- Consultas de verificación con `SELECT` y `JOIN`.  

## 4. Cómo ejecutar
1. Crear la base de datos en PostgreSQL:  
   ```sql
   CREATE DATABASE importacion_vehiculos;
