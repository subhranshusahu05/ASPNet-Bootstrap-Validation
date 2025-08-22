<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="WebApplication2.WebForm1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Registration Form</title>

    <!-- Bootstrap CSS start-->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" 
          rel="stylesheet" 
          integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" 
          crossorigin="anonymous" />
    <!-- Bootstrap CSS end-->
</head>
<body  style="background-color: lightblue;" >
    <form id="form1" runat="server"  >
        <div class="container-fluid bg-dark text-white p-5 mt-5 rounded text-white w-50  ">
            <h2 class="d-flex justify-content-center "> Registation Form</h2>
           <hr /> 

            <div class=" m-3 d-flex justify-content-between  ">
                <asp:TextBox ID="firstnametxt" runat="server" BackColor="White" ForeColor="Black"  placeholder="Enter your first name" width="45%"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please enter your first name" BackColor="#FF3300" ControlToValidate="firstnametxt" SetFocusOnError="True"></asp:RequiredFieldValidator>

                <asp:TextBox ID="lastnametxt" runat="server" BackColor="White" ForeColor="Black"  placeholder="Enter your last name" Width="45%"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="please Enter last Name" BackColor="#FF3300" ControlToValidate="lastnametxt" Display="Dynamic"></asp:RequiredFieldValidator>
            

            </div>

            <div class="m-3 ">
                <asp:TextBox ID="emailtxt" runat="server" BackColor="White" ForeColor="Black" placeholder="Enter your email" Width="100%"></asp:TextBox>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="please Enter proper Email" BackColor="#FF3300" ControlToValidate="emailtxt" ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"></asp:RegularExpressionValidator>
            </div>

            <div class=" m-3 d-flex justify-content-between ">
                <asp:TextBox ID="TextBox1" runat="server" placeholder="password"></asp:TextBox>
                <br />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter password" BackColor="#FF3300" ControlToValidate="TextBox1"></asp:RequiredFieldValidator>
                




                <asp:TextBox ID="TextBox2" runat="server" placeholder="conform password"></asp:TextBox>
                <br />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Enter conform password" BackColor="#FF3300" ControlToValidate="TextBox2"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="CompareValidator1" runat="server" ErrorMessage="password should be  same" BackColor="#FF3300" ControlToCompare="TextBox1" ControlToValidate="TextBox2" Display="Dynamic"></asp:CompareValidator>

            </div>
            <div>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Password must contain: Min 8 characters atleast 1 Alphabet and 1 Number " BackColor="#FF3300" ControlToValidate="TextBox1" Display="Dynamic" ValidationExpression="(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$"></asp:RegularExpressionValidator>
            </div>

            <div class="m-3 ">
                <asp:Button ID="Button1" runat="server" Text="Submit" CssClass="btn btn-primary" Width="100%" />

            </div>

          

         
         
        </div>
    </form>

    <!--  Bootstrap JS (bundle includes Popper) start -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" 
            integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" 
            crossorigin="anonymous"></script>
    <!--  Bootstrap JS (bundle includes Popper) end -->
</body>
</html>
