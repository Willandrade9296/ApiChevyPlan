DROP PROCEDURE spnp_ingresarTrabajadoresNuevosChevy

GO



CREATE PROCEDURE spnp_ingresarTrabajadoresNuevosChevy
@i_CODTRANS varchar(10),@i_CEDCIU varchar(10),
@i_APELLI varchar(40) ,@i_NOMBRE varchar(40),  @i_TIPIDENT VARCHAR(5) , @i_FECNAC datetime, @i_SEXTRA varchar(2), @i_ESTCIV varchar(2),@i_DIRTRA varchar(60),
@i_BARRIO varchar(30),@i_NACTRA varchar(3), @i_PRFTRA varchar(200),@i_NUMSOC varchar(20),@i_TLFTRA varchar(25),@i_FECING datetime,
@i_TIPTRA varchar(2),@i_TIPCTT varchar(3),@i_CGOREF varchar(20), @i_TLFREF varchar(10),@i_TIPSAN varchar(2),@i_CODCGO varchar(8),
@i_CODREG varchar(2), @i_CODOFC varchar(5), @i_CODDEP varchar(7),@i_CODARE varchar(10),@i_CODSAR varchar(10),@i_CODCEN varchar(10),
@i_CODSCE varchar(10), @i_CODCON varchar(32), @i_CODTUR varchar(10),@i_SUEBAS decimal(11, 2),@i_NOMCIU varchar(15),
@i_CODPAR varchar(10),
@i_NUMCTT varchar(30), @i_FECCTT datetime, @i_LUGPAG varchar(5),@i_COFOPA varchar(2), @i_COBATR varchar(2),@i_TIPCTA varchar(2),
@i_NUMCTA varchar(20),@i_MAILTRA varchar(50),@i_MAILJEF varchar(50), @i_NOMPAR varchar(40),@i_PARENT varchar(15),
@i_DIRPAR varchar(60), @i_TLFPAR varchar(25), @i_NOMREF varchar(30),@i_EMPREF varchar(30), @i_CODCIA varchar(20), @i_AS_USUARIO VARCHAR(10)


WITH   
EXECUTE AS CALLER  
AS  
DECLARE   
@i_CODTRA varchar(10),  @o_SECUENCIAL  VARCHAR(10),  @CODTRAAUX  DECIMAL(9,2),  @SECUENCIALAUX  DECIMAL(9,2),  
@DIAANT  DECIMAL(7,2),  @CODTRAHIS  VARCHAR(06),  @Veces   varchar(1),  @p_FECTCT datetime,  @p_VA1DAT float,  @p_FECING datetime,  
@p_STRSQL varchar(99),  @a_NPASAP varchar(15),  @a_NOMTRA varchar(80),  @a_CEDCIU varchar(10), @a_CEDMIL varchar(13), @a_DIRTRA varchar(60), @a_TLFTRA varchar(25), @a_PRFTRA varchar(500),  
@a_CGAUTL int, @a_CGAFAM varchar(20), @a_CGAEST int, @a_CODCGO varchar(8), @a_NUMSOC varchar(20),    
@a_FECING datetime, @a_FECSAL datetime, @a_TIPTRA varchar(2), @a_TIPCTT varchar(4), @a_NACTRA varchar(3),   
@a_TIPSAN varchar(2), @a_SEXTRA varchar(2), @a_ESTCIV varchar(2), @a_CODPVC varchar(4), @a_NOMCAN varchar(15),   
@a_NOMCIU  varchar(15), @a_NOMPAR varchar(40),  @a_PARENT varchar(15), @a_DIRPAR varchar(99), @a_TLFPAR varchar(25), 
@a_CODREG varchar(10), @a_CODOFC varchar(10),  @a_CODDEP varchar(10), @a_CODARE varchar(10), @a_CODCON varchar(32), 
@a_CODTUR varchar(10),  
@a_COFOPA varchar(2), @a_COBATR varchar(2), @a_TIPCTA varchar(2), @a_NUMCTA varchar(20), @a_PSANTI varchar(1),  
@a_PSFAMI varchar(1), @a_PHOREX varchar(1), @a_PTRANS varchar(1), @a_PLUNCH varchar(1), @a_PSINDI varchar(1),   
@a_PSEGSO varchar(1), @a_PSEGEM varchar(1), @a_PIMPRE varchar(1), @a_PIMPEM varchar(1), @a_PRETFU varchar(1),   
@a_PTIMRE varchar(1), @a_PANTIC varchar(1), @a_PBECAR varchar(1), @a_LUGPAG varchar(5), @a_PPSPXP varchar(1),   
@a_SUEBAS decimal(11, 2), @a_OTRSUE decimal(11, 2), @a_BONOBR decimal(11, 2), @a_MOVILI decimal(11, 2),  
@a_BONCLP decimal(11, 2), @a_GASREP decimal(11, 2), @a_DIATRA decimal(11, 2), @a_DIAFAL decimal(11, 2),  
@a_DIA25M decimal(11, 2), @a_DIA25E decimal(11, 2), @a_DIA50E decimal(11, 2), @a_DIAANO decimal(11, 2),  
@a_DIAEMP decimal(11, 2), @a_DIAANT decimal(11, 2), @a_NUMTRJ varchar(9), @a_PORRDM decimal(11, 2),   
@a_VALOR1 decimal(11, 2), @a_VALOR2 decimal(11, 2), @a_RANKING varchar(2), @a_MOTSALIDA varchar(100),   
@a_AS_USUARIO varchar(8), @a_AS_HORA varchar(8), @a_LUNFAL int, @a_CODCIA varchar(6), @a_CODCAJ varchar(20), @a_NUMCALL varchar(15),   
@a_CODSAR varchar(10), @a_CODCEN varchar(10), @a_CODSCE varchar(10), @a_FUNTRA varchar(50), @a_TIPAFI varchar(3), @a_MAILTRA varchar(50),
@a_TRASPTMO varchar(1), @a_CAUSAL varchar(3), @a_VALOR3 decimal(11, 2), @a_BARRIO varchar(30), @a_CODPRS varchar(30),
@a_NUMCTT varchar(30), @a_FECCTT varchar(50), @a_NUMOFI varchar(30), @a_NIVEL varchar(4), @a_MAILJEF varchar(50), @a_CLAVE varchar(8), 
@a_INSTRU varchar(3), @a_CGOREF varchar(20), @a_NOMREF varchar(30), @a_EMPREF varchar(20), @a_TLFREF varchar(10), @a_NOMBRE varchar(40),
@a_APELLI varchar(40) ,  @a_NUMDIS  varchar(10),  @controlarNulos varchar(10), @FIRFNQ varchar(10),
@i_BANDERAVALIDACION INT, @i_MENSAJEVALIDACION VARCHAR(5000) , @i_NOMTRA varchar(80), @p_NPASAP VARCHAR(20),
@p_CODCAN VARCHAR(20), @p_CODPVC VARCHAR (20), @a_CODPAR varchar(10),

@p_HABCRT_TIEMPOS VARCHAR(5)
  
