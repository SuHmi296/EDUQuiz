<%@ Page Title="Class Details" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="StudentOpenclass.aspx.cs" Inherits="EDUQuiz.StudentOpenclass" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<div class="min-h-screen bg-gray-50 font-sans text-gray-800 antialiased py-8">
    <div class="container mx-auto px-4">

        <!-- Class Header -->
        <div class="bg-gradient-to-r from-teal-600 to-teal-400 text-white p-8 rounded-2xl shadow-2xl flex flex-col md:flex-row items-center space-y-6 md:space-y-0 md:space-x-8 mb-8">
            <div class="w-28 h-28 bg-white rounded-full shadow-lg flex items-center justify-center text-teal-700 font-bold text-xl">
                EDU
            </div>

            <div class="text-center md:text-left">
               
                <h1 id="lblClassName" runat="server" class="text-3xl lg:text-4xl font-extrabold tracking-tight"></h1>
<p id="lblClassDescription" runat="server" class="text-xl lg:text-2xl opacity-90 mt-2"></p>

                    

            </div>
        </div>

        <!-- Tabs -->
        <div class="mb-8">
            <div class="border-b border-gray-200">
                <nav class="-mb-px flex space-x-6" aria-label="Tabs">
                    <a href="#" class="tab-link active-tab group inline-flex items-center py-4 px-1 border-b-2 font-medium text-lg" data-tab="stream">
                        Stream
                    </a>
                    <a href="#" class="tab-link inactive-tab group inline-flex items-center py-4 px-1 border-b-2 font-medium text-lg" data-tab="classwork">
                        Classwork
                    </a>
                    <a href="#" class="tab-link inactive-tab group inline-flex items-center py-4 px-1 border-b-2 font-medium text-lg" data-tab="people">
                        People
                    </a>
                </nav>
            </div>
        </div>

        <!-- Stream Tab -->
        <div id="tab-stream" class="tab-content active">
            <div class="flex flex-col gap-6">

                <!-- Quizzes List -->
                <asp:Repeater ID="rptQuizzes" runat="server" OnItemCommand="rptQuizzes_ItemCommand">
                    <HeaderTemplate>
                        <div class="space-y-4">
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="p-4 border border-teal-300 rounded-lg shadow-sm bg-gray-50 flex justify-between items-center">
                            <div>
                                <h4 class="text-lg font-bold text-teal-700"><%# Eval("title") %></h4>
                                <p class="text-sm text-gray-600"><%# Eval("description") %></p>
                                <p class="text-sm text-gray-500">Deadline: <%# Eval("deadline", "{0:yyyy-MM-dd}") %></p>
                            </div>

                             <asp:HyperLink ID="hlTakeQuiz" runat="server"
                                NavigateUrl='<%# Eval("quiz_id", "TakeQuiz.aspx?id={0}") %>'
                                CssClass="bg-teal-600 hover:bg-teal-700 text-white font-medium px-4 py-2 rounded shadow-md transition">
                                Take Quiz
                            </asp:HyperLink>
                        </div>
                    </ItemTemplate>

                    <FooterTemplate>
                        </div>
                    </FooterTemplate>
                </asp:Repeater>

                <asp:Label ID="lblNoQuizzes" runat="server" CssClass="text-gray-600 mt-6 block" Visible="false"
                           Text="No quizzes available in this class yet." />
            </div>
        </div>

    </div>
</div>

<script type="text/javascript">
    document.addEventListener('DOMContentLoaded', function () {
        const tabs = document.querySelectorAll('.tab-link');
        const tabContents = document.querySelectorAll('.tab-content');

        tabs.forEach(tab => {
            tab.addEventListener('click', function (e) {
                e.preventDefault();
                tabs.forEach(t => t.classList.remove('active-tab'));
                tabContents.forEach(c => c.classList.remove('active'));
                this.classList.add('active-tab');
                document.getElementById('tab-' + this.dataset.tab).classList.add('active');
            });
        });
    });
</script>
</asp:Content>
