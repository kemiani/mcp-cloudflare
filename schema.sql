-- Esquema de base de datos
DROP TABLE IF EXISTS cart_items;
DROP TABLE IF EXISTS carts;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  type TEXT NOT NULL,
  size TEXT NOT NULL,
  color TEXT NOT NULL,
  stock INTEGER NOT NULL DEFAULT 0,
  price_50 INTEGER NOT NULL,
  price_100 INTEGER NOT NULL,
  price_200 INTEGER NOT NULL,
  available TEXT NOT NULL DEFAULT "Sí",
  category TEXT NOT NULL,
  description TEXT
);

CREATE TABLE carts (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  conversation_id TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE cart_items (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cart_id INTEGER NOT NULL,
  product_id INTEGER NOT NULL,
  qty INTEGER NOT NULL DEFAULT 1,
  FOREIGN KEY (cart_id) REFERENCES carts(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Insertar productos
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (1, 'Pantalón Verde XXL - Deportivo', 'Pantalón', 'XXL', 'Verde', 177, 1058, 1182, 462, 'Sí', 'Deportivo', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (2, 'Camiseta Blanco XXL - Deportivo', 'Camiseta', 'XXL', 'Blanco', 33, 510, 975, 739, 'Sí', 'Deportivo', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (3, 'Camiseta Negro S - Casual', 'Camiseta', 'S', 'Negro', 457, 1292, 457, 873, 'Sí', 'Casual', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (4, 'Falda Blanco S - Casual', 'Falda', 'S', 'Blanco', 414, 1138, 986, 386, 'Sí', 'Casual', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (5, 'Sudadera Verde XL - Formal', 'Sudadera', 'XL', 'Verde', 151, 603, 799, 367, 'Sí', 'Formal', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (6, 'Chaqueta Amarillo S - Deportivo', 'Chaqueta', 'S', 'Amarillo', 223, 961, 636, 1014, 'Sí', 'Deportivo', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (7, 'Pantalón Gris L - Deportivo', 'Pantalón', 'L', 'Gris', 436, 1331, 1222, 516, 'Sí', 'Deportivo', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (8, 'Falda Blanco XXL - Casual', 'Falda', 'XXL', 'Blanco', 441, 1286, 1306, 613, 'Sí', 'Casual', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (9, 'Sudadera Azul L - Casual', 'Sudadera', 'L', 'Azul', 187, 889, 991, 608, 'Sí', 'Casual', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (10, 'Pantalón Gris XXL - Formal', 'Pantalón', 'XXL', 'Gris', 462, 647, 1149, 542, 'Sí', 'Formal', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (11, 'Chaqueta Azul S - Deportivo', 'Chaqueta', 'S', 'Azul', 65, 464, 1109, 555, 'Sí', 'Deportivo', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (12, 'Pantalón Blanco M - Formal', 'Pantalón', 'M', 'Blanco', 65, 786, 941, 640, 'Sí', 'Formal', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (13, 'Falda Azul XL - Deportivo', 'Falda', 'XL', 'Azul', 454, 762, 1123, 898, 'Sí', 'Deportivo', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (14, 'Chaqueta Gris L - Casual', 'Chaqueta', 'L', 'Gris', 193, 430, 903, 940, 'Sí', 'Casual', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (15, 'Falda Azul L - Deportivo', 'Falda', 'L', 'Azul', 246, 952, 530, 1107, 'Sí', 'Deportivo', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (16, 'Falda Blanco XL - Formal', 'Falda', 'XL', 'Blanco', 301, 883, 693, 615, 'No', 'Formal', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (17, 'Camiseta Azul S - Deportivo', 'Camiseta', 'S', 'Azul', 348, 1128, 1351, 737, 'Sí', 'Deportivo', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (18, 'Falda Gris L - Deportivo', 'Falda', 'L', 'Gris', 39, 1224, 1394, 763, 'No', 'Deportivo', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (19, 'Chaqueta Azul L - Formal', 'Chaqueta', 'L', 'Azul', 86, 416, 939, 382, 'No', 'Formal', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (20, 'Camiseta Rojo XXL - Deportivo', 'Camiseta', 'XXL', 'Rojo', 302, 1292, 962, 816, 'Sí', 'Deportivo', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (21, 'Pantalón Verde L - Formal', 'Pantalón', 'L', 'Verde', 334, 1017, 639, 1238, 'Sí', 'Formal', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (22, 'Sudadera Azul XL - Deportivo', 'Sudadera', 'XL', 'Azul', 350, 1288, 1339, 547, 'No', 'Deportivo', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (23, 'Pantalón Verde S - Casual', 'Pantalón', 'S', 'Verde', 257, 525, 544, 1205, 'Sí', 'Casual', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (24, 'Camiseta Negro M - Formal', 'Camiseta', 'M', 'Negro', 34, 1386, 643, 1131, 'No', 'Formal', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (25, 'Sudadera Negro S - Deportivo', 'Sudadera', 'S', 'Negro', 166, 596, 1276, 791, 'Sí', 'Deportivo', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (26, 'Camiseta Verde S - Casual', 'Camiseta', 'S', 'Verde', 214, 503, 385, 858, 'No', 'Casual', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (27, 'Sudadera Verde S - Casual', 'Sudadera', 'S', 'Verde', 64, 967, 724, 768, 'Sí', 'Casual', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (28, 'Falda Negro XL - Deportivo', 'Falda', 'XL', 'Negro', 196, 464, 1368, 711, 'Sí', 'Deportivo', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (29, 'Chaqueta Amarillo XL - Casual', 'Chaqueta', 'XL', 'Amarillo', 282, 1465, 1069, 464, 'Sí', 'Casual', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (30, 'Camisa Verde M - Casual', 'Camisa', 'M', 'Verde', 206, 1100, 842, 572, 'Sí', 'Casual', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (31, 'Falda Blanco XXL - Casual', 'Falda', 'XXL', 'Blanco', 322, 1006, 1017, 1065, 'No', 'Casual', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (32, 'Camiseta Rojo S - Deportivo', 'Camiseta', 'S', 'Rojo', 298, 1010, 743, 431, 'Sí', 'Deportivo', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (33, 'Falda Azul M - Deportivo', 'Falda', 'M', 'Azul', 482, 1120, 765, 400, 'Sí', 'Deportivo', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (34, 'Camisa Blanco L - Formal', 'Camisa', 'L', 'Blanco', 40, 548, 761, 685, 'No', 'Formal', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (35, 'Camisa Verde XXL - Deportivo', 'Camisa', 'XXL', 'Verde', 264, 783, 771, 1035, 'Sí', 'Deportivo', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (36, 'Sudadera Amarillo XXL - Deportivo', 'Sudadera', 'XXL', 'Amarillo', 194, 1261, 479, 310, 'Sí', 'Deportivo', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (37, 'Sudadera Negro S - Formal', 'Sudadera', 'S', 'Negro', 208, 925, 938, 1270, 'Sí', 'Formal', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (38, 'Pantalón Rojo XXL - Formal', 'Pantalón', 'XXL', 'Rojo', 19, 1379, 539, 913, 'Sí', 'Formal', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (39, 'Pantalón Verde M - Casual', 'Pantalón', 'M', 'Verde', 340, 1338, 449, 406, 'Sí', 'Casual', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (40, 'Pantalón Negro M - Casual', 'Pantalón', 'M', 'Negro', 199, 1295, 713, 680, 'No', 'Casual', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (41, 'Chaqueta Rojo M - Deportivo', 'Chaqueta', 'M', 'Rojo', 142, 777, 1083, 702, 'Sí', 'Deportivo', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (42, 'Chaqueta Amarillo S - Casual', 'Chaqueta', 'S', 'Amarillo', 333, 1089, 438, 567, 'Sí', 'Casual', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (43, 'Sudadera Rojo XXL - Formal', 'Sudadera', 'XXL', 'Rojo', 304, 1271, 559, 1221, 'Sí', 'Formal', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (44, 'Camiseta Azul S - Deportivo', 'Camiseta', 'S', 'Azul', 443, 424, 1046, 382, 'Sí', 'Deportivo', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (45, 'Sudadera Rojo XL - Deportivo', 'Sudadera', 'XL', 'Rojo', 376, 840, 1152, 1270, 'Sí', 'Deportivo', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (46, 'Camisa Rojo S - Formal', 'Camisa', 'S', 'Rojo', 121, 1090, 818, 986, 'Sí', 'Formal', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (47, 'Chaqueta Blanco XL - Formal', 'Chaqueta', 'XL', 'Blanco', 279, 608, 748, 644, 'No', 'Formal', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (48, 'Camiseta Amarillo XXL - Formal', 'Camiseta', 'XXL', 'Amarillo', 480, 548, 880, 1278, 'Sí', 'Formal', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (49, 'Sudadera Blanco XL - Deportivo', 'Sudadera', 'XL', 'Blanco', 262, 1167, 714, 792, 'No', 'Deportivo', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (50, 'Sudadera Blanco XL - Deportivo', 'Sudadera', 'XL', 'Blanco', 248, 717, 590, 865, 'Sí', 'Deportivo', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (51, 'Falda Blanco M - Casual', 'Falda', 'M', 'Blanco', 323, 1071, 583, 831, 'Sí', 'Casual', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (52, 'Camisa Gris XXL - Casual', 'Camisa', 'XXL', 'Gris', 411, 963, 673, 689, 'No', 'Casual', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (53, 'Pantalón Azul XL - Deportivo', 'Pantalón', 'XL', 'Azul', 405, 815, 1187, 703, 'Sí', 'Deportivo', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (54, 'Falda Azul L - Deportivo', 'Falda', 'L', 'Azul', 41, 805, 740, 986, 'No', 'Deportivo', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (55, 'Camisa Blanco L - Casual', 'Camisa', 'L', 'Blanco', 111, 551, 1055, 921, 'Sí', 'Casual', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (56, 'Chaqueta Negro XL - Formal', 'Chaqueta', 'XL', 'Negro', 73, 876, 1056, 770, 'No', 'Formal', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (57, 'Camiseta Rojo S - Casual', 'Camiseta', 'S', 'Rojo', 37, 1049, 573, 356, 'Sí', 'Casual', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (58, 'Camisa Rojo M - Casual', 'Camisa', 'M', 'Rojo', 151, 655, 730, 562, 'No', 'Casual', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (59, 'Chaqueta Gris XL - Deportivo', 'Chaqueta', 'XL', 'Gris', 260, 1052, 368, 452, 'Sí', 'Deportivo', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (60, 'Pantalón Verde M - Deportivo', 'Pantalón', 'M', 'Verde', 405, 960, 1164, 360, 'Sí', 'Deportivo', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (61, 'Chaqueta Negro XXL - Formal', 'Chaqueta', 'XXL', 'Negro', 297, 1055, 570, 1021, 'Sí', 'Formal', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (62, 'Chaqueta Verde S - Formal', 'Chaqueta', 'S', 'Verde', 473, 1180, 769, 482, 'Sí', 'Formal', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (63, 'Pantalón Rojo L - Casual', 'Pantalón', 'L', 'Rojo', 11, 708, 945, 654, 'No', 'Casual', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (64, 'Falda Gris M - Deportivo', 'Falda', 'M', 'Gris', 374, 874, 993, 766, 'Sí', 'Deportivo', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (65, 'Falda Verde L - Casual', 'Falda', 'L', 'Verde', 137, 685, 386, 1018, 'No', 'Casual', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (66, 'Camisa Azul XL - Deportivo', 'Camisa', 'XL', 'Azul', 441, 1151, 422, 621, 'Sí', 'Deportivo', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (67, 'Pantalón Azul XL - Deportivo', 'Pantalón', 'XL', 'Azul', 17, 1331, 1225, 704, 'No', 'Deportivo', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (68, 'Sudadera Blanco S - Deportivo', 'Sudadera', 'S', 'Blanco', 479, 571, 1081, 1170, 'No', 'Deportivo', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (69, 'Camisa Negro L - Deportivo', 'Camisa', 'L', 'Negro', 486, 835, 1207, 911, 'Sí', 'Deportivo', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (70, 'Camiseta Rojo XL - Casual', 'Camiseta', 'XL', 'Rojo', 364, 1225, 1248, 358, 'No', 'Casual', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (71, 'Chaqueta Blanco L - Casual', 'Chaqueta', 'L', 'Blanco', 320, 1070, 1281, 1014, 'Sí', 'Casual', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (72, 'Camiseta Amarillo L - Casual', 'Camiseta', 'L', 'Amarillo', 148, 1356, 974, 699, 'Sí', 'Casual', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (73, 'Falda Gris L - Deportivo', 'Falda', 'L', 'Gris', 252, 1283, 1190, 433, 'Sí', 'Deportivo', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (74, 'Pantalón Rojo XL - Deportivo', 'Pantalón', 'XL', 'Rojo', 28, 913, 1058, 334, 'No', 'Deportivo', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (75, 'Chaqueta Verde S - Formal', 'Chaqueta', 'S', 'Verde', 136, 507, 521, 1207, 'Sí', 'Formal', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (76, 'Chaqueta Azul L - Casual', 'Chaqueta', 'L', 'Azul', 18, 407, 641, 1259, 'Sí', 'Casual', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (77, 'Sudadera Gris XL - Formal', 'Sudadera', 'XL', 'Gris', 453, 516, 520, 951, 'No', 'Formal', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (78, 'Camiseta Gris M - Formal', 'Camiseta', 'M', 'Gris', 360, 457, 959, 1148, 'Sí', 'Formal', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (79, 'Camiseta Blanco L - Deportivo', 'Camiseta', 'L', 'Blanco', 103, 445, 1191, 812, 'Sí', 'Deportivo', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (80, 'Falda Verde S - Deportivo', 'Falda', 'S', 'Verde', 200, 680, 965, 875, 'No', 'Deportivo', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (81, 'Sudadera Negro M - Casual', 'Sudadera', 'M', 'Negro', 319, 1008, 1071, 1212, 'Sí', 'Casual', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (82, 'Pantalón Rojo M - Formal', 'Pantalón', 'M', 'Rojo', 337, 720, 1389, 431, 'No', 'Formal', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (83, 'Sudadera Azul XXL - Casual', 'Sudadera', 'XXL', 'Azul', 275, 801, 780, 1221, 'No', 'Casual', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (84, 'Sudadera Rojo XXL - Casual', 'Sudadera', 'XXL', 'Rojo', 218, 1167, 674, 1263, 'Sí', 'Casual', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (85, 'Camisa Rojo M - Casual', 'Camisa', 'M', 'Rojo', 19, 527, 822, 791, 'Sí', 'Casual', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (86, 'Pantalón Gris S - Casual', 'Pantalón', 'S', 'Gris', 99, 753, 731, 347, 'No', 'Casual', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (87, 'Falda Verde L - Casual', 'Falda', 'L', 'Verde', 317, 1390, 971, 1123, 'Sí', 'Casual', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (88, 'Camisa Azul M - Casual', 'Camisa', 'M', 'Azul', 253, 1438, 1342, 1009, 'Sí', 'Casual', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (89, 'Camiseta Verde L - Formal', 'Camiseta', 'L', 'Verde', 449, 778, 1177, 977, 'Sí', 'Formal', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (90, 'Camiseta Verde M - Formal', 'Camiseta', 'M', 'Verde', 350, 404, 1221, 1012, 'Sí', 'Formal', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (91, 'Chaqueta Amarillo XXL - Deportivo', 'Chaqueta', 'XXL', 'Amarillo', 98, 463, 580, 1271, 'No', 'Deportivo', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (92, 'Camiseta Gris S - Casual', 'Camiseta', 'S', 'Gris', 226, 987, 490, 904, 'Sí', 'Casual', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (93, 'Camiseta Blanco L - Deportivo', 'Camiseta', 'L', 'Blanco', 100, 599, 1336, 1246, 'Sí', 'Deportivo', 'Material de alta calidad.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (94, 'Pantalón Gris XL - Casual', 'Pantalón', 'XL', 'Gris', 249, 756, 1288, 425, 'Sí', 'Casual', 'Diseño moderno y elegante.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (95, 'Camiseta Negro XL - Formal', 'Camiseta', 'XL', 'Negro', 245, 541, 1095, 681, 'Sí', 'Formal', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (96, 'Falda Negro L - Deportivo', 'Falda', 'L', 'Negro', 480, 975, 457, 798, 'Sí', 'Deportivo', 'Prenda cómoda y ligera.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (97, 'Falda Azul XXL - Formal', 'Falda', 'XXL', 'Azul', 51, 973, 785, 628, 'Sí', 'Formal', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (98, 'Sudadera Azul XXL - Casual', 'Sudadera', 'XXL', 'Azul', 114, 1491, 529, 476, 'Sí', 'Casual', 'Perfecta para actividades al aire libre.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (99, 'Camiseta Verde S - Formal', 'Camiseta', 'S', 'Verde', 391, 1067, 372, 366, 'Sí', 'Formal', 'Ideal para uso diario.');
INSERT INTO products (id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description) VALUES (100, 'Chaqueta Rojo XL - Deportivo', 'Chaqueta', 'XL', 'Rojo', 347, 1117, 565, 358, 'Sí', 'Deportivo', 'Diseño moderno y elegante.');