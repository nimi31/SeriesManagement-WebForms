<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddSeries.aspx.cs" Inherits="SeriesManagement.AddSeries" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Series</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #74ebd5, #ACB6E5);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .card {
            background: #ffffff;
            width: 420px;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        .card h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2c3e50;
        }

        .input-box {
            width: 100%;
            padding: 12px;
            margin-bottom: 18px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .input-box:focus {
            outline: none;
            border-color: #3498db;
        }

        .btn-save {
            width: 100%;
            padding: 12px;
            background: #3498db;
            border: none;
            border-radius: 6px;
            color: white;
            font-size: 15px;
            cursor: pointer;
        }

        .btn-save:hover {
            background: #1abc9c;
        }

        .back-link {
            text-align: center;
            margin-top: 15px;
        }

        .back-link a {
            text-decoration: none;
            color: #555;
            font-size: 13px;
        }

        .back-link a:hover {
            color: #3498db;
            text-decoration: underline;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="card">
            <h2>Add / Update Series</h2>

            <asp:TextBox ID="txtSeriesName" runat="server"
                CssClass="input-box"
                Placeholder="Series Name" />

            <asp:TextBox ID="txtSeriesType" runat="server"
                CssClass="input-box"
                Placeholder="Series Type" />

            <asp:TextBox ID="txtYear" runat="server"
                CssClass="input-box"
                Placeholder="Year" />

            <asp:Button ID="btnSave" runat="server"
                Text="Save"
                CssClass="btn-save"
                OnClick="btnSave_Click" />

            <div class="back-link">
                <a href="ManageSeries.aspx">← Back to Manage Series</a>
            </div>
        </div>

    </form>
</body>
</html>
