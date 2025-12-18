*** Settings ***
Library    SeleniumLibrary
Variables    ../Locators/Locators.py 

*** Keywords ***
Login
    [Arguments]    ${vURL}    ${vBrowser}    ${vUserName}    ${vPassword}
    Open Browser    ${vURL}/login    ${vBrowser}
    Maximize Browser Window
    Input Text    ${input_Username}    ${vUserName}
    Input Text    ${input_Password}    ${vPassword}
    Click Element    ${btn_Connexion}

Logout
    Click Element    //*[@id="account"]/ul/li[2]
    Close Browser

Creer projet
    [Arguments]    ${vNomProjet}    ${vDescriptionProjet}    ${vIdProjet}    ${vSiteProjet}
    # Étapes du test
    Wait Until Element Is Visible    ${link_Administration}
    Click Element    ${link_Administration}
    Click Element    ${link_AdminProjets}
    Click Element    ${link_NouveauProjet}
    Input Text    ${input_NomProjet}    ${vNomProjet}
    Input Text    ${input_DescProjet}    ${vDescriptionProjet}
    Input Text    ${input_IdProjet}    ${vIdProjet}
    Input Text    ${input_WebProjet}    ${vSiteProjet}
    Select Checkbox    ${chk_Public}
    Click Element    ${btn_Creer}
    Wait Until Element Is Visible    ${div_Success}
    # Critères de succès
    Element Text Should Be    ${div_Success}    Création effectuée avec succès.

Supprimer projet
    [Arguments]    ${vIdProjet}
    # Postconditions
    Click Element    ${link_Administration}
    Click Element    ${link_AdminProjets}
    Input Text    ${input_RechercheProjet}    ${vIdProjet}
    Click Element    ${btn_Appliquer}
    Wait Until Element Is Visible    ${link_SupprimerProjet}
    Click Element    ${link_SupprimerProjet}
    Input Text    ${input_ConfirmSupprimer}    ${vIdProjet}
    Click Element    ${btn_SupprimerProjet}
