<%@ Page Title="Create Quiz" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="CreateQuiz.aspx.cs" Inherits="EDUQuiz.CreateQuiz" %>



<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="bg-white p-8 rounded-xl shadow-lg w-full max-w-3xl mx-auto border-t-8 border-teal-700">
        <h2 class="text-3xl font-bold mb-6 text-teal-700 text-center">Create Quiz</h2>

        <!-- Quiz Title -->
        <div class="mb-4">
            <asp:Label runat="server" AssociatedControlID="txtTitle" Text="Quiz Title:" 
                       CssClass="block text-teal-700 font-semibold mb-2" />
            <asp:TextBox ID="txtTitle" runat="server" 
                         CssClass="border border-teal-400 rounded w-full py-2 px-3 text-teal-800 focus:outline-none focus:ring-2 focus:ring-teal-700" />
        </div>

        <!-- Quiz Description -->
        <div class="mb-4">
            <asp:Label runat="server" AssociatedControlID="txtDescription" Text="Quiz Description:" 
                       CssClass="block text-teal-700 font-semibold mb-2" />
            <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="3"
                         CssClass="border border-teal-400 rounded w-full py-2 px-3 text-teal-800 focus:outline-none focus:ring-2 focus:ring-teal-700"
                         placeholder="Enter quiz description..." />
        </div>

        <!-- Quiz Deadline -->
        <div class="mb-6">
            <asp:Label runat="server" AssociatedControlID="txtDeadline" Text="Deadline:" 
                       CssClass="block text-teal-700 font-semibold mb-2" />
            <asp:TextBox ID="txtDeadline" runat="server" TextMode="Date"
                         CssClass="border border-teal-400 rounded w-full py-2 px-3 text-teal-800 focus:outline-none focus:ring-2 focus:ring-teal-700" />
        </div>

        <!-- Question -->
        <div class="mb-4">
            <asp:Label runat="server" AssociatedControlID="txtQuestion" Text="Question:" 
                       CssClass="block text-teal-700 font-semibold mb-2" />
            <asp:TextBox ID="txtQuestion" runat="server" TextMode="MultiLine" Rows="3"
                         CssClass="border border-teal-400 rounded w-full py-2 px-3 text-teal-800 focus:outline-none focus:ring-2 focus:ring-teal-700" />
        </div>

        <!-- Options -->
        <div class="mb-6">
            <p class="text-teal-700 font-semibold mb-3">Options:</p>
            <div class="grid grid-cols-2 gap-4">
                <div class="flex items-center space-x-2 bg-white border border-teal-400 rounded-lg px-3 py-2 shadow-sm">
                    <span class="font-bold text-teal-700">A.</span>
                    <asp:TextBox ID="txtOptionA" runat="server"
                                 CssClass="w-full border-0 bg-transparent focus:outline-none text-teal-800"
                                 placeholder="Enter option A..." />
                </div>
                <div class="flex items-center space-x-2 bg-white border border-teal-400 rounded-lg px-3 py-2 shadow-sm">
                    <span class="font-bold text-teal-700">B.</span>
                    <asp:TextBox ID="txtOptionB" runat="server"
                                 CssClass="w-full border-0 bg-transparent focus:outline-none text-teal-800"
                                 placeholder="Enter option B..." />
                </div>
                <div class="flex items-center space-x-2 bg-white border border-teal-400 rounded-lg px-3 py-2 shadow-sm">
                    <span class="font-bold text-teal-700">C.</span>
                    <asp:TextBox ID="txtOptionC" runat="server"
                                 CssClass="w-full border-0 bg-transparent focus:outline-none text-teal-800"
                                 placeholder="Enter option C..." />
                </div>
                <div class="flex items-center space-x-2 bg-white border border-teal-400 rounded-lg px-3 py-2 shadow-sm">
                    <span class="font-bold text-teal-700">D.</span>
                    <asp:TextBox ID="txtOptionD" runat="server"
                                 CssClass="w-full border-0 bg-transparent focus:outline-none text-teal-800"
                                 placeholder="Enter option D..." />
                </div>
            </div>
        </div>

        <!-- Correct Answer -->
        <div class="mb-6">
            <asp:Label runat="server" AssociatedControlID="ddlAnswer" Text="Correct Answer:" 
                       CssClass="block text-teal-700 font-semibold mb-2" />
            <asp:DropDownList ID="ddlAnswer" runat="server"
                              CssClass="border border-teal-400 rounded w-full py-2 px-3 text-teal-800 focus:outline-none focus:ring-2 focus:ring-teal-700">
                <asp:ListItem>A</asp:ListItem>
                <asp:ListItem>B</asp:ListItem>
                <asp:ListItem>C</asp:ListItem>
                <asp:ListItem>D</asp:ListItem>
            </asp:DropDownList>
        </div>

        <!-- Buttons -->
        <div class="flex space-x-4 mb-6">
            <asp:Button ID="btnAddQuestion" runat="server" Text="Add Question"
                        CssClass="bg-teal-600 hover:bg-teal-700 text-teal font-semibold px-6 py-2 rounded shadow-md transition duration-200"
                        OnClick="btnAddQuestion_Click" />
            <asp:Button ID="btnFinishQuiz" runat="server" Text="Finish Quiz"
                        CssClass="bg-teal-600 hover:bg-teal-700 text-teal font-semibold px-6 py-2 rounded shadow-md transition duration-200"
                        OnClick="btnFinishQuiz_Click" />
           <!-- Back to Class Button -->
       <!--<asp:Button ID="ButtonToBack" runat="server" Text="Back To class"
            CssClass="bg-teal-600 hover:bg-teal-700 text-white font-semibold px-6 py-2 rounded shadow-md transition duration-200 ml-3"
            OnClick="ButtonToBack_Click" />
-->
        </div>

        <!-- Messages -->
        <div class="mt-4">
            <asp:Label ID="lblMessage" runat="server" CssClass="text-sm text-teal-700 font-medium" />
        </div>

        <!-- Questions Grid -->
        <asp:GridView ID="gvQuestions" runat="server" AutoGenerateColumns="false"
                      CssClass="mt-6 w-full text-sm text-left text-teal-700 border border-teal-400 rounded-lg">
            <Columns>
                <asp:BoundField DataField="Question" HeaderText="Question" />
                <asp:BoundField DataField="OptionA" HeaderText="A" />
                <asp:BoundField DataField="OptionB" HeaderText="B" />
                <asp:BoundField DataField="OptionC" HeaderText="C" />
                <asp:BoundField DataField="OptionD" HeaderText="D" />
                <asp:BoundField DataField="CorrectAnswer" HeaderText="Answer" />
            </Columns>
        </asp:GridView>
    </div>

</asp:Content>
