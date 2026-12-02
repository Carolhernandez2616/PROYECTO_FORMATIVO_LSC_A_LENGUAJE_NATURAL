-- =============================================================================
-- Manos que Hablan · Datos de prueba (10 INSERT por cada una de las 12 entidades)
-- Total: 120 sentencias INSERT referencialmente coherentes con schema.sql.
-- Contraseña de prueba de los usuarios 1001..1010: Demo#2026 (scrypt válido)
-- =============================================================================

USE manos_que_hablan;

-- =============================================================================
-- 1. USERS (10 registros)
-- =============================================================================
INSERT INTO users (id, name, email, pass, pw_changed, role) VALUES (1001, 'Laura Gómez', 'laura.gomez@ejemplo.co', 's1$3ZKH8LhjT+hkPNwzIw8+hQ==$rlQ/28o4XYl8FVdjtl2IDv57WCA9U2Vd/QNbVYmmzWVZ+ZHx5LmTfxfrXkTPZKKavtCZoevIWt4+tl29t5nY0Q==', 0, 'sordo');
INSERT INTO users (id, name, email, pass, pw_changed, role) VALUES (1002, 'Carlos Pérez', 'carlos.perez@ejemplo.co', 's1$3ZKH8LhjT+hkPNwzIw8+hQ==$rlQ/28o4XYl8FVdjtl2IDv57WCA9U2Vd/QNbVYmmzWVZ+ZHx5LmTfxfrXkTPZKKavtCZoevIWt4+tl29t5nY0Q==', 0, 'oyente');
INSERT INTO users (id, name, email, pass, pw_changed, role) VALUES (1003, 'Sofía Martínez', 'sofia.martinez@ejemplo.co', 's1$3ZKH8LhjT+hkPNwzIw8+hQ==$rlQ/28o4XYl8FVdjtl2IDv57WCA9U2Vd/QNbVYmmzWVZ+ZHx5LmTfxfrXkTPZKKavtCZoevIWt4+tl29t5nY0Q==', 0, 'sordo');
INSERT INTO users (id, name, email, pass, pw_changed, role) VALUES (1004, 'Andrés Rojas', 'andres.rojas@ejemplo.co', 's1$3ZKH8LhjT+hkPNwzIw8+hQ==$rlQ/28o4XYl8FVdjtl2IDv57WCA9U2Vd/QNbVYmmzWVZ+ZHx5LmTfxfrXkTPZKKavtCZoevIWt4+tl29t5nY0Q==', 0, 'oyente');
INSERT INTO users (id, name, email, pass, pw_changed, role) VALUES (1005, 'Valentina Díaz', 'valentina.diaz@ejemplo.co', 's1$3ZKH8LhjT+hkPNwzIw8+hQ==$rlQ/28o4XYl8FVdjtl2IDv57WCA9U2Vd/QNbVYmmzWVZ+ZHx5LmTfxfrXkTPZKKavtCZoevIWt4+tl29t5nY0Q==', 0, 'sordo');
INSERT INTO users (id, name, email, pass, pw_changed, role) VALUES (1006, 'Mateo Herrera', 'mateo.herrera@ejemplo.co', 's1$3ZKH8LhjT+hkPNwzIw8+hQ==$rlQ/28o4XYl8FVdjtl2IDv57WCA9U2Vd/QNbVYmmzWVZ+ZHx5LmTfxfrXkTPZKKavtCZoevIWt4+tl29t5nY0Q==', 0, 'oyente');
INSERT INTO users (id, name, email, pass, pw_changed, role) VALUES (1007, 'Camila Torres', 'camila.torres@ejemplo.co', 's1$3ZKH8LhjT+hkPNwzIw8+hQ==$rlQ/28o4XYl8FVdjtl2IDv57WCA9U2Vd/QNbVYmmzWVZ+ZHx5LmTfxfrXkTPZKKavtCZoevIWt4+tl29t5nY0Q==', 0, 'sordo');
INSERT INTO users (id, name, email, pass, pw_changed, role) VALUES (1008, 'Julián Castro', 'julian.castro@ejemplo.co', 's1$3ZKH8LhjT+hkPNwzIw8+hQ==$rlQ/28o4XYl8FVdjtl2IDv57WCA9U2Vd/QNbVYmmzWVZ+ZHx5LmTfxfrXkTPZKKavtCZoevIWt4+tl29t5nY0Q==', 0, 'oyente');
INSERT INTO users (id, name, email, pass, pw_changed, role) VALUES (1009, 'Mariana López', 'mariana.lopez@ejemplo.co', 's1$3ZKH8LhjT+hkPNwzIw8+hQ==$rlQ/28o4XYl8FVdjtl2IDv57WCA9U2Vd/QNbVYmmzWVZ+ZHx5LmTfxfrXkTPZKKavtCZoevIWt4+tl29t5nY0Q==', 0, 'sordo');
INSERT INTO users (id, name, email, pass, pw_changed, role) VALUES (1010, 'Daniel Vargas', 'daniel.vargas@ejemplo.co', 's1$3ZKH8LhjT+hkPNwzIw8+hQ==$rlQ/28o4XYl8FVdjtl2IDv57WCA9U2Vd/QNbVYmmzWVZ+ZHx5LmTfxfrXkTPZKKavtCZoevIWt4+tl29t5nY0Q==', 0, 'oyente');

