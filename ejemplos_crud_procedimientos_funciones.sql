-- =============================================================================
-- Manos que Hablan · Ejemplos listos para ejecutar (CRUD + Funciones)
-- Cubre las 12 entidades usando los procedimientos almacenados y funciones
-- creados en procedures_functions.sql.
-- Puede ejecutarse completo en MySQL Workbench o por bloque por entidad.
-- Nota: Al final incluye las eliminaciones (DELETE) en orden inverso de FK
-- para dejar la base limpia tras probar todo el ciclo CRUD.
-- =============================================================================

USE manos_que_hablan;

-- =============================================================================
-- 1. ENTIDAD: users (Crear, Leer, Actualizar, Función, Eliminar)
-- =============================================================================
CALL sp_usuario_insertar(9901, 'Ana Prueba', 'ana.crud@ejemplo.co', 's1$3ZKH8LhjT+hkPNwzIw8+hQ==$rlQ/28o4XYl8FVdjtl2IDv57WCA9U2Vd/QNbVYmmzWVZ+ZHx5LmTfxfrXkTPZKKavtCZoevIWt4+tl29t5nY0Q==', 'sordo');
CALL sp_usuario_insertar(9902, 'Luis Prueba', 'luis.crud@ejemplo.co', 's1$3ZKH8LhjT+hkPNwzIw8+hQ==$rlQ/28o4XYl8FVdjtl2IDv57WCA9U2Vd/QNbVYmmzWVZ+ZHx5LmTfxfrXkTPZKKavtCZoevIWt4+tl29t5nY0Q==', 'oyente');
CALL sp_usuario_obtener(9901);
CALL sp_usuario_buscar_email('ana.crud@ejemplo.co');
CALL sp_usuario_lookup_publico('ana.crud@ejemplo.co');
CALL sp_usuarios_listar();
CALL sp_usuario_actualizar(9901, 'Ana María Prueba', 'ana.crud@ejemplo.co');
CALL sp_usuario_actualizar_password(9901, 's1$nuevoHashEjemplo', 1795250000000);
SELECT fn_total_usuarios() AS total_usuarios, fn_contar_usuarios_existen('[9901, 9902]') AS existen_ambos;

-- =============================================================================
-- 2. ENTIDAD: presence (Crear/Actualizar, Leer, Función, Eliminar)
-- =============================================================================
CALL sp_presencia_guardar(9901, 1795250001000, 1);
CALL sp_presencia_obtener(9901);
SELECT fn_usuario_activo(9901, 1795250010000) AS usuario_activo;
CALL sp_presencia_guardar(9901, 1795250099000, 0);
CALL sp_presencia_obtener(9901);

