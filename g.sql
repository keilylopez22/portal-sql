-- g) Facturación. Crea un reporte de ventas por período de tiempo mostrando. Taller, Sucursal, tipo de cliente,
-- mes, venta total.

CREATE OR ALTER PROCEDURE SP_ReporteVentasDetallado
@FechaInicio DATE,
@FechaFin DATE
AS
BEGIN
	SET NOCOUNT ON

	SELECT t.NombreComercial AS Taller, s.NombreSucursal AS Sucursal, ts.Descripcion AS TipoCliente, DATENAME(MONTH, df.FechaEmision) AS Mes,
	SUM(df.ValorTotal) AS VentaTotal
	FROM DocumentoFiscal AS df
	INNER JOIN DetalleManoDeObra dmo ON df.Serie = dmo.Serie AND df.Numero = dmo.Numero
    INNER JOIN OrdeDeTrabajo ot ON dmo.NumeroOrden = ot.NumeroOrden
    INNER JOIN Cita c ON ot.NumeroCita = c.NumeroCita
    INNER JOIN Sucursal s ON c.CodigoSucursal = s.CodigoSucursal
    INNER JOIN Taller t ON s.CodigoTaller = t.CodigoTaller
    INNER JOIN Cliente cl ON c.CodigoCliente = cl.CodigoCliente
    INNER JOIN SocioNegocio sn ON cl.CodigoSocio = sn.CodigoSocio
    INNER JOIN TipoSocioNegocio ts ON sn.CodigoTipoSocioNegocio = ts.CodigoTipoSocioNegocio
	WHERE df.FechaEmision BETWEEN @FechaInicio AND @FechaFin
	GROUP BY t.NombreComercial, s.NombreSucursal, ts.Descripcion, DATENAME(MONTH, df.FechaEmision)
    ORDER BY t.NombreComercial, s.NombreSucursal
END
GO
CREATE NONCLUSTERED INDEX IX_DocumentoFiscal_Periodo ON DocumentoFiscal (FechaEmision)
INCLUDE (Serie, Numero, ValorTotal)
GO
CREATE NONCLUSTERED INDEX IX_SocioNegocio_TipoCliente ON SocioNegocio (CodigoTipoSocioNegocio)
INCLUDE (CodigoSocio)
GO
CREATE NONCLUSTERED INDEX IX_Cita_Sucursal_Cliente ON Cita (CodigoSucursal, CodigoCliente)
INCLUDE (NumeroCita)
GO
EXEC SP_ReporteVentasDetallado
@FechaInicio = '2025-01-01',
@FechaFin = '2026-04-24'