-- =============================================================================
-- 2. PRESENCE (10 registros)
-- =============================================================================
INSERT INTO presence (user_id, last, online) VALUES (1001, 1795240001000, 1);
INSERT INTO presence (user_id, last, online) VALUES (1002, 1795240002000, 1);
INSERT INTO presence (user_id, last, online) VALUES (1003, 1795239500000, 0);
INSERT INTO presence (user_id, last, online) VALUES (1004, 1795240003000, 1);
INSERT INTO presence (user_id, last, online) VALUES (1005, 1795239100000, 0);
INSERT INTO presence (user_id, last, online) VALUES (1006, 1795240004000, 1);
INSERT INTO presence (user_id, last, online) VALUES (1007, 1795238000000, 0);
INSERT INTO presence (user_id, last, online) VALUES (1008, 1795240005000, 1);
INSERT INTO presence (user_id, last, online) VALUES (1009, 1795237500000, 0);
INSERT INTO presence (user_id, last, online) VALUES (1010, 1795240006000, 1);

-- =============================================================================
-- 3. PASSWORD_RESETS (10 registros)
-- =============================================================================
INSERT INTO password_resets (id, user_id, token_hash, expires) VALUES (8001, 1001, '0101010101010101010101010101010101010101010101010101010101010101', 1795240901000);
INSERT INTO password_resets (id, user_id, token_hash, expires) VALUES (8002, 1002, '0202020202020202020202020202020202020202020202020202020202020202', 1795240902000);
INSERT INTO password_resets (id, user_id, token_hash, expires) VALUES (8003, 1003, '0303030303030303030303030303030303030303030303030303030303030303', 1795240903000);
INSERT INTO password_resets (id, user_id, token_hash, expires) VALUES (8004, 1004, '0404040404040404040404040404040404040404040404040404040404040404', 1795240904000);
INSERT INTO password_resets (id, user_id, token_hash, expires) VALUES (8005, 1005, '0505050505050505050505050505050505050505050505050505050505050505', 1795240905000);
INSERT INTO password_resets (id, user_id, token_hash, expires) VALUES (8006, 1006, '0606060606060606060606060606060606060606060606060606060606060606', 1795240906000);
INSERT INTO password_resets (id, user_id, token_hash, expires) VALUES (8007, 1007, '0707070707070707070707070707070707070707070707070707070707070707', 1795240907000);
INSERT INTO password_resets (id, user_id, token_hash, expires) VALUES (8008, 1008, '0808080808080808080808080808080808080808080808080808080808080808', 1795240908000);
INSERT INTO password_resets (id, user_id, token_hash, expires) VALUES (8009, 1009, '0909090909090909090909090909090909090909090909090909090909090909', 1795240909000);
INSERT INTO password_resets (id, user_id, token_hash, expires) VALUES (8010, 1010, '1010101010101010101010101010101010101010101010101010101010101010', 1795240910000);

