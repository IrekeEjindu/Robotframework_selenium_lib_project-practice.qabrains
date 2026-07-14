*** Settings ***
Library    SeleniumLibrary
Documentation    This file contains test cases to verify the Create New User Functionality of the Qabrains website.
Resource    Variables.robot
Resource    MyKeywords.robot

*** Test Cases ***
Register New User Successfully
    [Documentation]    This test case verifies that a new user can be registered successfully on the Qabrains website.
    Inputing Required Fields for New User

Submit Form Successfully
    [Documentation]    This test case verifies that the user can submit form successfully after filling in all required fields.
    Inputing Required Fields for Form Submission

