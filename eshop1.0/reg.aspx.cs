using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace eshop1._0
{
    public partial class reg : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegist_Click(object sender, EventArgs e)
        {
            //string str = "注册地信息为<br/>";
            //str += "用户账号："+txtUser.Text +"<br/>";
            //str += "出生年月：" + txtBirth.Text  + "<br/>";
            //str += "联系地址：" + txtAddress.Text +"<br/>";
            //str += "联系电话：" + txtTel.Text +"<br/>";
            //str += "电子邮箱：" + txtEmail.Text+"<br/>";
            //str += "邮政编码：" + txtPost.Text +"<br/>";
            //str += "性别：" + rdoSex.SelectedValue+"<br/>";
            //str += "学历：" +ddlEducation.SelectedValue +"<br/>";
            //string strA = "您的关注类型为：";
            ////获取复选框的值
            //for (int i = 0; i < cblAttention.Items.Count; i++) { 
            //    //获取多选列表款中选中的项
            //    if (cblAttention.Items[i].Selected) {
            //        strA += cblAttention.Items[i].Text + " ";
            //    }
            //}
            //str += strA;
            //Response.Write("<script>alert('"+str+"')</script>");

            #region     
            //1.检测用户名是否已经存在
            string strsql = string.Format("select * from member where LoginName='{0}'", txtUser.Text);
            SqlDataReader myread = DbManager.ExceRead(strsql);
            //执行命令对象；用户是否存在
            if (myread.Read())
            {
                //1.如果存在，则不能注册成功
                Response.Write("<script>alert('该用户名已存在，请重新输入!')</script>");
            }
            #endregion
            else
            {
                #region
                //1、获取前端输入的信息
                string username = txtUser.Text;
                string pwd = txtRpwd.Text;
                string sex = rdoSex.SelectedItem.ToString();
                string bitth = txtBirth.Text;
                string educate = ddlEducation.SelectedItem.Text;
                string address = txtAddress.Text;
                string zip = txtPost.Text;
                string tel = txtTel.Text;
                string email = txtEmail.Text;

                string regdate = DateTime.Now.ToShortDateString();

                //2、添加到数据库

                //注册的sql语句
                strsql = string.Format("insert into member values(0,'{0}','{1}','{2}','{3}','{4}','{5}','{6}','{7}','{8}','{9}','',0,'')", username, pwd, sex, bitth, educate, tel, address, zip, email, regdate);
                
                ////获取链接对象
                //SqlConnection cn = new SqlConnection();
                //cn.ConnectionString = ConfigurationManager.ConnectionStrings["Eshopconn"].ConnectionString;
                //cn.Open();

                ////创建命令对象，执行sql语句
                //SqlCommand cmd = new SqlCommand();
                //cmd.Connection = cn;
                //cmd.CommandText = sql;

                ////通过命令对象，执行操作

                if (DbManager.ExceSQL(strsql))
                {
                    Response.Write("<script>alert('注册成功!')</script>");
                #endregion
                }
            }
        }
    }
}