declare @fecha varchar(100),  
 @a_CODTRA varchar(10),
  @diaBloqueo int,
 @nominaBloqueada varchar(10),
 @fecini datetime,
 @NOMBRETIPOCONTRATO VARCHAR(100),
 @controlarBloqueo varchar(10)

 DECLARE 	@i_BANDERA INT,
	@i_MENSAJE VARCHAR(5000) 
BEGIN TRY  

Begin TRANSACTION

set @fecha= cast(datepart(yy,getdate()) as varchar) + cast(datepart(mm,getdate()) as varchar) + cast(day(getdate())as varchar) +   
cast(datepart( hh,getdate())as varchar) + cast(datepart(mi,getdate()) as varchar)+ cast(datepart(second,getdate()) as varchar)

 insert into as_auditoria values   
(@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,@i_CODCIA,0,0,'CONSOL','API',GETDATE(),@@servername,@i_TIPCTT,'')  

if @i_CODCIA != '*'  
begin --codcia  

	
	/*Validaciones de codigos con catalogos sean correctos y que existan*/
	if not exists(SELECT 1 FROM AS_COMPANIA WHERE AS_CO_CODIGO = @i_CODCIA )
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODCIA',@i_CODCIA,'No existe el codigo de la compania (compania)' + @i_CODCIA+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de la compania (compania) ' + @i_CODCIA + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end 

	if not exists(select 1 from nodatcgo where codcgo = @i_CODCGO and codcia = @i_CODCIA)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODCGO',@i_CODCGO,'No existe el codigo del cargo (codigoCargo) ' + @i_CODCGO+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo del cargo (codigoCargo) ' + @i_CODCGO+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end
	
	

	if not exists(SELECT 1 FROM nodatare WHERE codare = @i_CODARE and codcia = @i_CODCIA)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODARE',@i_CODARE,'No existe el codigo de centro de gestion (centrogestion) ' + @i_CODARE+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de centro de gestion (centrogestion) ' + @i_CODARE+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end


	if not exists(SELECT 1 FROM nodatofc WHERE codofc = @i_CODOFC )
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODOFC',@i_CODOFC,'No existe el codigo de oficina ' + @i_CODOFC+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de oficina ' + @i_CODOFC+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end
	
	 if not exists(SELECT 1 FROM nodatdep WHERE coddep = @i_CODDEP )
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODDEP',@i_CODDEP,'No existe el codigo de centro_costos' + @i_CODDEP+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de centro_costos ' + @i_CODDEP+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end

    if not exists(SELECT 1 FROM nodatsar WHERE codsar = @i_CODSAR and CODCIA= @i_CODCIA)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODSAR',@i_CODSAR,'No existe el codigo de sub area' + @i_CODSAR+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de sub area ' + @i_CODSAR+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end


	if not exists(SELECT 1 FROM nodatcco WHERE codcco = @i_CODCEN and CODCIA= @i_CODCIA)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODCEN',@i_CODCEN,'No existe el codigo de centro' + @i_CODCEN+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de centro ' + @i_CODCEN+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end

	if not exists(SELECT 1 FROM NODATSCC WHERE CODSCC = @i_CODSCE and CODCIA= @i_CODCIA)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODCEN',@i_CODSCE,'No existe el codigo de sub centro ' + @i_CODSCE+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de sub centro ' + @i_CODSCE+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end
 
     IF @i_NOMREF <> '*'
	 BEGIN --JEFE
				 IF NOT EXISTS (SELECT 1 FROM VIJEFES WHERE  CEDCIU = @i_NOMREF)
				 BEGIN

					insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NOMREF',@i_NOMREF,'No existe el jefe a ser asginado con cédula: ' + @i_NOMREF+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

					SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el jefe a ser asginado con cédula: ' + @i_NOMREF+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
					COMMIT TRANSACTION
					return

				 END

	 END   --JEFE


	  IF @i_EMPREF <> '*'
	  BEGIN  --SUPERVISOR

	             IF NOT EXISTS (SELECT 1 FROM VISUPERVISOR WHERE  CEDCIU = @i_EMPREF)
				 BEGIN

					insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'EMPREF',@i_EMPREF,'No existe el supervisor a ser asginado con cédula: ' + @i_EMPREF + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

					SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el supervisor a ser asginado con cédula: ' + @i_EMPREF+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
					COMMIT TRANSACTION
					return

				 END


	  END  --SUPERVISOR



 	if not exists(SELECT 1 FROM NODATDAT WHERE TIPDAT = 'TC' and coddat =@i_TIPCTT)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'TIPCTT',@i_TIPCTT,'No existe el codigo de tipo de contrato (tipoContrato)' + @i_TIPCTT+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de tipo de contrato (tipoContrato)' + @i_TIPCTT+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end

 
	

 
	if not exists(SELECT 1 FROM NODATDAT WHERE TIPDAT = 'SX' and coddat =@i_SEXTRA)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'SEXTRA',@i_SEXTRA,'No existe el codigo de genero (genero)' + @i_SEXTRA+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de genero (genero)' + @i_SEXTRA+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end

 	
 	
 
	if not exists(SELECT 1 FROM NODATDAT WHERE TIPDAT = 'NA' and coddat = @i_NACTRA)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NACTRA',@i_NACTRA,'No existe el codigo de nacionalidad (Nacionalidad)' + @i_NACTRA+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de nacionalidad (Nacionalidad)' + @i_NACTRA+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end

	if not exists(SELECT 1 FROM NODATDAT WHERE TIPDAT = 'EC' and coddat = @i_ESTCIV)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'ESTCIV',@i_ESTCIV,'No existe el codigo de estado civil ' + @i_ESTCIV+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de estado civil' + @i_ESTCIV+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end

	if not exists(SELECT 1 FROM NODATDAT WHERE TIPDAT = 'TT' and coddat = @i_TIPTRA)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'TIPTRA',@i_TIPTRA,'No existe el codigo de tipo de trabajador ' + @i_TIPTRA+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de tipo de trabajador' + @i_TIPTRA+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end

	if not exists(SELECT 1 FROM NODATDAT WHERE TIPDAT = 'TS' and coddat = @i_TIPSAN)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'TIPSAN',@i_TIPSAN,'No existe el codigo de tipo de sangre ' + @i_TIPSAN+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de tipo de sangre' + @i_TIPSAN+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end
	
	

	if not exists(SELECT 1 FROM NODATDAT WHERE TIPDAT = 'DS' and coddat = @i_TLFREF)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'TLFREF',@i_TLFREF,'No existe el codigo de tipo de discapacidad ' + @i_TLFREF + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de tipo de discapacidad ' + @i_TLFREF+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end

	if not exists(SELECT 1 FROM NODATDAT WHERE TIPDAT = 'TD' and coddat = @i_TIPCTA)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'TIPCTA',@i_TIPCTA,'No existe el codigo de tipo de cuenta ' + @i_TIPCTA + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de tipo de cuenta ' + @i_TIPCTA+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end

	if not exists(SELECT 1 FROM NODATDAT WHERE TIPDAT = 'FP' and coddat = @i_COFOPA)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'COFOPA',@i_COFOPA,'No existe el codigo de forma de pago ' + @i_COFOPA + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de forma de pago ' + @i_COFOPA+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end

	if not exists(SELECT 1 FROM NODATDAT WHERE TIPDAT = 'LP' and coddat = @i_LUGPAG)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'LUGPAG',@i_LUGPAG,'No existe el codigo de forma de region D14 ' + @i_LUGPAG+ + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de region D14 ' + @i_LUGPAG+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end



	if not exists(SELECT 1 FROM AS_BANCOS WHERE AS_BAN_CODIGO = @i_COBATR AND AS_CO_CODIGO= @i_CODCIA)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'COBATR', @i_COBATR,'No existe el codigo banco ' + @i_COBATR + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo banco ' +  @i_COBATR+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end




	if not exists(SELECT 1 FROM NOCTAPER WHERE CODPLA = @i_CODCON and codcia = @i_CODCIA)
	begin
		insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODCON',@i_CODCON,'No existe el codigo de nivel de estudios ' + @i_CODCON + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

		SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de tipo de nivel de estudios ' + @i_CODCON+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	end


 	
	IF NOT EXISTS (SELECT 1 FROM AS_CONFIGURACION WHERE AS_CG_CODIGO = 'NOMCRT')
	BEGIN --NO CONTROL DE TIEMPOS

	  
					if not exists(SELECT 1 FROM NODATDAT WHERE TIPDAT = 'TU' and coddat = @i_CODTUR)
					begin
						insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODTUR',@i_CODTUR,'No existe el codigo de turno ' + @i_CODTUR + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

						SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de turno ' + @i_CODTUR+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
						COMMIT TRANSACTION
						return
					end


	END --NO CONTROL DE TIEMPOS
	ELSE
	BEGIN -- CONTROL DE TIEMPOS

	   SELECT @p_HABCRT_TIEMPOS=AS_CG_VALOR3 FROM AS_CONFIGURACION WHERE AS_CG_CODIGO = 'NOMCRT'

	   IF @p_HABCRT_TIEMPOS='S'
	   BEGIN

	   			   if not exists(SELECT 1 FROM CTTURTRA WHERE CODTUR = @i_CODTUR and CODCIA = @i_CODCIA)
					begin
						insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODTUR',@i_CODTUR,'No existe el codigo de turno ' + @i_CODTUR + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

						SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de turno ' + @i_CODTUR+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
						COMMIT TRANSACTION
						return
					end

	   END
	   ELSE 
	   BEGIN
	    
			if not exists(SELECT 1 FROM NODATDAT WHERE TIPDAT = 'TU' and coddat = @i_CODTUR)
					begin
						insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODTUR',@i_CODTUR,'No existe el codigo de turno ' + @i_CODTUR + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

						SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de turno ' + @i_CODTUR+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
						COMMIT TRANSACTION
						return
					end

	   END

	END  -- CONTROL DE TIEMPOS
 	

	------VALIDANDO CIUDAD

	set @p_CODCAN='*'
	
	set @p_CODPVC='*'

	              if not exists(SELECT 1 FROM SPDATCIU WHERE CODCIU = @i_NOMCIU)
					begin
						insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NOMCIU',@i_NOMCIU,'No existe el codigo de ciudad ' + @i_NOMCIU + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

						SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de ciudad ' + @i_NOMCIU+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
						COMMIT TRANSACTION
						return
					end
					else
					begin

					set @p_CODCAN = SUBSTRING(@i_NOMCIU,0,5)
					set @p_CODPVC=  SUBSTRING(@i_NOMCIU,1,2)

					end

