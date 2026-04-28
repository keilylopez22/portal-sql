-- i) Facturación. Muestre el tota de ventas por período de tiempo por marca y línea de automóvil

CREATE OR ALTER PROCEDURE SP_ReporteDeVentasPorMarcaYLinea
@FechaInicio DATE,
@FechaFin DATE
AS
BEGIN

SET NOCOUNT ON
	SELECT m.Descripcion AS Marca, l.Descripcion AS Linea, SUM(df.ValorTotal) AS TotalVentas FROM DocumentoFiscal AS df
	INNER JOIN DetalleManoDeObra dmo ON df.Serie = dmo.Serie AND df.Numero = dmo.Numero
    INNER JOIN OrdeDeTrabajo ot ON dmo.NumeroOrden = ot.NumeroOrden
    INNER JOIN Cita c ON ot.NumeroCita = c.NumeroCita
    INNER JOIN Automovil a ON c.CodigoAutomovil = a.CodigoAutomovil
    INNER JOIN Marca m ON a.CodigoMarca = m.CodigoMarca
    INNER JOIN Linea l ON a.CodigoLinea = l.CodigoLinea AND a.CodigoMarca = l.CodigoMarca
	WHERE df.FechaEmision BETWEEN @FechaInicio AND @FechaFin
	GROUP BY m.Descripcion, l.Descripcion
	ORDER BY TotalVentas DESC

END
GO
CREATE NONCLUSTERED INDEX IX_Automovil_Marca_Linea ON Automovil (CodigoMarca, CodigoLinea) INCLUDE (CodigoAutomovil)
GO
CREATE NONCLUSTERED INDEX IX_Cita_Vehiculo_Cita ON Cita(CodigoAutomovil) INCLUDE (NumeroCita);
GO
EXEC SP_ReporteDeVentasPorMarcaYLinea
@FechaInicio = '2025-01-01',
@FechaFin = '2026-04-24'