$(document).ready(function () {

    // Load help content via Ajax
    $('#helpLink').on('click', function (e) {
        e.preventDefault();
        var $helpDiv = $('#helpContent');
        if ($helpDiv.is(':visible')) {
            $helpDiv.slideUp();
        } else {
            if ($helpDiv.html().trim() === '') {
                $.ajax({
                    url: contextPath + '/help',
                    type: 'GET',
                    success: function (data) {
                        // Extract body content from returned HTML
                        var content = $(data).find('#helpBody').html();
                        if (!content) content = data;
                        $helpDiv.html(content);
                        $helpDiv.slideDown();
                    },
                    error: function () {
                        $helpDiv.html('<p>Không thể tải nội dung trợ giúp.</p>');
                        $helpDiv.slideDown();
                    }
                });
            } else {
                $helpDiv.slideDown();
            }
        }
    });

    // Form validation on Register/Save button
    $('#personForm').on('submit', function (e) {
        var valid = true;

        // Clear previous errors
        $('.error-msg').text('');

        // First name: required, max 20, no numbers
        var firstName = $('#firstName').val().trim();
        if (firstName === '') {
            $('#firstNameError').text('First name is required.');
            valid = false;
        } else if (firstName.length > 20) {
            $('#firstNameError').text('Max 20 characters.');
            valid = false;
        } else if (/\d/.test(firstName)) {
            $('#firstNameError').text('First name must not contain numbers.');
            valid = false;
        }

        // Last name: required, max 20, no numbers
        var lastName = $('#lastName').val().trim();
        if (lastName === '') {
            $('#lastNameError').text('Last name is required.');
            valid = false;
        } else if (lastName.length > 20) {
            $('#lastNameError').text('Max 20 characters.');
            valid = false;
        } else if (/\d/.test(lastName)) {
            $('#lastNameError').text('Last name must not contain numbers.');
            valid = false;
        }

        // Telephone: optional, max 11, must be number
        var telephone = $('#mobile').val().trim();
        if (telephone !== '') {
            if (!/^\d+$/.test(telephone)) {
                $('#mobileError').text('Telephone must be numbers only.');
                valid = false;
            } else if (telephone.length > 11) {
                $('#mobileError').text('Max 11 digits.');
                valid = false;
            }
        }

        // Email: optional, max 50, format check
        var email = $('#email').val().trim();
        if (email !== '') {
            if (email.length > 50) {
                $('#emailError').text('Max 50 characters.');
                valid = false;
            } else if (!/^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$/.test(email)) {
                $('#emailError').text('Invalid email format.');
                valid = false;
            }
        }

        // You are in: required (radio)
        if ($('input[name="youAreIn"]:checked').length === 0) {
            $('#youAreInError').text('Please select where you are from.');
            valid = false;
        }

        // Description: max 200
        var desc = $('#description').val().trim();
        if (desc.length > 200) {
            $('#descriptionError').text('Max 200 characters.');
            valid = false;
        }

        if (!valid) {
            e.preventDefault();
        }
    });
});
