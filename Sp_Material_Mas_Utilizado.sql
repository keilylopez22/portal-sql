CREATE OR ALTER PROCEDURE Sp_Material_Mas_Utilizado
@CodigoSucursal INT,
@FechaInicio DATE,
@FechaFin DATE,
@CodigoTipoMovimiento INT= 9
AS
  
BEGIN
    SELECT TOP 1 SUM(DMM.Unidades)AS Cantidad , M.Descripcion
    FROM MovimientoMaterial AS MM
    INNER JOIN DetalleMovimientoMaterial AS DMM ON MM.NumeroMovimiento = DMM.NumeroMovimiento
    INNER JOIN Material AS M ON DMM.CodigoMaterial = M.CodigoMaterial
    INNER JOIN Sucursal AS S ON MM.CodigoSucursal = S.CodigoSucursal
    WHERE S.CodigoSucursal = @CodigoSucursal AND MM.FechaMovimiento BETWEEN @FechaInicio AND @FechaFin AND MM.CodigoTipoMovimiento = @CodigoTipoMovimiento
    GROUP BY M.Descripcion
    ORDER BY SUM(DMM.Unidades)
END
GO
EXEC Sp_Material_Mas_Utilizado
@FechaInicio = '2026-01-28',
@FechaFin = '2027-07-01',
@CodigoSucursal = 1
GO

--
INSERT INTO TipoMovimiento (CodigoTipoMovimiento, Descripcion, Naturaleza)
VALUES
(1, 'Entrada por compra', 1),
(2, 'Salida por venta', 2),
(3, 'Ajuste positivo', 1),
(4, 'Ajuste negativo', 2),
(5, 'Transferencia entrada', 1),
(6, 'Transferencia salida', 2),
(7, 'Devolución cliente', 1),
(8, 'Devolución proveedor', 2),
(9, 'Consumo interno', 2),
(10, 'Producción', 1);

go 
DECLARE @i INT = 1;

WHILE @i <= 11000
BEGIN
    INSERT INTO MovimientoMaterial (
        CodigoSucursal,
        CodigoBodega,
        NumeroMovimiento,
        FechaMovimiento,
        Referencia,
        CodigoTipoMovimiento
    )
    VALUES (
        ((@i - 1) % 5) + 1,  
        1,                   
        @i,
        DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 60, GETDATE()), -- fechas aleatorias últimos 60 días
        CONCAT('MOV-', FORMAT(@i, '000')),
        ((@i - 1) % 10) + 1  
    );

    SET @i = @i + 1;
END;
--
go
DECLARE @i INT = 1;

WHILE @i <= 20000
BEGIN
    INSERT INTO DetalleMovimientoMaterial (
        NumeroMovimiento,
        CodigoMaterial,
        LineaDetalleMovimiento,
        Unidades
    )
    VALUES (
        @i,                        -- debe existir en MovimientoMaterial
        ((@i - 1) % 50) + 1,       -- materiales del 1 al 50
        @i,                        -- línea detalle
        CAST((@i % 20 + 1) AS NUMERIC(14,2)) -- unidades 1 a 20
    );

    SET @i = @i + 1;
END;
select Count(*) from DetalleMovimientoMaterial

update MovimientoMaterial set CodigoTipoMovimiento = 9 where NumeroMovimiento < 2000