-- =============================================================================
-- 4. CHATS (10 registros)
-- =============================================================================
INSERT INTO chats (id, title, owner, names) VALUES (2001, 'Mi primer chat', 1001, NULL);
INSERT INTO chats (id, title, owner, names) VALUES (2002, 'Clase SENA ADSO', 1001, '{"1002":"Chat con Laura"}');
INSERT INTO chats (id, title, owner, names) VALUES (2003, 'Equipo Proyecto LSC', 1003, '{"1004":"Proyecto LSC"}');
INSERT INTO chats (id, title, owner, names) VALUES (2004, 'Práctica LSC diaria', 1005, NULL);
INSERT INTO chats (id, title, owner, names) VALUES (2005, 'Tutoría Matemática', 1002, '{"1001":"Tutoría Carlos"}');
INSERT INTO chats (id, title, owner, names) VALUES (2006, 'Grupo Base de Datos', 1004, NULL);
INSERT INTO chats (id, title, owner, names) VALUES (2007, 'Charla Sordo-Sordo', 1007, NULL);
INSERT INTO chats (id, title, owner, names) VALUES (2008, 'Coordinación Taller', 1006, '{"1009":"Taller Inclusión"}');
INSERT INTO chats (id, title, owner, names) VALUES (2009, 'Mi primer chat', 1009, NULL);
INSERT INTO chats (id, title, owner, names) VALUES (2010, 'Repaso Evaluaciones', 1010, NULL);

-- =============================================================================
-- 5. CHAT_MEMBERS (10 registros)
-- =============================================================================
INSERT INTO chat_members (chat_id, user_id) VALUES (2001, 1001);
INSERT INTO chat_members (chat_id, user_id) VALUES (2002, 1001);
INSERT INTO chat_members (chat_id, user_id) VALUES (2002, 1002);
INSERT INTO chat_members (chat_id, user_id) VALUES (2003, 1003);
INSERT INTO chat_members (chat_id, user_id) VALUES (2003, 1004);
INSERT INTO chat_members (chat_id, user_id) VALUES (2004, 1005);
INSERT INTO chat_members (chat_id, user_id) VALUES (2007, 1007);
INSERT INTO chat_members (chat_id, user_id) VALUES (2007, 1009);
INSERT INTO chat_members (chat_id, user_id) VALUES (2008, 1006);
INSERT INTO chat_members (chat_id, user_id) VALUES (2010, 1010);

-- =============================================================================
-- 6. MESSAGES (10 registros)
-- =============================================================================
INSERT INTO messages (id, chat_id, uid, from_role, sordo, oyente, orig, src, t, type, dur, deleted, edited, fwd, audio, hidden_for) VALUES ('m_seed_01', 2001, 1001, 'sordo', 'YO PAN COMER', 'Yo como pan.', 'YO PAN COMER', 'lsc', 1795240010000, NULL, NULL, 0, 0, 0, NULL, NULL);
INSERT INTO messages (id, chat_id, uid, from_role, sordo, oyente, orig, src, t, type, dur, deleted, edited, fwd, audio, hidden_for) VALUES ('m_seed_02', 2002, 1001, 'sordo', 'YO AGUA QUERER', 'Yo quiero agua.', 'YO AGUA QUERER', 'lsc', 1795240020000, NULL, NULL, 0, 0, 0, NULL, NULL);
INSERT INTO messages (id, chat_id, uid, from_role, sordo, oyente, orig, src, t, type, dur, deleted, edited, fwd, audio, hidden_for) VALUES ('m_seed_03', 2002, 1002, 'oyente', 'Hola YO LIBRO COMPRAR', 'Hola, yo compro el libro.', 'Hola, yo compro el libro.', 'es', 1795240030000, NULL, NULL, 0, 0, 0, NULL, NULL);
INSERT INTO messages (id, chat_id, uid, from_role, sordo, oyente, orig, src, t, type, dur, deleted, edited, fwd, audio, hidden_for) VALUES ('m_seed_04', 2003, 1003, 'sordo', 'NOSOTROS TAREA ESTUDIAR', 'Nosotros estudiamos la tarea.', 'NOSOTROS TAREA ESTUDIAR', 'lsc', 1795240040000, NULL, NULL, 0, 1, 0, NULL, NULL);
INSERT INTO messages (id, chat_id, uid, from_role, sordo, oyente, orig, src, t, type, dur, deleted, edited, fwd, audio, hidden_for) VALUES ('m_seed_05', 2003, 1004, 'oyente', 'Nosotros casa ir', 'Nosotros vamos a la casa.', 'Nosotros vamos a la casa.', 'es', 1795240050000, NULL, NULL, 0, 0, 0, NULL, NULL);
INSERT INTO messages (id, chat_id, uid, from_role, sordo, oyente, orig, src, t, type, dur, deleted, edited, fwd, audio, hidden_for) VALUES ('m_seed_06', 2004, 1005, 'sordo', 'YO CANSADO', 'Estoy cansado.', 'YO CANSADO', 'lsc', 1795240060000, NULL, NULL, 0, 0, 0, NULL, NULL);
INSERT INTO messages (id, chat_id, uid, from_role, sordo, oyente, orig, src, t, type, dur, deleted, edited, fwd, audio, hidden_for) VALUES ('m_seed_07', 2007, 1007, 'sordo', 'HOLA TÚ BIEN ?', '¿Hola, tú estás bien?', 'HOLA TÚ BIEN ?', 'lsc', 1795240070000, NULL, NULL, 0, 0, 0, NULL, NULL);
INSERT INTO messages (id, chat_id, uid, from_role, sordo, oyente, orig, src, t, type, dur, deleted, edited, fwd, audio, hidden_for) VALUES ('m_seed_08', 2007, 1007, 'sordo', NULL, NULL, NULL, NULL, 1795240080000, 'call', 145, 0, 0, 0, NULL, NULL);
INSERT INTO messages (id, chat_id, uid, from_role, sordo, oyente, orig, src, t, type, dur, deleted, edited, fwd, audio, hidden_for) VALUES ('m_seed_09', 2008, 1006, 'oyente', 'MAÑANA CLASE EMPEZAR', 'Mañana empieza la clase.', 'Mañana empieza la clase.', 'es', 1795240090000, NULL, NULL, 0, 0, 1, NULL, NULL);
INSERT INTO messages (id, chat_id, uid, from_role, sordo, oyente, orig, src, t, type, dur, deleted, edited, fwd, audio, hidden_for) VALUES ('m_seed_10', 2010, 1010, 'oyente', '', '', NULL, 'es', 1795240100000, NULL, NULL, 1, 0, 0, NULL, '[1010]');