------VALIDANDO CIUDAD


-----VALIDANDO PARROQUIA
                  if not exists(SELECT 1 FROM SPDATCIU WHERE CODCIU = @i_CODPAR)
					begin
						insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODPAR',@i_CODPAR,'No existe el codigo de parroquia ' + @i_CODPAR + ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.','CONSOL','API',GETDATE(),@@servername,'','')

						SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'No existe el codigo de parroquia ' + @i_CODPAR+ ' enviado en el colaborador con la cédula ' + @i_CEDCIU + ' y no se ha podido realizar ninguna acción. Se debe enviar un código correcto.' ,codtra =  @i_CODTRA 
						COMMIT TRANSACTION
						return
					end

-----VALIDANDO PARROQUIA



 	set @i_NOMTRA=@i_APELLI+' '+@i_NOMBRE

	IF @i_TIPIDENT NOT IN ('C','P')
	 BEGIN

	    SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg =  'Especificiar tipo identificación C para Cédula o P para Pasaporte,  ' + @i_TIPIDENT+ ' no se reconoce como tipo de identificación.' ,codtra =  @i_CODTRA 
		COMMIT TRANSACTION
		return
	 END
	 ELSE
	 BEGIN

	      IF @i_TIPIDENT IN ('C')
	     BEGIN
	       set @p_NPASAP='*'
		 END
		 ELSE IF @i_TIPIDENT IN ('P')
		 BEGIN
		    
			set @p_NPASAP=@i_CEDCIU
		 END

	 END

 	
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'APELLI',@i_APELLI,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NOMBRE',@i_NOMBRE,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NOMTRA',@i_NOMTRA,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NPASAP',@p_NPASAP,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'FECNAC',@i_FECNAC,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'SEXTRA',@i_SEXTRA,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'SEXTRA',@i_ESTCIV,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'SEXTRA',@i_DIRTRA,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'SEXTRA',@i_BARRIO,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NACTRA',@i_NACTRA,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'PRFTRA',@i_PRFTRA,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NUMSOC',@i_NUMSOC,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'TLFTRA',@i_TLFTRA,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'FECING',@i_FECING,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'TIPTRA',@i_TIPTRA,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'TIPCTT',@i_TIPCTT,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CGOREF',@i_CGOREF,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'TLFREF',@i_TLFREF,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'TIPSAN',@i_TIPSAN,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODCGO',@i_CODCGO,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODREG',@i_CODREG,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODOFC',@i_CODOFC,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODDEP',@i_CODDEP,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODARE',@i_CODARE,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODSAR',@i_CODSAR,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODCEN',@i_CODCEN,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODSCE',@i_CODSCE,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODCON',@i_CODCON,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODTUR',@i_CODTUR,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'SUEBAS',@i_SUEBAS,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NOMCIU',@i_NOMCIU,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODPAR',@i_CODPAR,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NUMCTT',@i_NUMCTT,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'FECCTT',@i_FECCTT,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'LUGPAG',@i_LUGPAG,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'COFOPA',@i_COFOPA,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'COBATR',@i_COBATR,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'TIPCTA',@i_TIPCTA,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NUMCTA',@i_NUMCTA,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'MAILTRA',@i_MAILTRA,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'MAILJEF',@i_MAILJEF,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NOMPAR',@i_NOMPAR,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'PARENT',@i_PARENT,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'DIRPAR',@i_DIRPAR,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'DIRPAR',@i_TLFPAR,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'NOMREF',@i_NOMREF,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'EMPREF',@i_EMPREF,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'CODCIA',@i_CODCIA,0,'CONSOL','API',GETDATE(),@@servername,'','')
	insert into as_auditoria values (@fecha,'API COLABORADOR','CEDULA',@i_CEDCIU,'AS_USUARIO',@i_AS_USUARIO,0,'CONSOL','API',GETDATE(),@@servername,'','')
	

	EXEC spnp_validarUbicacionChevy  @i_CEDCIU,@i_CODCIA,@i_TIPCTT,@i_BANDERAVALIDACION OUTPUT,@i_MENSAJEVALIDACION OUTPUT

	insert into as_auditoria values (@fecha,'API COLABORADOR','BANDERA DEVUELTA',@i_CEDCIU,@i_BANDERAVALIDACION,@i_MENSAJEVALIDACION,0,'CONSOL','API',GETDATE(),@@servername,@i_BANDERA,'')  

	/*	
		4	 	 	nuevo empleado , tabla temporal para cuando la nomina este bloqueada
		5	 	 	actualizarle en nuevos, tabla temporal cuando la nomina este bloqueado
		6           existe en nuevo pero con otro tipo de contrato
	*/
	SET  @i_BANDERA = @i_BANDERAVALIDACION

	
