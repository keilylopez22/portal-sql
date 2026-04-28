-- j) Facturación. Para un período de tiempo mostrar el producto que más se utiliza

CREATE OR ALTER PROCEDURE SP_ProductoMasUtilizado
@FechaInicio DATE,
@FechaFin DATE
AS 
BEGIN
	SET NOCOUNT ON

	SELECT TOP 1 m.CodigoMaterial, m.Descripcion AS Material, SUM(dm.Unidades) AS CantidadUsada, MAX(m.PrecioCosto) AS CostoActual, SUM(dm.Unidades * dm.PrecioVenta) AS TotalVentas FROM DetalleMaterial AS dm
	INNER JOIN Material m ON dm.CodigoMaterial = m.CodigoMaterial
	INNER JOIN OrdeDeTrabajo odt ON dm.NumeroOrden = odt.NumeroOrden
	WHERE odt.FechaOrden BETWEEN @FechaInicio AND @FechaFin
	GROUP BY m.CodigoMaterial, m.Descripcion
	ORDER BY CantidadUsada DESC

END
GO
CREATE NONCLUSTERED INDEX IX_DetalleMaterial_Consumo
ON DetalleMaterial (CodigoMaterial) INCLUDE (NumeroOrden, Unidades, PrecioVenta)
GO
EXEC SP_ProductoMasUtilizado
@FechaInicio = '2025-01-01',
@FechaFin = '2026-04-24'