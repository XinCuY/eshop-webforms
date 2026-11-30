using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

namespace eshop1._0
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            //if (txtName.Text == "123" && txtPwd.Text == "123456") {
            //    Response.Write("<script>alert('登陆成功！！！')</script>");
            //}

            string check = Request.Cookies["checkcode"].Value.ToString();//获取验证码
            if (check == txtCheck.Text)
            {

                //1、创建连接对象
                SqlConnection cn = new SqlConnection();
                cn.ConnectionString = ConfigurationManager.ConnectionStrings["Eshopconn"].ConnectionString;
                cn.Open();

                //2、创建命令对象
                SqlCommand cm = new SqlCommand();
                cm.Connection = cn;

                //通过命令对象sqlCommand 对数据库进行操作  ：从前端获取到用户输入的用户名和密码，去数据库查询是否存在，如果存在，登陆成功，如果不存在，则登录失败

                #region
                //存储sql语句
                cm.CommandText = string.Format("select * from member where LoginName='{0}' and LoginPwd='{1}'", txtName.Text, txtPwd.Text);


                //执行命令对象，返回数据阅读器
                SqlDataReader dr = cm.ExecuteReader();

                //Response.Write(dr.Read());

                if (dr.Read())
                {
                    int userid = Int32.Parse(dr["ID"].ToString());
                    Session.Timeout = 20;
                    Session["id"] = userid;
                    Session["username"] = txtName.Text;
                    Response.Write("<script>alert('" + Session["username"].ToString() + "')</script>");

                    string strsql = string.Format("update member set LoginTimes=LoginTimes+1 where Id={0}", userid);

                    if (DbManager.ExceSQL(strsql) == true)
                    {
                        Response.Write("<script>alert('更新成功！')</script>");
                        Response.Redirect("product1.aspx");
                    }
                    else
                        Response.Write("<script>alert('不成功！')</script>");
                    #region
                    #endregion
                }

                //    string username = dr["LoginName"].ToString();
                //    Response.Write("<script>alert('" + username + "登录成功！！！')</script>");
                //}
                else
                {
                    Response.Write("<script>alert('用户名或密码不正确！！！')</script>");
                }
                #endregion
                dr.Close();
                cn.Close();
            }
            else
                Response.Write("<script>alert('验证码不正确！')</script>");
        }
    }
}