set @controlarBloqueo = 'N'
if exists(select 1 from AS_CONFIGURACION where AS_CG_CODIGO='NOMBLQ')
	select @controlarBloqueo=AS_CG_VALOR3 from AS_CONFIGURACION where AS_CG_CODIGO='NOMBLQ'

set @nominaBloqueada = 'N'

if @controlarBloqueo = 'S'
BEGIN--BLOQUEO SI
	select @diaBloqueo = diaepl,@fecini=fecini from nodatper where estper = 'P'
	PRINT 'DIA DE BLOQUEO'
	PRINT @diaBloqueo
	if day(getdate()) < @diaBloqueo 
	begin
		if month(getdate()) = month(@fecini)
			set @nominaBloqueada = 'N'
		else
		begin
			if month(getdate()) >  month(@fecini)
				set @nominaBloqueada = 'S'
			else
				set @nominaBloqueada = 'N'	
		end
	end
	ELSE
		set @nominaBloqueada = 'S'
END--BLOQUEO SI

	insert into as_auditoria values (@fecha,'API COLABORADOR','BLOQUEO',@i_CEDCIU,@nominaBloqueada,'',0,'CONSOL','API',GETDATE(),@@servername,@i_BANDERA,'')  

	/*if @i_BANDERA IN (2,3,4,5)
	begin
		set @nominaBloqueada = 'N'
	end*/

	/*if @nominaBloqueada = 'N'
	begin--bloqueo*/

	 





		IF @i_BANDERA IN ('0','1','2','3','4','5')
		BEGIN--bandera existente

			

							IF @i_BANDERA=4  
							BEGIN  --EMPLEADO EN NUEVOS

								SET @i_CODTRA = '*'  
								/*bloqueo tabla*/  
    
								IF Len(@i_CODTRA)=0 or @i_CODTRA = '*'  
								BEGIN--3  
									Set @Veces = 'N'  
									While @Veces = 'N'  
									Begin--4  
										print 'generar'  
										print @i_CODTRA  
										print @i_CODCIA  
										exec spnc_convcodtra '', @i_CODCIA, @i_CODTRA OUTPUT  
										print 'generado'  
										print @i_CODTRA  
											If Exists(Select 1 From NODATTRA Where CODTRA = @i_CODTRA)    
												Set @Veces = 'N'  
											Else  
											BEGIN
												If Exists(Select 1 From NONUETRA Where CODTRA = @i_CODTRA)    
													Set @Veces = 'N'  
												ELSE
													Set @Veces = 'S'  
											END
									End  --4  
								End  --3  
  
								insert into as_auditoria values   
								(@fecha,'API COLABORADOR','CODTRA NUEVOS API',@i_CEDCIU,@i_CODTRA,'',0,'CONSOL','API',GETDATE(),@@servername,@i_BANDERA,'')  

								/*If @i_FECSAL <> '1900/01/01'  
									Set @p_FECTCT = @i_FECSAL  
								Else  
								Begin--3  */
									SELECT @p_VA1DAT = VA1DAT From NODATDAT Where TIPDAT = 'TC' And CODDAT = @i_TIPCTT   
									If @p_VA1DAT Is Null Set @p_VA1DAT = 0  
										If @p_VA1DAT <> 0   
											Set @p_FECTCT = DateAdd(day,@p_VA1DAT,@i_FECING)  
										Else   
											--Set @p_FECTCT = @i_FECSAL
											set @p_FECTCT= '1900-01-01'
								--End  --3  
			 
								INSERT INTO NONUETRA(   
								CODTRA,NOMBRE,APELLI,NOMTRA,DIRTRA,FECNAC,CODCGO,FECING,FECSAL,TIPTRA,CGOREF,CODREG,CODARE,CODSCE,NUMSOC, 
								CAUSAL,TIPCTT,TLFREF,SEXTRA,CODOFC,CEDCIU,CEDMIL,NPASAP, TLFTRA,BARRIO,NIVEL,TIPAFI,
								MOTSALIDA,NACTRA ,CGAFAM,ESTCIV,CODDEP,CODTUR,SUEBAS,OTRSUE,FECCTT,NOMCIU,NOMCAN,CODPVC, 
								CODPAR,COFOPA,TIPCTA,COBATR,NUMCTA,MAILTRA,MAILJEF,NOMPAR,PARENT,DIRPAR, TLFPAR,NOMREF, 
								EMPREF,INSTRU,PTRANS,PSEGSO,PIMPEM,PRETFU,PANTIC,PBECAR,PACMPE,CODCIA,AS_USUARIO, CODSAR,CODCEN,CIUPAR,TIPSAN,NUMCALL,LUGPAG)  
								VALUES (  
									@i_CODTRA,@i_NOMBRE,@i_APELLI,@i_NOMTRA,'*',@i_FECNAC,@i_CODCGO, @i_FECING,'1900-01-01',@i_TIPTRA,@i_CGOREF, 
									@i_CODREG,@i_CODARE,@i_CODSCE,@i_NUMSOC,'*',@i_TIPCTT,@i_TLFREF,@i_SEXTRA,@i_CODOFC,@i_CEDCIU,'*',@p_NPASAP,  
									@i_TLFTRA,@i_BARRIO,'*','*','*',@i_NACTRA ,'*',@i_ESTCIV, @i_CODDEP,@i_CODTUR,@i_SUEBAS,0,
									@i_FECCTT,@i_NOMCIU ,@p_CODCAN,@p_CODPVC,@i_CODPAR ,@i_COFOPA,@i_TIPCTA,@i_COBATR,@i_NUMCTA,@i_MAILTRA,@i_MAILJEF,@i_NOMPAR, 
									@i_PARENT,@i_DIRPAR,@i_TLFPAR,@i_NOMREF, @i_EMPREF, '*','*','*','*','*','*','*', 
									'*',@i_CODCIA,@i_AS_USUARIO,@i_CODSAR,@i_CODCEN,'*' , @i_TIPSAN, '*',@i_LUGPAG) 
								

								
	 
								update NONUETRA set instru = 'JS' WHERE CEDCIU IN (SELECT NOMREF FROM NONUETRA)
								update NONUETRA set instru = 'JS' WHERE CEDCIU IN (SELECT EMPREF FROM NONUETRA)
								UPDATE NONUETRA SET NOMTRA = APELLI + ' ' + NOMBRE WHERE CODTRA = @i_CODTRA  
								update NONUETRA set busqueda =  NOMTRA + ' - ' + codtra WHERE CODTRA = @i_CODTRA  
								UPDATE NONUETRA SET FOTTRA = '~/FOTO/'+CEDCIU+'.JPG' WHERE FOTTRA = '*'  
								UPDATE NODATPAR SET PARSEC=PARSEC+1 WHERE  CODPAR='NODATTRA' AND CODCIA = @i_CODCIA  
     
				 

								insert into as_auditoria values   
								(@fecha,'API COLABORADOR','INSERTADO EN NUEVOS',@i_AS_USUARIO,@i_CODTRA,'El colaborador con la cédula ' + @i_CEDCIU + ' ha sido registrado con el código DataLife ' + @i_CODTRA ,0,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
 
								COMMIT TRANSACTION

								SELECT iCodTran=@i_CODTRANS, iRetCode = 0, sErrMsg =  'El colaborador con la cédula ' + @i_CEDCIU + ' ha sido registrado en tabla temporal con el código DataLife ' + @i_CODTRA  ,codtra =  @i_CODTRA  
								return

							END--EMPLEADO EN NUEVOS
							ELSE
							BEGIN 
								IF @i_BANDERA=5  
								BEGIN--ACTUALIZAR EMPLEADO EN NUEVOS

										IF EXISTS(SELECT 1 FROM NONUETRA WHERE CEDCIU=@i_CEDCIU and CODCIA = @i_CODCIA)    
										Begin--2  
											IF EXISTS(SELECT 1 FROM NONUETRA WHERE CEDCIU = @i_CEDCIU AND CODCIA = @i_CODCIA AND TIPCTT = @i_TIPCTT AND YEAR(FECSAL) = '1900' )    
											Begin--3  
      
											select @i_CODTRA = CODTRA , @FIRFNQ = FIRFNQ from NONUETRA 
											where CEDCIU = @i_CEDCIU AND CODCIA = @i_CODCIA AND TIPCTT = @i_TIPCTT AND YEAR(FECSAL) = '1900'
 
											if @FIRFNQ <> 'S'   
											begin--control finiquito contabilizado  
  
												Select @a_CODTRA =codtra,@i_CODTRA=CODTRA  From NONUETRA Where  
												CEDCIU=@i_CEDCIU AND YEAR(FECSAL) = '1900' and CODCIA = @i_CODCIA  
 
												select @controlarNulos = AS_CG_VALOR3 from as_configuracion where as_cg_codigo = 'CRTFICHA'  
    
											IF @controlarNulos IS NULL   
												SET @controlarNulos = 'N'  
												PRINT @controlarNulos  
												IF @controlarNulos = 'S'  
												BEGIN --NULOS 
				
													
													if @i_NOMTRA <> '*'  
													begin  
														select @a_NOMTRA =  NOMTRA from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_NOMTRA <> @a_NOMTRA  
														begin  
															update NONUETRA set  NOMTRA   = @i_NOMTRA,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','NOMBRE',@i_AS_USUARIO,@i_CODTRA,@a_NOMTRA,@i_NOMTRA,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  
  
												
												if @i_DIRTRA <> '*'  
													begin  
														select @a_DIRTRA =  DIRTRA from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_DIRTRA <> @a_DIRTRA 
														begin  
															update NONUETRA set  DIRTRA  = @i_DIRTRA,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','DIRECCION',@i_AS_USUARIO,@i_CODTRA,@a_DIRTRA,@i_DIRTRA,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  

													if @i_BARRIO <> '*'  
													begin  
														select @a_BARRIO =  BARRIO from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_BARRIO <> @a_BARRIO 
														begin  
															update NONUETRA set  BARRIO  = @i_BARRIO ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','SECTOR DIR.',@i_AS_USUARIO,@i_CODTRA,@a_BARRIO,@i_BARRIO,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  

													if @i_PRFTRA <> '*'  
													begin  
														select @a_PRFTRA =  PRFTRA from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_PRFTRA <> @a_PRFTRA 
														begin  
															update NONUETRA set  PRFTRA  = @i_PRFTRA ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','PROFESION',@i_AS_USUARIO,@i_CODTRA,@a_PRFTRA,@i_PRFTRA,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  
  
													
  
  
  
													if @i_CODCGO <> '*'  
													begin  
														select @a_CODCGO =  codcgo from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_CODCGO <> @a_CODCGO  
														begin  
															update NONUETRA set  codcgo  = @i_CODCGO,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','CARGO',@i_AS_USUARIO,@i_CODTRA,@a_CODCGO,@i_CODCGO,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  
  
													if @i_NUMSOC <> '*'  
													begin  
														select @a_NUMSOC =  NUMSOC from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_NUMSOC <> @a_NUMSOC  
														begin  
															update NONUETRA set  NUMSOC  = @i_NUMSOC,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','CELULAR',@i_AS_USUARIO,@i_CODTRA,@a_NUMSOC,@i_NUMSOC,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  

													if @i_TLFTRA <> '*'  
													begin  
														select @a_TLFTRA =  TLFTRA from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_TLFTRA <> @a_TLFTRA  
														begin  
															update NONUETRA set  TLFTRA  = @i_TLFTRA,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','TELEFONO',@i_AS_USUARIO,@i_CODTRA,@a_TLFTRA,@i_TLFTRA,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  
  
												
  
													if YEAR(@i_FECING) <> '1900'  
													begin  
														select @a_FECING =  FECING from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_FECING <> @a_FECING  
														begin  
															update NONUETRA set  fecing  = @i_FECING,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','FEC.ING.',@i_AS_USUARIO,@i_CODTRA,@a_FECING,@i_FECING,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  
  
													
													
													if @i_TIPCTT <> '*'  
													begin  
														select @a_TIPCTT =  TIPCTT from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_TIPCTT <> @a_TIPCTT  
														begin  
															update NONUETRA set  tipctt  = @i_TIPCTT,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','TIPO CTT.',@i_AS_USUARIO,@i_CODTRA,@a_TIPCTT,@i_TIPCTT,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  

													if @i_TIPTRA <> '*'  
													begin  
														select @a_TIPTRA =  TIPTRA from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_TIPTRA <> @a_TIPTRA  
														begin  
															update NONUETRA set  TIPTRA  = @i_TIPTRA ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','TIPO TRA.',@i_AS_USUARIO,@i_CODTRA,@a_TIPTRA,@i_TIPTRA,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  


													if @i_TIPSAN <> '*'  
													begin  
														select @a_TIPSAN =  TIPSAN from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_TIPSAN <> @a_TIPSAN 
														begin  
															update NONUETRA set  TIPSAN  = @i_TIPSAN ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','TIPO SANGRE',@i_AS_USUARIO,@i_CODTRA,@a_TIPSAN,@i_TIPSAN,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  
  
													if @i_NACTRA <> '*'  
													begin  
														select @a_NACTRA =  NACTRA from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_NACTRA <> @a_NACTRA  
														begin  
															update NONUETRA set  NACTRA  = @i_NACTRA,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','NACIONALIDAD',@i_AS_USUARIO,@i_CODTRA,@a_NACTRA,@i_NACTRA,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  
  
													if @i_SEXTRA <> '*'  
													begin  
														select @a_SEXTRA =  SEXTRA from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_SEXTRA <> @a_SEXTRA  
														begin  
															update NONUETRA set  SEXTRA  = @i_SEXTRA,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','GENERO',@i_AS_USUARIO,@i_CODTRA,@a_SEXTRA,@i_SEXTRA,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  

													if @i_ESTCIV <> '*'  
													begin  
														select @a_ESTCIV =  ESTCIV from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_ESTCIV <> @a_ESTCIV 
														begin  
															update NONUETRA set  ESTCIV  = @i_ESTCIV ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','EST. CIVIL',@i_AS_USUARIO,@i_CODTRA,@a_ESTCIV,@i_ESTCIV,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  
  
													
													 
					
													if @i_CODREG <> '*'  
													begin  
														select @a_CODREG =  CODREG from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_CODREG <> @a_CODREG  
														begin  
															update NONUETRA set  CODREG  = @i_CODREG,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','DEPARTAMENTO',@i_AS_USUARIO,@i_CODTRA,@a_CODREG,@i_CODREG,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  
												
													
					
													
					
													if @i_CODDEP <> '*'  
													begin  
														select @a_CODDEP =  CODDEP from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_CODDEP <> @a_CODDEP  
														begin  
															update NONUETRA set  CODDEP  = @i_CODDEP,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','CENTRO COSTOS',@i_AS_USUARIO,@i_CODTRA,@a_CODDEP,@i_CODDEP,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  
					
													if @i_CODARE <> '*'  
													begin  
													select @a_CODARE =  CODARE from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_CODARE <> @a_CODARE  
													begin  
														update NONUETRA set  CODARE  = @i_CODARE,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','AREA',@i_AS_USUARIO,@i_CODTRA,@a_CODARE,@i_CODARE,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  

													if @i_CODSAR <> '*'  
													begin  
													select @a_CODSAR =  CODSAR from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_CODSAR <> @a_CODSAR
													begin  
														update NONUETRA set  CODSAR  = @i_CODSAR,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','SUBAREA',@i_AS_USUARIO,@i_CODTRA,@a_CODSAR,@i_CODSAR,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  

													if @i_CODCEN <> '*'  
													begin  
													select @a_CODCEN =  CODCEN from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_CODCEN <> @a_CODCEN
													begin  
														update NONUETRA set  CODCEN = @i_CODCEN,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','CENTRO',@i_AS_USUARIO,@i_CODTRA,@a_CODCEN,@i_CODCEN,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  

													if @i_CODSCE <> '*'  
													begin  
													select @a_CODSCE =  CODSCE from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_CODSCE <> @a_CODSCE
													begin  
														update NONUETRA set  CODSCE  = @i_CODSCE,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','SUBCENTRO',@i_AS_USUARIO,@i_CODTRA,@a_CODSCE,@i_CODSCE,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  

													if @i_CODCON <> '*'  
													begin  
													select @a_CODCON =  CODCON from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_CODCON <> @a_CODCON
													begin  
														update NONUETRA set  CODCON  = @i_CODCON ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','NIV. EST.',@i_AS_USUARIO,@i_CODTRA,@a_CODCON,@i_CODCON,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  

													if @i_CODTUR <> '*'  
													begin  
													select @a_CODTUR =  CODTUR from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_CODTUR <> @a_CODTUR
													begin  
														update NONUETRA set  CODTUR  = @i_CODTUR ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','COD. TURNO',@i_AS_USUARIO,@i_CODTRA,@a_CODTUR,@i_CODTUR,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  




													if @i_CODOFC <> '*'  
													begin  
													select @a_CODOFC =  CODOFC from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_CODOFC <> @a_CODOFC
													begin  
														update NONUETRA set  CODOFC  = @i_CODOFC,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','OFICINA',@i_AS_USUARIO,@i_CODTRA,@a_CODOFC,@i_CODOFC,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  


													if @i_TLFREF <> '*'  
													begin  
													select @a_TLFREF =  TLFREF from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_TLFREF <> @a_TLFREF  
													begin  
														update NONUETRA set  TLFREF  = @i_TLFREF ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','TIPO DISCAP.',@i_AS_USUARIO,@i_CODTRA,@a_TLFREF,@i_TLFREF,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  


													if @i_LUGPAG <> '*'  
													begin  
													select @a_LUGPAG =  LUGPAG from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_LUGPAG <> @a_LUGPAG  
													begin  
														update NONUETRA set  LUGPAG  = @i_LUGPAG ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','REG. D14',@i_AS_USUARIO,@i_CODTRA,@a_LUGPAG,@i_LUGPAG,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  


													if @i_COFOPA <> '*'  
													begin  
													select @a_COFOPA =  COFOPA from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_COFOPA <> @a_COFOPA  
													begin  
														update NONUETRA set  COFOPA  = @i_COFOPA ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','FORM. PAG.',@i_AS_USUARIO,@i_CODTRA,@a_COFOPA,@i_COFOPA,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  


													if @i_COBATR <> '*'  
													begin  
													select @a_COBATR =  COBATR from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_COBATR <> @a_COBATR  
													begin  
														update NONUETRA set  COBATR  = @i_COBATR ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','BANCO',@i_AS_USUARIO,@i_CODTRA,@a_COBATR,@i_COBATR,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  


													if @i_TIPCTA <> '*'  
													begin  
													select @a_TIPCTA =  TIPCTA from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																if  @i_TIPCTA <> @a_TIPCTA  
																begin  
																	update NONUETRA set  TIPCTA  = @i_TIPCTA ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																	insert into as_auditoria values   
																	(@fecha,'API COLABORADOR','TIP. CTA.',@i_AS_USUARIO,@i_CODTRA,@a_TIPCTA,@i_TIPCTA,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
																end  
													end  

													if @i_NUMCTA <> '*'  
													begin  
													select @a_NUMCTA =  NUMCTA from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																if  @i_NUMCTA <> @a_NUMCTA  
																begin  
																	update NONUETRA set  NUMCTA  = @i_NUMCTA ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																	insert into as_auditoria values   
																	(@fecha,'API COLABORADOR','NUM. CTA.',@i_AS_USUARIO,@i_CODTRA,@a_NUMCTA,@i_NUMCTA,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
																end  
													end 
													
													if @i_NOMCIU <> '*'  
													begin  
													select @a_NOMCIU =  NOMCIU from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																if  @i_NOMCIU <> @a_NOMCIU  
																begin  
																	update NONUETRA set  NOMCIU  = @i_NOMCIU ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																	insert into as_auditoria values   
																	(@fecha,'API COLABORADOR','CIUDAD',@i_AS_USUARIO,@i_CODTRA,@a_NOMCIU,@i_NOMCIU,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
																end  
													end 


													if @i_CODPAR <> '*'  
													begin  
													select @a_CODPAR =  CODPAR from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																if  @i_CODPAR <> @a_CODPAR  
																begin  
																	update NONUETRA set  CODPAR  = @i_CODPAR ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																	insert into as_auditoria values   
																	(@fecha,'API COLABORADOR','PARROQUIA',@i_AS_USUARIO,@i_CODTRA,@a_CODPAR,@i_CODPAR,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
																end  
													end 


													if @i_NUMCTT <> '*'  
													begin  
													select @a_NUMCTT =  NUMCTT from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																if  @i_NUMCTT <> @a_NUMCTT  
																begin  
																	update NONUETRA set  NUMCTT  = @i_NUMCTT ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																	insert into as_auditoria values   
																	(@fecha,'API COLABORADOR','NRO. CONTRATO',@i_AS_USUARIO,@i_CODTRA,@a_NUMCTT,@i_NUMCTT,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
																end  
													end 


													if YEAR(@i_FECCTT) <> '1900'  
													begin  
														select @a_FECCTT =  FECCTT from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_FECCTT <> @a_FECCTT  
														begin  
															update NONUETRA set  FECCTT  = @i_FECCTT,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','FEC.CTT.',@i_AS_USUARIO,@i_CODTRA,@a_FECCTT,@i_FECCTT,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  


													if @i_NOMPAR <> '*'  
													begin  
													select @a_NOMPAR =  NOMPAR from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																if  @i_NOMPAR <> @a_NOMPAR  
																begin  
																	update NONUETRA set  NOMPAR  = @i_NOMPAR ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																	insert into as_auditoria values   
																	(@fecha,'API COLABORADOR','NOM. CONTACTO',@i_AS_USUARIO,@i_CODTRA,@a_NOMPAR,@i_NOMPAR,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
																end  
													end 

													if @i_PARENT <> '*'  
													begin  
													select @a_PARENT =  PARENT from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																if  @i_PARENT <> @a_PARENT  
																begin  
																	update NONUETRA set  PARENT  = @i_PARENT ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																	insert into as_auditoria values   
																	(@fecha,'API COLABORADOR','PARENTESCO',@i_AS_USUARIO,@i_CODTRA,@a_PARENT,@i_PARENT,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
																end  
													end 


													if @i_DIRPAR <> '*'  
													begin  
													select @a_DIRPAR =  DIRPAR from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																if  @i_DIRPAR <> @a_DIRPAR  
																begin  
																	update NONUETRA set  DIRPAR  = @i_DIRPAR ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																	insert into as_auditoria values   
																	(@fecha,'API COLABORADOR','DIR. CONTACTO',@i_AS_USUARIO,@i_CODTRA,@a_DIRPAR,@i_DIRPAR,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
																end  
													end 


													if @i_TLFPAR <> '*'  
													begin  
													select @a_TLFPAR =  TLFPAR from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																if  @i_TLFPAR <> @a_TLFPAR  
																begin  
																	update NONUETRA set  TLFPAR  = @i_TLFPAR ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
																	insert into as_auditoria values   
																	(@fecha,'API COLABORADOR','TELF. CONTACTO',@i_AS_USUARIO,@i_CODTRA,@a_TLFPAR,@i_TLFPAR,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
																end  
													end 









													if @i_CGOREF <> '0'  
													begin  
													select @a_CGOREF =  CGOREF from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_CGOREF <> @a_CGOREF  
													begin  
														update NONUETRA set  CGOREF  = @i_CGOREF ,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','% DISCAP.',@i_AS_USUARIO,@i_CODTRA,@a_CGOREF,@i_CGOREF,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  


    
													if @i_SUEBAS <> '0'  
													begin  
													select @a_SUEBAS =  SUEBAS from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_SUEBAS <> @a_SUEBAS  
													begin  
														update NONUETRA set  SUEBAS  = @i_SUEBAS,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','SUELDO',@i_AS_USUARIO,@i_CODTRA,@a_SUEBAS,@i_SUEBAS,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  
													
     
													if @i_MAILTRA <> '*'  
													begin  
													select @a_MAILTRA =  MAILTRA from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_MAILTRA <> @a_MAILTRA  
													begin  
														update NONUETRA set  MAILTRA  = @i_MAILTRA,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()   WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','EMAIL TRA.',@i_AS_USUARIO,@i_CODTRA,@a_MAILTRA,@i_MAILTRA,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  
													if @i_NOMREF <> '*'  
													begin  
													select @a_NOMREF =  NOMREF from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
													if  @i_NOMREF <> @a_NOMREF  
													begin  
														update NONUETRA set  NOMREF  = @i_NOMREF,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()   WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														insert into as_auditoria values   
														(@fecha,'API COLABORADOR','JEFE',@i_AS_USUARIO,@i_CODTRA,@a_NOMREF,@i_NOMREF,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
													end  
													end  
													if @i_EMPREF <> '*'  
													begin  
														select @a_EMPREF =  EMPREF from NONUETRA  WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
														if  @i_EMPREF <> @a_EMPREF  
														begin  
															update NONUETRA set  EMPREF  = @i_EMPREF,AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE()   WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
  
															insert into as_auditoria values   
															(@fecha,'API COLABORADOR','SUPERVISOR',@i_AS_USUARIO,@i_CODTRA,@a_EMPREF,@i_EMPREF,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
														end  
													end  
			 
													
			 
													UPDATE NONUETRA SET    
													
													AS_USUARIO= @i_AS_USUARIO,AS_FECHA = GETDATE(),   
													--TIPAFI = @i_TIPAFI, 
													FECTCT  = @p_FECTCT , MAILJEF =  @i_MAILJEF,  
												    NOMBRE  = @i_NOMBRE, APELLI  = @i_APELLI  




													WHERE CODTRA  =  @i_CODTRA and CODCIA = @i_CODCIA  
          
		  											UPDATE NONUETRA SET NOMTRA = APELLI + ' ' + NOMBRE WHERE CODTRA = @i_CODTRA  
													update NONUETRA set busqueda =  NOMTRA + ' - ' + codtra WHERE CODTRA = @i_CODTRA  
													update NONUETRA set instru = 'JS' WHERE CEDCIU IN (SELECT NOMREF FROM NONUETRA)
													update NONUETRA set instru = 'JS' WHERE CEDCIU IN (SELECT EMPREF FROM NONUETRA)

													insert into as_auditoria values   
													(@fecha,'API COLABORADOR','CODTRA',@i_AS_USUARIO,@i_CODTRA,'El colaborador con la cédula ' + @i_CEDCIU + ' ha sido actualizado en la tabla temporal en DataLife  en el código ' + @i_CODTRA ,0,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  

													COMMIT TRANSACTION

													SELECT iCodTran=@i_CODTRANS, iRetCode = 0, sErrMsg = 'El colaborador con la cédula ' + @i_CEDCIU + ' ha sido actualizado en la tabla temporal en DataLife  en el código ' + @i_CODTRA  ,codtra =  @i_CODTRA 
													return

												END--NULOS  
												ELSE  
												BEGIN  
													PRINT 'UPDATE'  
													UPDATE NONUETRA SET CODTRA= @i_CODTRA,NOMTRA = @i_NOMTRA,CEDCIU= @i_CEDCIU,  
							
													CODCGO= @i_CODCGO, NUMSOC= @i_NUMSOC, FECING= @i_FECING,  
													TIPCTT= @i_TIPCTT, NACTRA= @i_NACTRA, SEXTRA= @i_SEXTRA, CODDEP= @i_CODDEP, CODARE= @i_CODARE,  
													SUEBAS= @i_SUEBAS,AS_USUARIO =@i_AS_USUARIO,AS_FECHA=  GETDATE(),CODCIA=@i_CODCIA,    
													--TIPAFI = @i_TIPAFI, 
													MAILTRA=@i_MAILTRA, FECTCT = @p_FECTCT , MAILJEF = @i_MAILJEF,NOMREF = @i_NOMREF,
													EMPREF = @i_EMPREF ,NOMBRE=@i_NOMBRE,APELLI=@i_APELLI,  
													CODCEN= @i_CODCEN
													WHERE CODTRA  =  @i_CODTRA AND CODCIA = @i_CODCIA  
    
													insert into as_auditoria values   
													(@fecha,'API COLABORADOR','CODTRA',@i_AS_USUARIO,@i_CODTRA,1,1,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
	  
	  												UPDATE NONUETRA SET NOMTRA = APELLI + ' ' + NOMBRE WHERE CODTRA = @i_CODTRA  
													update NONUETRA set busqueda =  NOMTRA + ' - ' + codtra WHERE CODTRA = @i_CODTRA  
													update NONUETRA set instru = 'JS' WHERE CEDCIU IN (SELECT NOMREF FROM NONUETRA)
													update NONUETRA set instru = 'JS' WHERE CEDCIU IN (SELECT EMPREF FROM NONUETRA)

													insert into as_auditoria values   
													(@fecha,'API COLABORADOR','CODTRA',@i_AS_USUARIO,@i_CODTRA,'El colaborador con la cédula ' + @i_CEDCIU + ' ha sido actualizado en la tabla temporal en DataLife en el código ' + @i_CODTRA ,0,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  

													COMMIT TRANSACTION

													SELECT iCodTran=@i_CODTRANS, iRetCode = 0, sErrMsg = 'El colaborador con la cédula ' + @i_CEDCIU + ' ha sido actualizado en la tabla temporal en DataLife en el código ' + @i_CODTRA  ,codtra =  @i_CODTRA 
													return

												END  
 
												
 
											end --control finiquito contabilizado  
											else   
											begin  
												insert into as_auditoria values   
												(@fecha,'API COLABORADOR','CODTRA',@i_AS_USUARIO,@i_CODTRA,'No se puede guardar los cambios para la persona, porque las transacciones de la persona ya fueron contabilizadas',@FIRFNQ,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  

												COMMIT TRANSACTION

												SELECT iCodTran=@i_CODTRANS, iretcode = -100, serrmsg = 'No se puede guardar los cambios para la persona, porque las transacciones de la persona ya fueron contabilizadas' ,codtra =  @i_CODTRA  
												RETURN
											end  
											End  --3  
											ELSE  
											BEGIN--3 
												insert into as_auditoria values   
												(@fecha,'API COLABORADOR','CODTRA',@i_AS_USUARIO,@i_CODTRA,'ACTUAL CON FECHA DE SALIDA - CUANDO YA TIENE FECHA DE SALIDA YA NO SE PUEDE ACTUALIZAR EL EMPLEADO',0,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
 
                                                COMMIT TRANSACTION

												SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg = 'ACTUAL CON FECHA DE SALIDA - CUANDO YA TIENE FECHA DE SALIDA YA NO SE PUEDE ACTUALIZAR EL EMPLEADO',codtra =  @i_CODTRA 
												RETURN
			 
											END--3  
										End  --2  
										ELSE  
										BEGIN--2  
											insert into as_auditoria values   
											(@fecha,'API COLABORADOR','CODTRA',@i_AS_USUARIO,@i_CODTRA,'El empleado a actualizar no existe.',0,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  
 
												COMMIT TRANSACTION

											SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg = 'El empleado a actualizar no existe.' , codtra =  @i_CODTRA 
											return
										END--2  
								END--ACTUALIZAR EMPLEADO EN NUEVOS
					
							END
						
				
			 COMMIT TRANSACTION

			 SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg = 'No se ha realizado ningun proceso, BANDERA= '+CAST(@i_BANDERA AS VARCHAR) ,codtra = @i_CEDCIU
	

		end--bandera existente
		else
		begin
			insert into as_auditoria values   
			(@fecha,'API COLABORADOR','VALIDACION API',@i_CEDCIU,@i_BANDERAVALIDACION,@i_MENSAJEVALIDACION,0,'CONSOL','API',GETDATE(),@@servername,@i_BANDERA,'')  

			COMMIT TRANSACTION

			IF @i_BANDERAVALIDACION = 6
				SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg = @i_MENSAJEVALIDACION,codtra = @i_CEDCIU
			ELSE
				SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg = 'No se ha podido identificar una bandera  se debe revisar el caso, por favor solicitar asistencia a DataLife para revisar la información enviada del colaborador ' +  cast(@i_CEDCIU as varchar) ,codtra = @i_CEDCIU
		end
	

end --codcia  
else  
begin  
	insert into as_auditoria values   
	(@fecha,'API COLABORADOR','FIN API',@i_CEDCIU,@i_CODCIA,0,'No se puede insertar/actualizar porque no se tiene el codigo de la compania.' ,'CONSOL','API',GETDATE(),@@servername,@i_TIPCTT,'')  
	
	COMMIT TRANSACTION

	SELECT iCodTran=@i_CODTRANS, iRetCode = -100, sErrMsg = 'No se puede insertar/actualizar porque no se tiene el codigo de la compania.'  ,codtra = @i_CEDCIU
end--
	

END TRY  
BEGIN CATCH  
	
	
	declare @error varchar(1500)

	set @error = ISNULL(ERROR_MESSAGE(),'')
	
	insert into as_auditoria values   
	(@fecha,'API COLABORADOR','NOVEDAD API',@i_CEDCIU,@i_CODTRA, 'ERROR' +  @error + 'NUMERO ERROR ' + isnull(CAST(ERROR_NUMBER() AS VARCHAR),'') +  'LINEA : ' +ISNULL(cast(ERROR_LINE() as varchar),''),0,'CONSOL',@i_AS_USUARIO,GETDATE(),@@servername,'','')  

    SELECT iCodTran=@i_CODTRANS, iRetCode =-100, sErrMsg ='Se ha presentado una novedad en el proceso y no se ha podido grabar la informacion del empleado por favor solicitar asistencia a DataLife para revisar la información enviada del colaborador ' +  cast(@i_CEDCIU as varchar),codtra = @i_CEDCIU

	ROLLBACK TRANSACTION
	if @@trancount > 0
		ROLLBACK TRANSACTION

END CATCH;  

GO


