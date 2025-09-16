<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Settings.aspx.cs" Inherits="EDUQuiz.Settings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="bg-white rounded-lg shadow-md p-8 space-y-8">
        <!-- Title -->
        <h2 class="text-2xl font-semibold text-teal-700 border-b pb-4">Settings</h2>

        <!-- Change Username / Profile Info -->
        <div class="space-y-2">
            <label class="block text-teal-700 font-medium">Change Username / Profile Info</label>
            <asp:TextBox ID="txtUsername" runat="server"
                CssClass="w-full p-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-teal-500"></asp:TextBox>
        </div>

        <!-- Set Profile Picture / Avatar -->
        <div class="space-y-2">
            <label class="block text-teal-700 font-medium">Set Profile Picture / Avatar</label>
            <asp:FileUpload ID="fuProfilePic" runat="server"
                CssClass="w-full border border-gray-300 text-teal-700 rounded-md p-2 focus:outline-none focus:ring-2 focus:ring-teal-500" />
        </div>

        <!-- Change Password -->
        <div class="space-y-2">
            <label class="block text-teal-700 font-medium">Change Password</label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"
                CssClass="w-full p-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-teal-500"></asp:TextBox>
        </div>

        <!-- Manage Email / Phone Number -->
        <div class="space-y-2">
            <label class="block text-teal-700 font-medium">Manage Email</label>
            <asp:TextBox ID="txtEmail" runat="server"
                CssClass="w-full p-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-teal-500"></asp:TextBox>

            <label class="block text-teal-700 font-medium mt-4">Manage Phone Number</label>
            <asp:TextBox ID="txtPhone" runat="server"
                CssClass="w-full p-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-teal-500"></asp:TextBox>
        </div>

        <!-- Language Selection -->
        <div class="space-y-2">
            <label class="block text-teal-700 font-medium">Language Selection</label>
            <asp:DropDownList ID="ddlLanguage" runat="server"
                CssClass="w-full p-2 border text-teal-700 border-gray-300 rounded-md focus:ring-2 focus:ring-teal-500">
                <asp:ListItem Text="English" Value="en" />
                <asp:ListItem Text="Myanmar" Value="my" />
                <asp:ListItem Text="Japanese" Value="jp" />
                <asp:ListItem Text="Chinese" Value="cn" />
            </asp:DropDownList>
        </div>

        <!-- Theme (Light/Dark Mode) -->
<div class="space-y-2">
    <label class="block text-teal-700 font-medium">Theme</label>
    <asp:DropDownList ID="ddlTheme" runat="server" AutoPostBack="true"
        OnSelectedIndexChanged="ddlTheme_SelectedIndexChanged"
        CssClass="w-full p-2 border text-teal-700 border-gray-300 rounded-md focus:ring-2 focus:ring-teal-500">
        <asp:ListItem Text="Light" Value="light" />
        <asp:ListItem Text="Dark" Value="dark" />
    </asp:DropDownList>
</div>


        <!-- Save Button -->
        <div class="flex justify-end">
            <asp:Button ID="btnSaveSettings" runat="server" Text="Save Changes"
                CssClass="bg-teal-600 text-white font-bold py-2 px-6 rounded-full hover:bg-teal-700 transition-colors"
                OnClick="btnSaveSettings_Click" />
        </div>
    </div>
</asp:Content>
