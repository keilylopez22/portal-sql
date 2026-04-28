using Microsoft.Data.SqlClient;
using System.Data;

namespace TallerMVC.Data
{
    public class DbHelper
    {
        private readonly string _conn;
        public DbHelper(IConfiguration config) => _conn = config.GetConnectionString("DefaultConnection")!;

        public DataTable EjecutarSP(string sp, Dictionary<string, object?> parametros)
        {
            var dt = new DataTable();
            using var con = new SqlConnection(_conn);
            using var cmd = new SqlCommand(sp, con) { CommandType = CommandType.StoredProcedure };
            foreach (var p in parametros)
                cmd.Parameters.AddWithValue(p.Key, p.Value ?? DBNull.Value);
            con.Open();
            using var da = new SqlDataAdapter(cmd);
            da.Fill(dt);
            return dt;
        }
    }
}