-- =============================================================================
-- 7. GLOSSARY (10 registros)
-- =============================================================================
INSERT INTO glossary (id, user_id, es, lsc, cat) VALUES (3001, 1001, 'Instructor', 'PROFE-SEÑA', 'Concepto');
INSERT INTO glossary (id, user_id, es, lsc, cat) VALUES (3002, 1001, 'Computador', 'PC-TECLAR', 'Seña básica');
INSERT INTO glossary (id, user_id, es, lsc, cat) VALUES (3003, 1002, 'Base de datos', 'DATOS-GUARDAR', 'Concepto');
INSERT INTO glossary (id, user_id, es, lsc, cat) VALUES (3004, 1003, 'Pepito', 'PEPE-LENTES', 'Apodo');
INSERT INTO glossary (id, user_id, es, lsc, cat) VALUES (3005, 1004, 'Algoritmo', 'PASO-ORDEN', 'Concepto');
INSERT INTO glossary (id, user_id, es, lsc, cat) VALUES (3006, 1005, 'Evaluación', 'EXAMEN-HOJA', 'Concepto');
INSERT INTO glossary (id, user_id, es, lsc, cat) VALUES (3007, 1006, 'Buenos días', 'BUEN DÍA', 'Seña básica');
INSERT INTO glossary (id, user_id, es, lsc, cat) VALUES (3008, 1007, 'Biblioteca', 'LIBROS-SALA', 'Concepto');
INSERT INTO glossary (id, user_id, es, lsc, cat) VALUES (3009, 1009, 'Karito', 'KARO-SONRISA', 'Apodo');
INSERT INTO glossary (id, user_id, es, lsc, cat) VALUES (3010, 1010, 'Reunión', 'GRUPO-HABLAR', 'Seña básica');

