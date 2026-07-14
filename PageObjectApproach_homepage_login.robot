*** Settings ***
Library    SeleniumLibrary
Documentation   Validate the homepage and login functionality of the Qabrains website using the Page Object Approach.
Resource    MyKeywords.robot
Resource    Variables.robot


*** Test Cases ***
Verify Logo and Sign In Button Presence
    [Documentation]    This test case checks if the logo and sign-in button are present on the homepage.
    Verify Logo and SignIn Button Is Visible

Valid Login
    [Documentation]    This test case verifies that a user can log in with valid credentials.
    Login With Valid Credentials

Login in an Invalid Email
    [Documentation]    This test case verifies that a user cannot log in with invalid email.
    Login With Invalid Email

Login with an Invalid Password
    [Documentation]    This test case verifies that a user cannot log in with invalid password.
    Login With Invalid Password

Verify Error Messages are Valid
    [Documentation]    This test case verifies that appropriate error messages are displayed for invalid login attempts.
    [Template]  Invalid Login Scenarios
    ${INVALID_EMAIL}    ${VALID_PASSWORD}    ${INVALID_EMAIL_MESSAGE}
    ${VALID_EMAIL}    ${INVALID_PASSWORD}    ${INVALID_PASSWORD_MESSAGE}
    ${INVALID_EMAIL}    ${INVALID_PASSWORD}    ${BOTH_INVALID_MESSAGE}