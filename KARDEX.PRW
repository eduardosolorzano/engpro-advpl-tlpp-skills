//Bibliotecas
#Include "Protheus.ch"
#Include "TopConn.ch"
 
//Constantes
#Define EOL    Chr(13) + Chr(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKARDEX    บAutor  ณWagner Gomes Costa  บ Data ณ  25/04/2020 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  PLANILHA COM MOVIMENTOS DOS PRODUTOS                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico AFIP                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function KARDEX()
	Local cTitulo	:= "Planilha dos movimentos por produto - AFIP                  "

	Local cDesc1	:= "Este programa emite uma planilha com a rela็ใo dos          "
	Local cDesc2	:= "movimentos dos produtos.                                    "
	Local cDesc3	:= "1-M๊s em Aberto ou 2-M๊s Fechado                            "
	Local cDesc4	:= "Os dados serใo selecionados de acordo os os parโmetros      "
	Local cDesc5	:= "fornecidos pelo usuแrio.                                    "
	Local cDesc6	:= "                                                            "
	Local cDesc7	:= "V20210215                                                                                 Especํfico AFIP."

	Local nOpca		:= 0
	Local cCadastro	:= ""
	Local aSays		:= {}
	Local aButtons	:= {}
	Local cPerg		:= "KARDEX1   "
	Local lRet		:= .t.
	Local cMsg		:= ""
	Local nRegs		:= 0
	
	Private cArquivo := ""

	AADD(aSays,OemToAnsi(cDesc1))
	AADD(aSays,OemToAnsi(cDesc2))
	AADD(aSays,OemToAnsi(cDesc3))
	AADD(aSays,OemToAnsi(cDesc4))
	AADD(aSays,OemToAnsi(cDesc5))
	AADD(aSays,OemToAnsi(cDesc6))
	AADD(aSays,OemToAnsi(cDesc7))

	cCadastro:=OemToAnsi(cTitulo) 

	MsgAlert( 'Selecione no ๚ltimo parโmetro.'+Chr(13)+Chr(10)+Chr(13)+Chr(10)+'1-Imprime apenas meses em aberto'+Chr(13)+Chr(10)+'2-Imprime apenas meses fechados', 'M๊s Aberto ou Fechado?' )

	If !Pergunte(cPerg,.T.)
		Return()
	EndIf

	AADD(aButtons, { 5,.T.,{|o| Pergunte(cPerg,.T.) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca:= 1,o:oWnd:End() } } )
	AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )

	FormBatch( cCadastro, aSays, aButtons )

	IF nOpcA == 1

		Processa({|| SelItens(@lRet,@cMsg,@nRegs)},"Seleciona Movimentos do estoque")
				
	Endif

