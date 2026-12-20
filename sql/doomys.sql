INSERT INTO public.meal_time(id_meal_time, meal_time, init_hour, end_hour)
	VALUES 
      (1, 'Desayuno','06:30:00','11:45:00'),
      (2, 'Almuerzo','12:00:00','15:00:00'),
      (3, 'Merienda','18:00:00','21:00:00');

INSERT INTO public.menu_type(id_menu_type, menu_type)
	VALUES 
      (1, 'Normal'),
      (2, 'Vegetariano'),
      (3, 'Vegano'),
      (4, 'Alergias');
   
INSERT INTO public.user_type(id_user_type, description, percent_discount)
	VALUES 
      (0, 'Administrador', 0),
      (1, 'Estudiante',	25),
      (2, 'Profesor', 10),
      (3, 'Personal', 15);

INSERT INTO public.reserve_status(id_status, reserve_status)
	VALUES 
      (1, 'Próxima'),
      (2, 'Cancelada'),
      (3, 'Realizada');

-- Datos ficticios de prueba. Contraseña de todos los usuarios: Demo1234 (guardada con bcrypt)
INSERT INTO public.users(id_user, id_user_type, user_name, user_last_name, email, hash_password, cellphone, balance, created_date, cedula)
	VALUES 
      (1, 0, 'Andrea', 'Salazar', 'admin.comedor@example.com', '$2b$12$ciF8GbE4KOZ5n6gvrxDqKus54hcdT9oXr1DddfgKLTNl3XM1OAfNS', '0990000001', 0, LOCALTIMESTAMP, '0600000001'),
      (2, 1, 'Mateo', 'Paredes', 'mateo.paredes@example.com', '$2b$12$ciF8GbE4KOZ5n6gvrxDqKus54hcdT9oXr1DddfgKLTNl3XM1OAfNS', '0990000002', 20.00, LOCALTIMESTAMP, '0600000002'),
      (3, 2, 'Lucía', 'Herrera', 'lucia.herrera@example.com', '$2b$12$ciF8GbE4KOZ5n6gvrxDqKus54hcdT9oXr1DddfgKLTNl3XM1OAfNS', '0990000003', 15.50, LOCALTIMESTAMP, '0600000003'),
      (4, 3, 'Diego', 'Castillo', 'diego.castillo@example.com', '$2b$12$ciF8GbE4KOZ5n6gvrxDqKus54hcdT9oXr1DddfgKLTNl3XM1OAfNS', '0990000004', 8.75, LOCALTIMESTAMP, '0600000004');

SELECT setval(pg_get_serial_sequence('public.users', 'id_user'), (SELECT MAX(id_user) FROM public.users));
