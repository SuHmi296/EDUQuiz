<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="WebForm1.aspx.cs" Inherits="EDUQuiz.WebForm1" %>



<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Join Class Modal -->
    <div id="join-class-modal" class="modal-backdrop hidden fixed inset-0 bg-black bg-opacity-40 flex items-center justify-center z-50">
        <div class="modal-box bg-white rounded-lg shadow-xl p-8 w-96">
            <h2 class="text-xl font-semibold text-teal-700 border-b pb-4">Join Class</h2>

            <div class="py-6">
                <h3 class="text-lg font-medium text-[#800000]">Class Code</h3>
                <p class="text-sm text-[#800000] mb-4">
                    Ask your teacher for the class code, then enter it here.
                </p>

                <asp:TextBox ID="txtJoinClassCode" runat="server"
                    CssClass="w-full p-2 border border-teal-300 rounded-md focus:outline-none focus:ring-2 focus:ring-teal-500"
                    placeholder="Class code"></asp:TextBox>

                <asp:Label ID="lblJoinMessage" runat="server" CssClass="text-sm mt-2 block text-red-600"></asp:Label>

                <asp:HiddenField ID="hfJoinSuccess" runat="server" />
            </div>

            <div class="flex justify-end space-x-4 mt-6">
                <button type="button" id="cancel-join"
                    class="bg-gray-200 text-gray-700 font-bold py-2 px-4 rounded-full hover:bg-gray-300 transition-colors">
                    Cancel
                </button>

                <asp:Button ID="btnJoinClass" runat="server" Text="Join"
                    CssClass="bg-teal-600 text-white font-bold py-2 px-4 rounded-full hover:bg-teal-700 transition-colors"
                    OnClick="btnJoinClass_Click" />
            </div>
        </div>
    </div>

    <!-- Joined Classes Display -->
    <div id="joined-classes" class="mt-8 max-w-3xl mx-auto">
        <h3 class="text-xl font-semibold text-teal-700 mb-4">My Classes</h3>
        <asp:PlaceHolder ID="phJoinedClasses" runat="server"></asp:PlaceHolder>
    </div>



   <!-- Create Class Modal -->

<!-- Create Class Modal --> <div id="create-class-modal" class="modal-backdrop">
    <div class="modal-box bg-white rounded-lg shadow-xl p-8"> 
        <!-- Title --> <h2 class="text-xl font-semibold text-teal-700 border-b pb-4">Create Class</h2>
        <div class="py-6 space-y-6"> <!-- Class Name (Required) --> <div> <label class="text-teal-700 text-sm font-medium">Class name*</label> <asp:TextBox ID="txtClassName" runat="server" CssClass="w-full p-2 border-b text-teal-700 border-gray-300 focus:outline-none focus:border-teal-500"></asp:TextBox> <p class="text-xs text-[#800000] mt-1">*Required</p> </div> <!-- Section --> <div> <label class="text-teal-700 text-sm font-medium">Section</label> <asp:TextBox ID="txtSection" runat="server" CssClass="w-full p-2 border-b text-teal-700 border-gray-300 focus:outline-none focus:border-teal-500"></asp:TextBox> </div> <!-- Subject --> <div> <label class="text-teal-700 text-sm font-medium">Subject</label> <asp:TextBox ID="txtSubject" runat="server" CssClass="w-full p-2 border-b border-gray-300 focus:outline-none focus:border-teal-500"></asp:TextBox> </div> <!-- Room --> <div> <label class="text-teal-700 text-sm font-medium">Description</label> <asp:TextBox ID="txtRoom" runat="server" CssClass="w-full p-2 border-b border-gray-300 focus:outline-none focus:border-teal-500"></asp:TextBox> </div> </div> <!-- Action Buttons --> <div class="flex justify-end space-x-4 mt-6"> <button type="button" id="cancel-create" class="bg-gray-200 text-gray-700 font-bold py-2 px-4 rounded-full hover:bg-gray-300 transition-colors"> Cancel </button> <!-- ASP.NET Button --> <asp:Button ID="btnCreateClass" runat="server" Text="Create" CssClass="bg-teal-600 text-white font-bold py-2 px-4 rounded-full hover:bg-teal-700 transition-colors" OnClick="btnCreateClass_Click" /> </div> </div> </div>



    <!-- JS to handle modal display -->
    <script type="text/javascript">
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


            document.addEventListener('DOMContentLoaded', function () {
        const modal = document.getElementById('join-class-modal');
            const cancelBtn = document.getElementById('cancel-join');
        cancelBtn.addEventListener('click', () => {
                modal.style.display = 'none';
        });

            // Close modal if join was successful
            const hfJoinSuccess = document.getElementById('<%= hfJoinSuccess.ClientID %>');
            if (hfJoinSuccess.value === 'true') {
                modal.style.display = 'none';
            hfJoinSuccess.value = ''; // reset
            // Optionally reload the class list or update UI dynamically here
            location.reload(); // simple full refresh of classes
        }
    });

    </script>

    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function () {
            const hfJoin = document.getElementById('<%= hfJoinSuccess.ClientID %>');
        const phClasses = document.getElementById('<%= phJoinedClasses.ClientID %>');

        // Watch for server-side join success
        if (hfJoin.value) {
            const className = hfJoin.value;

            // Create a new class card
            const div = document.createElement('div');
            div.className = 'p-3 border rounded-md hover:bg-teal-50 transition mt-2';
            div.innerText = className;

            phClasses.appendChild(div);

            // Clear hidden field
            hfJoin.value = '';

            // Optionally close modal
            const modal = document.getElementById('join-class-modal');
            if (modal) modal.style.display = 'none';
        }
    });
    </script>


</asp:Content>