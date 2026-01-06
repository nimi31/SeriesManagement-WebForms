<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageSeries.aspx.cs"
    Inherits="SeriesManagement.ManageSeries" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Manage Series</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: #eef2f7;
        }

        .container {
            width: 85%;
            margin: 50px auto;
        }

        .card {
            background: #ffffff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.12);
        }

        .title {
            text-align: center;
            font-size: 24px;
            color: #2c3e50;
            margin-bottom: 25px;
        }

        .search-box {
            display: flex;
            justify-content: center;
            margin-bottom: 25px;
        }

        .search-input {
            width: 320px;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
            margin-right: 10px;
        }

        .search-input:focus {
            outline: none;
            border-color: #3498db;
        }

        .btn-search {
            padding: 10px 20px;
            background: #3498db;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
        }

        .btn-search:hover {
            background: #1abc9c;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #2c3e50;
            color: white;
            padding: 12px;
            text-align: left;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #e0e0e0;
        }

        tr:hover {
            background: #f5f7fa;
        }

        a {
            color: #2980b9;
            text-decoration: none;
            font-weight: 500;
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>
    <form runat="server">

        <div class="container">
            <div class="card">

                <div class="title">Manage Series</div>

                <div class="search-box">
                    <asp:TextBox ID="txtSearch" runat="server"
                        CssClass="search-input"
                        Placeholder="Search by Series Name" />

                    <asp:Button ID="btnSearch" runat="server"
                        Text="Search"
                        CssClass="btn-search"
                        OnClick="btnSearch_Click" />
                </div>

                <asp:Repeater ID="rptSeries" runat="server">
                    <HeaderTemplate>
                        <table>
                            <tr>
                                <th>Series Name</th>
                                <th>Series Type</th>
                                <th>Year</th>
                            </tr>
                    </HeaderTemplate>

                    <ItemTemplate>
                        <tr>
                            <td>
                                <a href='AddSeries.aspx?Mode=E&Id=<%# Eval("SeriesId") %>'>
                                    <%# Eval("SeriesName") %>
                                </a>
                            </td>
                            <td><%# Eval("SeriesType") %></td>
                            <td><%# Eval("Year") %></td>
                        </tr>
                    </ItemTemplate>

                    <FooterTemplate>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>

            </div>
        </div>

    </form>
</body>
</html>
