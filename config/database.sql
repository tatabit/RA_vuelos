SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

CREATE TABLE `reservas` (
  `id` int NOT NULL,
  `usuario_id` int NOT NULL,
  `vuelo_id` int NOT NULL,
  `asiento` varchar(5) DEFAULT NULL,
  `estado` enum('confirmada','cancelada','pendiente') DEFAULT 'pendiente',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE `usuarios` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
);



INSERT INTO `usuarios` (`id`, `name`, `email`, `password`, `created_at`) VALUES
(1, 'Edwin Jimenez Flores', 'edwinjimenez230822@gmail.com', '$2y$10$nq8pT9dHk/6QPiCZj7lj3eBtYrJ96oboDyOBjMpacgXJTQHDH9z3W', '2026-01-30 00:33:49');



CREATE TABLE `vuelos` (
  `id` int NOT NULL,
  `n_vuelo` varchar(10) NOT NULL,
  `origen` varchar(100) NOT NULL,
  `destino` varchar(100) NOT NULL,
  `fecha` datetime NOT NULL,
  `hora_salida` time NOT NULL
);


INSERT INTO `vuelos` (`id`, `n_vuelo`, `origen`, `destino`, `fecha`, `hora_salida`) VALUES
(1, 'MX301', 'CDMX', 'Monterrey', '2026-03-05 07:00:00', '07:00:00'),
(2, 'MX302', 'CDMX', 'Guadalajara', '2026-03-05 09:30:00', '09:30:00'),
(3, 'MX303', 'Guadalajara', 'Cancún', '2026-03-06 12:00:00', '12:00:00'),
(4, 'MX304', 'Cancún', 'CDMX', '2026-03-10 18:45:00', '18:45:00'),
(5, 'MX305', 'Monterrey', 'Tijuana', '2026-03-08 15:20:00', '15:20:00'),
(6, 'INT401', 'CDMX', 'Los Ángeles', '2026-04-01 08:00:00', '08:00:00'),
(7, 'INT402', 'CDMX', 'Nueva York', '2026-04-02 10:15:00', '10:15:00'),
(8, 'INT403', 'Cancún', 'Miami', '2026-04-03 14:30:00', '14:30:00'),
(9, 'INT404', 'Guadalajara', 'Toronto', '2026-04-05 06:50:00', '06:50:00'),
(10, 'EU501', 'CDMX', 'Madrid', '2026-05-10 21:00:00', '21:00:00'),
(11, 'EU502', 'CDMX', 'París', '2026-05-11 20:45:00', '20:45:00'),
(12, 'EU503', 'Monterrey', 'Londres', '2026-05-12 22:10:00', '22:10:00'),
(13, 'SA601', 'CDMX', 'Bogotá', '2026-06-01 13:00:00', '13:00:00'),
(14, 'SA602', 'Cancún', 'Buenos Aires', '2026-06-02 19:30:00', '19:30:00'),
(15, 'SA603', 'Guadalajara', 'Lima', '2026-06-03 11:15:00', '11:15:00'),
(16, 'AS701', 'CDMX', 'Tokio', '2026-07-01 23:55:00', '23:55:00'),
(17, 'AS702', 'CDMX', 'Seúl', '2026-07-02 22:40:00', '22:40:00');


ALTER TABLE `reservas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `vuelo_id` (`vuelo_id`);


ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

ALTER TABLE `vuelos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `n_vuelo` (`n_vuelo`);

ALTER TABLE `reservas`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

ALTER TABLE `usuarios`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;


ALTER TABLE `vuelos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;


ALTER TABLE `reservas`
  ADD CONSTRAINT `reservas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `reservas_ibfk_2` FOREIGN KEY (`vuelo_id`) REFERENCES `vuelos` (`id`);


