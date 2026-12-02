-- =============================================================================
-- Manos que Hablan · Procedimientos Almacenados y Funciones (MySQL 8)
-- Cubre las 12 entidades activas del prototipo:
--   users, presence, password_resets, chats, chat_members, messages,
--   glossary, posts, comments, reactions, contacts, contact_media.
-- Nota: No inicia ni cierra transacciones internamente para respetar las
-- transacciones ACID controladas desde server.js.
-- =============================================================================
USE manos_que_hablan;

describe users;
select * from users;
select * from roles;
select * from usuarios;


DELIMITER $$

-- =============================================================================
-- FUNCIONES ALMACENADAS (7)
-- =============================================================================

DROP FUNCTION IF EXISTS fn_contar_usuarios_existen$$
CREATE FUNCTION fn_contar_usuarios_existen(p_ids_json JSON)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_total INT DEFAULT 0;
  SELECT COUNT(DISTINCT u.id) INTO v_total
  FROM users u
  JOIN JSON_TABLE(p_ids_json, '$[*]' COLUMNS(id BIGINT PATH '$')) j
    ON u.id = j.id;
  RETURN IFNULL(v_total, 0);
END$$

DROP FUNCTION IF EXISTS fn_comparten_chat$$
CREATE FUNCTION fn_comparten_chat(p_uid_a BIGINT, p_uid_b BIGINT)
RETURNS TINYINT(1)
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_ok TINYINT(1) DEFAULT 0;
  SELECT EXISTS(
    SELECT 1
    FROM chat_members x
    JOIN chat_members y ON x.chat_id = y.chat_id
    WHERE x.user_id = p_uid_a AND y.user_id = p_uid_b
    LIMIT 1
  ) INTO v_ok;
  RETURN IFNULL(v_ok, 0);
END$$

DROP FUNCTION IF EXISTS fn_usuario_en_chat$$
CREATE FUNCTION fn_usuario_en_chat(p_chat_id BIGINT, p_user_id BIGINT)
RETURNS TINYINT(1)
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_ok TINYINT(1) DEFAULT 0;
  SELECT EXISTS(
    SELECT 1 FROM chat_members
    WHERE chat_id = p_chat_id AND user_id = p_user_id
    LIMIT 1
  ) INTO v_ok;
  RETURN IFNULL(v_ok, 0);
END$$

DROP FUNCTION IF EXISTS fn_usuario_activo$$
CREATE FUNCTION fn_usuario_activo(p_user_id BIGINT, p_ahora BIGINT)
RETURNS TINYINT(1)
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_ok TINYINT(1) DEFAULT 0;
  SELECT EXISTS(
    SELECT 1 FROM presence
    WHERE user_id = p_user_id AND online = 1 AND (p_ahora - last) < 45000
    LIMIT 1
  ) INTO v_ok;
  RETURN IFNULL(v_ok, 0);
END$$

DROP FUNCTION IF EXISTS fn_contar_reacciones$$
CREATE FUNCTION fn_contar_reacciones(p_kind CHAR(1), p_target_id BIGINT, p_type VARCHAR(10))
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_total INT DEFAULT 0;
  SELECT COUNT(*) INTO v_total
  FROM reactions
  WHERE kind = p_kind AND target_id = p_target_id AND type = p_type;
  RETURN IFNULL(v_total, 0);
END$$

