package org.xamana.gridfs;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import com.mongodb.client.gridfs.GridFSBucket;
import com.mongodb.client.gridfs.GridFSBuckets;
import com.mongodb.client.gridfs.GridFSDownloadStream;
import com.mongodb.client.gridfs.model.GridFSFile;
import com.mongodb.client.gridfs.model.GridFSUploadOptions;
import com.mongodb.client.model.Aggregates;
import com.mongodb.client.model.Filters;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.bson.BsonObjectId;
import org.bson.Document;
import org.bson.types.ObjectId;

/**
 * Operaciones de GridFS usadas por la transferencia de un fragmento
 * vertical de MongoDB cuyo atributo multimedia referencia un bucket
 * GridFS (p.ej. PixelData -> "fs"). No depende de ninguna clase de
 * XAMANA: solo del driver de MongoDB, para poder probarla aparte.
 */
public class TransferenciaGridFS {

    private static final int TAMANIO_MUESTRA = 20;

    private TransferenciaGridFS() {
    }

    /**
     * Punto 3 de la Parte 2: comprueba que "bucket.files" exista en la
     * base y que una muestra de los valores (no nulos) del atributo
     * existan como "_id" en esa colección. No escribe nada.
     */
    public static boolean referenciaGridFS(MongoDatabase db, String coleccion, String atributo, String bucket) {
        try {
            boolean existeColeccionFiles = false;
            for (String nombre : db.listCollectionNames()) {
                if (nombre.equalsIgnoreCase(bucket + ".files")) {
                    existeColeccionFiles = true;
                    break;
                }
            }
            if (!existeColeccionFiles) {
                return false;
            }
            MongoCollection<Document> files = db.getCollection(bucket + ".files");
            MongoCollection<Document> col = db.getCollection(coleccion);
            List<Document> muestra = col.aggregate(Arrays.asList(
                    Aggregates.match(Filters.and(Filters.exists(atributo), Filters.ne(atributo, null))),
                    Aggregates.sample(TAMANIO_MUESTRA)
            )).into(new ArrayList<>());
            if (muestra.isEmpty()) {
                return false;
            }
            for (Document d : muestra) {
                Object valor = d.get(atributo);
                if (!(valor instanceof ObjectId)) {
                    return false;
                }
                if (files.countDocuments(Filters.eq("_id", valor)) == 0) {
                    return false;
                }
            }
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static class ResultadoCopia {

        public int archivosCopiados;
        public long bytesCopiados;
    }

    /**
     * Punto 4.b: copia cada archivo de "ids" del bucket origen al mismo
     * bucket (mismo nombre) en destino, conservando _id, filename,
     * metadata y chunkSize.
     */
    public static ResultadoCopia copiarArchivos(MongoDatabase dbOrigen, MongoDatabase dbDestino, String bucket, Set<ObjectId> ids) {
        GridFSBucket bucketOrigen = GridFSBuckets.create(dbOrigen, bucket);
        GridFSBucket bucketDestino = GridFSBuckets.create(dbDestino, bucket);
        ResultadoCopia ret = new ResultadoCopia();
        for (ObjectId id : ids) {
            GridFSFile archivo = bucketOrigen.find(Filters.eq("_id", id)).first();
            if (archivo == null) {
                continue;
            }
            GridFSUploadOptions opciones = new GridFSUploadOptions()
                    .chunkSizeBytes(archivo.getChunkSize())
                    .metadata(archivo.getMetadata());
            try (GridFSDownloadStream descarga = bucketOrigen.openDownloadStream(id)) {
                bucketDestino.uploadFromStream(new BsonObjectId(id), archivo.getFilename(), descarga, opciones);
            }
            ret.archivosCopiados++;
            ret.bytesCopiados += archivo.getLength();
        }
        return ret;
    }

    public static class ResultadoVerificacion {

        public boolean ok;
        public String detalle = "";
        public int archivosOrigen;
        public int archivosDestino;
        public long bytesOrigen;
        public long bytesDestino;
    }

    /**
     * Punto 4.c (parte GridFS): para los mismos "ids", compara número
     * de archivos y suma de "length" entre origen y destino.
     */
    public static ResultadoVerificacion verificarArchivos(MongoDatabase dbOrigen, MongoDatabase dbDestino, String bucket, Set<ObjectId> ids) {
        GridFSBucket bucketOrigen = GridFSBuckets.create(dbOrigen, bucket);
        GridFSBucket bucketDestino = GridFSBuckets.create(dbDestino, bucket);
        ResultadoVerificacion ret = new ResultadoVerificacion();
        Set<ObjectId> faltantesOrigen = new HashSet<>();
        Set<ObjectId> faltantesDestino = new HashSet<>();
        for (ObjectId id : ids) {
            GridFSFile fOrigen = bucketOrigen.find(Filters.eq("_id", id)).first();
            GridFSFile fDestino = bucketDestino.find(Filters.eq("_id", id)).first();
            if (fOrigen != null) {
                ret.archivosOrigen++;
                ret.bytesOrigen += fOrigen.getLength();
            } else {
                faltantesOrigen.add(id);
            }
            if (fDestino != null) {
                ret.archivosDestino++;
                ret.bytesDestino += fDestino.getLength();
            } else {
                faltantesDestino.add(id);
            }
        }
        ret.ok = faltantesOrigen.isEmpty() && faltantesDestino.isEmpty()
                && ret.archivosOrigen == ids.size() && ret.archivosDestino == ids.size()
                && ret.bytesOrigen == ret.bytesDestino;
        if (!ret.ok) {
            ret.detalle = "faltantesOrigen=" + faltantesOrigen.size() + " faltantesDestino=" + faltantesDestino.size()
                    + " bytesOrigen=" + ret.bytesOrigen + " bytesDestino=" + ret.bytesDestino;
        }
        return ret;
    }

    /**
     * Punto 5: borra del bucket origen los archivos de "ids" (solo se
     * debe llamar después de que la verificación de TODOS los
     * fragmentos haya pasado).
     */
    public static int borrarArchivos(MongoDatabase dbOrigen, String bucket, Set<ObjectId> ids) {
        GridFSBucket bucketOrigen = GridFSBuckets.create(dbOrigen, bucket);
        int borrados = 0;
        for (ObjectId id : ids) {
            try {
                bucketOrigen.delete(id);
                borrados++;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return borrados;
    }
}
