using Microsoft.AspNetCore.Mvc;
using System.Data;
using TallerMVC.Data;

namespace TallerMVC.Controllers
{
    public class ReportesController : Controller
    {
        private readonly DbHelper _db;
        public ReportesController(DbHelper db) => _db = db;

        // ── 1. Órdenes abiertas por placa ──────────────────────────────────
        public IActionResult OrdenesPorPlaca() => View(new DataTable());

        [HttpPost]
        public IActionResult OrdenesPorPlaca(string placa)
        {
            var dt = _db.EjecutarSP("Ps_Ordenes_Abiertas_Por_Placa",
                new() { ["@Placa"] = placa });
            ViewBag.Placa = placa;
            return View(dt);
        }

        // ── 2. Detalle cotización por proveedor ────────────────────────────
        public IActionResult DetalleCotizacion() => View(new DataTable());

        [HttpPost]
        public IActionResult DetalleCotizacion(DateTime fechaInicio, DateTime fechaFin, string? proveedor)
        {
            var dt = _db.EjecutarSP("Sp_DetalleCotizacion_PorProveedor",
                new() { ["@FechaInicio"] = fechaInicio, ["@FechaFin"] = fechaFin, ["@Proveedor"] = proveedor });
            ViewBag.FechaInicio = fechaInicio.ToString("yyyy-MM-dd");
            ViewBag.FechaFin = fechaFin.ToString("yyyy-MM-dd");
            ViewBag.Proveedor = proveedor;
            return View(dt);
        }

        // ── 3. Marcas más atendidas ────────────────────────────────────────
        public IActionResult MarcasAtendidas() => View(new DataTable());

        [HttpPost]
        public IActionResult MarcasAtendidas(DateTime fechaInicio, DateTime fechaFin)
        {
            var dt = _db.EjecutarSP("Sp_Marcas_Mas_Atendidas",
                new() { ["@FechaInicio"] = fechaInicio, ["@FechaFin"] = fechaFin });
            ViewBag.FechaInicio = fechaInicio.ToString("yyyy-MM-dd");
            ViewBag.FechaFin = fechaFin.ToString("yyyy-MM-dd");
            return View(dt);
        }

        // ── 4. Material más utilizado ──────────────────────────────────────
        public IActionResult MaterialMasUtilizado() => View(new DataTable());

        [HttpPost]
        public IActionResult MaterialMasUtilizado(int codigoSucursal, DateTime fechaInicio, DateTime fechaFin, int codigoTipoMovimiento = 9)
        {
            var dt = _db.EjecutarSP("Sp_Material_Mas_Utilizado",
                new() { ["@CodigoSucursal"] = codigoSucursal, ["@FechaInicio"] = fechaInicio, ["@FechaFin"] = fechaFin, ["@CodigoTipoMovimiento"] = codigoTipoMovimiento });
            ViewBag.FechaInicio = fechaInicio.ToString("yyyy-MM-dd");
            ViewBag.FechaFin = fechaFin.ToString("yyyy-MM-dd");
            return View(dt);
        }

        // ── 5. Sucursal con más ventas por mes ────────────────────────────
        public IActionResult SucursalVentasMes() => View(new DataTable());

        [HttpPost]
        public IActionResult SucursalVentasMes(DateTime fechaInicio, DateTime fechaFin)
        {
            var dt = _db.EjecutarSP("Sp_Sucursal_Con_Mas_Ventas_Mes",
                new() { ["@FechaInicio"] = fechaInicio, ["@FechaFin"] = fechaFin });
            ViewBag.FechaInicio = fechaInicio.ToString("yyyy-MM-dd");
            ViewBag.FechaFin = fechaFin.ToString("yyyy-MM-dd");
            return View(dt);
        }

        // ── 6. Reporte de ventas detallado ────────────────────────────────
        public IActionResult ReporteVentasDetallado() => View(new DataTable());

        [HttpPost]
        public IActionResult ReporteVentasDetallado(DateTime fechaInicio, DateTime fechaFin)
        {
            var dt = _db.EjecutarSP("SP_ReporteVentasDetallado",
                new() { ["@FechaInicio"] = fechaInicio, ["@FechaFin"] = fechaFin });
            ViewBag.FechaInicio = fechaInicio.ToString("yyyy-MM-dd");
            ViewBag.FechaFin = fechaFin.ToString("yyyy-MM-dd");
            return View(dt);
        }

        // ── 7. Ventas por región ──────────────────────────────────────────
        public IActionResult VentasPorRegion() => View(new DataTable());

        [HttpPost]
        public IActionResult VentasPorRegion(DateTime fechaInicio, DateTime fechaFin)
        {
            var dt = _db.EjecutarSP("sp_ReporteVentasPorRegion",
                new() { ["@FechaInicio"] = fechaInicio, ["@FechaFin"] = fechaFin });
            ViewBag.FechaInicio = fechaInicio.ToString("yyyy-MM-dd");
            ViewBag.FechaFin = fechaFin.ToString("yyyy-MM-dd");
            return View(dt);
        }

        // ── 8. Ventas por marca y línea ───────────────────────────────────
        public IActionResult VentasPorMarcaLinea() => View(new DataTable());

        [HttpPost]
        public IActionResult VentasPorMarcaLinea(DateTime fechaInicio, DateTime fechaFin)
        {
            var dt = _db.EjecutarSP("SP_ReporteDeVentasPorMarcaYLinea",
                new() { ["@FechaInicio"] = fechaInicio, ["@FechaFin"] = fechaFin });
            ViewBag.FechaInicio = fechaInicio.ToString("yyyy-MM-dd");
            ViewBag.FechaFin = fechaFin.ToString("yyyy-MM-dd");
            return View(dt);
        }

        // ── 9. Producto más utilizado ─────────────────────────────────────
        public IActionResult ProductoMasUtilizado() => View(new DataTable());

        [HttpPost]
        public IActionResult ProductoMasUtilizado(DateTime fechaInicio, DateTime fechaFin)
        {
            var dt = _db.EjecutarSP("SP_ProductoMasUtilizado",
                new() { ["@FechaInicio"] = fechaInicio, ["@FechaFin"] = fechaFin });
            ViewBag.FechaInicio = fechaInicio.ToString("yyyy-MM-dd");
            ViewBag.FechaFin = fechaFin.ToString("yyyy-MM-dd");
            return View(dt);
        }
    }
}