DROP FUNCTION IF EXISTS fn_contar_mensajes_chat$$
CREATE FUNCTION fn_contar_mensajes_chat(p_chat_id BIGINT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_total INT DEFAULT 0;
  SELECT COUNT(*) INTO v_total
  FROM messages
  WHERE chat_id = p_chat_id AND deleted = 0;
  RETURN IFNULL(v_total, 0);
END$$

DROP FUNCTION IF EXISTS fn_solicitudes_pendientes$$
CREATE FUNCTION fn_solicitudes_pendientes()
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_total INT DEFAULT 0;
  SELECT COUNT(*) INTO v_total
  FROM contacts
  WHERE has_reply = 0;
  RETURN IFNULL(v_total, 0);
END$$

DROP FUNCTION IF EXISTS fn_total_usuarios$$
CREATE FUNCTION fn_total_usuarios()
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_total INT DEFAULT 0;
  SELECT COUNT(*) INTO v_total FROM users;
  RETURN IFNULL(v_total, 0);
END$$

DROP FUNCTION IF EXISTS fn_reset_vigente$$
CREATE FUNCTION fn_reset_vigente(p_token_hash CHAR(64), p_ahora BIGINT)
RETURNS TINYINT(1)
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_ok TINYINT(1) DEFAULT 0;
  SELECT EXISTS(
    SELECT 1 FROM password_resets
    WHERE token_hash = p_token_hash AND expires > p_ahora
    LIMIT 1
  ) INTO v_ok;
  RETURN IFNULL(v_ok, 0);
END$$

DROP FUNCTION IF EXISTS fn_contar_glosario_usuario$$
CREATE FUNCTION fn_contar_glosario_usuario(p_user_id BIGINT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_total INT DEFAULT 0;
  SELECT COUNT(*) INTO v_total FROM glossary WHERE user_id = p_user_id;
  RETURN IFNULL(v_total, 0);
END$$

DROP FUNCTION IF EXISTS fn_contar_comentarios_post$$
CREATE FUNCTION fn_contar_comentarios_post(p_post_id BIGINT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_total INT DEFAULT 0;
  SELECT COUNT(*) INTO v_total FROM comments WHERE post_id = p_post_id;
  RETURN IFNULL(v_total, 0);
END$$

DROP FUNCTION IF EXISTS fn_contar_media_contacto$$
CREATE FUNCTION fn_contar_media_contacto(p_contact_id BIGINT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_total INT DEFAULT 0;
  SELECT COUNT(*) INTO v_total FROM contact_media WHERE contact_id = p_contact_id;
  RETURN IFNULL(v_total, 0);
END$$

-- =============================================================================
-- 1. USERS (Insertar, Actualizar, Eliminar y Consultas)
-- =============================================================================

DROP PROCEDURE IF EXISTS sp_usuario_insertar$$
CREATE PROCEDURE sp_usuario_insertar(
  IN p_id BIGINT,
  IN p_name VARCHAR(120),
  IN p_email VARCHAR(190),
  IN p_pass VARCHAR(255),
  IN p_role VARCHAR(10)
)
BEGIN
  INSERT INTO users(id, name, email, pass, role)
  VALUES(p_id, p_name, p_email, p_pass, p_role);
END$$

DROP PROCEDURE IF EXISTS sp_usuario_actualizar$$
CREATE PROCEDURE sp_usuario_actualizar(
  IN p_id BIGINT,
  IN p_name VARCHAR(120),
  IN p_email VARCHAR(190)
)
BEGIN
  UPDATE users
  SET name = p_name, email = p_email
  WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_usuario_actualizar_password$$
CREATE PROCEDURE sp_usuario_actualizar_password(
  IN p_id BIGINT,
  IN p_pass VARCHAR(255),
  IN p_pw_changed BIGINT
)
BEGIN
  IF p_pw_changed IS NULL THEN
    UPDATE users SET pass = p_pass WHERE id = p_id;
  ELSE
    UPDATE users SET pass = p_pass, pw_changed = p_pw_changed WHERE id = p_id;
  END IF;
END$$

DROP PROCEDURE IF EXISTS sp_usuario_actualizar_admin_demo$$
CREATE PROCEDURE sp_usuario_actualizar_admin_demo(
  IN p_id BIGINT,
  IN p_email VARCHAR(190),
  IN p_pass VARCHAR(255),
  IN p_pw_changed BIGINT
)
BEGIN
  UPDATE users
  SET email = p_email, pass = p_pass, pw_changed = p_pw_changed
  WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_usuario_eliminar$$
CREATE PROCEDURE sp_usuario_eliminar(IN p_id BIGINT)
BEGIN
  DELETE FROM users WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_usuario_buscar_email$$
CREATE PROCEDURE sp_usuario_buscar_email(IN p_email VARCHAR(190))
BEGIN
  SELECT id, name, email, pass, role, pw_changed
  FROM users
  WHERE email = p_email
  LIMIT 1;
END$$

DROP PROCEDURE IF EXISTS sp_usuario_lookup_publico$$
CREATE PROCEDURE sp_usuario_lookup_publico(IN p_email VARCHAR(190))
BEGIN
  SELECT id, name, role
  FROM users
  WHERE email = p_email AND role <> 'admin'
  LIMIT 1;
END$$

DROP PROCEDURE IF EXISTS sp_usuario_auth_info$$
CREATE PROCEDURE sp_usuario_auth_info(IN p_id BIGINT)
BEGIN
  SELECT id, name, role, pw_changed
  FROM users
  WHERE id = p_id
  LIMIT 1;
END$$

DROP PROCEDURE IF EXISTS sp_usuario_obtener$$
CREATE PROCEDURE sp_usuario_obtener(IN p_id BIGINT)
BEGIN
  SELECT id, name, email, role, created_at
  FROM users
  WHERE id = p_id
  LIMIT 1;
END$$

DROP PROCEDURE IF EXISTS sp_usuarios_listar$$
CREATE PROCEDURE sp_usuarios_listar()
BEGIN
  SELECT id, name, email, role, created_at
  FROM users
  ORDER BY id;
END$$

-- =============================================================================
-- 2. PRESENCE (Insertar, Consultar, Actualizar y Eliminar)
-- =============================================================================

DROP PROCEDURE IF EXISTS sp_presencia_guardar$$
CREATE PROCEDURE sp_presencia_guardar(
  IN p_user_id BIGINT,
  IN p_last BIGINT,
  IN p_online TINYINT(1)
)
BEGIN
  INSERT INTO presence(user_id, last, online)
  VALUES(p_user_id, p_last, p_online)
  ON DUPLICATE KEY UPDATE last = VALUES(last), online = VALUES(online);
END$$

DROP PROCEDURE IF EXISTS sp_presencia_obtener$$
CREATE PROCEDURE sp_presencia_obtener(IN p_user_id BIGINT)
BEGIN
  SELECT user_id, last, online
  FROM presence
  WHERE user_id = p_user_id
  LIMIT 1;
END$$

DROP PROCEDURE IF EXISTS sp_presencia_eliminar$$
CREATE PROCEDURE sp_presencia_eliminar(IN p_user_id BIGINT)
BEGIN
  DELETE FROM presence WHERE user_id = p_user_id;
END$$

-- =============================================================================
-- 3. PASSWORD_RESETS (Insertar, Validar, Actualizar y Eliminar)
-- =============================================================================

DROP PROCEDURE IF EXISTS sp_reset_crear$$
CREATE PROCEDURE sp_reset_crear(
  IN p_user_id BIGINT,
  IN p_token_hash CHAR(64),
  IN p_expires BIGINT
)
BEGIN
  DELETE FROM password_resets WHERE user_id = p_user_id;
  INSERT INTO password_resets(user_id, token_hash, expires)
  VALUES(p_user_id, p_token_hash, p_expires);
END$$

DROP PROCEDURE IF EXISTS sp_reset_validar$$
CREATE PROCEDURE sp_reset_validar(
  IN p_token_hash CHAR(64),
  IN p_ahora BIGINT
)
BEGIN
  SELECT id, user_id
  FROM password_resets
  WHERE token_hash = p_token_hash AND expires > p_ahora
  FOR UPDATE;
END$$

DROP PROCEDURE IF EXISTS sp_reset_actualizar$$
CREATE PROCEDURE sp_reset_actualizar(
  IN p_id INT,
  IN p_token_hash CHAR(64),
  IN p_expires BIGINT
)
BEGIN
  UPDATE password_resets
  SET token_hash = p_token_hash, expires = p_expires
  WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_reset_eliminar$$
CREATE PROCEDURE sp_reset_eliminar(IN p_id INT)
BEGIN
  DELETE FROM password_resets WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_reset_eliminar_usuario$$
CREATE PROCEDURE sp_reset_eliminar_usuario(IN p_user_id BIGINT)
BEGIN
  DELETE FROM password_resets WHERE user_id = p_user_id;
END$$

-- =============================================================================
-- 4. CHATS & 5. CHAT_MEMBERS (Insertar, Actualizar, Eliminar y Consultas)
-- =============================================================================

DROP PROCEDURE IF EXISTS sp_chat_obtener$$
CREATE PROCEDURE sp_chat_obtener(IN p_id BIGINT)
BEGIN
  SELECT id, title, owner, names
  FROM chats
  WHERE id = p_id
  FOR UPDATE;
END$$

DROP PROCEDURE IF EXISTS sp_chat_insertar$$
CREATE PROCEDURE sp_chat_insertar(
  IN p_id BIGINT,
  IN p_title VARCHAR(160),
  IN p_owner BIGINT,
  IN p_names TEXT
)
BEGIN
  INSERT INTO chats(id, title, owner, names)
  VALUES(p_id, p_title, p_owner, p_names);
END$$

DROP PROCEDURE IF EXISTS sp_chat_actualizar$$
CREATE PROCEDURE sp_chat_actualizar(
  IN p_id BIGINT,
  IN p_title VARCHAR(160),
  IN p_names TEXT
)
BEGIN
  UPDATE chats
  SET title = p_title, names = p_names
  WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_chat_eliminar$$
CREATE PROCEDURE sp_chat_eliminar(IN p_id BIGINT)
BEGIN
  DELETE FROM chats WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_chat_miembros_listar$$
CREATE PROCEDURE sp_chat_miembros_listar(IN p_chat_id BIGINT)
BEGIN
  SELECT user_id, joined_at
  FROM chat_members
  WHERE chat_id = p_chat_id;
END$$

DROP PROCEDURE IF EXISTS sp_chat_miembro_agregar$$
CREATE PROCEDURE sp_chat_miembro_agregar(
  IN p_chat_id BIGINT,
  IN p_user_id BIGINT,
  IN p_joined_at BIGINT
)
BEGIN
  INSERT IGNORE INTO chat_members(chat_id, user_id, joined_at)
  VALUES(p_chat_id, p_user_id, IFNULL(p_joined_at, 0));
END$$

DROP PROCEDURE IF EXISTS sp_chat_miembro_eliminar$$
CREATE PROCEDURE sp_chat_miembro_eliminar(
  IN p_chat_id BIGINT,
  IN p_user_id BIGINT
)
BEGIN
  DELETE FROM chat_members
  WHERE chat_id = p_chat_id AND user_id = p_user_id;
END$$

DROP PROCEDURE IF EXISTS sp_chat_miembro_actualizar$$
CREATE PROCEDURE sp_chat_miembro_actualizar(
  IN p_chat_id BIGINT,
  IN p_user_id_actual BIGINT,
  IN p_user_id_nuevo BIGINT
)
BEGIN
  UPDATE chat_members
  SET user_id = p_user_id_nuevo
  WHERE chat_id = p_chat_id AND user_id = p_user_id_actual;
END$$

DROP PROCEDURE IF EXISTS sp_chats_listar_usuario$$
CREATE PROCEDURE sp_chats_listar_usuario(IN p_user_id BIGINT)
BEGIN
  SELECT c.id, c.title, c.owner, c.names, c.created_at
  FROM chats c
  JOIN chat_members cm ON cm.chat_id = c.id
  WHERE cm.user_id = p_user_id
  ORDER BY c.id;
END$$

-- =============================================================================
-- 6. MESSAGES (Insertar, Actualizar, Eliminar y Consulta)
-- =============================================================================

DROP PROCEDURE IF EXISTS sp_mensaje_obtener$$
CREATE PROCEDURE sp_mensaje_obtener(IN p_id VARCHAR(40))
BEGIN
  SELECT id, chat_id, uid, deleted, hidden_for
  FROM messages
  WHERE id = p_id
  FOR UPDATE;
END$$

DROP PROCEDURE IF EXISTS sp_mensaje_insertar$$
CREATE PROCEDURE sp_mensaje_insertar(
  IN p_id VARCHAR(40),
  IN p_chat_id BIGINT,
  IN p_uid BIGINT,
  IN p_from_role VARCHAR(10),
  IN p_sordo TEXT,
  IN p_oyente TEXT,
  IN p_orig TEXT,
  IN p_src VARCHAR(5),
  IN p_t BIGINT,
  IN p_type VARCHAR(10),
  IN p_dur INT,
  IN p_deleted TINYINT(1),
  IN p_edited TINYINT(1),
  IN p_fwd TINYINT(1),
  IN p_audio LONGTEXT,
  IN p_hidden_for TEXT
)
BEGIN
  INSERT INTO messages(id, chat_id, uid, from_role, sordo, oyente, orig, src, t, type, dur, deleted, edited, fwd, audio, hidden_for)
  VALUES(p_id, p_chat_id, p_uid, p_from_role, p_sordo, p_oyente, p_orig, p_src, p_t, p_type, p_dur, p_deleted, p_edited, p_fwd, p_audio, p_hidden_for);
END$$

DROP PROCEDURE IF EXISTS sp_mensaje_actualizar$$
CREATE PROCEDURE sp_mensaje_actualizar(
  IN p_id VARCHAR(40),
  IN p_update_content TINYINT(1),
  IN p_sordo TEXT,
  IN p_oyente TEXT,
  IN p_orig TEXT,
  IN p_src VARCHAR(5),
  IN p_deleted TINYINT(1),
  IN p_edited TINYINT(1),
  IN p_audio LONGTEXT,
  IN p_update_hidden TINYINT(1),
  IN p_hidden_for TEXT
)
BEGIN
  UPDATE messages
  SET
    sordo      = IF(p_update_content = 1, p_sordo, sordo),
    oyente     = IF(p_update_content = 1, p_oyente, oyente),
    orig       = IF(p_update_content = 1, p_orig, orig),
    src        = IF(p_update_content = 1, IF(p_deleted = 1, src, p_src), src),
    deleted    = IF(p_update_content = 1, p_deleted, deleted),
    edited     = IF(p_update_content = 1 AND p_deleted = 0, p_edited, edited),
    audio      = IF(p_update_content = 1 AND p_deleted = 1, p_audio, audio),
    hidden_for = IF(p_update_hidden = 1, p_hidden_for, hidden_for)
  WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_mensaje_eliminar$$
CREATE PROCEDURE sp_mensaje_eliminar(IN p_id VARCHAR(40))
BEGIN
  DELETE FROM messages WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_mensajes_por_chat$$
CREATE PROCEDURE sp_mensajes_por_chat(IN p_chat_id BIGINT)
BEGIN
  SELECT id, chat_id, uid, from_role, sordo, oyente, orig, src, t, type, dur, deleted, edited, fwd
  FROM messages
  WHERE chat_id = p_chat_id
  ORDER BY t, id;
END$$

-- =============================================================================
-- 7. GLOSSARY (Insertar/Actualizar, Eliminar y Consulta)
-- =============================================================================

DROP PROCEDURE IF EXISTS sp_glosario_obtener$$
CREATE PROCEDURE sp_glosario_obtener(IN p_id BIGINT)
BEGIN
  SELECT id, user_id
  FROM glossary
  WHERE id = p_id
  FOR UPDATE;
END$$

DROP PROCEDURE IF EXISTS sp_glosario_guardar$$
CREATE PROCEDURE sp_glosario_guardar(
  IN p_id BIGINT,
  IN p_user_id BIGINT,
  IN p_es VARCHAR(255),
  IN p_lsc VARCHAR(255),
  IN p_cat VARCHAR(60)
)
BEGIN
  INSERT INTO glossary(id, user_id, es, lsc, cat)
  VALUES(p_id, p_user_id, p_es, p_lsc, p_cat)
  ON DUPLICATE KEY UPDATE es = VALUES(es), lsc = VALUES(lsc), cat = VALUES(cat);
END$$

DROP PROCEDURE IF EXISTS sp_glosario_eliminar$$
CREATE PROCEDURE sp_glosario_eliminar(
  IN p_user_id BIGINT,
  IN p_ids_json JSON
)
BEGIN
  DELETE g FROM glossary g
  JOIN JSON_TABLE(p_ids_json, '$[*]' COLUMNS(id BIGINT PATH '$')) j
    ON g.id = j.id
  WHERE g.user_id = p_user_id;
END$$

DROP PROCEDURE IF EXISTS sp_glosario_listar_usuario$$
CREATE PROCEDURE sp_glosario_listar_usuario(IN p_user_id BIGINT)
BEGIN
  SELECT id, user_id, es, lsc, cat
  FROM glossary
  WHERE user_id = p_user_id
  ORDER BY id;
END$$

-- =============================================================================
-- 8. POSTS (Insertar, Actualizar, Eliminar y Consulta)
-- =============================================================================

DROP PROCEDURE IF EXISTS sp_post_obtener$$
CREATE PROCEDURE sp_post_obtener(IN p_id BIGINT)
BEGIN
  SELECT id, uid, text, pinned
  FROM posts
  WHERE id = p_id
  FOR UPDATE;
END$$

DROP PROCEDURE IF EXISTS sp_post_insertar$$
CREATE PROCEDURE sp_post_insertar(
  IN p_id BIGINT,
  IN p_uid VARCHAR(40),
  IN p_name VARCHAR(120),
  IN p_role VARCHAR(10),
  IN p_text TEXT,
  IN p_pinned TINYINT(1)
)
BEGIN
  INSERT INTO posts(id, uid, name, role, text, pinned)
  VALUES(p_id, p_uid, p_name, p_role, p_text, IFNULL(p_pinned, 0));
END$$

DROP PROCEDURE IF EXISTS sp_post_actualizar$$
CREATE PROCEDURE sp_post_actualizar(
  IN p_id BIGINT,
  IN p_text TEXT
)
BEGIN
  UPDATE posts SET text = p_text WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_post_eliminar$$
CREATE PROCEDURE sp_post_eliminar(IN p_id BIGINT)
BEGIN
  DELETE FROM reactions
  WHERE kind = 'c' AND target_id IN (SELECT id FROM comments WHERE post_id = p_id);
  DELETE FROM reactions
  WHERE kind = 'p' AND target_id = p_id;
  DELETE FROM posts WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_posts_listar$$
CREATE PROCEDURE sp_posts_listar()
BEGIN
  SELECT id, uid, name, role, text, pinned, created_at
  FROM posts
  ORDER BY pinned DESC, id DESC;
END$$

-- =============================================================================
-- 9. COMMENTS (Insertar, Actualizar, Eliminar y Consultas)
-- =============================================================================

DROP PROCEDURE IF EXISTS sp_comentario_obtener$$
CREATE PROCEDURE sp_comentario_obtener(IN p_id BIGINT)
BEGIN
  SELECT id, post_id, parent_id, uid, text
  FROM comments
  WHERE id = p_id
  FOR UPDATE;
END$$

DROP PROCEDURE IF EXISTS sp_comentario_insertar$$
CREATE PROCEDURE sp_comentario_insertar(
  IN p_id BIGINT,
  IN p_post_id BIGINT,
  IN p_parent_id BIGINT,
  IN p_uid VARCHAR(40),
  IN p_name VARCHAR(120),
  IN p_role VARCHAR(10),
  IN p_text TEXT
)
BEGIN
  INSERT INTO comments(id, post_id, parent_id, uid, name, role, text)
  VALUES(p_id, p_post_id, p_parent_id, p_uid, p_name, p_role, p_text);
END$$

DROP PROCEDURE IF EXISTS sp_comentario_actualizar$$
CREATE PROCEDURE sp_comentario_actualizar(
  IN p_id BIGINT,
  IN p_text TEXT
)
BEGIN
  UPDATE comments SET text = p_text WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_comentarios_en$$
CREATE PROCEDURE sp_comentarios_en(IN p_ids_json JSON)
BEGIN
  SELECT c.id, c.parent_id, c.uid
  FROM comments c
  JOIN JSON_TABLE(p_ids_json, '$[*]' COLUMNS(id BIGINT PATH '$')) j
    ON c.id = j.id;
END$$

DROP PROCEDURE IF EXISTS sp_comentarios_hijos$$
CREATE PROCEDURE sp_comentarios_hijos(IN p_ids_json JSON)
BEGIN
  SELECT c.id
  FROM comments c
  JOIN JSON_TABLE(p_ids_json, '$[*]' COLUMNS(id BIGINT PATH '$')) j
    ON c.parent_id = j.id;
END$$

DROP PROCEDURE IF EXISTS sp_comentarios_eliminar$$
CREATE PROCEDURE sp_comentarios_eliminar(IN p_ids_json JSON)
BEGIN
  DELETE r FROM reactions r
  JOIN JSON_TABLE(p_ids_json, '$[*]' COLUMNS(id BIGINT PATH '$')) j
    ON r.target_id = j.id
  WHERE r.kind = 'c';

  DELETE c FROM comments c
  JOIN JSON_TABLE(p_ids_json, '$[*]' COLUMNS(id BIGINT PATH '$')) j
    ON c.id = j.id;
END$$

DROP PROCEDURE IF EXISTS sp_comentarios_por_post$$
CREATE PROCEDURE sp_comentarios_por_post(IN p_post_id BIGINT)
BEGIN
  SELECT id, post_id, parent_id, uid, name, role, text
  FROM comments
  WHERE post_id = p_post_id
  ORDER BY id;
END$$

DROP PROCEDURE IF EXISTS sp_comentario_eliminar$$
CREATE PROCEDURE sp_comentario_eliminar(IN p_id BIGINT)
BEGIN
  DELETE FROM reactions WHERE kind = 'c' AND target_id = p_id;
  DELETE FROM comments WHERE id = p_id;
END$$

-- =============================================================================
-- 10. REACTIONS (Insertar, Consultar, Actualizar y Eliminar)
-- =============================================================================

DROP PROCEDURE IF EXISTS sp_reaccion_establecer$$
CREATE PROCEDURE sp_reaccion_establecer(
  IN p_kind CHAR(1),
  IN p_target_id BIGINT,
  IN p_user_id BIGINT,
  IN p_type VARCHAR(10),
  IN p_on TINYINT(1)
)
BEGIN
  IF p_on = 1 THEN
    INSERT IGNORE INTO reactions(kind, target_id, user_id, type)
    VALUES(p_kind, p_target_id, p_user_id, p_type);
  ELSE
    DELETE FROM reactions
    WHERE kind = p_kind AND target_id = p_target_id AND user_id = p_user_id AND type = p_type;
  END IF;
END$$

DROP PROCEDURE IF EXISTS sp_reacciones_listar$$
CREATE PROCEDURE sp_reacciones_listar(
  IN p_kind CHAR(1),
  IN p_target_id BIGINT
)
BEGIN
  SELECT kind, target_id, user_id, type
  FROM reactions
  WHERE kind = p_kind AND target_id = p_target_id;
END$$

DROP PROCEDURE IF EXISTS sp_reaccion_actualizar$$
CREATE PROCEDURE sp_reaccion_actualizar(
  IN p_kind CHAR(1),
  IN p_target_id BIGINT,
  IN p_user_id BIGINT,
  IN p_type_actual VARCHAR(10),
  IN p_type_nuevo VARCHAR(10)
)
BEGIN
  UPDATE reactions
  SET type = p_type_nuevo
  WHERE kind = p_kind AND target_id = p_target_id AND user_id = p_user_id AND type = p_type_actual;
END$$

-- =============================================================================
-- 11. CONTACTS & 12. CONTACT_MEDIA (Insertar, Actualizar, Eliminar y Consulta)
-- =============================================================================

DROP PROCEDURE IF EXISTS sp_contacto_obtener$$
CREATE PROCEDURE sp_contacto_obtener(IN p_id BIGINT)
BEGIN
  SELECT id, uid
  FROM contacts
  WHERE id = p_id
  FOR UPDATE;
END$$

DROP PROCEDURE IF EXISTS sp_contacto_insertar$$
CREATE PROCEDURE sp_contacto_insertar(
  IN p_id BIGINT,
  IN p_uid BIGINT,
  IN p_name VARCHAR(120),
  IN p_email VARCHAR(190),
  IN p_role VARCHAR(40),
  IN p_urole VARCHAR(10),
  IN p_subject VARCHAR(160),
  IN p_message TEXT,
  IN p_wants_lsc TINYINT(1)
)
BEGIN
  INSERT INTO contacts(id, uid, name, email, role, urole, subject, message, wants_lsc, has_reply)
  VALUES(p_id, p_uid, p_name, p_email, p_role, p_urole, p_subject, p_message, p_wants_lsc, 0);
END$$

DROP PROCEDURE IF EXISTS sp_contacto_responder$$
CREATE PROCEDURE sp_contacto_responder(
  IN p_id BIGINT,
  IN p_has_reply TINYINT(1),
  IN p_reply_text TEXT,
  IN p_reply_t BIGINT
)
BEGIN
  UPDATE contacts
  SET has_reply = p_has_reply, reply_text = p_reply_text, reply_t = p_reply_t
  WHERE id = p_id;
  DELETE FROM contact_media WHERE contact_id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_contacto_eliminar$$
CREATE PROCEDURE sp_contacto_eliminar(IN p_id BIGINT)
BEGIN
  DELETE FROM contacts WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_contactos_listar_usuario$$
CREATE PROCEDURE sp_contactos_listar_usuario(IN p_uid BIGINT)
BEGIN
  SELECT id, uid, name, email, subject, message, wants_lsc, has_reply, reply_text, reply_t
  FROM contacts
  WHERE uid = p_uid
  ORDER BY id DESC;
END$$

DROP PROCEDURE IF EXISTS sp_contacto_media_insertar$$
CREATE PROCEDURE sp_contacto_media_insertar(
  IN p_contact_id BIGINT,
  IN p_type VARCHAR(10),
  IN p_src LONGTEXT,
  IN p_name VARCHAR(190)
)
BEGIN
  INSERT INTO contact_media(contact_id, type, src, name)
  VALUES(p_contact_id, p_type, p_src, p_name);
END$$

DROP PROCEDURE IF EXISTS sp_contacto_media_listar$$
CREATE PROCEDURE sp_contacto_media_listar(IN p_contact_id BIGINT)
BEGIN
  SELECT id, contact_id, type, name
  FROM contact_media
  WHERE contact_id = p_contact_id
  ORDER BY id;
END$$

DROP PROCEDURE IF EXISTS sp_contacto_media_actualizar$$
CREATE PROCEDURE sp_contacto_media_actualizar(
  IN p_id INT,
  IN p_type VARCHAR(10),
  IN p_src LONGTEXT,
  IN p_name VARCHAR(190)
)
BEGIN
  UPDATE contact_media
  SET type = p_type, src = p_src, name = p_name
  WHERE id = p_id;
END$$

DROP PROCEDURE IF EXISTS sp_contacto_media_eliminar$$
CREATE PROCEDURE sp_contacto_media_eliminar(IN p_id INT)
BEGIN
  DELETE FROM contact_media WHERE id = p_id;
END$$

DELIMITER ;
