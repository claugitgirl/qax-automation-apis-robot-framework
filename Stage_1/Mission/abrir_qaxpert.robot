*** Settings ***
Documentation     Suite Test para abrir el navegador desde Robot Framework.
Library           Browser
*** Variables ***
  ${BROWSER}    chromium
  ${HEADLESS}    false

*** Test Cases ***
Validando mi primer test en QA Pro Level
  [Documentation] Caso de prueba que valida el titulo de la pagina web de QAXpert
  When El usuario navega a la pagina web de QAXPERT
  Then Debera ver el titulo correcto


*** Keywords ***
El usuario navega a la pagina web de QAXPERT
 [Documentation]    Abre el sitio de QAXpert
 New Browser    browser=${BROWSER}    headless=${HEADLESS}
 New Context    locale=en-GB
 New Page    https://qaxpert.com

Debera ver el titulo correcto
[Documentation] verifica que el título contiene "QAXpert".
${title}=          Get Title
     Should Contain     ${title}    QAXpert
