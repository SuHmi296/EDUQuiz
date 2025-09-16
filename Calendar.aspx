<%@ Page Title="Calendar" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Calendar.aspx.cs" Inherits="EDUQuiz.Calendar" %>


<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div id="calendar-page" class="p-8 bg-white rounded-lg shadow-md">
        <h2 class="text-2xl font-semibold text-gray-800 mb-6 flex justify-between items-center">
            <span>Calendar</span>
            <asp:Button ID="btnAddEvent" runat="server" 
                CssClass="px-6 py-3 bg-gradient-to-r from-blue-500 to-purple-600 text-white font-medium rounded-full shadow-lg hover:shadow-xl transform transition-all duration-300 ease-in-out hover:scale-105"
                Text="Add Event" OnClick="btnAddEvent_Click" />
        </h2>

        <div class="flex flex-col lg:flex-row space-y-6 lg:space-y-0 lg:space-x-6">
            <!-- Calendar -->
            <div class="flex-grow bg-gray-50 rounded-lg p-6 shadow-sm border border-gray-200">
                <asp:Calendar ID="CalendarControl" runat="server" CssClass="w-full text-center"
                    OnDayRender="CalendarControl_DayRender" OnSelectionChanged="CalendarControl_SelectionChanged">
                </asp:Calendar>
            </div>

            <!-- Upcoming Events -->
            <div class="w-full lg:w-80 space-y-6">
                <div class="bg-gray-50 rounded-lg p-4 shadow-sm border border-gray-200">
                    <h4 class="font-semibold text-gray-800 mb-4">Upcoming</h4>
                    <asp:Repeater ID="rptUpcomingEvents" runat="server">
                        <ItemTemplate>
                            <div class="flex items-center space-x-3 p-3 bg-white rounded-lg shadow-sm border border-gray-200 cursor-pointer hover:shadow-md transition-shadow">
                                <div class="flex-shrink-0 w-3 h-3 rounded-full <%# Eval("Color") %>"></div>
                                <div class="flex-grow">
                                    <h5 class="font-medium text-gray-800 truncate"><%# Eval("Title") %></h5>
                                    <p class="text-sm text-gray-500"><%# Eval("Date", "{0:MM/dd/yyyy}") %></p>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:Label ID="lblNoEvents" runat="server" CssClass="p-4 text-center text-gray-500 block" Visible="false"
                        Text="No upcoming events."></asp:Label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
