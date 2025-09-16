<%@ Page Title="Take Quiz" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="TakeQuiz.aspx.cs" Inherits="EDUQuiz.TakeQuiz" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<div class="min-h-screen bg-gray-50 font-sans text-gray-800 antialiased py-8">
    <div class="container mx-auto px-4">

        <h1 class="text-3xl font-bold text-teal-700 mb-2">
            <asp:Label ID="lblQuizTitle" runat="server"></asp:Label>
        </h1>

        <div class="mb-6 block">
            <asp:Literal ID="litQuizDescription" runat="server"></asp:Literal>
        </div>

        <!-- Questions Repeater -->
        <asp:Repeater ID="rptQuestions" runat="server" OnItemDataBound="rptQuestions_ItemDataBound">
            <ItemTemplate>
                <div class="mb-6 border-b pb-4">
                    <p class="font-semibold mb-2">
                        <%# Container.ItemIndex + 1 %>. <%# Eval("QuestionText") %>
                    </p>
                    <asp:RadioButtonList ID="rblOptions" runat="server" RepeatDirection="Vertical"></asp:RadioButtonList>
                    <asp:HiddenField ID="hfQuestionID" runat="server" Value='<%# Eval("QuestionID") %>' />
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Button ID="btnSubmit" runat="server" Text="Submit Quiz" CssClass="px-4 py-2 bg-teal-600 text-white rounded-lg" OnClick="btnSubmit_Click" />

        <asp:Panel ID="pnlResult" runat="server" Visible="false" CssClass="mt-6 p-4 bg-green-100 rounded-lg">
        <asp:Label ID="lblScore" runat="server" CssClass="text-xl font-bold"></asp:Label>
        </asp:Panel>

    </div>
</div>

</asp:Content>
