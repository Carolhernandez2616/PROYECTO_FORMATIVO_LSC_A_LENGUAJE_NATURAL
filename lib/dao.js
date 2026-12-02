'use strict';
/* Acceso a MySQL mediante procedimientos almacenados y funciones para las reglas de lib/rules.js.
   Recibe una conexión que ya está dentro de una transacción. */
const callRows = async (c, sql, p) => (await c.query(sql, p))[0][0];
const callOne = async (c, sql, p) => (await callRows(c, sql, p))[0] || null;

module.exports = c => ({
  usersExist: async ids => {
    if (!ids.length) return 0;
    const [r] = await c.query('SELECT fn_contar_usuarios_existen(?) AS n', [JSON.stringify(ids)]);
    return Number(r[0].n);
  },
  upsertPresence: (uid, last, online) => c.query('CALL sp_presencia_guardar(?,?,?)', [uid, last, online ? 1 : 0]),

  chat: id => callOne(c, 'CALL sp_chat_obtener(?)', [id]),
  chatMembers: async id => (await callRows(c, 'CALL sp_chat_miembros_listar(?)', [id])).map(r => r.user_id),
  chatLastMessageTime: async id => {
    const [r] = await c.query('SELECT IFNULL(MAX(t),0) AS max_t FROM messages WHERE chat_id=?', [id]);
    return Number((r[0] && r[0].max_t) || 0);
  },
  chatMaxJoinedAt: async id => Math.max(0, ...(await callRows(c, 'CALL sp_chat_miembros_listar(?)', [id])).map(r => Number(r.joined_at || 0))),
  insertChat: x => c.query('CALL sp_chat_insertar(?,?,?,?)', [x.id, x.title, x.owner, x.names]),
  updateChat: (id, x) => c.query('CALL sp_chat_actualizar(?,?,?)', [id, x.title, x.names]),
  addMembers: async (id, ids, joinedAt = 0) => {
    for (const u of ids) await c.query('CALL sp_chat_miembro_agregar(?,?,?)', [id, u, joinedAt]);
  },
  removeMembers: async (id, ids) => {
    for (const u of ids) await c.query('CALL sp_chat_miembro_eliminar(?,?)', [id, u]);
  },
  deleteChat: id => c.query('CALL sp_chat_eliminar(?)', [id]),

  message: async id => {
    const r = await callOne(c, 'CALL sp_mensaje_obtener(?)', [id]);
    return r && { ...r, deleted: !!r.deleted, hidden_for: r.hidden_for ? JSON.parse(r.hidden_for) : null };
  },
  insertMessage: r => c.query('CALL sp_mensaje_insertar(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)', [
    r.id, r.chat_id, r.uid, r.from_role, r.sordo, r.oyente, r.orig, r.src, r.t,
    r.type, r.dur, r.deleted, r.edited, r.fwd, r.audio, r.hidden_for ? JSON.stringify(r.hidden_for) : null
  ]),
  updateMessage: (id, patch) => {
    const hasContent = 'deleted' in patch || 'sordo' in patch || 'oyente' in patch || 'orig' in patch || 'src' in patch || 'edited' in patch;
    const hasHidden = 'hidden_for' in patch;
    if (!hasContent && !hasHidden) return;
    return c.query('CALL sp_mensaje_actualizar(?,?,?,?,?,?,?,?,?,?,?)', [
      id,
      hasContent ? 1 : 0,
      patch.sordo ?? null,
      patch.oyente ?? null,
      patch.orig ?? null,
      patch.src ?? null,
      patch.deleted ? 1 : 0,
      patch.edited ? 1 : 0,
      patch.audio ?? null,
      hasHidden ? 1 : 0,
      hasHidden && patch.hidden_for ? JSON.stringify(patch.hidden_for) : null
    ]);
  },

  post: id => callOne(c, 'CALL sp_post_obtener(?)', [id]),
  insertPost: x => c.query('CALL sp_post_insertar(?,?,?,?,?,0)', [x.id, x.uid, x.name, x.role, x.text]),
  updatePostText: (id, t) => c.query('CALL sp_post_actualizar(?,?)', [id, t]),
  deletePost: id => c.query('CALL sp_post_eliminar(?)', [id]),

  comment: id => callOne(c, 'CALL sp_comentario_obtener(?)', [id]),
  insertComment: x => c.query('CALL sp_comentario_insertar(?,?,?,?,?,?,?)', [x.id, x.post_id, x.parent_id, x.uid, x.name, x.role, x.text]),
  updateCommentText: (id, t) => c.query('CALL sp_comentario_actualizar(?,?)', [id, t]),
  commentsIn: ids => (ids.length ? callRows(c, 'CALL sp_comentarios_en(?)', [JSON.stringify(ids)]) : Promise.resolve([])),
  childrenOf: ids => (ids.length ? callRows(c, 'CALL sp_comentarios_hijos(?)', [JSON.stringify(ids)]) : Promise.resolve([])),
  deleteComments: ids => (ids.length ? c.query('CALL sp_comentarios_eliminar(?)', [JSON.stringify(ids)]) : Promise.resolve()),

  setReaction: (kind, target, uid, type, on) => c.query('CALL sp_reaccion_establecer(?,?,?,?,?)', [kind, target, uid, type, on ? 1 : 0]),

  contact: id => callOne(c, 'CALL sp_contacto_obtener(?)', [id]),
  insertContact: x => c.query('CALL sp_contacto_insertar(?,?,?,?,?,?,?,?,?)', [
    x.id, x.uid, x.name, x.email, x.role, x.urole, x.subject, x.message, x.wants_lsc
  ]),
  setContactReply: async (id, r) => {
    await c.query('CALL sp_contacto_responder(?,?,?,?)', [id, r ? 1 : 0, r ? r.text : null, r ? r.t : null]);
    if (r && r.media.length) {
      for (const m of r.media) await c.query('CALL sp_contacto_media_insertar(?,?,?,?)', [id, m.type, m.src, m.name]);
    }
  },
  deleteContact: id => c.query('CALL sp_contacto_eliminar(?)', [id]),

  glRow: id => callOne(c, 'CALL sp_glosario_obtener(?)', [id]),
  upsertGl: (uid, x) => c.query('CALL sp_glosario_guardar(?,?,?,?,?)', [x.id, uid, x.es, x.lsc, x.cat]),
  deleteGl: (uid, ids) => (ids.length ? c.query('CALL sp_glosario_eliminar(?,?)', [uid, JSON.stringify(ids)]) : Promise.resolve())
});
