<%@ Page Title="Take Quiz" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="StudentQuiz.aspx.cs" Inherits="EDUQuiz.StudentQuiz" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="bg-white p-8 rounded-xl shadow-lg w-full max-w-3xl mx-auto border-t-8 border-teal-700">
        <h2 class="text-3xl font-bold mb-6 text-teal-700 text-center">Take Quiz</h2>

        <asp:Label ID="lblQuizTitle" runat="server" CssClass="text-2xl font-semibold text-teal-700 mb-4 block text-center" />

        <asp:Label ID="lblQuizDescription" runat="server" CssClass="text-teal-700 mb-6 block text-center" />

        <asp:Panel ID="pnlQuestions" runat="server" />

        <div class="flex justify-center mt-6">
            <asp:Button ID="btnSubmitQuiz" runat="server" Text="Submit Quiz"
                        CssClass="bg-teal-700 hover:bg-teal-600 text-white font-semibold px-6 py-2 rounded shadow-md"
                        OnClick="btnSubmitQuiz_Click" />
        </div>

        <div class="mt-4">
            <asp:Label ID="lblMessage" runat="server" CssClass="text-teal-700 font-medium" />
        </div>
    </div>
</asp:Content>
