using System;
using Series.BAL;
using Series.Entities;

namespace SeriesManagement
{
    public partial class AddSeries : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["Mode"] == "E")
                {
                    int id = int.Parse(Request.QueryString["Id"]);
                    // TODO: fetch by id and fill textboxes
                    // (optional now; can be explained in interview)
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            SeriesBAL bal = new SeriesBAL();
            SeriesEntity obj = new SeriesEntity
            {
                SeriesName = txtSeriesName.Text,
                SeriesType = txtSeriesType.Text,
                Year = int.Parse(txtYear.Text)
            };

            if (Request.QueryString["Mode"] == "E")
            {
                obj.SeriesId = int.Parse(Request.QueryString["Id"]);
                bal.EditSeries(obj);
            }
            else
            {
                bal.AddSeries(obj);
            }
        }
    }
}
