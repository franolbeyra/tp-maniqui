# TP Maniquíes Parte II - Franco Olbeyra

## Requisitos
- MySQL 8.0+ (phpMyAdmin, MySQL Workbench, o terminal)

## Ejecución paso a paso
```bash
# 1. Crear estructura
mysql -u root -p < creates.sql

# 2. Cargar datos de prueba  
USE fabrica_maniqui;
mysql -u root -p < inserts.sql

# 3. Verificar
SELECT * FROM Maniqui;
SELECT m.ManiquiID, t.Nombre_Tipo, e.Cantidad_Usada 
FROM Ensamblaje e 
JOIN Maniqui m ON e.ManiquiID = m.ManiquiID 
JOIN Pieza p ON e.PiezaID = p.PiezaID 
JOIN TipoPieza t ON p.TipoID = t.TipoID;
```

**Datos incluidos**: 10+ piezas por tipo, 5 maniquíes completos.