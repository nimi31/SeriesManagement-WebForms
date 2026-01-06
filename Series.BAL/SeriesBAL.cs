using Series.DAL;
using Series.Entities;
using System.Data;

namespace Series.BAL
{
    public class SeriesBAL
    {
        SeriesDAL dal = new SeriesDAL();

        public void AddSeries(SeriesEntity series)
        {
            dal.InsertSeries(series);
        }
        public DataTable GetSeries(string name)
        {
            return dal.SearchSeries(name);
        }
        public void EditSeries(SeriesEntity series)
        {
            dal.UpdateSeries(series);
        }


    }
}
