INSERT INTO TipoPieza (Nombre_Tipo, Unidades_Por_Maniqui) VALUES
('Cabeza', 1),
('Torso', 1),
('Brazo', 2),
('Pierna', 2);

INSERT INTO Maniqui (Estado_De_Produccion) VALUES
('En armado'),
('Completo'),
('Pendiente'),
('En revisión');

INSERT INTO Pieza (TipoID, Stock_Disponible) VALUES
(1, 10),
(2, 8),
(3, 20),
(4, 18);

INSERT INTO Inventario (PiezaID, Cantidad_Actual, Ubicacion) VALUES
(1, 10, 'Estante A1'),
(2, 8, 'Estante A2'),
(3, 20, 'Estante B1'),
(4, 18, 'Estante B2');

INSERT INTO Ensamblaje (PiezaID, ManiquiID, Cantidad_Usada) VALUES
(1, 1, 1),
(2, 1, 1),
(3, 1, 2),
(4, 1, 2),
(1, 2, 1),
(2, 2, 1);