-- =============================================================================
-- 8. POSTS (10 registros)
-- =============================================================================
INSERT INTO posts (id, uid, name, role, text, pinned) VALUES (4001, '1001', 'Laura Gómez', 'sordo', 'Hoy practiqué el abecedario LSC en el módulo de Aprendizaje.', 0);
INSERT INTO posts (id, uid, name, role, text, pinned) VALUES (4002, '1002', 'Carlos Pérez', 'oyente', 'Excelente herramienta para comunicarnos mejor en clase del SENA.', 0);
INSERT INTO posts (id, uid, name, role, text, pinned) VALUES (4003, '1003', 'Sofía Martínez', 'sordo', 'Me gusta mucho poder leer las respuestas en estructura Sujeto-Objeto-Verbo.', 0);
INSERT INTO posts (id, uid, name, role, text, pinned) VALUES (4004, '1004', 'Andrés Rojas', 'oyente', '¿Qué señas recomiendan repasar primero para programación?', 0);
INSERT INTO posts (id, uid, name, role, text, pinned) VALUES (4005, '1005', 'Valentina Díaz', 'sordo', 'Guardé diez palabras nuevas en mi glosario personal.', 0);
INSERT INTO posts (id, uid, name, role, text, pinned) VALUES (4006, '1006', 'Mateo Herrera', 'oyente', 'El dictado por voz funciona muy rápido para conversar en el chat mixto.', 0);
INSERT INTO posts (id, uid, name, role, text, pinned) VALUES (4007, '1007', 'Camila Torres', 'sordo', 'Probamos la videollamada entre dos personas sordas y fue muy clara.', 0);
INSERT INTO posts (id, uid, name, role, text, pinned) VALUES (4008, '1008', 'Julián Castro', 'oyente', 'Recomiendo revisar los recursos oficiales del INSOR en la pestaña Soporte.', 0);
INSERT INTO posts (id, uid, name, role, text, pinned) VALUES (4009, '1009', 'Mariana López', 'sordo', '¡Sigamos construyendo espacios educativos sin barreras!', 0);
INSERT INTO posts (id, uid, name, role, text, pinned) VALUES (4010, '1010', 'Daniel Vargas', 'oyente', 'Gracias al equipo por incluir respuesta en video LSC en Contacto.', 0);

-- =============================================================================
-- 9. COMMENTS (10 registros, incluye respuestas en hilo)
-- =============================================================================
INSERT INTO comments (id, post_id, parent_id, uid, name, role, text) VALUES (5001, 4001, NULL, '1002', 'Carlos Pérez', 'oyente', '¡Qué bien Laura! Yo también estoy repasando las letras con movimiento.');
INSERT INTO comments (id, post_id, parent_id, uid, name, role, text) VALUES (5002, 4001, 5001, '1001', 'Laura Gómez', 'sordo', '¡Gracias Carlos! Si quieres practicamos en el chat.');
INSERT INTO comments (id, post_id, parent_id, uid, name, role, text) VALUES (5003, 4002, NULL, '1003', 'Sofía Martínez', 'sordo', 'Totalmente de acuerdo, ayuda muchísimo en las exposiciones.');
INSERT INTO comments (id, post_id, parent_id, uid, name, role, text) VALUES (5004, 4004, NULL, '1005', 'Valentina Díaz', 'sordo', 'Empieza por saludos, números y las palabras del glosario básico.');
INSERT INTO comments (id, post_id, parent_id, uid, name, role, text) VALUES (5005, 4004, 5004, '1004', 'Andrés Rojas', 'oyente', 'Perfecto Valentina, ¡muchas gracias por el consejo!');
INSERT INTO comments (id, post_id, parent_id, uid, name, role, text) VALUES (5006, 4005, NULL, '1006', 'Mateo Herrera', 'oyente', '¿Usaste la categoría Apodo o Concepto?');
INSERT INTO comments (id, post_id, parent_id, uid, name, role, text) VALUES (5007, 4006, NULL, '1007', 'Camila Torres', 'sordo', 'A mí me llega directo en LSC y lo entiendo al instante.');
INSERT INTO comments (id, post_id, parent_id, uid, name, role, text) VALUES (5008, 4007, NULL, '1009', 'Mariana López', 'sordo', '¡Confirmo! Conversar por videollamada aquí es muy cómodo.');
INSERT INTO comments (id, post_id, parent_id, uid, name, role, text) VALUES (5009, 4008, NULL, '1010', 'Daniel Vargas', 'oyente', 'El diccionario del INSOR es un excelente complemento.');
INSERT INTO comments (id, post_id, parent_id, uid, name, role, text) VALUES (5010, 4009, NULL, '1008', 'Julián Castro', 'oyente', '¡Apoyando siempre la inclusión en el SENA!');

