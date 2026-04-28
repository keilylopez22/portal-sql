CREATE OR ALTER PROCEDURE Sp_Sucursal_Con_Mas_Ventas_Mes
@FechaInicio DATE,
@FechaFin DATE
AS
BEGIN
    DECLARE @FI DATE = DATEFROMPARTS(YEAR(@FechaInicio), MONTH(@FechaInicio), 1);
    DECLARE @FF DATE = DATEADD(MONTH , 1 ,DATEFROMPARTS(YEAR(@FechaFin), MONTH(@FechaFin), 1));

    ;WITH VentasPorMes AS (
        SELECT COUNT(*) AS cantidad_De_Pedido,
               S.NombreSucursal,
               FORMAT(R.FechaRequisicion, 'yyyy-MM') AS Mes
        FROM Sucursal AS S
        INNER JOIN Requisicion AS R ON S.CodigoSucursal = R.CodigoSucursal
        INNER JOIN Pedido AS P ON R.NumeroRequision = P.NumeroRequision
        WHERE R.FechaRequisicion >= @FI
          AND R.FechaRequisicion <  @FF
        GROUP BY S.NombreSucursal, FORMAT(R.FechaRequisicion, 'yyyy-MM')
    )
    SELECT Mes, NombreSucursal, cantidad_De_Pedido
    FROM (
        SELECT Mes,
               NombreSucursal,
               cantidad_De_Pedido,
               ROW_NUMBER() OVER (PARTITION BY Mes ORDER BY cantidad_De_Pedido DESC) AS rn
        FROM VentasPorMes
    ) AS Ranked
    WHERE rn = 1
    ORDER BY Mes;
END
GO

EXEC Sp_Sucursal_Con_Mas_Ventas_Mes
@FechaInicio ='2024-1-12',
@FechaFin = '2025-1-28'

go
CREATE INDEX IX_Requision_FechaRequicision
ON Requisicion(FechaRequisicion)

CREATE INDEX IX_Sucursal_NombreSucursual
ON Sucursal(NombreSucursal)