#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"

/*/{Protheus.doc} fPainelSB8
Painel de Apontamento de Horas em página estática com TWebEngine()
@type function
@version 12.1.24
@author Sigfrido Eduardo Solorzano Rodriguez
@since 30/03/2026
/*/
Static oTimer     	:= Nil  // Objeto TTimer para atualizacao da tela

User Function fPainelSB8(aColsTrb)    
    Local lRet := .T.
    Local oSButton1
    Local oSButton2

    Private aSize       := MsAdvSize()
    Private nPort       := 0
    Private cPasta      := "\x_web\"
    Private cHtml       := cPasta + "PainelSB8Web.html"
    Private oModal
    Private oWebEngine 
    Private oWebChannel := TWebChannel():New()
    
    Private nTimer := SuperGetMV("MV_X_TMERCBH", .F., 60000) //60.000 milissegundos e igual a 60 segundos
    Private cTimerBlinker := SuperGetMV("MV_X_TBLINK", .F., "3s") // Tempo CSS->blinker 3s (3 segundos)
   
    //Cria a dialog
    oModal := MSDialog():New(180,180,770,1170, "Painel",,,,,,,,,.T./*lPixel*/) //oModal := MSDialog():New(aSize[7],0,aSize[6],aSize[5], "Painel",,,,,,,,,.T./*lPixel*/)
    //oModal := MSDialog():New(180,180,550,700,'Exemplo MSDialog',,,,,acor[nX],acor[nX],,,.T.)

    DEFINE SBUTTON oSButton1 FROM 278, 370 TYPE 01 OF oModal ENABLE ACTION (lRet := .T.,oModal:End())
    DEFINE SBUTTON oSButton2 FROM 278, 407 TYPE 02 OF oModal ENABLE ACTION (lRet := .F.,oModal:End())
    
    lRet := u_fAtualizaHTML(.F.,aColsTrb)
    
    //If !lRet
    oModal:Activate()
    //EndIf
    
Return lRet 
 
/*/{Protheus.doc} WEB
Página HTML da Web
@type function
@version 12.1.25
@author Jorge Alberto
@since 30/06/2021
@obs Pequenas alterações e adaptações feitas por Daniel Atilio
/*/
Static Function PainelHTML(lRefreshPainel)

    If lRefreshPainel                      
        //Limpa e libera o objeto
        FreeObj(oWebEngine)
    EndIf

    //Se a pasta não existir, cria a pasta
    If ! ExistDir(cPasta)
        MakeDir(cPasta)
    EndIf

    //Se o arquivo não existir, cria um vazio
    If ! File(cHtml)
        MemoWrite(cHtml, "<h1>Arquivo não encontrado!</h1>")
    EndIf

    //Prepara o conector
    nPort := oWebChannel::connect()

    n1 := 497
    n2 := 277
    
    //Cria o componente que irá carregar o arquivo local
    oWebEngine := TWebEngine():New(oModal, 0, 0, n1, n2,/*cUrl*/, nPort)
    oWebEngine:SetHtml( MemoRead(cHtml) )
    //oWebEngine:Align := CONTROL_ALIGN_ALLCLIENT

Return

