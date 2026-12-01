using ApiDatalife.Config.Components;
using ApiDatalife.Models;
using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;
using System;
using System.Data;

namespace ApiDatalife.AccesoDatos
{
    public class EmpleadoDALC
    {


      
        public async Task<MensajesConf> ProcesarEmpleadosNuevos(DynamicDbContext context, EmpleadoIng empleado, string username)
        {
            try
            {
                if (empleado == null)
                return new MensajesConf { codigoTransaccion="*", codigoRetorno = -100, mensajeRetorno = "Empleado no puede ser nulo" };

            var msg = new MensajesConf();
            var parametros = new[] {

                #region Datos Generales

                new SqlParameter("@i_CODTRANS", SqlDbType.VarChar) { Value = empleado.codigoTransaccion.ToUpper() },
                new SqlParameter("@i_CEDCIU", SqlDbType.VarChar) { Value = empleado.identificacion.ToUpper() },
                new SqlParameter("@i_APELLI", SqlDbType.VarChar) { Value = empleado.apellidos.ToUpper() },
                new SqlParameter("@i_NOMBRE", SqlDbType.VarChar) { Value = empleado.nombres.ToUpper() },
                
                new SqlParameter("@i_TIPIDENT", SqlDbType.VarChar) { Value = empleado.tipoIdentificacion.ToUpper() },
                new SqlParameter("@i_FECNAC", SqlDbType.DateTime) { Value = empleado.fechaNacimiento },
                new SqlParameter("@i_SEXTRA", SqlDbType.VarChar) { Value = empleado.idGenero.ToUpper() },
                new SqlParameter("@i_ESTCIV", SqlDbType.VarChar) { Value = empleado.estadoCivil.ToUpper() },
               
                new SqlParameter("@i_DIRTRA", SqlDbType.VarChar) { Value = empleado.direccion.ToUpper() },
                new SqlParameter("@i_BARRIO", SqlDbType.VarChar) { Value = empleado.sectorDireccion.ToUpper()},
                new SqlParameter("@i_NACTRA", SqlDbType.VarChar) { Value = empleado.nacionalidad .ToUpper()},
                new SqlParameter("@i_PRFTRA", SqlDbType.VarChar) { Value = empleado.profesion.ToUpper() },
                new SqlParameter("@i_NUMSOC", SqlDbType.VarChar) { Value = empleado.celular.ToUpper() },
                new SqlParameter("@i_TLFTRA", SqlDbType.VarChar) { Value = empleado.telefono.ToUpper() }, 
                new SqlParameter("@i_FECING", SqlDbType.DateTime) { Value = empleado.fechaIngreso },
                new SqlParameter("@i_TIPTRA", SqlDbType.VarChar) { Value = empleado.tipoTrabajador.ToUpper() },
                new SqlParameter("@i_TIPCTT", SqlDbType.VarChar) { Value = empleado.tipoContrato.ToUpper() },
                new SqlParameter("@i_CGOREF", SqlDbType.VarChar) { Value = empleado.porcentajeDiscapacidad.ToUpper() },  
                new SqlParameter("@i_TLFREF", SqlDbType.VarChar) { Value = empleado.tipoDiscapacidad.ToUpper()},
                new SqlParameter("@i_TIPSAN", SqlDbType.VarChar) { Value = empleado.TipoSangre.ToUpper()},


                #endregion Datos Generales

                // new SqlParameter("@i_NOMTRA", SqlDbType.VarChar) { Value = "*" },  // Valor por defecto
                //  

                #region Estructura Organizacional
                new SqlParameter("@i_CODCGO", SqlDbType.VarChar) { Value = empleado.cargo.ToUpper() },
                new SqlParameter("@i_CODREG", SqlDbType.VarChar) { Value = empleado.departamento.ToUpper() },
                new SqlParameter("@i_CODOFC", SqlDbType.VarChar) { Value = empleado.oficina.ToUpper() },  
                new SqlParameter("@i_CODDEP", SqlDbType.VarChar) { Value = empleado.centro_costos.ToUpper() },
                new SqlParameter("@i_CODARE", SqlDbType.VarChar) { Value = empleado.area.ToUpper() },
                new SqlParameter("@i_CODSAR", SqlDbType.VarChar) { Value = empleado.subarea.ToUpper()},
                new SqlParameter("@i_CODCEN", SqlDbType.VarChar) { Value = empleado.centro.ToUpper()},
                new SqlParameter("@i_CODSCE", SqlDbType.VarChar) { Value = empleado.subcentro.ToUpper() },
                new SqlParameter("@i_CODCON", SqlDbType.VarChar) { Value = empleado.nivelEstudios.ToUpper() },
                new SqlParameter("@i_CODTUR", SqlDbType.VarChar) { Value = empleado.codigoTurno.ToUpper() },

                #endregion Estructura Organizacional

                #region Rubros del trabajador
                new SqlParameter("@i_SUEBAS", SqlDbType.Decimal) { Value = empleado.sueldo },

                #endregion Rubros del trabajador

                #region Condiciones de trabajo

                new SqlParameter("@i_NOMCIU", SqlDbType.VarChar) { Value = empleado.ciudad.ToUpper() },  
                new SqlParameter("@i_CODPAR", SqlDbType.VarChar) { Value = empleado.parroquia.ToUpper() },
                new SqlParameter("@i_NUMCTT", SqlDbType.VarChar) { Value = empleado.NroContrato.ToUpper() },
                new SqlParameter("@i_FECCTT", SqlDbType.VarChar) { Value = empleado.fechaContrato },

                #endregion Condiciones de trabajo

                #region Datos Forma de Pago

                 new SqlParameter("@i_LUGPAG", SqlDbType.VarChar) { Value = empleado.D14.ToUpper() },
                 new SqlParameter("@i_COFOPA", SqlDbType.VarChar) { Value = empleado.formaPago.ToUpper() },
                 new SqlParameter("@i_COBATR", SqlDbType.VarChar) { Value = empleado.codigoBanco.ToUpper() },
                 new SqlParameter("@i_TIPCTA", SqlDbType.VarChar) { Value = empleado.tipoCuenta.ToUpper() },
                 new SqlParameter("@i_NUMCTA", SqlDbType.VarChar) { Value = empleado.numeroCuenta.ToUpper() },
                 new SqlParameter("@i_MAILTRA", SqlDbType.VarChar) { Value = empleado.mailCorporativo.ToUpper() },
                 new SqlParameter("@i_MAILJEF", SqlDbType.VarChar) { Value = empleado.mailPersonal.ToUpper() },


                #endregion Datos Forma de Pago

                #region Contactos de Emergencia

                 new SqlParameter("@i_NOMPAR", SqlDbType.VarChar) { Value = empleado.nombreContactoEmergencia.ToUpper() },
                 new SqlParameter("@i_PARENT", SqlDbType.VarChar) { Value = empleado.parentescoContactoEmergencia.ToUpper() },
                 new SqlParameter("@i_DIRPAR", SqlDbType.VarChar) { Value = empleado.direccionContactoEmergencia.ToUpper() }, 
                 new SqlParameter("@i_TLFPAR", SqlDbType.VarChar) { Value = empleado.telefonoContactoEmergencia.ToUpper() },


                #endregion Contactos de Emergencia


                #region Nivel de Jerarquia

                new SqlParameter("@i_NOMREF", SqlDbType.VarChar) { Value = empleado.jefe.ToUpper() },
                new SqlParameter("@i_EMPREF", SqlDbType.VarChar) { Value = empleado.supervisor.ToUpper() },
                //new SqlParameter("@i_INSTRU", SqlDbType.VarChar) { Value = empleado.tipoCargo.ToUpper() },

                #endregion Nivel de Jerarquia


                #region Usuario Registro

                new SqlParameter("@i_CODCIA", SqlDbType.VarChar) { Value = empleado.compania.ToUpper() },
                new SqlParameter("@i_AS_USUARIO", SqlDbType.VarChar) { Value = username.ToUpper() }

                #endregion Usuario Registro
            };

                var results = await context.Set<SpResult>()
                    .FromSqlRaw(
                        "EXEC spnp_ingresarTrabajadoresNuevosChevy " +
                        "@i_CODTRANS,@i_CEDCIU, @i_APELLI, @i_NOMBRE ,@i_TIPIDENT, @i_FECNAC, @i_SEXTRA, @i_ESTCIV, @i_DIRTRA, @i_BARRIO, @i_NACTRA,@i_PRFTRA," +
                        "@i_NUMSOC, @i_TLFTRA, @i_FECING, @i_TIPTRA, @i_TIPCTT, @i_CGOREF, @i_TLFREF, @i_TIPSAN,@i_CODCGO,@i_CODREG,@i_CODOFC," +
                        "@i_CODDEP,@i_CODARE,@i_CODSAR,@i_CODCEN,@i_CODSCE,@i_CODCON,@i_CODTUR,@i_SUEBAS,@i_NOMCIU,@i_CODPAR,@i_NUMCTT,@i_FECCTT," +
                        "@i_LUGPAG,@i_COFOPA,@i_COBATR,@i_TIPCTA,@i_NUMCTA,@i_MAILTRA,@i_MAILJEF,@i_NOMPAR,@i_PARENT,@i_DIRPAR,@i_TLFPAR,@i_NOMREF," +
                        "@i_EMPREF,@i_CODCIA,@i_AS_USUARIO",
                        parametros

                    )
                    .AsNoTracking()
                    .ToListAsync();



                return msg.mostrarMensajeSP(results);

            }
            catch (SqlException sqlEx)
            {
                return new MensajesConf
                { 
                    codigoTransaccion ="*",
                    
                    codigoRetorno = sqlEx.Number,
                    mensajeRetorno = $"Error SQL: {sqlEx.Message}"
                };
            }




        }



        }
}
