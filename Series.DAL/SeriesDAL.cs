using Series.Entities;
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Series.DAL
{
    public class SeriesDAL
    {
        string conStr = ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        public void InsertSeries(SeriesEntity series)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                SqlCommand cmd = new SqlCommand("prcTblSeriesInsert", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@SeriesName", series.SeriesName);
                cmd.Parameters.AddWithValue("@SeriesType", series.SeriesType);
                cmd.Parameters.AddWithValue("@Year", series.Year);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
        public DataTable SearchSeries(string seriesName)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                SqlCommand cmd = new SqlCommand("prcTblSeriesSearch", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@SeriesName",
                    string.IsNullOrEmpty(seriesName) ? (object)DBNull.Value : seriesName);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }
        public void UpdateSeries(SeriesEntity series)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                SqlCommand cmd = new SqlCommand("prcTblSeriesUpdate", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@SeriesId", series.SeriesId);
                cmd.Parameters.AddWithValue("@SeriesName", series.SeriesName);
                cmd.Parameters.AddWithValue("@SeriesType", series.SeriesType);
                cmd.Parameters.AddWithValue("@Year", series.Year);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }


    }
}
