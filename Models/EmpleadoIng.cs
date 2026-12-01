
using Newtonsoft.Json;
using System.Text;

namespace ApiDatalife.Models
{
    public class EmpleadoIng
    {

        public String codigoTransaccion { get; set; }

        [JsonProperty("nombres")]
        public String nombres { get; set; }    //NOMBRE

        [JsonProperty("apellidos")]
        public String apellidos { get; set; }  //APELLI

        [JsonProperty("tipoIdentificacion")]
        public String tipoIdentificacion { get; set; }  // tipo de intentificación para C es cédula y P es pasaporte

        [JsonProperty("identificacion")]
        public String identificacion { get; set; }    //CEDCIU

        [JsonProperty("compania")]
        public String compania { get; set; }    //CODCIA

        [JsonProperty("cargo")]
        public String cargo { get; set; }    //CODCGO

        [JsonProperty("area")]

        public String area { get; set; }    //CODARE

        [JsonProperty("departamento")]
        public String departamento { get; set; }    //CODREG

        [JsonProperty("oficina")]
        public String oficina { get; set; }    //CODOFC

        [JsonProperty("nacionalidad")]
        public String nacionalidad { get; set; }    //NACTRA 

        [JsonProperty("tipoSangre")]
        public String TipoSangre { get; set; } //TIPSAN

        [JsonProperty("celular")]
        public String celular { get; set; }  // NUMSOC es numero de celular

        [JsonProperty("telefono")]
        public String telefono { get; set; } //TLFTRA

        [JsonProperty("mailCorporativo")]
        public String mailCorporativo { get; set; }  // MAILTRA es el email corporativo

        [JsonProperty("mailPersonal")]
        public String mailPersonal { get; set; }    //MAILJEF  como mail personal

        [JsonProperty("fechaIngreso")]
        public DateTime fechaIngreso { get; set; }  //FECING

        [JsonProperty("idGenero")]
        public String idGenero { get; set; }  //SEXTRA

        [JsonProperty("estadoCivil")]
        public String estadoCivil { get; set; } // ESTCIV

        [JsonProperty("centro")]
        public String centro { get; set; }  //CODCEN  como centro

        [JsonProperty("centro_costos")]
        public String centro_costos { get; set; }  //CODDEP  como centro de costos

        [JsonProperty("subcentro")]
        public String subcentro { get; set; }  //CODSCE  como sub centro

        [JsonProperty("subare")]
        public String subarea { get; set; }  //CODSAR  como SubArea


        [JsonProperty("profesion")]
        public String profesion { get; set; }  //PRFTRA

        [JsonProperty("nivelEstudios")]
        public String nivelEstudios { get; set; }  //CODCON  como nivel estudios

        [JsonProperty("codigoTurno")]
        public String codigoTurno { get; set; }  //CODTUR  como codigo turno


        [JsonProperty("ciudad")]
        public String ciudad { get; set; }  //NOMCIU  como codigo ciudad

        [JsonProperty("parroquia")]
        public String parroquia { get; set; }  //CODPAR  como codigo parroquia

        [JsonProperty("jefe")]
        public String jefe { get; set; }  //NOMREF  como Cedula del Jefe

        [JsonProperty("supervisor")]
        public String supervisor { get; set; }  // EMPREF cédula de supervidor

      /*  [JsonProperty("tipoCargo")]
        public String tipoCargo { get; set; }  // INSTRU
      */
        [JsonProperty("tipoContrato")]
        public String tipoContrato { get; set; } //TIPCTT


        [JsonProperty("NroContrato")]
        public String NroContrato { get; set; } //NUMCTT

        [JsonProperty("sueldo")]
        public Decimal sueldo { get; set; } //SUEBAS 


        [JsonProperty("formaPago")]
        public String formaPago { get; set; } //COFOPA es para forma de pago


        [JsonProperty("direccion")]
        public String direccion  { get; set; } // DIRTRA

        [JsonProperty("sectorDireccion")]
        public String sectorDireccion { get; set; } // BARRIO

        [JsonProperty("D14")]
        public String D14 { get; set; } // LUGPAG


        [JsonProperty("fechaNacimiento")]
        public DateTime fechaNacimiento { get; set; } //FECNAC

        [JsonProperty("fechaContrato")]
        public DateTime fechaContrato { get; set; } //FECCTT

        [JsonProperty("tipoTrabajador")]
        public String tipoTrabajador { get; set; } // TIPTRA

        [JsonProperty("tipoDiscapacidad")]
        public String tipoDiscapacidad { get; set; } // TLFREF

        [JsonProperty("porcentajeDiscapacidad")]
        public String porcentajeDiscapacidad { get; set; } // CGOREF

        [JsonProperty("tipoCuenta")]
        public String tipoCuenta { get; set; } // TIPCTA


        [JsonProperty("codigoBanco")]
        public String codigoBanco { get; set; } // COBATR

        [JsonProperty("numeroCuenta")]
        public String numeroCuenta { get; set; } // NUMCTA

        [JsonProperty("nombreContactoEmergencia")]
        public String nombreContactoEmergencia { get; set; } //NOMPAR

        [JsonProperty("parentescoContactoEmergencia")]
        public String parentescoContactoEmergencia { get; set; } //PARENT


        [JsonProperty("direccionContactoEmergencia")]
        public String direccionContactoEmergencia { get; set; } //DIRPAR

        [JsonProperty("telefonoContactoEmergencia")]
        public String telefonoContactoEmergencia { get; set; } //TLFPAR

    }
}
