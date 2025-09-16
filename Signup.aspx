<%@ Page Title="Sign Up" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Signup.aspx.cs" Inherits="EDUQuiz.Signup" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="flex items-center justify-center min-h-screen bg-gray-100">
        <div class="bg-white shadow-lg rounded-2xl w-full max-w-md p-8">
            <h2 class="text-2xl text-teal-700 font-bold text-center mb-6">Sign Up</h2>

            <!-- Error Label -->
            <asp:Label ID="lblSignupError" runat="server" CssClass="text-red-600 text-sm mb-3" Visible="false"></asp:Label>

            <!-- Username -->
            <asp:TextBox ID="txtUsername" runat="server" Placeholder="Username"
                CssClass="mt-1 w-full p-2 text-teal-700 border border-gray-300 rounded-lg mb-3" />

            <!-- Email -->
            <asp:TextBox ID="txtEmail" runat="server" Placeholder="Email" TextMode="Email"
                CssClass="mt-1 w-full p-2 text-teal-700 border border-gray-300 rounded-lg mb-3" />

            <div class="relative">
    <label class="block text-sm font-medium text-teal-700">Password</label>

    <!-- Password TextBox -->
    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"
        CssClass="mt-1 w-full p-2 pr-10 text-teal-700 border border-teal-300 rounded-lg focus:ring-2 focus:ring-teal-500 mb-3"
        placeholder="Enter your password" />

    <!-- Eye icon button -->
    <button type="button" id="togglePassword"
       class="absolute top-2/3 right-3 -translate-y-1/2 text-teal-500 hover:text-teal-700">
        <!-- Eye open (default) -->
        <svg id="eyeOpen" xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none"
             viewBox="0 0 24 24" stroke="currentColor" stroke-width="5">
            <path stroke-linecap="round" stroke-linejoin="round"
                  d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
            <path stroke-linecap="round" stroke-linejoin="round"
                  d="M2.458 12C3.732 7.943 7.523 5 
                     12 5c4.478 0 8.268 2.943 
                     9.542 7-1.274 4.057-5.064 7-9.542 
                     7-4.477 0-8.268-2.943-9.542-7z" />
        </svg>

        <!-- Eye slash (hidden) -->
        <svg id="eyeClosed" xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 hidden" fill="none"
             viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
            <path stroke-linecap="round" stroke-linejoin="round" d="M3 3l18 18" />
            <path stroke-linecap="round" stroke-linejoin="round"
                  d="M10.58 10.58A3 3 0 0014 14m2.12 2.12C15.71 17.04 
                     13.92 18 12 18c-4.477 0-8.268-2.943-9.542-7 
                     .69-2.206 2.03-3.988 3.66-5.193" />
        </svg>
    </button>
</div>
            <!-- Confirm Password -->
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" Placeholder="Confirm Password"
                CssClass="mt-1 w-full p-2 text-teal-700 border border-gray-300 rounded-lg mb-3" />


            <!-- Sign Up Button -->
            <asp:Button ID="btnSignUp" runat="server" Text="Sign Up"
                CssClass="w-full bg-teal-600 text-white py-2 rounded-lg hover:bg-teal-700 transition"
                OnClick="btnSignUp_Click" />

            <!-- Link to Login -->
            <p class="text-sm text-teal-500 text-center mt-4">
                Already have an account? 
                <a href="Login.aspx" class="text-teal-600 hover:underline">Log In</a>
            </p>
        </div>
    </div>


<script type="text/javascript">
    document.addEventListener("DOMContentLoaded", function () {
        const pwInput = document.getElementById("<%= txtPassword.ClientID %>");
        const toggleBtn = document.getElementById("togglePassword");
        const eyeOpen = document.getElementById("eyeOpen");
        const eyeClosed = document.getElementById("eyeClosed");

        toggleBtn.addEventListener("click", function () {
            if (pwInput.type === "password") {
                pwInput.type = "text";   // make visible
                eyeOpen.classList.add("hidden");
                eyeClosed.classList.remove("hidden");
            } else {
                pwInput.type = "password"; // hide again
                eyeClosed.classList.add("hidden");
                eyeOpen.classList.remove("hidden");
            }
        });
    });
</script>


<script type="text/javascript">
    function validatePassword() {
        var pwd = document.getElementById('<%= txtPassword.ClientID %>').value;
        if (pwd.length < 8) {
            alert("Password must be at least 8 characters long.");
            return false;
        }
        return true;
    }
</script>
           
</asp:Content>