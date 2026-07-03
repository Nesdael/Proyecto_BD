// Me paro en la base con la que voy a trabajar. Si no existe, Mongo la crea sola.
use('streamhub_db');

// Dejo las colecciones creadas de forma explícita. En Mongo no es obligatorio
// (nacen solas al insertar el primer dato), pero así queda claro el modelo.
db.createCollection("usuarios");
db.createCollection("contenidos");
db.createCollection("valoraciones");


// INSERTAR DATOS
// Cargo varios usuarios de un solo golpe con insertMany.
// "historial_vistos" es cuántos contenidos ha visto la persona: me va a servir
// más abajo para el filtro de "usuarios que vieron más de 5".
db.usuarios.insertMany([
  { _id: ObjectId("60c72b2f9b1d8b2bad111111"), nombre: "Valentina Ríos",  email: "valen@email.com",  historial_vistos: 8,  suscripcion: "Premium",  generos_favoritos: ["Sci-Fi", "Terror"] },
  { _id: ObjectId("60c72b2f9b1d8b2bad111112"), nombre: "Mateo Herrera",   email: "mateo@email.com",  historial_vistos: 2,  suscripcion: "Estándar", generos_favoritos: ["Comedia"] },
  { _id: ObjectId("60c72b2f9b1d8b2bad111113"), nombre: "Sofía Cárdenas",  email: "sofia@email.com",  historial_vistos: 15, suscripcion: "Premium",  generos_favoritos: ["Drama", "Sci-Fi"] }
]);

// Y con insertOne solo se agrega uno solo, para tener los dos métodos en el trabajo.
db.usuarios.insertOne({
  _id: ObjectId("60c72b2f9b1d8b2bad111114"),
  nombre: "Diego Pardo",
  email: "diego@email.com",
  historial_vistos: 5,
  suscripcion: "Básica",
  generos_favoritos: ["Acción", "Aventura"]
});


// El catálogo. Junto peliculas y series en una misma colección y las distingo
// con el campo "tipo". "generos" es una lista porque un título puede tener varios.
db.contenidos.insertMany([
  { _id: ObjectId("60c72b2f9b1d8b2bad222221"), titulo: "Dune",           tipo: "Película", duracion_min: 155, generos: ["Sci-Fi", "Aventura"],  anio: 2021, sinopsis: "Un joven hereda el control de un planeta desértico clave para el universo." },
  { _id: ObjectId("60c72b2f9b1d8b2bad222222"), titulo: "John Wick 4",    tipo: "Película", duracion_min: 169, generos: ["Acción", "Suspenso"],  anio: 2023, sinopsis: "Un exsicario enfrenta a toda una organización para recuperar su libertad." },
  { _id: ObjectId("60c72b2f9b1d8b2bad222223"), titulo: "Chernobyl",      tipo: "Serie",    duracion_min: 68,  generos: ["Drama", "Historia"],   anio: 2019, sinopsis: "La historia real del desastre nuclear de 1986 y sus consecuencias." },
  { _id: ObjectId("60c72b2f9b1d8b2bad222224"), titulo: "Rick and Morty", tipo: "Serie",    duracion_min: 23,  generos: ["Animación", "Comedia"], anio: 2013, sinopsis: "Un científico genial y algo alcohólico arrastra a su nieto por el multiverso." },
  { _id: ObjectId("60c72b2f9b1d8b2bad222225"), titulo: "La Llegada",     tipo: "Película", duracion_min: 116, generos: ["Sci-Fi", "Drama"],     anio: 2016, sinopsis: "Una lingüista intenta comunicarse con visitantes de otro mundo." }
]);


// Las valoraciones conectan un usuario con un contenido (por sus ids) y le
// suman una calificación y un comentario.
db.valoraciones.insertMany([
  { usuario_id: ObjectId("60c72b2f9b1d8b2bad111111"), contenido_id: ObjectId("60c72b2f9b1d8b2bad222221"), calificacion: 5, comentario: "Visualmente una locura, me encantó." },
  { usuario_id: ObjectId("60c72b2f9b1d8b2bad111113"), contenido_id: ObjectId("60c72b2f9b1d8b2bad222221"), calificacion: 4, comentario: "Muy buena, aunque se siente larga." },
  { usuario_id: ObjectId("60c72b2f9b1d8b2bad111112"), contenido_id: ObjectId("60c72b2f9b1d8b2bad222222"), calificacion: 5, comentario: "Pura adrenalina de principio a fin." },
  { usuario_id: ObjectId("60c72b2f9b1d8b2bad111113"), contenido_id: ObjectId("60c72b2f9b1d8b2bad222225"), calificacion: 5, comentario: "Me dejó pensando por días." },
  { usuario_id: ObjectId("60c72b2f9b1d8b2bad111111"), contenido_id: ObjectId("60c72b2f9b1d8b2bad222223"), calificacion: 4, comentario: "Angustiante en el buen sentido." }
]);



