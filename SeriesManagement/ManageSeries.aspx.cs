using System;
using Series.BAL;

namespace SeriesManagement
{
    public partial class ManageSeries : System.Web.UI.Page
    {
        SeriesBAL bal = new SeriesBAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindData();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindData();
        }

        private void BindData()
        {
            rptSeries.DataSource = bal.GetSeries(txtSearch.Text);
            rptSeries.DataBind();
        }
    }
}
