<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Figuras_de_ASP.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:SqlDataSource runat="server" ID="sdsListBoxProduct"
                ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
                SelectCommand="SELECT ProductID, Product FROM Product ORDER BY Product;">
            </asp:SqlDataSource>

            <br />

            <asp:Label runat="server" Text="Producto" Font-Bold="true" /><br />

            <asp:ListBox runat="server" ID="lstProduct"
                DataSourceID="sdsListBoxProduct" 
                DataTextField="Product"
                DataValueField="ProductID" 
                Rows="7" 
                Width="404px" />
            <br />
            -----------------------------------------------------------------------------------------<br />
            </div>

        <div>
            <h2>Seleccione una Categoría</h2>
            
            <asp:SqlDataSource runat="server" ID="sdsDropDownListCategory"
                ConnectionString="<%$ ConnectionStrings:SportsPlay %>" 
                SelectCommand="SELECT CategoryID, Category FROM Category ORDER BY Category;">
            </asp:SqlDataSource>

            <asp:SqlDataSource runat="server" ID="sdsListViewProduct"
                ConnectionString="<%$ ConnectionStrings:SportsPlay %>" 
                SelectCommand="SELECT ProductID, Product FROM Product WHERE CategoryID = @CategoryID ORDER BY Product;">
                <SelectParameters>
                    <asp:ControlParameter ControlID="ddlCategory" 
                        Direction="Input" 
                        Name="CategoryID" 
                        PropertyName="SelectedValue" 
                        Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:Label runat="server" Text="Categoría" AssociatedControlID="ddlCategory" />
            <asp:DropDownList runat="server" ID="ddlCategory" 
                AutoPostBack="true" 
                DataSourceID="sdsDropDownListCategory" 
                DataTextField="Category" 
                DataValueField="CategoryID" 
                Width="250px" />
            
            <br /><br />

            <asp:Label runat="server" Text="Productos Disponibles" AssociatedControlID="lvProduct" />
            
            <asp:ListView runat="server" ID="lvProduct" 
                DataSourceID="sdsListViewProduct">
                
                <LayoutTemplate>
                    <div class="product-list">
                        <asp:PlaceHolder runat="server" ID="itemPlaceHolder" />
                    </div>
                </LayoutTemplate>
                
                <ItemTemplate>
                    <div class="product-item">
                        <asp:Label runat="server" Text='<%# Eval("Product") %>' />
                    </div>
                </ItemTemplate>
                
                <AlternatingItemTemplate>
                    <div class="product-item" style="background-color: #f9f9f9;">
                        <asp:Label runat="server" Text='<%# Eval("Product") %>' />
                    </div>
                </AlternatingItemTemplate>
                
                <EmptyDataTemplate>
                    <div class="product-list" style="color: #999;">
                        No hay productos disponibles en esta categoría.
                    </div>
                </EmptyDataTemplate>
            </asp:ListView>



           <div>
               <asp:SqlDataSource runat="server" ID="SqlDataSource1"
        ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
        SelectCommand="SELECT ProductID, Product
        FROM Product
        WHERE Product LIKE '%' + @Product + '%'
        ORDER BY Product;">
        <SelectParameters>
            <asp:ControlParameter ControlID="txtProduct" Direction="Input"
                Name="Product" PropertyName="Text" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>

               ------------------------------------------------------------------------------------<br />

    <asp:Label runat="server" Text="Product" />  
    <asp:TextBox runat="server" ID="txtProduct" />  
    <asp:Button runat="server" ID="btnFilter" Text="Filter" />  
    <br />
    <br />
    
    <asp:ListBox runat="server" ID="libProduct"
        DataSourceID="SqlDataSource1" DataTextField="Product"
        DataValueField="ProductID" Rows="7" />
</div>



            <div>
                ------------------------------------------------------------------------------------------------<br />
                <asp:SqlDataSource runat="server" ID="SqlDataSource2"
    ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
    SelectCommand="SELECT ProductID, Product
    FROM Product
    WHERE CategoryID = @CategoryID
    ORDER BY Product;">

    <SelectParameters>
        <asp:SessionParameter Direction="Input" Name="CategoryID"
            SessionField="intCategoryID" Type="Int32" />
    </SelectParameters>
</asp:SqlDataSource>

<asp:Label runat="server" Text="Product" /><br />
<asp:ListBox runat="server" ID="ListBox1"
    DataSourceID="sdsListBoxProduct" DataTextField="Product"
    DataValueField="ProductID" Rows="7" />
            </div>
        </div>
    </form>
</body>
</html>