//  CONSULTAS (leer datos con distintos operadores)
// Peliculas que duran más de 120 min (aquí uso $gt = "mayor que").
db.contenidos.find({
  tipo: "Película",
  duracion_min: { $gt: 120 }
});

// Gente que ya vio más de 5 contenidos.
db.usuarios.find({
  historial_vistos: { $gt: 5 }
});

// Todo lo estrenado antes del 2015 ($lt = "menor que").
db.contenidos.find({
  anio: { $lt: 2015 }
});

// Contenido cuyo año sea EXACTAMENTE 2021 ($eq = "igual a").
  db.contenidos.find({
    anio: { $eq: 2021 }
  });

// Contenido que sea de Sci-Fi o de Comedia ($in = "que esté en esta lista").
db.contenidos.find({
  generos: { $in: ["Sci-Fi", "Comedia"] }
});

// Buscar por texto sin preocuparme por mayúsculas ($regex, con la opción "i").
db.contenidos.find({
  titulo: { $regex: "rick", $options: "i" }
});

// Peliculas que además duren menos de 130 min ($and = tienen que cumplirse las dos).
db.contenidos.find({
  $and: [
    { tipo: "Película" },
    { duracion_min: { $lt: 130 } }
  ]
});

// Usuarios que sean Estándar o que hayan visto menos de 4 cosas ($or = basta una).
db.usuarios.find({
  $or: [
    { suscripcion: "Estándar" },
    { historial_vistos: { $lt: 4 } }
  ]
});


//  ACTUALIZAR Y ELIMINAR
// Sofía cambió de opinión sobre Dune, le subo la nota y ajusto el comentario.
db.valoraciones.updateOne(
  { usuario_id: ObjectId("60c72b2f9b1d8b2bad111113"), contenido_id: ObjectId("60c72b2f9b1d8b2bad222221") },
  { $set: { calificacion: 5, comentario: "Le di otra oportunidad y ahora es un 5." } }
);

// A todos los Premium les agrego "Terror" a sus géneros favoritos.
// Uso $addToSet para que no se duplique si ya lo tenían.
db.usuarios.updateMany(
  { suscripcion: "Premium" },
  { $addToSet: { generos_favoritos: "Terror" } }
);

// Saco un título puntual del catálogo.
db.contenidos.deleteOne({ titulo: "Rick and Morty" });

// Limpieza en lote: borro las valoraciones flojas (menos de 3 estrellas).
// Si no hay ninguna, no pasa nada: simplemente borra 0 y listo.
db.valoraciones.deleteMany({ calificacion: { $lt: 3 } });



//  ÍNDICES (para que las búsquedas vuelen)
// El título es de lo que más se busca, así que le pongo un índice.
db.contenidos.createIndex({ titulo: 1 });

// Índice compuesto: normalmente quiero las valoraciones de un contenido
// ordenadas de mejor a peor, y esto justo cubre ese caso.
db.valoraciones.createIndex({ contenido_id: 1, calificacion: -1 });

// Reviso qué índices quedaron creados (útil para la captura de evidencia).
db.contenidos.getIndexes();
db.valoraciones.getIndexes();



//  AGREGACIONES (reportes / métricas)
// Promedio de calificación de cada contenido, pero solo mirando las notas
// buenas (4 o más). De paso traigo el título real desde "contenidos".
db.valoraciones.aggregate([
  // 1) me quedo solo con las valoraciones de 4+
  { $match: { calificacion: { $gte: 4 } } },
  // 2) agrupo por contenido y saco promedio y cuántos votos tiene
  { $group: {
      _id: "$contenido_id",
      calificacion_promedio: { $avg: "$calificacion" },
      total_votos: { $sum: 1 }
  } },
  // 3) cruzo con la colección de contenidos para tener el título a la mano
  { $lookup: {
      from: "contenidos",
      localField: "_id",
      foreignField: "_id",
      as: "detalle"
  } },
  // 4) $lookup devuelve un array; con $unwind lo aplano a un solo objeto
  { $unwind: "$detalle" },
  // 5) dejo la salida limpia, solo lo que quiero mostrar
  { $project: {
      _id: 0,
      titulo: "$detalle.titulo",
      calificacion_promedio: 1,
      total_votos: 1
  } },
  // 6) de mejor calificado a peor
  { $sort: { calificacion_promedio: -1 } }
]);


// Cuántas películas hay por cada género.
db.contenidos.aggregate([
  // 1) solo películas
  { $match: { tipo: "Película" } },
  // 2) "generos" es una lista, así que la abro con $unwind: un doc por género
  { $unwind: "$generos" },
  // 3) cuento cuántas caen en cada género
  { $group: { _id: "$generos", total_titulos: { $sum: 1 } } },
  // 4) del género con más títulos al que menos
  { $sort: { total_titulos: -1 } },
  // 5) renombro para que se lea bonito
  { $project: { _id: 0, genero: "$_id", total_titulos: 1 } }
]);