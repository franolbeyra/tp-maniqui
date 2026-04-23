# TP Maniquíes Parte II - Franco Olbeyra

**Tecnicatura de Programación** - Gestión de Base de Datos  
*Fabrica de maniquíes con ensamblaje completo y 6 consultas SQL complejas*

---

## Estructura del Proyecto
├── creates.sql → CREATE DATABASE + 5 tablas + FKs
├── alterTable.sql → Campos extras para consultas complejas
├── inserts.sql → 60+ piezas + 5 maniquíes COMPLETOS
├── queries.sql → 6 consultas del TP implementadas
└── README.md → Esta guía completa


## Instalación y Ejecución

### Requisitos

 MySQL 8.0+ (phpMyAdmin / DBeaver / MySQL Workbench)
 Usuario: root (contraseña vacía típica XAMPP)
 Git para control de versiones

 
### Ejecución paso a paso (4 comandos)

```bash
# 1. Crear estructura base + relaciones FK
mysql -u root -p < creates.sql

# 2. Agregar campos para las 6 consultas
mysql -u root -p < alterTable.sql

# 3. Cargar datos de prueba (60+ piezas)
USE fabrica_maniqui;
mysql -u root -p < inserts.sql

# 4. Ejecutar/verificar 6 consultas
USE fabrica_maniqui;
source queries.sql
```

##  Comandos de Verificación

```sql
-- Total piezas cargadas
SELECT COUNT(*) as Total_Piezas FROM Pieza;

-- Maniquíes completos ✓
SELECT COUNT(*) as Maniquies_Completos 
FROM Maniqui WHERE Estado_De_Produccion='Completo';

-- Distribución por tipo
SELECT t.Nombre_Tipo, COUNT(*) as Cantidad
FROM Pieza p JOIN TipoPieza t ON p.TipoID=t.TipoID
GROUP BY t.TipoID;

-- Vista rápida de un maniquí completo
SELECT m.ManiquiID, p.Numero_Serie, t.Nombre_Tipo
FROM Ensamblaje e 
JOIN Maniqui m ON e.ManiquiID=m.ManiquiID
JOIN Pieza p ON e.PiezaID=p.PiezaID
JOIN TipoPieza t ON p.TipoID=t.TipoID
WHERE m.ManiquiID=1;


## 🔗 GitHub
**Repositorio público**: `https://github.com/franolbeyra/tp-maniquies-parte2`