-- =============================================================================
-- 10. REACTIONS (10 registros)
-- =============================================================================
INSERT INTO reactions (kind, target_id, user_id, type) VALUES ('p', 4001, 1002, 'love');
INSERT INTO reactions (kind, target_id, user_id, type) VALUES ('p', 4001, 1003, 'like');
INSERT INTO reactions (kind, target_id, user_id, type) VALUES ('p', 4002, 1001, 'love');
INSERT INTO reactions (kind, target_id, user_id, type) VALUES ('p', 4003, 1004, 'like');
INSERT INTO reactions (kind, target_id, user_id, type) VALUES ('p', 4007, 1009, 'love');
INSERT INTO reactions (kind, target_id, user_id, type) VALUES ('c', 5001, 1001, 'love');
INSERT INTO reactions (kind, target_id, user_id, type) VALUES ('c', 5002, 1002, 'like');
INSERT INTO reactions (kind, target_id, user_id, type) VALUES ('c', 5004, 1004, 'love');
INSERT INTO reactions (kind, target_id, user_id, type) VALUES ('c', 5007, 1006, 'like');
INSERT INTO reactions (kind, target_id, user_id, type) VALUES ('c', 5008, 1007, 'love');

-- =============================================================================
-- 11. CONTACTS (10 registros)
-- =============================================================================
INSERT INTO contacts (id, uid, name, email, role, urole, subject, message, wants_lsc, has_reply, reply_text, reply_t) VALUES (6001, 1001, 'Laura Gómez', 'laura.gomez@ejemplo.co', 'Persona sorda', 'sordo', 'Tengo una duda', '¿Cómo agrego una seña nueva al glosario básico?', 1, 1, 'GLOSARIO BÁSICO SOLO LECTURA, PERO TÚ GLOSARIO PROPIO AGREGAR PODER.', 1795240201000);
INSERT INTO contacts (id, uid, name, email, role, urole, subject, message, wants_lsc, has_reply, reply_text, reply_t) VALUES (6002, 1002, 'Carlos Pérez', 'carlos.perez@ejemplo.co', 'Persona oyente', 'oyente', 'Quiero colaborar', 'Soy instructor y quiero apoyar con vocabulario técnico.', 0, 1, '¡Gracias Carlos! Coordinaremos contigo el banco de señas técnicas.', 1795240202000);
INSERT INTO contacts (id, uid, name, email, role, urole, subject, message, wants_lsc, has_reply, reply_text, reply_t) VALUES (6003, 1003, 'Sofía Martínez', 'sofia.martinez@ejemplo.co', 'Persona sorda', 'sordo', 'Quiero sugerir una seña', 'Sugiero agregar la seña de algoritmo al glosario.', 1, 1, 'NOSOTROS SUGERENCIA ANOTAR, EQUIPO REVISAR.', 1795240203000);
INSERT INTO contacts (id, uid, name, email, role, urole, subject, message, wants_lsc, has_reply, reply_text, reply_t) VALUES (6004, 1004, 'Andrés Rojas', 'andres.rojas@ejemplo.co', 'Intérprete / docente', 'oyente', 'Tengo una duda', '¿El dictado por voz funciona en Firefox?', 0, 1, 'Para dictado por voz recomendamos usar Chrome o Edge.', 1795240204000);
INSERT INTO contacts (id, uid, name, email, role, urole, subject, message, wants_lsc, has_reply, reply_text, reply_t) VALUES (6005, 1005, 'Valentina Díaz', 'valentina.diaz@ejemplo.co', 'Persona sorda', 'sordo', 'Reportar un error', 'Mi cámara tardó en iniciar en el traductor.', 1, 1, 'TÚ PERMISO CÁMARA NAVEGADOR REVISAR.', 1795240205000);
INSERT INTO contacts (id, uid, name, email, role, urole, subject, message, wants_lsc, has_reply, reply_text, reply_t) VALUES (6006, 1006, 'Mateo Herrera', 'mateo.herrera@ejemplo.co', 'Persona oyente', 'oyente', 'Tengo una duda', '¿Cómo invito a un compañero que aún no tiene cuenta?', 0, 1, 'Al escribir su correo en Invitar amigo se copia el enlace para compartirlo.', 1795240206000);
INSERT INTO contacts (id, uid, name, email, role, urole, subject, message, wants_lsc, has_reply, reply_text, reply_t) VALUES (6007, 1007, 'Camila Torres', 'camila.torres@ejemplo.co', 'Persona sorda', 'sordo', 'Quiero sugerir una seña', 'Sería útil incluir términos de electrónica en el aprendizaje.', 1, 1, 'IDEA EXCELENTE, NOSOTROS LISTA INCLUIR.', 1795240207000);
INSERT INTO contacts (id, uid, name, email, role, urole, subject, message, wants_lsc, has_reply, reply_text, reply_t) VALUES (6008, 1008, 'Julián Castro', 'julian.castro@ejemplo.co', 'Persona oyente', 'oyente', 'Quiero colaborar', 'Puedo ayudar validando frases en español.', 0, 1, '¡Bienvenido Julián! Te contactaremos por correo.', 1795240208000);
INSERT INTO contacts (id, uid, name, email, role, urole, subject, message, wants_lsc, has_reply, reply_text, reply_t) VALUES (6009, 1009, 'Mariana López', 'mariana.lopez@ejemplo.co', 'Persona sorda', 'sordo', 'Tengo una duda', '¿Las videollamadas guardan el video?', 1, 0, NULL, NULL);
INSERT INTO contacts (id, uid, name, email, role, urole, subject, message, wants_lsc, has_reply, reply_text, reply_t) VALUES (6010, 1010, 'Daniel Vargas', 'daniel.vargas@ejemplo.co', 'Persona oyente', 'oyente', 'Reportar un error', 'Quisiera saber el límite de tamaño para videos en soporte.', 0, 0, NULL, NULL);

