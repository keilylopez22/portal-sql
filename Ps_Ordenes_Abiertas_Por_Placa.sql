CREATE OR ALTER PROCEDURE Ps_Ordenes_Abiertas_Por_Placa
@Placa Varchar(32)
AS
BEGIN
	SELECT OT.Estado, OT.FechaOrden, OT.NumeroCita, OT.NumeroOrden, A.Placa
	FROM OrdeDeTrabajo AS OT
	INNER JOIN Cita AS C ON OT.NumeroCita = C.NumeroCita
	INNER JOIN Automovil AS A ON C.CodigoAutomovil = A.CodigoAutomovil
	WHERE A.Placa = @Placa 
	AND
	OT.Estado ='PE'

	
END

go
--INDICE PARA EL CAMPO PLACA DE LA TABLA AUTOMOVIL
CREATE INDEX IX_Automovil_Placa 
ON Automovil(Placa)

go
EXEC Ps_Ordenes_Abiertas_Por_Placa
@Placa = '7722'