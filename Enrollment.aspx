<%@ Page Title="Enrollment" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Enrollment.aspx.cs" Inherits="EDUQuiz.Enrollment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

     <!-- Join Class Modal -->
<div id="join-class-modal" class="modal-backdrop">
    <div class="modal-box bg-white rounded-lg shadow-xl p-8">
        <!-- Title -->
        <h2 class="text-xl font-semibold text-teal-700 border-b pb-4">Join Class</h2>

        <div class="py-6">
            <!-- Critical notification (maroon) -->
            <h3 class="text-lg font-medium text-[#800000]">Class code</h3>
            <p class="text-sm text-[#800000] mb-4">
                Ask your teacher for the class code, then enter it here.
            </p>

            <!-- ASP.NET TextBox -->
            <asp:TextBox ID="txtJoinClassCode" runat="server"
                CssClass="w-full p-2 border border-teal-300 rounded-md focus:outline-none focus:ring-2 focus:ring-teal-500"
                placeholder="Class code"></asp:TextBox>
            
            <!-- ASP.NET Label for join messages -->
            <asp:Label ID="lblJoinMessage" runat="server" CssClass="text-red-600 block mt-2" />
        </div>

        <!-- Action buttons -->
        <div class="flex justify-end space-x-4 mt-6">
            <button type="button" id="cancel-join"
                class="bg-teal-200 text-teal-700 font-bold py-2 px-4 rounded-full hover:bg-teal-300 transition-colors">
                Cancel
            </button>

            <!-- ASP.NET Button -->
            <asp:Button ID="btnJoinClass" runat="server" Text="Join"
                CssClass="bg-teal-600 text-white font-bold py-2 px-4 rounded-full hover:bg-teal-700 transition-colors"
                OnClick="btnJoinClass_Click" />
        </div>
    </div>
</div>
    <!-- Create Class Modal -->
    <div id="create-class-modal" class="modal-backdrop hidden fixed inset-0 bg-black bg-opacity-40 flex items-center justify-center z-50">
        <div class="modal-box bg-white rounded-lg shadow-xl p-8 w-96">
            <h2 class="text-xl font-semibold text-teal-700 border-b pb-4">Create Class</h2>

            <div class="py-6 space-y-4">
                <asp:TextBox ID="txtClassName" runat="server" CssClass="w-full p-2 border border-teal-300 rounded-md" placeholder="Class Name"></asp:TextBox>
                <asp:TextBox ID="txtSection" runat="server" CssClass="w-full p-2 border border-teal-300 rounded-md" placeholder="Section"></asp:TextBox>
                <asp:TextBox ID="txtSubject" runat="server" CssClass="w-full p-2 border border-teal-300 rounded-md" placeholder="Subject"></asp:TextBox>
                <asp:TextBox ID="txtDescription" runat="server" CssClass="w-full p-2 border border-teal-300 rounded-md" placeholder="Description"></asp:TextBox>
            </div>

            <div class="flex justify-end space-x-4 mt-6">
                <button type="button" id="cancel-create"
                    class="bg-teal-200 text-teal-700 font-bold py-2 px-4 rounded-full hover:bg-teal-300 transition-colors">
                    Cancel
                </button>

                <asp:Button ID="btnCreateClass" runat="server" Text="Create"
                    CssClass="bg-teal-600 text-white font-bold py-2 px-4 rounded-full hover:bg-teal-700 transition-colors"
                    OnClick="btnCreateClass_Click" />
            </div>
        </div>
    </div>

    <!-- Enrolled Classes Section -->
    <div class="min-h-screen bg-gray-100 p-6">
        <h1 class="text-2xl font-bold text-teal-700 mb-6">My Enrollments</h1>

        <asp:Label ID="lblNoEnrollments" runat="server"
                   Text="You are not enrolled in any classes yet."
                   CssClass="text-gray-500 italic mb-4 block"
                   Visible="false" />

        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
            <asp:Repeater ID="rptEnrollments" runat="server" OnItemCommand="rptEnrollments_ItemCommand">
                <ItemTemplate>
                    <div class="bg-white rounded-xl shadow-md hover:shadow-xl transition p-5 border-t-4 border-teal-600">
                        <h2 class="text-lg font-semibold text-teal-700 mb-2">
                            <%# Eval("ClassName") %>
                        </h2>
                        <p class="text-sm text-gray-600">
                            <%# Eval("Description") %>
                        </p>
                        <div class="mt-4 flex justify-between items-center">
                            <span class="text-xs text-teal-400">Joined: <%# Eval("JoinedAt", "{0:MMM dd, yyyy}") %></span>
                            <asp:Button ID="btnOpenEnrollment" runat="server" Text="Open"
                                CssClass="text-sm text-white bg-teal-600 px-3 py-1 rounded-full hover:bg-teal-700 transition"
                                CommandName="OpenEnrolledClass"
                                CommandArgument='<%# Eval("ClassId") %>' />
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>

    <!-- Script for modal toggle -->
    <script>
        const joinClassLink = document.getElementById('join-class-link');
        const createClassLink = document.getElementById('create-class-link');
        const joinClassModal = document.getElementById('join-class-modal');
        const createClassModal = document.getElementById('create-class-modal');
        const cancelJoinButton = document.getElementById('cancel-join');
        const cancelCreateButton = document.getElementById('cancel-create');

        // Open modals
        joinClassLink.addEventListener('click', e => {
            e.preventDefault();
            joinClassModal.style.display = 'flex';
            setTimeout(() => joinClassModal.classList.add('show'), 10);
        });

        createClassLink.addEventListener('click', e => {
            e.preventDefault();
            createClassModal.style.display = 'flex';
            setTimeout(() => createClassModal.classList.add('show'), 10);
        });

        // Close modals
        cancelJoinButton.addEventListener('click', () => {
            joinClassModal.classList.remove('show');
            setTimeout(() => joinClassModal.style.display = 'none', 200);
        });

        cancelCreateButton.addEventListener('click', () => {
            createClassModal.classList.remove('show');
            setTimeout(() => createClassModal.style.display = 'none', 200);
        });

        // Click outside to close
        joinClassModal.addEventListener('click', e => {
            if (e.target === joinClassModal) {
                joinClassModal.classList.remove('show');
                setTimeout(() => joinClassModal.style.display = 'none', 200);
            }
        });

        createClassModal.addEventListener('click', e => {
            if (e.target === createClassModal) {
                createClassModal.classList.remove('show');
                setTimeout(() => createClassModal.style.display = 'none', 200);
            }
        });
    </script>
</asp:Content>