-- =============================================================================
-- 12. CONTACT_MEDIA (10 registros)
-- =============================================================================
INSERT INTO contact_media (id, contact_id, type, src, name) VALUES (7001, 6001, 'video', 'data:video/webm;base64,GkXfo59ChoEBQveBAULygQRC84EIQoKEd2VibUKHgQRChYECGFOAZwH/////////FUmpZpkq17GDD0JATYCGQ2hyb21lV0GGQ2hyb21lFlSua7+uvdeBAXPFh7o=', 'respuesta_lsc_6001.webm');
INSERT INTO contact_media (id, contact_id, type, src, name) VALUES (7002, 6001, 'image', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=', 'guia_glosario.png');
INSERT INTO contact_media (id, contact_id, type, src, name) VALUES (7003, 6002, 'image', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=', 'bienvenida_colaborador.png');
INSERT INTO contact_media (id, contact_id, type, src, name) VALUES (7004, 6003, 'video', 'data:video/webm;base64,GkXfo59ChoEBQveBAULygQRC84EIQoKEd2VibUKHgQRChYECGFOAZwH/////////FUmpZpkq17GDD0JATYCGQ2hyb21lV0GGQ2hyb21lFlSua7+uvdeBAXPFh7o=', 'respuesta_lsc_6003.webm');
INSERT INTO contact_media (id, contact_id, type, src, name) VALUES (7005, 6004, 'image', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=', 'navegadores_compatibles.png');
INSERT INTO contact_media (id, contact_id, type, src, name) VALUES (7006, 6005, 'video', 'data:video/webm;base64,GkXfo59ChoEBQveBAULygQRC84EIQoKEd2VibUKHgQRChYECGFOAZwH/////////FUmpZpkq17GDD0JATYCGQ2hyb21lV0GGQ2hyb21lFlSua7+uvdeBAXPFh7o=', 'permisos_camara_lsc.webm');
INSERT INTO contact_media (id, contact_id, type, src, name) VALUES (7007, 6005, 'image', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=', 'paso_permisos_camara.png');
INSERT INTO contact_media (id, contact_id, type, src, name) VALUES (7008, 6006, 'image', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=', 'invitar_amigo.png');
INSERT INTO contact_media (id, contact_id, type, src, name) VALUES (7009, 6007, 'video', 'data:video/webm;base64,GkXfo59ChoEBQveBAULygQRC84EIQoKEd2VibUKHgQRChYECGFOAZwH/////////FUmpZpkq17GDD0JATYCGQ2hyb21lV0GGQ2hyb21lFlSua7+uvdeBAXPFh7o=', 'respuesta_lsc_6007.webm');
INSERT INTO contact_media (id, contact_id, type, src, name) VALUES (7010, 6008, 'image', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=', 'confirmacion_equipo.png');
