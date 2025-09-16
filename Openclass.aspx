<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="Openclass.aspx.cs" 
    Inherits="EDUQuiz.Openclass" %>


<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
.tab-content { display: none; }
.tab-content.active { display: block; }
</style>

<div class="min-h-screen bg-gray-50 font-sans text-gray-800 antialiased py-8">
    <div class="container mx-auto px-4">

        <!-- Class Header -->
        <div class="bg-gradient-to-r from-teal-600 to-teal-400 text-white p-8 rounded-2xl shadow-2xl flex flex-col md:flex-row items-center space-y-6 md:space-y-0 md:space-x-8 mb-8">
            <img id="imgClass" runat="server" src="https://placehold.co/120x120/ffffff/3B82F6?text=EDU" 
                 alt="Class Image" class="w-28 h-28 object-cover rounded-full shadow-lg border-4 border-white" />
            <div class="text-center md:text-left">
                <h1 id="lblClassName" runat="server" class="text-3xl lg:text-4xl font-extrabold tracking-tight"></h1>
                <p id="lblClassSection" runat="server" class="text-xl lg:text-2xl opacity-90 mt-2"></p>
            </div>
        </div>

        <!-- Tabs -->
        <div class="mb-8">
            <div class="border-b border-gray-200">
                <nav id="tabs" class="-mb-px flex space-x-6" aria-label="Tabs">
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
            <div class="flex flex-col md:flex-row gap-8">
                
                <!-- Left Panel: Class Code -->
                <div class="w-full md:w-1/4">
                    <div class="bg-white p-6 rounded-2xl shadow-lg">
                        <h4>CLASS CODE</h4>
                        <asp:Panel ID="pnlInput" runat="server" Visible="true">
                            <asp:TextBox ID="txtClassCode" runat="server" CssClass="border rounded-lg p-2 w-full" Placeholder="Enter class code"></asp:TextBox>
                            <asp:Button ID="btnSubmitCode" runat="server" Text="Submit" CssClass="mt-2 bg-teal-600 text-white px-4 py-2 rounded-lg" OnClick="btnSubmitCode_Click" />
                        </asp:Panel>

                        <asp:Panel ID="pnlDisplay" runat="server" Visible="false">
                            <asp:Label ID="lblClassCode" runat="server" CssClass="font-bold text-lg text-gray-800"></asp:Label>
                            <br />
                            <asp:Button ID="btnChangeCode" runat="server" Text="Change Code" CssClass="mt-2 bg-teal-600 text-white px-4 py-2 rounded-lg" OnClick="btnChangeCode_Click" />
                        </asp:Panel>
                    </div>
                </div>

                <!-- Right Panel: Announcements and Create Quiz -->
                <div class="w-full md:w-3/4">

                    <!-- Announcements -->
                    <div class="bg-white p-6 rounded-2xl shadow-lg mb-8">
                        <asp:TextBox ID="txtAnnouncement" runat="server" CssClass="w-full p-4 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 transition-colors placeholder:text-gray-400" TextMode="MultiLine" Rows="3" Placeholder="Announce something to your class..."></asp:TextBox>
                        <div class="flex justify-end mt-4">
                            <asp:Button ID="btnPostAnnouncement" runat="server" Text="Post Announcement" CssClass="px-6 py-3 bg-teal-600 text-white font-semibold rounded-full shadow-md hover:bg-teal-700 transition-transform transform hover:scale-105 focus:outline-none focus:ring-2 focus:ring-teal-500 focus:ring-offset-2" OnClick="btnPostAnnouncement_Click" />
                        </div>
                    </div>

                    <!-- Create Quiz -->
                    <div class="bg-white p-6 rounded-2xl shadow-lg mb-8">
                        <h3 class="text-xl text-teal-700 font-bold mb-4">Create Quiz</h3>
                        <div class="flex justify-start mb-4">
                            <!-- Button redirects to CreateQuiz.aspx -->
                            <asp:Button ID="btnCreateQuiz" runat="server" 
                                Text="Create Quiz" 
                                CssClass="w-full md:w-auto px-6 py-3 bg-teal-600 text-white font-semibold rounded-full shadow-md hover:bg-teal-700 transition-transform transform hover:scale-105 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2" 
                                OnClick="btnCreateQuiz_Click" />
                        </div>
                    </div>

                    <!-- Take Quiz Button Box -->
                    <div class="bg-white p-6 rounded-2xl shadow-lg mb-8">
                        <h3 class="text-xl text-teal-700 font-bold mb-4">View All Quizzes</h3>
                        <div class="flex justify-start mb-4">
                            <asp:Button ID="btnViewQuiz" runat="server" Text="View"
                            CssClass="w-full md:w-auto px-6 py-3 bg-teal-600 text-white font-semibold rounded-full shadow-md hover:bg-teal-700 transition-transform transform hover:scale-105 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2"
                            OnClick="btnViewQuiz_Click" />

                        </div>
                    </div>


                    <!-- Stream Panel (dynamic announcements) -->
                    <asp:Panel ID="pnlStream" runat="server"></asp:Panel>
                </div>

            </div>
        </div>

        <!-- Classwork Tab -->
        <div id="tab-classwork" class="tab-content">
            <div class="bg-white p-6 rounded-2xl shadow-lg">
                <h2 class="text-2xl font-bold mb-4">Classwork</h2>
                <p class="text-gray-500">Assignments and materials will be listed here.</p>
            </div>
        </div>

        <!-- People Tab -->
        <div id="tab-people" class="tab-content">
            <div class="bg-white p-6 rounded-2xl shadow-lg">
                <h2 class="text-2xl font-bold mb-4">People</h2>
                <p class="text-gray-500">Teachers and students will be listed here.</p>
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
