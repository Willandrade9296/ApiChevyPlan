using ApiDatalife.AccesoDatos;
using ApiDatalife.Config.Components;
using ApiDatalife.Config.DBContext;
using ApiDatalife.Models;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Options;
using Newtonsoft.Json;
using System.Data;



namespace ApiDatalife.Controllers
{


   
    [ApiController]

    [Route("api/[controller]")]

    public class EmpleadoController : ControllerBase
    {

        private readonly StorageSettings _storageSettings;

        private readonly IDbContextFactory _dbContextFactory;
        private readonly IUserConnectionManager _connectionManager;

        public EmpleadoController(
            IDbContextFactory dbContextFactory,
            IUserConnectionManager connectionManager, IOptions<StorageSettings> storageSettings)
        {
            _dbContextFactory = dbContextFactory;
            _connectionManager = connectionManager;
            _storageSettings = storageSettings.Value;


        }



        [Authorize]
        [HttpPost("Empleado_Nuevo")]
        public async Task<IActionResult> Post([FromBody] List<EmpleadoIng> ingresoE)
        {
            try {

                #region Validar usuario
                // 1. Obtener el usuario autenticado
                var username = User.Identity?.Name;
                if (string.IsNullOrEmpty(username))
                    return Unauthorized("Usuario no autenticado");

                // 2. Obtener la cadena de conexión del usuario
                var connectionString = _connectionManager.GetUserConnection(username);
                if (string.IsNullOrEmpty(connectionString))
                    return Unauthorized("No se encontró configuración de BD para el usuario");

                #endregion Validar usuario
                // 3. Crear contexto específico para esta solicitud
                await using var context = _dbContextFactory.CreateDbContext(connectionString);
                
                var resultados = new List<MensajesConf>();

                var datosEmpleado = new EmpleadoDALC();

                foreach (var empleado in ingresoE)
                {
                    var resultado = await datosEmpleado.ProcesarEmpleadosNuevos(context, empleado, username);
                    resultados.Add(new MensajesConf
                    {
                        codigoTransaccion = empleado.codigoTransaccion,
                        codigoRetorno = resultado.codigoRetorno,
                        mensajeRetorno = resultado.mensajeRetorno
                    });  
                }


                return Ok(new { Success = true, Resultados = resultados });


            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Error al ingresar Empleado: {ex.Message}");
            }
        }



    }
















}
