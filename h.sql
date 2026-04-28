-- Facturación. Muestre el tota de ventas por período de tiempo por marca y línea de automóvil.

CREATE PROCEDURE sp_ReporteVentasPorRegion
    @FechaInicio DATE,
    @FechaFin DATE
AS
BEGIN
    SET NOCOUNT ON;
    SELECT d.Descripcion AS Departamento, m.Descripcion AS Municipio, SUM(df.ValorTotal) AS GranTotal
    FROM DocumentoFiscal df
    INNER JOIN DetalleManoDeObra dmo ON df.Serie = dmo.Serie AND df.Numero = dmo.Numero
    INNER JOIN OrdeDeTrabajo ot ON dmo.NumeroOrden = ot.NumeroOrden
    INNER JOIN Cita c ON ot.NumeroCita = c.NumeroCita
    INNER JOIN SucursalDireccion sd ON c.CodigoSucursal = sd.CodigoSucursal
    INNER JOIN Municipio m ON sd.CodigoMunicipio = m.CodigoMunicipio AND sd.DepartamentoCodigo = m.DepartamentoCodigo
    INNER JOIN Departamento d ON m.DepartamentoCodigo = d.CodigoDepartamento
    WHERE df.FechaEmision BETWEEN @FechaInicio AND @FechaFin
    GROUP BY d.Descripcion, m.Descripcion
    ORDER BY GranTotal DESC;
END
GO
CREATE NONCLUSTERED INDEX IX_DocumentoFiscal_FechaEmision ON DocumentoFiscal (FechaEmision)
INCLUDE (Serie, Numero, ValorTotal)
GO
CREATE NONCLUSTERED INDEX IX_OrdeDeTrabajo_Cita ON OrdeDeTrabajo (NumeroCita)
INCLUDE (NumeroOrden)
GO
EXEC sp_ReporteVentasPorRegion
    @FechaInicio = '2025-01-01',
    @FechaFin = '2026-04-24'