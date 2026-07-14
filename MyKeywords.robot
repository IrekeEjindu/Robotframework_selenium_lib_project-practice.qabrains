*** Settings ***
Library    SeleniumLibrary
Documentation    This resource file contains custom keywords for the Qabrains website homepage and login tests.
Resource    Variables.robot

*** Keywords  ***
Wait and Click Element
    [Arguments]    ${locator}    ${timeout}=10s
    Wait Until Element Is Enabled    ${locator}     ${timeout}
    Click Element    ${locator}

Wait and Input Text
    [Arguments]    ${locator}    ${text}    ${timeout}=10s
    Wait Until Element Is Enabled    ${locator}     ${timeout}
    Input Text    ${locator}    ${text}

Open Homepage
    [Documentation]    Opens the Qabrains homepage in the specified browser.
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element is Visible    ${EMAIL_FIELD_ID}   10s

Verify Logo and SignIn Button Is Visible
    [Documentation]    Verifies that the logo and sign-in button are visible on the homepage.
    Open Homepage
    Wait Until Element is Visible    ${LOGO_XPATH}   10s
    Wait Until Element is Visible    ${SIGN_IN_BUTTON_XPATH}   10s

Login With Valid Credentials
    [Documentation]    Logs in with valid email and password.
    Open Homepage
    Input Text    ${EMAIL_FIELD_ID}    ${VALID_EMAIL}
    Input Text    ${PASSWORD_FIELD_ID}    ${VALID_PASSWORD}
    Click Button    ${LOGIN_BUTTON_XPATH}
    Wait Until Element is Visible    ${SUCCESS_MESSAGE_XPATH}   10s

Login With Invalid Email
    [Documentation]    Logs in with an invalid email and valid password.
    Open Homepage
    Input Text    ${EMAIL_FIELD_ID}    ${INVALID_EMAIL}
    Input Text    ${PASSWORD_FIELD_ID}    ${VALID_PASSWORD}
    Click Button    ${LOGIN_BUTTON_XPATH}
    Wait Until Element is Visible    ${ERROR_MESSAGE_XPATH}   10s

Login With Invalid Password
    [Documentation]    Logs in with a valid email and invalid password.
    Open Homepage
    Input Text    ${EMAIL_FIELD_ID}    ${VALID_EMAIL}
    Input Text    ${PASSWORD_FIELD_ID}    ${INVALID_PASSWORD}
    Click Button    ${LOGIN_BUTTON_XPATH}
    Wait Until Element is Visible    ${ERROR_MESSAGE_XPATH}   10s

Invalid Login Scenarios
    [Documentation]    Logs in with various combinations of invalid email and password, and verifies the appropriate error messages.
    [Arguments]    ${email}    ${password}    ${expected}
    Open Homepage
    Input Text    id:email    ${email}
    Input Text    id:password    ${password}
    Click Button    ${LOGIN_BUTTON_XPATH}
    Wait Until Page Contains    ${expected}    10s
    Page Should Contain    ${expected}    10s


        ##  Declaring Methods for the new user and form submission test cases.
Inputing Required Fields for New User
    [Documentation]    This keyword creates a new user with the provided details.
    Open Homepage
    Wait Until Element Is Visible    ${REGISTRATION_LINK_XPATH}   15s
    Wait and Click Element    ${REGISTRATION_LINK_XPATH}
    Wait Until Element Is Visible    ${NAME_FIELD_ID}   10s
    Wait and Input Text    ${NAME_FIELD_ID}    ${NEW_USER_NAME}
    Select From List By Value    ${COUNTRY_FIELD_ID}    ${NEW_USER_COUNTRY}
    Select From List By Value    ${ACCOUNT_TYPE_FIELD_ID}    ${NEW_USER_ACCOUNT_TYPE}
    Wait and Input Text    ${EMAIL_FIELD_ID}    ${NEW_USER_EMAIL}
    Wait and Input Text    ${PASSWORD_FIELD_ID}    ${NEW_USER_PASSWORD}
    Wait and Input Text    ${CONFIRM_PASSWORD_FIELD_ID}    ${NEW_USER_CONFIRM_PASSWORD}
    Scroll Element Into View    ${SIGNUP_BUTTON_XPATH}
    Wait Until Element Is Enabled    ${SIGNUP_BUTTON_XPATH}   10s
    Wait and Click Element    ${SIGNUP_BUTTON_XPATH}
    Wait Until Element Is Visible    ${SUCCESS_REGISTRATION_MESSAGE_XPATH}   10s
    Page Should Contain    ${SUCCESS_REGISTRATION_MESSAGE}    10s

Inputing Required Fields for Form Submission
    [Documentation]    This keyword fills in the required fields for form submission.
    Open Homepage
    Wait Until Element Is Visible    ${FORM_LINK_XPATH}   15s
    Wait and Click Element    ${FORM_LINK_XPATH}
    Wait Until Element Is Visible    ${NAME_FIELD_ID}   10s
    Wait and Input Text    ${NAME_FIELD_ID}    ${NEW_USER_NAME}
    Wait and Input Text    ${EMAIL_FIELD_ID}    ${NEW_USER_EMAIL}
    Wait and Input Text    ${CONTACT_NUMBER_FIELD_ID}    ${CONTACT_NUMBER}
    Wait and Input Text    ${DATE_FIELD_ID}   ${DATE}
    Scroll Element Into View    ${SANDWICH_CHECKBOX}
    Wait Until Element Is Visible    ${UPLOAD_FILE_FIELD_ID}   15s
    Choose File    ${UPLOAD_FILE_FIELD_ID}   ${UPLOAD_FILE_PATH}
    Wait and Click Element    ${SELECT_COLOR_FIELD_ID}
    Select Checkbox    ${PIZZA_CHECKBOX}
    Select Checkbox    ${BURGER_CHECKBOX}
    Select Checkbox    ${SANDWICH_CHECKBOX}
    Select From List By Value    ${COUNTRY_FIELD_ID}    ${NEW_USER_COUNTRY}
    Scroll Element Into View    ${SUBMIT_BUTTON_XPATH}
    Wait Until Element Is Enabled    ${SUBMIT_BUTTON_XPATH}   10s
    Wait and Click Element    ${SUBMIT_BUTTON_XPATH}
    Wait Until Element Is Visible    ${SUCCESS_SUBMISSION_MESSAGE_XPATH}   10s
    Page Should Contain    ${SUCCESS_SUBMISSION_MESSAGE}    10s
