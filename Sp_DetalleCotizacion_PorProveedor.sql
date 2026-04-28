Muestre el detalle de cotizaciones por período de tiempo, para un proveedor, se debe colocar el nombre 
del proveedor. 

select * from Proveedor
select * from Cotizacion
select * from DetalleCotizacion
Go 
CREATE OR ALTER PROCEDURE Sp_DetalleCotizacion_PorProveedor
@FechaInicio DATE,
@FechaFin DATE,
@Proveedor VARCHAR (50) 
AS
BEGIN
	SELECT CONCAT(SN.PrimerNombre, SN.PrimerApellido)AS Nombre, dc.NumeroCotizacion, DC.LineaCotizacion, DC.CodigoMaterial, DC.PrecioCompra, DC.Unidades
	FROM Cotizacion AS C
	Inner Join DetalleCotizacion AS DC ON C.NumeroCotizacion = DC.NumeroCotizacion
	Inner Join Proveedor AS P ON C.CodigoProveedore = P.CodigoProveedor
	INNER JOIN SocioNegocio AS SN ON P.CodigoSocio = SN.CodigoSocio
	WHERE C.FechaCotizacion >= @FechaInicio AND 
	C.FechaCotizacion <= @FechaFin  
	AND (@Proveedor IS NULL OR SN.PrimerNombre = @Proveedor 
	OR SN.RazonSocial= @Proveedor)
	
END 
EXEC Sp_DetalleCotizacion_PorProveedor
@FechaInicio = '2024-01-01',
@FechaFin = '2026-03-31'

CREATE INDEX IX_Fecha_Cotizacion
ON Cotizacion(FechaCotizacion)
go
CREATE INDEX IX_SN_PrimerNombre
ON SocioNegocio(PrimerNombre)
go
CREATE INDEX IX_SN_RazonSocial
ON SocioNegocio(RazonSocial)
GO
CREATE INDEX IX_Cotizacion_CodigoProveedor
ON Cotizacion(CodigoProveedore)


CREATE INDEX IX_Cotizacion_Fecha_Proveedor
ON Cotizacion (FechaCotizacion, CodigoProveedore)
INCLUDE (NumeroCotizacion);
GO


CREATE INDEX IX_DetalleCotizacion_Numero
ON DetalleCotizacion (NumeroCotizacion)
INCLUDE (LineaCotizacion, CodigoMaterial, PrecioCompra, Unidades);
GO


CREATE INDEX IX_Proveedor_Codigo
ON Proveedor (CodigoProveedor, CodigoSocio);
GO
CREATE INDEX IX_SN_Busqueda
ON SocioNegocio (PrimerNombre, RazonSocial)
INCLUDE (CodigoSocio, PrimerApellido);
GO