/*/{Protheus.doc} fAtualizaHTML
Atualiza HTML para o Painel de Apontamento de Horas 
@type function
@version 12.1.24
@author Sigfrido Eduardo Solorzano Rodriguez
@since 30/03/2026
/*/
User Function fAtualizaHTML(lRefreshPainel,aColsTrb,lCheck)
    Local aArea := FWGetArea()
    Local cQuery := ""
    Local dDataIni
    Local cPasta    := "\x_web\"
    Local cHtmlArq  := cPasta + "PainelSB8Web.html"
    Local cHtmlBody := ""
    Local lodd := .T.
    Local lVencPrz := .T.
    Local nDiasRet      := SuperGetMV("MV_X_NDIARET", .F., 30)
    Local cStrTempo     := SuperGetMV("MV_X_ARTEMPO", .F., "{ {'S1',60},  {'PU',30},  {'PT',30},  {'PS',30},  {'PR',60},  {'PO',120},  {'PK',60},  {'PI',20},  {'PD',60},  {'PC',30},  {'# ',60} }")  // Transação / Minuto
    Local aArrayTempo   :=  &(cStrTempo) 
    Local nHoras   := 0
    Local nMinutos := 0
    Local nCentes  := 0
    Local dDtInicial := StoD("  /  /    ")
    Local lOpPausaAtraso := .F.
    Local lIF  
    Local nPosCod := 0
    Local nPosLocal := 0
    Local nPosLoteCtl := 0
    Local nOndeDeleta := Len(aHeader) + 1 // Posição lógica dodeleted
    Local nX      := 0

    Default lCheck := .F.
    Default nTimer := SuperGetMV("MV_X_TMERCBH", .F., 60000) //60.000 milissegundos e igual a 60 segundos
    Default cTimerBlinker := SuperGetMV("MV_X_TBLINK", .F., "3s") // Tempo CSS->blinker 3s (3 segundos)

    If Alltrim(FUNNAME())$"MATA185/MATA241/MATA261/" 
        nPosCod := AScan(aHeader, {|x| AllTrim(x[2]) == "D3_COD"})
        nPosLocal := AScan(aHeader, {|x| AllTrim(x[2]) == "D3_LOCAL"})
        nPosLoteCtl := AScan(aHeader, {|x| AllTrim(x[2]) == "D3_LOTECTL"})
    Else
        nPosCod := AScan(aHeader, {|x| AllTrim(x[2]) == "C6_PRODUTO"})
        nPosLocal := AScan(aHeader, {|x| AllTrim(x[2]) == "C6_LOCAL"})
        nPosLoteCtl := AScan(aHeader, {|x| AllTrim(x[2]) == "C6_LOTECTL"})
    EndIf

    //Se a pasta não existir, cria a pasta
    If ! ExistDir(cPasta)
        MakeDir(cPasta)
    EndIf

    dDataIni := dDataBase - nDiasRet // Define data inicial do filtro
    
    //Se o arquivo existir, irá apagar
    If File(cHtmlArq)
        FErase(cHtmlArq)
    EndIf

    // Instancia a classe FileWriter //
    oFWriter := FWFileWriter():New(cHtmlArq, .T.)

    //Se não foi possível criar o arquivo, encerra o Protheus
    If ! oFWriter:Create()
        Final("Houve um erro ao criar o arquivo - " + oFWriter:Error():Message)
    Else
        lIF := .T.

        If .T. == lIF
            // Escreve conteúdo
            oFWriter:WriteLine(' <!DOCTYPE html> ' + CRLF)
            oFWriter:WriteLine(' <html> ' + CRLF)
            oFWriter:WriteLine(' <head> ' + CRLF)
            oFWriter:WriteLine(' <meta charset="UTF-8"/><style> ' + CRLF)
            oFWriter:WriteLine(' body {background-color: #121212; color: #e0e0e0;} ' + CRLF)
            oFWriter:WriteLine(' table {border: medium solid #6495ed;border-collapse: collapse;width: 100%;} th{font-family: monospace;border: thin solid #6495ed;padding: 5px;background-color: #333333; color: #ffffff;}th{text-align: left;}td{font-family: sans-serif;border: thin solid #6495ed;padding: 5px;text-align: center;}.odd{background:#1e1e1e;} tr {background-color: #7a2222;} tr.blink {animation: blinker ' + cTimerBlinker + ' linear infinite;} @keyframes blinker {50% {opacity: 0;}} tr {background-color: #cebb0d;} tr.blink-yellow {animation: blinker ' + cTimerBlinker + ' linear infinite;} @keyframes blinker {50% {opacity: 0;}}  img{padding:5px; border:solid; border-color: #dddddd #aaaaaa #aaaaaa #dddddd; border-width: 1px 2px 2px 1px; background-color:white;}</style> ' + CRLF) //oFWriter:WriteLine(' table {border: medium solid #6495ed;border-collapse: collapse;width: 100%;} th{font-family: monospace;border: thin solid #6495ed;padding: 5px;background-color: #333333; color: #ffffff;}th{text-align: left;}td{font-family: sans-serif;border: thin solid #6495ed;padding: 5px;text-align: center;}.odd{background:#1e1e1e;} tr {background-color: #7a2222;} tr.blink {animation: blinker ' + cTimerBlinker + ' linear infinite;} @keyframes blinker {50% {opacity: 0;}} img{padding:5px; border:solid; border-color: #dddddd #aaaaaa #aaaaaa #dddddd; border-width: 1px 2px 2px 1px; background-color:white;}</style> ' + CRLF)
            //oFWriter:WriteLine(' table {border: medium solid #6495ed;border-collapse: collapse;width: 100%;} th{font-family: monospace;border: thin solid #6495ed;padding: 5px;background-color: #333333; color: #ffffff;}th{text-align: left;}td{font-family: sans-serif;border: thin solid #6495ed;padding: 5px;text-align: center;}.odd{background:#1e1e1e;} tr {background-color: #7a2222;} tr.blink {animation: blinker ' + cTimerBlinker + ' linear infinite;} @keyframes blinker {50% {opacity: 0;}} tr {background-color: #cebb0d;} tr.blink-yellow {animation: blinker ' + cTimerBlinker + ' linear infinite;} @keyframes blinker {50% {opacity: 0;}}  img{padding:5px; border:solid; border-color: #dddddd #aaaaaa #aaaaaa #dddddd; border-width: 1px 2px 2px 1px; background-color:white;}</style> ' + CRLF) 

            //oFWriter:WriteLine(' table {border: medium solid #6495ed;border-collapse: collapse;width: 100%;} th{font-family: monospace;border: thin solid #6495ed;padding: 5px;background-color: #333333; color: #ffffff;}th{text-align: left;}td{font-family: sans-serif;border: thin solid #6495ed;padding: 5px;text-align: center;}.odd{background:#1e1e1e;} 
            //tr {background-color: #7a2222;} tr.blink {animation: blinker ' + cTimerBlinker + ' linear infinite;} @keyframes blinker {50% {opacity: 0;}} 
            //img{padding:5px; border:solid; border-color: #dddddd #aaaaaa #aaaaaa #dddddd; border-width: 1px 2px 2px 1px; background-color:white;}</style> ' + CRLF)
            oFWriter:WriteLine(' </head> ' + CRLF)
            oFWriter:WriteLine(' <body> ' + CRLF)
            oFWriter:WriteLine(' <table><tr><th colspan="8" style="text-align: center;"><pre><code>Vencimento dos Produtos</code></pre></th></tr><tr><th>Produto</th><th>Armazen</th><th>Saldo Lote</th><th>DiasVencimento</th><th>Descricao</th><th>Lote</th><th>Dt Validade</th><th>Dt Atual</th> ' + CRLF)

            For nX := 1 To Len(aColsTrb)
                
                If !aColsTrb[nX][nOndeDeleta] .AND. !Empty(aColsTrb[nX][nPosLoteCtl])
                    cQuery := "SELECT B8_FILIAL,B8_PRODUTO,B8_LOCAL,B8_SALDO,DATEDIFF(DAY, DATAATU, dB8DTVALID) AS DiasVencimento,B1_DESC,B8_LOTECTL,B8_NUMLOTE,B8_QTDORI,B8_DATA,dB8DTVALID,DATAATU "
                    cQuery += "FROM ( "
                    cQuery += " SELECT B8_FILIAL,B8_PRODUTO,B1_DESC,B8_LOCAL,B8_SALDO,B8_LOTECTL,B8_NUMLOTE,B8_QTDORI,B8_DATA,B8_DTVALID "
                    cQuery += ",CAST(SUBSTRING(B8_DTVALID,1,4)+'-'+SUBSTRING(B8_DTVALID,5,2)+'-'+SUBSTRING(B8_DTVALID,7,2) AS DATETIME) AS  'dB8DTVALID' "
                    cQuery += ",CAST(GETDATE() AS DATE) AS 'DATAATU' "
                    cQuery += ",B8_EMPENHO,B8_ORIGLAN,B8_LOTEFOR,B8_CHAVE,B8_QEMPPRE,B8_QACLASS,B8_SALDO2,B8_QTDORI2,B8_EMPENH2,B8_QEPRE2,B8_QACLAS2,B8_DOC,B8_SERIE "
                    cQuery += ",B8_CLIFOR,B8_LOJA,B8_POTENCI,B8_PRCLOT,B8_ITEM,B8_ORIGEM,B8_NUMDESP,B8_DFABRIC "
                    cQuery += "FROM " + RetSQLName("SB8") + " SB8 WITH (NOLOCK) INNER JOIN " + RetSQLName("SB1010") + " SB1 WITH (NOLOCK) ON B8_PRODUTO = B1_COD "
                    cQuery += "WHERE B8_FILIAL = '" + xFilial("SB8") + "' "
                    cQuery += "AND B8_PRODUTO = '" + aColsTrb[nX][nPosCod] + "' "
                    cQuery += "AND B8_LOCAL = '" + aColsTrb[nX][nPosLocal] + "' "
                    cQuery += "AND B8_LOTECTL = '" + aColsTrb[nX][nPosLoteCtl] + "' "
                    cQuery += "AND SB8.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' AND B8_SALDO > 0 "
                    cQuery += ") AS PesquisaSB8 "

                    IF Select("QRYTRB") <> 0
                        QRYTRB->(dbCloseArea())
                    Endif

                    TCQuery cQuery New Alias "QRYTRB" 

                    dbSelectArea("QRYTRB")
                    
                    QRYTRB->(DbGoTop())
                    
                    Count to nCount

                    QRYTRB->(DbGoTop())                                 
                    
                    If !QRYTRB->(Eof())// While !QRYTRB->(Eof())    

                        If QRYTRB->DiasVencimento <= 20
                            cHtmlBody := ' <tr class="blink" style="background-color: #ffcccc; color: #000000;"><td>' + QRYTRB->B8_PRODUTO + '</td><td>' + QRYTRB->B8_LOCAL + '</td><td>' + CValToChar(QRYTRB->B8_SALDO) + '</td><td>' + CValToChar(QRYTRB->DiasVencimento) + '</td>'
                            cHtmlBody += ' <td>' + QRYTRB->B1_DESC + '</td><td>' + QRYTRB->B8_LOTECTL + '</td><td>' + CValToChar(QRYTRB->dB8DTVALID) + '</td><td>' + CValToChar(QRYTRB->DATAATU) + '</td></tr>  ' + CRLF
                            lodd := IIF(lodd, .F., .T.)
                            lVencPrz := .F.                                              
                        ElseIf ((QRYTRB->DiasVencimento > 20) .AND. (QRYTRB->DiasVencimento <= 30))
                            /*cHtmlBody := ' <tr class="blink-yellow"<td>' + QRYTRB->B8_PRODUTO + '</td><td>' + QRYTRB->B8_LOCAL + '</td><td>' + CValToChar(QRYTRB->B8_SALDO) + '</td><td>' + CValToChar(QRYTRB->DiasVencimento) + '</td>'
                            cHtmlBody += ' <td>' + QRYTRB->B1_DESC + '</td><td>' + QRYTRB->B8_LOTECTL + '</td><td>' + CValToChar(QRYTRB->dB8DTVALID) + '</td><td>' + CValToChar(QRYTRB->DATAATU) + '</td></tr>  ' + CRLF 
                            lodd := IIF(lodd, .F., .T.)
                            lVencPrz := .F.*/
                            cHtmlBody := ' <tr class="blink" style="background-color: #ffcccc; color: #000000;"><td>' + QRYTRB->B8_PRODUTO + '</td><td>' + QRYTRB->B8_LOCAL + '</td><td>' + CValToChar(QRYTRB->B8_SALDO) + '</td><td>' + CValToChar(QRYTRB->DiasVencimento) + '</td>'
                            cHtmlBody += ' <td>' + QRYTRB->B1_DESC + '</td><td>' + QRYTRB->B8_LOTECTL + '</td><td>' + CValToChar(QRYTRB->dB8DTVALID) + '</td><td>' + CValToChar(QRYTRB->DATAATU) + '</td></tr>  ' + CRLF
                            lodd := IIF(lodd, .F., .T.)
                            lVencPrz := .F.  
                        Else    
                            /*If lVencPrz //If !lCheck .And. !lVencPrz
                                lVencPrz := .T.  
                            Endif  */                 
                                            
                            If !(QRYTRB->DiasVencimento <= 20) 
                                If lodd
                                    cHtmlBody := ' </tr><tr class="odd"><td>' + QRYTRB->B8_PRODUTO + '</td><td>' + QRYTRB->B8_LOCAL + '</td><td>' + CValToChar(QRYTRB->B8_SALDO) + '</td><td>' + CValToChar(QRYTRB->DiasVencimento) + '</td>'
                                    cHtmlBody += ' <td>' + QRYTRB->B1_DESC + '</td><td>' + QRYTRB->B8_LOTECTL + '</td><td>' + CValToChar(QRYTRB->dB8DTVALID) + '</td><td>' + CValToChar(QRYTRB->DATAATU) + '</td></tr> ' + CRLF //cHtmlBody += ' <td>' + QRYTRB->NOMETRANS + '</td><td>' + QRYTRB->RECURSO + '</td><td>' + CValToChar(StoD(QRYTRB->DTINICIAL)) + '</td><td>' + QRYTRB->HRINICIAL + '</td></tr> ' + CRLF
                                    lodd := .F.
                                Else
                                    cHtmlBody := ' </tr><td>' + QRYTRB->B8_PRODUTO + '</td><td>' + QRYTRB->B8_LOCAL + '</td><td>' + CValToChar(QRYTRB->B8_SALDO)+ '</td><td>' + CValToChar(QRYTRB->DiasVencimento) + '</td>'
                                    cHtmlBody += ' <td>' + QRYTRB->B1_DESC + '</td><td>' + QRYTRB->B8_LOTECTL + '</td><td>' + CValToChar(QRYTRB->dB8DTVALID) + '</td><td>' + CValToChar(QRYTRB->DATAATU) + '</td></tr> ' + CRLF //cHtmlBody += ' <td>' + QRYTRB->NOMETRANS + '</td><td>' + QRYTRB->RECURSO + '</td><td>' + CValToChar(StoD(QRYTRB->DTINICIAL)) + '</td><td>' + QRYTRB->HRINICIAL + '</td></tr> ' + CRLF
                                    lodd := .T.
                                Endif                        
                            ElseIf !((QRYTRB->DiasVencimento > 20) .AND. (QRYTRB->DiasVencimento <= 30))
                                If lodd
                                    cHtmlBody := ' </tr><tr class="odd"><td>' + QRYTRB->B8_PRODUTO + '</td><td>' + QRYTRB->B8_LOCAL + '</td><td>' + CValToChar(QRYTRB->B8_SALDO) + '</td><td>' + CValToChar(QRYTRB->DiasVencimento) + '</td>'
                                    cHtmlBody += ' <td>' + QRYTRB->B1_DESC + '</td><td>' + QRYTRB->B8_LOTECTL + '</td><td>' + CValToChar(QRYTRB->dB8DTVALID) + '</td><td>' + CValToChar(QRYTRB->DATAATU) + '</td></tr> ' + CRLF //cHtmlBody += ' <td>' + QRYTRB->NOMETRANS + '</td><td>' + QRYTRB->RECURSO + '</td><td>' + CValToChar(StoD(QRYTRB->DTINICIAL)) + '</td><td>' + QRYTRB->HRINICIAL + '</td></tr> ' + CRLF
                                    lodd := .F.
                                Else
                                    cHtmlBody := ' </tr><td>' + QRYTRB->B8_PRODUTO + '</td><td>' + QRYTRB->B8_LOCAL + '</td><td>' + CValToChar(QRYTRB->B8_SALDO)+ '</td><td>' + CValToChar(QRYTRB->DiasVencimento) + '</td>'
                                    cHtmlBody += ' <td>' + QRYTRB->B1_DESC + '</td><td>' + QRYTRB->B8_LOTECTL + '</td><td>' + CValToChar(QRYTRB->dB8DTVALID) + '</td><td>' + CValToChar(QRYTRB->DATAATU) + '</td></tr> ' + CRLF //cHtmlBody += ' <td>' + QRYTRB->NOMETRANS + '</td><td>' + QRYTRB->RECURSO + '</td><td>' + CValToChar(StoD(QRYTRB->DTINICIAL)) + '</td><td>' + QRYTRB->HRINICIAL + '</td></tr> ' + CRLF
                                    lodd := .T.
                                Endif                                   
                            EndIf 
                        EndIf
                    EndIf

                    oFWriter:WriteLine(cHtmlBody)
                EndIf
            Next nX    

            oFWriter:WriteLine(' </table></body></html> ' + CRLF)
            //Endif
            QRYTRB->(dbCloseArea())
        Endif 
    Endif
    // Finaliza e fecha o arquivo
    oFWriter:Close()

    FWRestArea(aArea)

    If !lVencPrz 
        If !lCheck
            PainelHTML(lRefreshPainel)

            //QRYTRB->(dbCloseArea())
            If MSGYESNO( "Continuar o cadastro dos itens com prazos críticos (20 ou 30 dias de vencimento)?","Sim ou Não")	
                lVencPrz := .T.
            Else		
                lVencPrz := .F.
            EndIf
        EndIf
    EndIf
Return lVencPrz