-- =============================================================================
-- 3. ENTIDAD: password_resets (Crear, Validar/Leer, Actualizar, Función, Eliminar)
-- =============================================================================
CALL sp_reset_crear(9901, 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa', 1795250900000);
SELECT fn_reset_vigente('aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa', 1795250100000) AS token_vigente;
CALL sp_reset_validar('aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa', 1795250100000);
-- Actualizar (cambiando hash/expiración usando el id de ejemplo o luego de consultar):
UPDATE password_resets SET expires = 1795251800000 WHERE user_id = 9901;
-- Ejemplo directo de sp_reset_actualizar(id_reset, nuevo_hash, nueva_expiracion):
-- CALL sp_reset_actualizar(1, 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb', 1795251800000);
CALL sp_reset_eliminar_usuario(9901);

-- =============================================================================
-- 4. ENTIDAD: chats (Crear, Leer, Actualizar, Eliminar)
-- =============================================================================
CALL sp_chat_insertar(9910, 'Chat CRUD Ejemplo', 9901, NULL);
CALL sp_chat_obtener(9910);
CALL sp_chat_actualizar(9910, 'Chat CRUD Editado', '{"9902":"Chat con Ana"}');
CALL sp_chat_obtener(9910);

-- =============================================================================
-- 5. ENTIDAD: chat_members (Crear, Leer, Actualizar, Función, Eliminar)
-- =============================================================================
CALL sp_chat_miembro_agregar(9910, 9901, 0);
CALL sp_chat_miembro_agregar(9910, 9902, 1795250040000);
CALL sp_chat_miembros_listar(9910);
CALL sp_chats_listar_usuario(9901);
SELECT fn_usuario_en_chat(9910, 9902) AS esta_en_chat, fn_comparten_chat(9901, 9902) AS comparten_chat;
CALL sp_chat_miembro_actualizar(9910, 9902, 9902);

-- =============================================================================
-- 6. ENTIDAD: messages (Crear, Leer, Actualizar, Función, Eliminar)
-- =============================================================================
CALL sp_mensaje_insertar('m_crud_01', 9910, 9901, 'sordo', 'YO AGUA QUERER', 'Yo quiero agua.', 'YO AGUA QUERER', 'lsc', 1795250050000, NULL, NULL, 0, 0, 0, NULL, NULL);
CALL sp_mensaje_obtener('m_crud_01');
CALL sp_mensajes_por_chat(9910);
SELECT fn_contar_mensajes_chat(9910) AS mensajes_activos;
CALL sp_mensaje_actualizar('m_crud_01', 1, 'YO PAN QUERER', 'Yo quiero pan.', 'YO PAN QUERER', 'lsc', 0, 1, NULL, 0, NULL);
CALL sp_mensajes_por_chat(9910);

-- =============================================================================
-- 7. ENTIDAD: glossary (Crear, Leer, Actualizar, Función, Eliminar)
-- =============================================================================
CALL sp_glosario_guardar(9920, 9901, 'Computador', 'PC-TECLAR', 'Concepto');
CALL sp_glosario_obtener(9920);
CALL sp_glosario_listar_usuario(9901);
SELECT fn_contar_glosario_usuario(9901) AS total_palabras;
CALL sp_glosario_guardar(9920, 9901, 'Computador portátil', 'PORTÁTIL-TECLAR', 'Seña básica');
CALL sp_glosario_listar_usuario(9901);

-- =============================================================================
-- 8. ENTIDAD: posts (Crear, Leer, Actualizar, Eliminar)
-- =============================================================================
CALL sp_post_insertar(9930, '9901', 'Ana María Prueba', 'sordo', 'Publicación de prueba CRUD en Comunidad', 0);
CALL sp_post_obtener(9930);
CALL sp_posts_listar();
CALL sp_post_actualizar(9930, 'Publicación actualizada desde procedimiento almacenado');
CALL sp_post_obtener(9930);

-- =============================================================================
-- 9. ENTIDAD: comments (Crear, Leer, Actualizar, Función, Eliminar)
-- =============================================================================
CALL sp_comentario_insertar(9940, 9930, NULL, '9902', 'Luis Prueba', 'oyente', 'Comentario inicial CRUD');
CALL sp_comentario_insertar(9941, 9930, 9940, '9901', 'Ana María Prueba', 'sordo', 'Respuesta anidada CRUD');
CALL sp_comentario_obtener(9940);
CALL sp_comentarios_por_post(9930);
CALL sp_comentarios_en('[9940, 9941]');
CALL sp_comentarios_hijos('[9940]');
SELECT fn_contar_comentarios_post(9930) AS total_comentarios;
CALL sp_comentario_actualizar(9940, 'Comentario CRUD actualizado');

-- =============================================================================
-- 10. ENTIDAD: reactions (Crear, Leer, Actualizar, Función, Eliminar)
-- =============================================================================
CALL sp_reaccion_establecer('p', 9930, 9902, 'like', 1);
CALL sp_reaccion_establecer('c', 9940, 9901, 'love', 1);
CALL sp_reacciones_listar('p', 9930);
SELECT fn_contar_reacciones('p', 9930, 'like') AS likes_post, fn_contar_reacciones('c', 9940, 'love') AS loves_cmt;
CALL sp_reaccion_actualizar('p', 9930, 9902, 'like', 'love');
CALL sp_reacciones_listar('p', 9930);

-- =============================================================================
-- 11. ENTIDAD: contacts & 12. contact_media (Crear, Leer, Actualizar, Función, Eliminar)
-- =============================================================================
CALL sp_contacto_insertar(9950, 9901, 'Ana María Prueba', 'ana.crud@ejemplo.co', 'Persona sorda', 'sordo', 'Tengo una duda', 'Solicitud de prueba CRUD', 1);
CALL sp_contacto_obtener(9950);
CALL sp_contactos_listar_usuario(9901);
SELECT fn_solicitudes_pendientes() AS solicitudes_sin_responder;
CALL sp_contacto_responder(9950, 1, 'TÚ RESPUESTA LSC RECIBIR.', 1795250200000);
CALL sp_contacto_media_insertar(9950, 'image', 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=', 'captura_crud.png');
CALL sp_contacto_media_listar(9950);
SELECT fn_contar_media_contacto(9950) AS archivos_adjuntos;

-- =============================================================================
-- ELIMINACIÓN COMPLETA (DELETE del ciclo CRUD en orden seguro de FK)
-- =============================================================================
CALL sp_reaccion_establecer('p', 9930, 9902, 'love', 0);
CALL sp_reaccion_establecer('c', 9940, 9901, 'love', 0);
CALL sp_comentarios_eliminar('[9940, 9941]');
CALL sp_post_eliminar(9930);
CALL sp_glosario_eliminar(9901, '[9920]');
CALL sp_mensaje_eliminar('m_crud_01');
CALL sp_chat_miembro_eliminar(9910, 9902);
CALL sp_chat_miembro_eliminar(9910, 9901);
CALL sp_chat_eliminar(9910);
CALL sp_contacto_eliminar(9950);
CALL sp_presencia_eliminar(9901);
CALL sp_usuario_eliminar(9902);
CALL sp_usuario_eliminar(9901);
