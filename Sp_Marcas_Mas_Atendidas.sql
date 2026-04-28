CREATE OR ALTER PROCEDURE Sp_Marcas_Mas_Atendidas
@FechaInicio DATE,
@FechaFin DATE
AS
BEGIN
   
   SELECT COUNT(* )AS Cantidad_Atenciones, M.Descripcion
   FROM Automovil AS A
   INNER JOIN Cita AS C ON A.CodigoAutomovil = C.CodigoAutomovil
   INNER JOIN Marca AS M ON A.CodigoMarca = M.CodigoMarca
   WHERE C.FechaRecepcion BETWEEN @FechaInicio AND @FechaFin
   GROUP BY M.Descripcion
   ORDER BY COUNT(* ) DESC


    
END
GO
EXEC Sp_Marcas_Mas_Atendidas
@FechaInicio = '2024-01-28',
@FechaFin ='2024-09-12'
GO
--SELECT * FROM Cita


go 
--select *
--from MovimientoMaterial