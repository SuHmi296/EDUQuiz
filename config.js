// tailwind.config.js
module.exports = {
    content: [
        "./*.{html,aspx,ascx}", // Adjust this path to your file
    ],
    theme: {
        extend: {
            colors: {
                'dark-teal': '#0b4b63',
                'deep-blue': '#154e6d',
                'golden-yellow': '#f9b233',
                'light-teal': '#4fb1ba',
                'light-bg': '#f7f9fa',
                'burgundy': '#b8162a',
            },
        },
    },
    plugins: [],
}