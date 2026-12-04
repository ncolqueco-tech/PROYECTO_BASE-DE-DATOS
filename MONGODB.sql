
use rilakkuma_transporte;
///CREATE COLECCIÓN CLIENTE
db.createCollection("clientes", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: [
        "razon_social",
        "ruc",
        "contacto",
        "estado"
      ],
      properties: {
        razon_social: {
          bsonType: "string",
          description: "Razón social del cliente"
        },
        ruc: {
          bsonType: "string",
          pattern: "^[0-9]{11}$",
          description: "RUC de 11 dígitos"
        },
        contacto: {
          bsonType: "object",
          required: [
            "direccion",
            "departamento"
          ],
          properties: {
            direccion: {
              bsonType: "string"
            },
            departamento: {
              bsonType: "string"
            },
            telefono: {
              bsonType: "string"
            },
            correo: {
              bsonType: "string"
            }
          }
        },
        estado: {
          enum: ["ACTIVO", "INACTIVO"]
        },
        fecha_registro: {
          bsonType: "date"
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.clientes.createIndex(
  { ruc: 1 },
  { unique: true }
);
