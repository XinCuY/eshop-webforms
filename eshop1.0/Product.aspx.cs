using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace eshop1._0
{
    public partial class Product : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            //根据用户输入的内容重新设置SQL语句
            string strsql = string.Format("select * from merchandisc where MerName like '%{0}%'", txtSearch.Text);
            SqlDataSource1.SelectCommand = strsql;
            GridView1.DataBind();   //重新绑定数据
        }
    }
}