Return()
    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSelItens  บAutor  ณWagner Gomes Costa  บ Data ณ  26/04/2020 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de sele็ใo dos dados.                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico AFIP                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SelItens(lRet,cMsg,nRegs)
    Local aArea         := GetArea()
    Local cQuery        := ""
    Local oFWMsExcel
    Local oExcel
    Local cArquivo      := GetTempPath()+"KARDEX-V"+DtoS(Date())+"-"+StrTran(Time(),":","")+".xml"
	Local cPeriodo		:= "De "+DtoC(MV_PAR11)+" At้ "+DtoC(MV_PAR12)

	cQuery += "SELECT "+Chr(13)+Chr(10)
	cQuery += 		"UN_NEGOCIO, "+Chr(13)+Chr(10)
	cQuery += 		"FILIAL, "+Chr(13)+Chr(10)
	cQuery += 		"DATAMOV, "+Chr(13)+Chr(10)
	cQuery += 		"TM, "+Chr(13)+Chr(10)
	cQuery += 		"CFOP, "+Chr(13)+Chr(10)
	cQuery += 		"TES, "+Chr(13)+Chr(10)
	cQuery += 		"TIPOMOV, "+Chr(13)+Chr(10)
	cQuery += 		"MOVIMENTO, "+Chr(13)+Chr(10)
	cQuery += 		"TIPO2, "+Chr(13)+Chr(10)
	cQuery += 		"CLI_FORNEC_CC, "+Chr(13)+Chr(10)
	cQuery += 		"REGIAO, "+Chr(13)+Chr(10)
	cQuery += 		"COORDENADORIA, "+Chr(13)+Chr(10)
	cQuery += 		"DOCUMENTO, "+Chr(13)+Chr(10)
	cQuery += 		"ITEM, "+Chr(13)+Chr(10)
	cQuery += 		"ARMAZ, "+Chr(13)+Chr(10)
	cQuery += 		"GRUPO, "+Chr(13)+Chr(10)
	cQuery += 		"POLEST, "+Chr(13)+Chr(10)
	cQuery += 		"PRODUTO, "+Chr(13)+Chr(10)
	cQuery += 		"DESC_PRODUTO, "+Chr(13)+Chr(10)
	cQuery += 		"UM, "+Chr(13)+Chr(10)
	cQuery += 		"QTD_ENT, "+Chr(13)+Chr(10)
	cQuery += 		"QTD_SAI, "+Chr(13)+Chr(10)
	cQuery += 		"UNIT, "+Chr(13)+Chr(10)
	cQuery += 		"VLR, "+Chr(13)+Chr(10)
	cQuery += 		"LOTE, "+Chr(13)+Chr(10)
	cQuery += 		"DTVALID, "+Chr(13)+Chr(10)
	cQuery += 		"CD_USUARIO, "+Chr(13)+Chr(10)
	cQuery += 		"LOGIN, "+Chr(13)+Chr(10)
	cQuery += 		"NO_USUARIO, "+Chr(13)+Chr(10)
	cQuery += 		"SEQUENCIAL "+Chr(13)+Chr(10)
	cQuery += "FROM "+Chr(13)+Chr(10)
	If MV_PAR18 == 1
		cQuery +=	"BI_NESS_KARDEX_CONF "+Chr(13)+Chr(10)
	Else
		cQuery += 	"BI_NESS_KARDEX "+Chr(13)+Chr(10)
	EndIf
	cQuery += "WHERE "+Chr(13)+Chr(10)
	cQuery += 		"Left(UN_NEGOCIO,2) BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "+Chr(13)+Chr(10)
	cQuery += "AND Left(FILIAL,2) BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "+Chr(13)+Chr(10)
	If !Empty(Alltrim(MV_PAR05)) .AND. Empty(Alltrim(MV_PAR06)) 
		cQuery += "AND left(FILIAL,2) NOT IN "+FormatIn(Upper(Alltrim(MV_PAR05)),";")+" "+CHR(13)+CHR(10) 
	EndIf
	If !Empty(Alltrim(MV_PAR06)) 
		cQuery += "AND left(FILIAL,2) IN "+FormatIn(Upper(Alltrim(MV_PAR06)),";")+" "+CHR(13)+CHR(10) 
	EndIf
	cQuery += "AND left(GRUPO,4) BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "+Chr(13)+Chr(10)
	cQuery += "AND PRODUTO BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "+Chr(13)+Chr(10)
	cQuery += "AND DATAMOV BETWEEN '"+DTOS(MV_PAR11)+"' AND '"+DTOS(MV_PAR12)+"' "+Chr(13)+Chr(10)
	If Alltrim(MV_PAR13) <> "*" 
		cQuery += "AND TES IN "+FormatIn(Upper(Alltrim(MV_PAR13)),";")+" "+CHR(13)+CHR(10)
	Else
		cQuery += "AND TES <> ' ' "+CHR(13)+CHR(10)
	EndIf 
	cQuery += "AND TM = ' ' "+CHR(13)+CHR(10)

	cQuery += "UNION ALL "+CHR(13)+CHR(10)

	cQuery += "SELECT "+Chr(13)+Chr(10)
	cQuery += 		"UN_NEGOCIO, "+Chr(13)+Chr(10)
	cQuery += 		"FILIAL, "+Chr(13)+Chr(10)
	cQuery += 		"DATAMOV, "+Chr(13)+Chr(10)
	cQuery += 		"TM, "+Chr(13)+Chr(10)
	cQuery += 		"CFOP, "+Chr(13)+Chr(10)
	cQuery += 		"TES, "+Chr(13)+Chr(10)
	cQuery += 		"TIPOMOV, "+Chr(13)+Chr(10)
	cQuery += 		"MOVIMENTO, "+Chr(13)+Chr(10)
	cQuery += 		"TIPO2, "+Chr(13)+Chr(10)
	cQuery += 		"CLI_FORNEC_CC, "+Chr(13)+Chr(10)
	cQuery += 		"REGIAO, "+Chr(13)+Chr(10)
	cQuery += 		"COORDENADORIA, "+Chr(13)+Chr(10)
	cQuery += 		"DOCUMENTO, "+Chr(13)+Chr(10)
	cQuery += 		"ITEM, "+Chr(13)+Chr(10)
	cQuery += 		"ARMAZ, "+Chr(13)+Chr(10)
	cQuery += 		"GRUPO, "+Chr(13)+Chr(10)
	cQuery += 		"POLEST, "+Chr(13)+Chr(10)
	cQuery += 		"PRODUTO, "+Chr(13)+Chr(10)
	cQuery += 		"DESC_PRODUTO, "+Chr(13)+Chr(10)
	cQuery += 		"UM, "+Chr(13)+Chr(10)
	cQuery += 		"QTD_ENT, "+Chr(13)+Chr(10)
	cQuery += 		"QTD_SAI, "+Chr(13)+Chr(10)
	cQuery += 		"UNIT, "+Chr(13)+Chr(10)
	cQuery += 		"VLR, "+Chr(13)+Chr(10)
	cQuery += 		"LOTE, "+Chr(13)+Chr(10)
	cQuery += 		"DTVALID, "+Chr(13)+Chr(10)
	cQuery += 		"CD_USUARIO, "+Chr(13)+Chr(10)
	cQuery += 		"LOGIN, "+Chr(13)+Chr(10)
	cQuery += 		"NO_USUARIO, "+Chr(13)+Chr(10)
	cQuery += 		"SEQUENCIAL "+Chr(13)+Chr(10)
	cQuery += "FROM "+Chr(13)+Chr(10)
	If MV_PAR18 == 1
		cQuery += 		"BI_NESS_KARDEX_CONF "+Chr(13)+Chr(10)
	Else
		cQuery += 	"BI_NESS_KARDEX "+Chr(13)+Chr(10)
	EndIf
	cQuery += "WHERE "+Chr(13)+Chr(10)
	cQuery += 		"Left(UN_NEGOCIO,2) BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "+Chr(13)+Chr(10)
	cQuery += "AND Left(FILIAL,2) BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "+Chr(13)+Chr(10)
	If !Empty(Alltrim(MV_PAR05)) .AND. Empty(Alltrim(MV_PAR06)) 
		cQuery += "AND left(FILIAL,2) NOT IN "+FormatIn(Upper(Alltrim(MV_PAR05)),";")+" "+CHR(13)+CHR(10) 
	EndIf
	If !Empty(Alltrim(MV_PAR06)) 
		cQuery += "AND left(FILIAL,2) IN "+FormatIn(Upper(Alltrim(MV_PAR06)),";")+" "+CHR(13)+CHR(10) 
	EndIf
	cQuery += "AND Left(GRUPO,4) BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "+Chr(13)+Chr(10)
	cQuery += "AND PRODUTO BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "+Chr(13)+Chr(10)
	cQuery += "AND DATAMOV BETWEEN '"+DTOS(MV_PAR11)+"' AND '"+DTOS(MV_PAR12)+"' "+Chr(13)+Chr(10)
	If Alltrim(MV_PAR14)<> "*" 
		cQuery += "AND TM IN "+FormatIn(Upper(Alltrim(MV_PAR14)),";")+" "+CHR(13)+CHR(10)
	Else
		cQuery += "AND TM <> ' ' "+CHR(13)+CHR(10)
	EndIf 
	cQuery += "AND TES = ' ' "+CHR(13)+CHR(10)

	cQuery += "UNION ALL "+CHR(13)+CHR(10)

	cQuery += "SELECT "+Chr(13)+Chr(10)
	cQuery += 		"UN_NEGOCIO, "+Chr(13)+Chr(10)
	cQuery += 		"FILIAL, "+Chr(13)+Chr(10)
	cQuery += 		"DATAMOV, "+Chr(13)+Chr(10)
	cQuery += 		"TM, "+Chr(13)+Chr(10)
	cQuery += 		"CFOP, "+Chr(13)+Chr(10)
	cQuery += 		"TES, "+Chr(13)+Chr(10)
	cQuery += 		"TIPOMOV, "+Chr(13)+Chr(10)
	cQuery += 		"MOVIMENTO, "+Chr(13)+Chr(10)
	cQuery += 		"TIPO2, "+Chr(13)+Chr(10)
	cQuery += 		"CLI_FORNEC_CC, "+Chr(13)+Chr(10)
	cQuery += 		"REGIAO, "+Chr(13)+Chr(10)
	cQuery += 		"COORDENADORIA, "+Chr(13)+Chr(10)
	cQuery += 		"DOCUMENTO, "+Chr(13)+Chr(10)
	cQuery += 		"ITEM, "+Chr(13)+Chr(10)
	cQuery += 		"ARMAZ, "+Chr(13)+Chr(10)
	cQuery += 		"GRUPO, "+Chr(13)+Chr(10)
	cQuery += 		"POLEST, "+Chr(13)+Chr(10)
	cQuery += 		"PRODUTO, "+Chr(13)+Chr(10)
	cQuery += 		"DESC_PRODUTO, "+Chr(13)+Chr(10)
	cQuery += 		"UM, "+Chr(13)+Chr(10)
	cQuery += 		"QTD_ENT, "+Chr(13)+Chr(10)
	cQuery += 		"QTD_SAI, "+Chr(13)+Chr(10)
	cQuery += 		"UNIT, "+Chr(13)+Chr(10)
	cQuery += 		"VLR, "+Chr(13)+Chr(10)
	cQuery += 		"LOTE, "+Chr(13)+Chr(10)
	cQuery += 		"DTVALID, "+Chr(13)+Chr(10)
	cQuery += 		"CD_USUARIO, "+Chr(13)+Chr(10)
	cQuery += 		"LOGIN, "+Chr(13)+Chr(10)
	cQuery += 		"NO_USUARIO, "+Chr(13)+Chr(10)
	cQuery += 		"SEQUENCIAL "+Chr(13)+Chr(10)
	cQuery += "FROM "+Chr(13)+Chr(10)
	If MV_PAR18 == 1
		cQuery += 	"BI_NESS_KARDEX_CONF "+Chr(13)+Chr(10)
	Else
		cQuery += 	"BI_NESS_KARDEX "+Chr(13)+Chr(10)
	EndIf
	cQuery += "WHERE "+Chr(13)+Chr(10)
	cQuery += 		"Left(UN_NEGOCIO,2) BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "+Chr(13)+Chr(10)
	cQuery += "AND Left(FILIAL,2) BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "+Chr(13)+Chr(10)
	If !Empty(Alltrim(MV_PAR05)) .AND. Empty(Alltrim(MV_PAR06)) 
		cQuery += "AND left(FILIAL,2) NOT IN "+FormatIn(Upper(Alltrim(MV_PAR05)),";")+" "+CHR(13)+CHR(10) 
	EndIf
	If !Empty(Alltrim(MV_PAR06)) 
		cQuery += "AND left(FILIAL,2) IN "+FormatIn(Upper(Alltrim(MV_PAR06)),";")+" "+CHR(13)+CHR(10) 
	EndIf
	cQuery += "AND Left(GRUPO,4) BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "+Chr(13)+Chr(10)
	cQuery += "AND PRODUTO BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "+Chr(13)+Chr(10)
	cQuery += "AND DATAMOV BETWEEN '"+DTOS(MV_PAR11)+"' AND '"+DTOS(MV_PAR12)+"' "+Chr(13)+Chr(10)
	If MV_PAR15 == 1
		cQuery += "AND RIGHT(CFOP,1)+'-'+RIGHT(TM,2) = '0-99' "+CHR(13)+CHR(10)
	EndIf
	cQuery += "AND TES = ' ' "+CHR(13)+CHR(10)
	cQuery += "AND TM = ' ' "+CHR(13)+CHR(10)

	cQuery += "UNION ALL "+CHR(13)+CHR(10)

	cQuery += "SELECT "+Chr(13)+Chr(10)
	cQuery += 		"UN_NEGOCIO, "+Chr(13)+Chr(10)
	cQuery += 		"FILIAL, "+Chr(13)+Chr(10)
	cQuery += 		"DATAMOV, "+Chr(13)+Chr(10)
	cQuery += 		"TM, "+Chr(13)+Chr(10)
	cQuery += 		"CFOP, "+Chr(13)+Chr(10)
	cQuery += 		"TES, "+Chr(13)+Chr(10)
	cQuery += 		"TIPOMOV, "+Chr(13)+Chr(10)
	cQuery += 		"MOVIMENTO, "+Chr(13)+Chr(10)
	cQuery += 		"TIPO2, "+Chr(13)+Chr(10)
	cQuery += 		"CLI_FORNEC_CC, "+Chr(13)+Chr(10)
	cQuery += 		"REGIAO, "+Chr(13)+Chr(10)
	cQuery += 		"COORDENADORIA, "+Chr(13)+Chr(10)
	cQuery += 		"DOCUMENTO, "+Chr(13)+Chr(10)
	cQuery += 		"ITEM, "+Chr(13)+Chr(10)
	cQuery += 		"ARMAZ, "+Chr(13)+Chr(10)
	cQuery += 		"GRUPO, "+Chr(13)+Chr(10)
	cQuery += 		"POLEST, "+Chr(13)+Chr(10)
	cQuery += 		"PRODUTO, "+Chr(13)+Chr(10)
	cQuery += 		"DESC_PRODUTO, "+Chr(13)+Chr(10)
	cQuery += 		"UM, "+Chr(13)+Chr(10)
	cQuery += 		"QTD_ENT, "+Chr(13)+Chr(10)
	cQuery += 		"QTD_SAI, "+Chr(13)+Chr(10)
	cQuery += 		"UNIT, "+Chr(13)+Chr(10)
	cQuery += 		"VLR, "+Chr(13)+Chr(10)
	cQuery += 		"LOTE, "+Chr(13)+Chr(10)
	cQuery += 		"DTVALID, "+Chr(13)+Chr(10)
	cQuery += 		"CD_USUARIO, "+Chr(13)+Chr(10)
	cQuery += 		"LOGIN, "+Chr(13)+Chr(10)
	cQuery += 		"NO_USUARIO, "+Chr(13)+Chr(10)
	cQuery += 		"SEQUENCIAL "+Chr(13)+Chr(10)
	cQuery += "FROM "+Chr(13)+Chr(10)
	If MV_PAR18 == 1
		cQuery += 		"BI_NESS_KARDEX_CONF "+Chr(13)+Chr(10)
	Else
		cQuery += 		"BI_NESS_KARDEX "+Chr(13)+Chr(10)
	EndIf
	cQuery += "WHERE "+Chr(13)+Chr(10)
	cQuery += 		"Left(UN_NEGOCIO,2) BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "+Chr(13)+Chr(10)
	cQuery += "AND Left(FILIAL,2) BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "+Chr(13)+Chr(10)
	If !Empty(Alltrim(MV_PAR05)) .AND. Empty(Alltrim(MV_PAR06)) 
		cQuery += "AND left(FILIAL,2) NOT IN "+FormatIn(Upper(Alltrim(MV_PAR05)),";")+" "+CHR(13)+CHR(10) 
	EndIf
	If !Empty(Alltrim(MV_PAR06)) 
		cQuery += "AND left(FILIAL,2) IN "+FormatIn(Upper(Alltrim(MV_PAR06)),";")+" "+CHR(13)+CHR(10) 
	EndIf
	cQuery += "AND Left(GRUPO,4) BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "+Chr(13)+Chr(10)
	cQuery += "AND PRODUTO BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "+Chr(13)+Chr(10)
	cQuery += "AND DATAMOV BETWEEN '"+DTOS(MV_PAR11)+"' AND '"+DTOS(MV_PAR12)+"' "+Chr(13)+Chr(10)
	If MV_PAR16 == 1
		cQuery += "AND RIGHT(CFOP,1)+'-'+RIGHT(TM,2) = '1-99' "+CHR(13)+CHR(10)
	EndIf
	cQuery += "AND TES = ' ' "+CHR(13)+CHR(10)
	cQuery += "AND TM = ' ' "+CHR(13)+CHR(10)

	cQuery += "UNION ALL "+CHR(13)+CHR(10)

	cQuery += "SELECT "+Chr(13)+Chr(10)
	cQuery += 		"UN_NEGOCIO, "+Chr(13)+Chr(10)
	cQuery += 		"FILIAL, "+Chr(13)+Chr(10)
	cQuery += 		"DATAMOV, "+Chr(13)+Chr(10)
	cQuery += 		"TM, "+Chr(13)+Chr(10)
	cQuery += 		"CFOP, "+Chr(13)+Chr(10)
	cQuery += 		"TES, "+Chr(13)+Chr(10)
	cQuery += 		"TIPOMOV, "+Chr(13)+Chr(10)
	cQuery += 		"MOVIMENTO, "+Chr(13)+Chr(10)
	cQuery += 		"TIPO2, "+Chr(13)+Chr(10)
	cQuery += 		"CLI_FORNEC_CC, "+Chr(13)+Chr(10)
	cQuery += 		"REGIAO, "+Chr(13)+Chr(10)
	cQuery += 		"COORDENADORIA, "+Chr(13)+Chr(10)
	cQuery += 		"DOCUMENTO, "+Chr(13)+Chr(10)
	cQuery += 		"ITEM, "+Chr(13)+Chr(10)
	cQuery += 		"ARMAZ, "+Chr(13)+Chr(10)
	cQuery += 		"GRUPO, "+Chr(13)+Chr(10)
	cQuery += 		"POLEST, "+Chr(13)+Chr(10)
	cQuery += 		"PRODUTO, "+Chr(13)+Chr(10)
	cQuery += 		"DESC_PRODUTO, "+Chr(13)+Chr(10)
	cQuery += 		"UM, "+Chr(13)+Chr(10)
	cQuery += 		"QTD_ENT, "+Chr(13)+Chr(10)
	cQuery += 		"QTD_SAI, "+Chr(13)+Chr(10)
	cQuery += 		"UNIT, "+Chr(13)+Chr(10)
	cQuery += 		"VLR, "+Chr(13)+Chr(10)
	cQuery += 		"LOTE, "+Chr(13)+Chr(10)
	cQuery += 		"DTVALID, "+Chr(13)+Chr(10)
	cQuery += 		"CD_USUARIO, "+Chr(13)+Chr(10)
	cQuery += 		"LOGIN, "+Chr(13)+Chr(10)
	cQuery += 		"NO_USUARIO, "+Chr(13)+Chr(10)
	cQuery += 		"SEQUENCIAL "+Chr(13)+Chr(10)
	cQuery += "FROM "+Chr(13)+Chr(10)
	If MV_PAR18 == 1
		cQuery += 	"BI_NESS_KARDEX_CONF "+Chr(13)+Chr(10)
	ELSE
		cQuery += 	"BI_NESS_KARDEX "+Chr(13)+Chr(10)
	EndIf
	cQuery += "WHERE "+Chr(13)+Chr(10)
	cQuery += 		"Left(UN_NEGOCIO,2) BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "+Chr(13)+Chr(10)
	cQuery += "AND Left(FILIAL,2) BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "+Chr(13)+Chr(10)
	If !Empty(Alltrim(MV_PAR05)) .AND. Empty(Alltrim(MV_PAR06)) 
		cQuery += "AND left(FILIAL,2) NOT IN "+FormatIn(Upper(Alltrim(MV_PAR05)),";")+" "+CHR(13)+CHR(10) 
	EndIf
	If !Empty(Alltrim(MV_PAR06)) 
		cQuery += "AND left(FILIAL,2) IN "+FormatIn(Upper(Alltrim(MV_PAR05)),";")+" "+CHR(13)+CHR(10) 
	EndIf
	cQuery += "AND Left(GRUPO,4) BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "+Chr(13)+Chr(10)
	cQuery += "AND PRODUTO BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "+Chr(13)+Chr(10)
	cQuery += "AND DATAMOV BETWEEN '"+DTOS(MV_PAR11)+"' AND '"+DTOS(MV_PAR12)+"' "+Chr(13)+Chr(10)
	If MV_PAR17 == 2
		cQuery += "AND RIGHT(CFOP,1)+'-'+RIGHT(TM,2) = '4-99' "+CHR(13)+CHR(10)
	EndIf
	cQuery += "AND TES = ' ' "+CHR(13)+CHR(10)
	cQuery += "AND TM = ' ' "+CHR(13)+CHR(10)

	cQuery += "ORDER BY "+CHR(13)+CHR(10)
	cQuery += 		"UN_NEGOCIO, "+Chr(13)+Chr(10)
	cQuery += 		"FILIAL, "+Chr(13)+Chr(10)
	cQuery += 		"DATAMOV, "+Chr(13)+Chr(10)
	cQuery += 		"GRUPO, "+Chr(13)+Chr(10)
	cQuery += 		"PRODUTO, "+Chr(13)+Chr(10)
	cQuery += 		"DOCUMENTO, "+Chr(13)+Chr(10)
	cQuery += 		"ITEM, "+Chr(13)+Chr(10)
	cQuery += 		"ARMAZ "+Chr(13)+Chr(10)

	Memowrite("kardex.sql",cQuery)

    TCQuery cQuery New Alias "TRB"
	dbGotop()
	TRB->(dbEval( { || nRegs++ } ,, { || !Eof() } ))
	dbGotop()
		
	ProcRegua( nRegs )

    //ApMsgInfo("Query Ok")
    //Criando o objeto que irรก gerar o conteรบdo do Excel
    oFWMsExcel := FWMSExcel():New()
	
    oFWMsExcel:AddworkSheet("KARDEX")
        //Criando a Tabela
        oFWMsExcel:AddTable( "KARDEX",cPeriodo)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"UN_NEGOCIO",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"FILIAL",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"DATAMOV",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"TM",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"CFOP",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"TES",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"TIPOMOV",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"MOVIMENTO",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"TIPO2",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"CLI_FORNEC_CC",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"REGIAO",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"COORDENADORIA",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"DOCUMENTO",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"ITEM",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"ARMAZ",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"GRUPO",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"POLEST",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"PRODUTO",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"DESC_PRODUTO",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"UM",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"QTD_ENT",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"QTD_SAI",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"UNIT",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"VLR",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"LOTE",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"DTVALID",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"CD_USUARIO",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"LOGIN",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"NO_USUARIO",1)
        oFWMsExcel:AddColumn("KARDEX",cPeriodo,"SEQUENCIAL",1)
 
        //Criando as Linhas... Enquanto nรฃo for fim da query
 
        While !(TRB->(EoF()))
            oFWMsExcel:AddRow("KARDEX",cPeriodo,{;
                                                    TRB->UN_NEGOCIO,;					
                                                    TRB->FILIAL,;					
                                                    TRB->DATAMOV,;					
													TRB->TM,;					
                                                    TRB->CFOP,;					
                                                    TRB->TES,;					
													TRB->TIPOMOV,;					
                                                    TRB->MOVIMENTO,;					
                                                    TRB->TIPO2,;					
													TRB->CLI_FORNEC_CC,;					
                                                    TRB->REGIAO,;					
                                                    TRB->COORDENADORIA,;					
													TRB->DOCUMENTO,;					
                                                    TRB->ITEM,;					
                                                    TRB->ARMAZ,;					
													TRB->GRUPO,;					
                                                    TRB->POLEST,;					
                                                    TRB->PRODUTO,;					
                                                    TRB->DESC_PRODUTO,;					
													TRB->UM,;					
                                                    TRB->QTD_ENT,;					
                                                    TRB->QTD_SAI,;					
													TRB->UNIT,;					
                                                    TRB->VLR,;					
													TRB->LOTE,;					
                                                    TRB->DTVALID,;					
													TRB->CD_USUARIO,;					
                                                    TRB->LOGIN,;					
													TRB->NO_USUARIO,;					
                                                    TRB->SEQUENCIAL;			
                                                    })
         
            //Pulando Registro
            TRB->(DbSkip())
			IncProc()

        EndDo

		Processa({|| Planilha(cArquivo,@oFWMsExcel,@oExcel)},"Aguarde a abertura do arquivo "+EOL+cArquivo)

    TRB->(DbCloseArea())
    RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPlanilha  บAutor  ณWagner Gomes Costa  บ Data ณ  26/04/2020 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Abre a planilha propriamente                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico AFIP                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Planilha(cArquivo,oFWMsExcel,oExcel)
    
	ProcRegua( 1 )
	IncProc("Aguarde")

	//Ativando o arquivo e gerando o xml
    oFWMsExcel:Activate()
    oFWMsExcel:GetXMLFile(cArquivo)
    oExcel := MsExcel():New()		//Abre uma nova conexใo com Excel
    oExcel:WorkBooks:Open(cArquivo)	//Abre uma planilha
    oExcel:SetVisible(.T.)			//Visualiza a planilha
    oExcel:Destroy()				//Encerra o processo do gerenciador de tarefas
    
Return
