<%@ Page Title="Classes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Classes.aspx.cs" Inherits="EDUQuiz.Classes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">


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
        </div>

        <!-- Action buttons -->
        <div class="flex justify-end space-x-4 mt-6">
            <button type="button" id="cancel-join"
                class="bg-gray-200 text-gray-700 font-bold py-2 px-4 rounded-full hover:bg-gray-300 transition-colors">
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
    <div id="create-class-modal" class="modal-backdrop"> <div class="modal-box bg-white rounded-lg shadow-xl p-8"> <!-- Title --> <h2 class="text-xl font-semibold text-teal-700 border-b pb-4">Create Class</h2> <div class="py-6 space-y-6"> <!-- Class Name (Required) --> <div> <label class="text-teal-700 text-sm font-medium">Class name*</label> <asp:TextBox ID="txtClassName" runat="server" CssClass="w-full p-2 border-b text-teal-700 border-gray-300 focus:outline-none focus:border-teal-500"></asp:TextBox> <p class="text-xs text-[#800000] mt-1">*Required</p> </div> <!-- Section --> <div> <label class="text-teal-700 text-sm font-medium">Section</label> <asp:TextBox ID="txtSection" runat="server" CssClass="w-full p-2 border-b text-teal-700 border-gray-300 focus:outline-none focus:border-teal-500"></asp:TextBox> </div> <!-- Subject --> <div> <label class="text-teal-700 text-sm font-medium">Subject</label> <asp:TextBox ID="txtSubject" runat="server" CssClass="w-full p-2 border-b border-gray-300 focus:outline-none focus:border-teal-500"></asp:TextBox> </div> <!-- Room --> <div> <label class="text-teal-700 text-sm font-medium">Description</label> <asp:TextBox ID="txtRoom" runat="server" CssClass="w-full p-2 border-b border-gray-300 focus:outline-none focus:border-teal-500"></asp:TextBox> </div> </div> <!-- Action Buttons --> <div class="flex justify-end space-x-4 mt-6"> <button type="button" id="cancel-create" class="bg-gray-200 text-gray-700 font-bold py-2 px-4 rounded-full hover:bg-gray-300 transition-colors"> Cancel </button> <!-- ASP.NET Button --> <asp:Button ID="btnCreateClass" runat="server" Text="Create" CssClass="bg-teal-600 text-white font-bold py-2 px-4 rounded-full hover:bg-teal-700 transition-colors" OnClick="btnCreateClass_Click" /> </div> </div> </div>


    <div class="min-h-screen bg-gray-100 p-6">
        <!-- Page Title -->
        <h1 class="text-2xl font-bold text-teal-700 mb-6">My Classes</h1>

         <!-- No Classes Message -->
    <asp:Label ID="lblNoClasses" runat="server" 
               Text="You have no classes yet." 
               CssClass="text-gray-500 italic mb-4 block"
               Visible="false" />

        <!-- Classes Grid -->
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
            <asp:Repeater ID="rptClasses" runat="server" OnItemCommand="rptClasses_ItemCommand">
    <ItemTemplate>
        <div class="bg-white rounded-xl shadow-md hover:shadow-xl transition p-5 border-t-4 border-teal-600">
            <!-- Header -->
            <h2 class="text-lg font-semibold text-teal-700 mb-2">
                <%# Eval("name") %>
            </h2>
            <!-- Subtitle -->
            <p class="text-sm text-gray-600">
                <%# Eval("description") %>
            </p>
            <!-- Footer -->
            <div class="mt-4 flex justify-between items-center">
                <span class="text-xs text-gray-400">Created: <%# Eval("created_at", "{0:MMM dd, yyyy}") %></span>
                <asp:Button ID="btnOpen" runat="server" Text="Open"
                    CssClass="text-sm text-white bg-teal-600 px-3 py-1 rounded-full hover:bg-teal-700 transition"
                    CommandName="OpenClass"
                    CommandArgument='<%# Eval("class_id") %>' />
            </div>
        </div>
    </ItemTemplate>
</asp:Repeater>

        </div>
    </div>

       <!-- JS to handle modal display -->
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
