<%@ Page Title="View Quizzes" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="ViewQuiz.aspx.cs" Inherits="EDUQuiz.ViewQuiz" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<div class="min-h-screen bg-gray-50 font-sans text-gray-800 antialiased py-8">
    <div class="container mx-auto px-4">

        <h1 class="text-3xl font-bold text-teal-700 mb-6">Quizzes</h1>

        <asp:Repeater ID="rptQuizzes" runat="server">
            <ItemTemplate>
                <div class="bg-white p-6 rounded-2xl shadow-lg mb-4 border-l-4 border-teal-600">
                    <h3 class="text-xl font-bold text-teal-700"><%# Eval("title") %></h3>
                    <p class="mt-2"><%# Eval("description") %></p>
                    <p class="text-sm text-gray-500 mt-2">Due: <%# Eval("deadline", "{0:yyyy-MM-dd}") %></p>
                    <asp:Button ID="btnTakeQuiz" runat="server" Text="Take Quiz"
                        CommandName="TakeQuiz" CommandArgument='<%# Eval("quiz_id") %>'
                        CssClass="mt-3 px-4 py-2 bg-teal-600 text-white rounded-lg hover:bg-teal-700 transition-transform transform hover:scale-105"
                        OnCommand="btnTakeQuiz_Command" />
                </div>
            </ItemTemplate>
        </asp:Repeater>

    </div>
</div>

</asp:Content>
