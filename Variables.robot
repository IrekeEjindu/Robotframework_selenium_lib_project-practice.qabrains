*** Settings ***
Documentation     Declareing variables for the test cases.

*** Variables  ***
${URL}    https://practice.qabrains.com
${BROWSER}    Chrome
${LOGO_XPATH}    xpath://*[@id="page-header"]/div/div/a/img
${SIGN_IN_BUTTON_XPATH}    xpath://*[@id="page-header"]/div/div/div/a
${EMAIL_FIELD_ID}    id:email
${PASSWORD_FIELD_ID}    id:password
${LOGIN_BUTTON_XPATH}    xpath://*[@id="home-page"]/div/div[1]/form/button
${SUCCESS_MESSAGE_XPATH}    xpath://*[@id="success-msg"]/div[2]/h2
${ERROR_MESSAGE_XPATH}    xpath://*[@id="home-page"]/div/div[1]/form/div[1]/div/span[1]
${VALID_EMAIL}    qa_testers@qabrains.com
${VALID_PASSWORD}    Password123
${INVALID_EMAIL}    invalid_user@qabrains.com
${INVALID_PASSWORD}    invalid_password
${INVALID_EMAIL_MESSAGE}    Your email is invalid!
${INVALID_PASSWORD_MESSAGE}    Your password is invalid!
${BOTH_INVALID_MESSAGE}    Your email and password both are invalid!

    ##  Declaring Locators for the new user test cases.

${REGISTRATION_LINK_XPATH}    id:registration
${NAME_FIELD_ID}    id:name
${NEW_USER_NAME}    Agbai Emmanuel
${EMAIL_FIELD_ID}    id:email
${NEW_USER_EMAIL}    emyle40@gmail.com
${COUNTRY_FIELD_ID}    id:country
${NEW_USER_COUNTRY}    Nigeria
${ACCOUNT_TYPE_FIELD_ID}    id:account
${NEW_USER_ACCOUNT_TYPE}    Government Job
${PASSWORD_FIELD_ID}    id:password
${NEW_USER_PASSWORD}    Password123
${CONFIRM_PASSWORD_FIELD_ID}    id:confirm_password
${NEW_USER_CONFIRM_PASSWORD}    Password123
${SIGNUP_BUTTON_XPATH}    xpath://*[@id="inner-body"]/div/div[1]/form/button
${SUCCESS_REGISTRATION_MESSAGE_XPATH}    xpath://*[@id="success-msg"]/div[1]/div/span[1]
${SUCCESS_REGISTRATION_MESSAGE}    Registration Successful

        ##  Declaring Locators for the form submission test cases.
${FORM_LINK_XPATH}    xpath://*[@id="form-submission"]/span
${CONTACT_NUMBER_FIELD_ID}    id:contact
${CONTACT_NUMBER}    08123456789
${DATE_FIELD_ID}    id:date
${DATE}   03-14-2026
${UPLOAD_FILE_FIELD_ID}    id:file
${UPLOAD_FILE_PATH}    C:/E.A. Okwara/Documents/Resume/Main/Business_Analyst_Resume_Agbai_Emmanuel.docx
${RADIO_BUTTON_GROUP}    name:color
${SELECT_COLOR_FIELD_ID}    id:Red
${PASTA_CHECKBOX}    id:Pasta
${PIZZA_CHECKBOX}    id:Pizza
${BURGER_CHECKBOX}    id:Burger
${SANDWICH_CHECKBOX}    id:Sandwich
${SUBMIT_BUTTON_XPATH}    xpath://*[@id="inner-body"]/div/form/button
${SUCCESS_SUBMISSION_MESSAGE_XPATH}    xpath://*[@id="success-msg"]/div[2]/h2
${SUCCESS_SUBMISSION_MESSAGE}    successfully submitted
