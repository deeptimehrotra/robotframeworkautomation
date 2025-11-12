*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}     https://www.google.com

*** Test Cases ***
Open Browser And Verify Title
    ${OPTIONS}=    Evaluate   sys.modules['selenium.webdriver.chrome.options'].Options()
    Call Method    ${OPTIONS}    add_argument    --headless
    Call Method    ${OPTIONS}    add_argument    --start-maximised
    Open Browser    ${URL}    edge    options=${OPTIONS}
    Capture Page Screenshot
    
