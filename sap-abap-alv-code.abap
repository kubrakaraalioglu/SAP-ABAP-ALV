*TABLES: t001w, adrc, zkt_ar_002, wrf1, zmm_t_abw.
*
*SELECTION-SCREEN BEGIN OF BLOCK a1 WITH FRAME TITLE text-001.
*SELECT-OPTIONS  s_uyer FOR t001w-werks.
*
*SELECTION-SCREEN END OF BLOCK a1.
*
*DATA: lt_t001w      TYPE TABLE OF t001w,
*      lt_adrc       TYPE TABLE OF adrc,
*      lt_zkt_ar_002 TYPE TABLE OF zkt_ar_002,
*      lt_wrf1       TYPE TABLE OF wrf1,
*      lt_zmm_t_abw  TYPE TABLE OF zmm_t_abw.
*
*DATA: lt_fieldcatalog TYPE slis_t_fieldcat_alv,
*      ls_fieldcatalog TYPE slis_fieldcat_alv.
*
*DATA : BEGIN OF ls_data ,
*         werks      TYPE werks_d,
*         name1      TYPE name1,
*         regio      TYPE regio,
*         ort01      TYPE ort01,
*         street     TYPE ad_street,
*         house_num1 TYPE ad_hsnm1,
*         lat        TYPE zkt_ar_d001,
*         lon        TYPE zkt_ar_d002,
*         eroed      TYPE eroed,
*         schld      TYPE schld,
*         cogbg      TYPE zmm_e_cogbg,
*       END OF ls_data ,
*       lt_data LIKE TABLE OF ls_data.
*
*
*DATA : lv_locnr TYPE kunnr,
*       lv_cogbg TYPE zmm_e_cogbg.
*
*ls_fieldcatalog-fieldname = 'werks'.
*ls_fieldcatalog-seltext_m = '  Mağaza Kodu  '.
*APPEND ls_fieldcatalog TO lt_fieldcatalog.
*CLEAR ls_fieldcatalog.
*
*ls_fieldcatalog-fieldname = 'name1'.
*ls_fieldcatalog-seltext_m = 'Mağaza Adı'.
*APPEND ls_fieldcatalog TO lt_fieldcatalog.
*CLEAR ls_fieldcatalog.
*
*ls_fieldcatalog-fieldname = 'regio'.
*ls_fieldcatalog-seltext_m = 'Mağaza İl Kodu'.
*APPEND ls_fieldcatalog TO lt_fieldcatalog.
*CLEAR ls_fieldcatalog.
*
*ls_fieldcatalog-fieldname = 'ort01'.
*ls_fieldcatalog-seltext_m = 'Mağaza İl'.
*APPEND ls_fieldcatalog TO lt_fieldcatalog.
*CLEAR ls_fieldcatalog.
*
*ls_fieldcatalog-fieldname = 'street'.
*ls_fieldcatalog-seltext_m = 'Mağaza Adresi'.
*APPEND ls_fieldcatalog TO lt_fieldcatalog.
*CLEAR ls_fieldcatalog.
*
*
*ls_fieldcatalog-fieldname = 'house_num1'.
*ls_fieldcatalog-seltext_m = 'Mağaza Adres No'.
*APPEND ls_fieldcatalog TO lt_fieldcatalog.
*CLEAR ls_fieldcatalog.
*
*
*ls_fieldcatalog-fieldname = 'lat'.
*ls_fieldcatalog-seltext_m = 'Enlem'.
*APPEND ls_fieldcatalog TO lt_fieldcatalog.
*CLEAR ls_fieldcatalog.
*
*
*ls_fieldcatalog-fieldname = 'lon'.
*ls_fieldcatalog-seltext_m = 'Boylam'.
*APPEND ls_fieldcatalog TO lt_fieldcatalog.
*CLEAR ls_fieldcatalog.
*
*
*ls_fieldcatalog-fieldname = 'eroed'.
*ls_fieldcatalog-seltext_m = 'Mağaza Açılış Tarihi'.
*APPEND ls_fieldcatalog TO lt_fieldcatalog.
*CLEAR ls_fieldcatalog.
*
*ls_fieldcatalog-fieldname = 'schld'.
*ls_fieldcatalog-seltext_m = 'Mağaza Kapanış Tarihi'.
*APPEND ls_fieldcatalog TO lt_fieldcatalog.
*CLEAR ls_fieldcatalog.
*
*ls_fieldcatalog-fieldname = 'cogbg'.
*ls_fieldcatalog-seltext_m = 'Coğrafi Bölge Tanımı'.
*APPEND ls_fieldcatalog TO lt_fieldcatalog.
*
*START-OF-SELECTION.
*
*
*  SELECT werks ,  name1 , regio , ort01  ,adrnr
*         FROM t001w
*         INTO TABLE @DATA(lt_werks)
*         WHERE werks IN @s_uyer  .
*
*
*  LOOP AT lt_werks ASSIGNING FIELD-SYMBOL(<fs_werks>).
*    CLEAR : ls_data , lv_locnr , lv_cogbg.
*    MOVE-CORRESPONDING <fs_werks> TO ls_data .
*    SELECT SINGLE street  house_num1
*           FROM adrc
*           INTO ( ls_data-street , ls_data-house_num1 )
*           WHERE addrnumber =  <fs_werks>-adrnr .
*
*    SELECT SINGLE lat  lon
*           FROM zkt_ar_002
*           INTO ( ls_data-lat , ls_data-lon )
*           WHERE werks = <fs_werks>-werks .
*
*    lv_locnr = <fs_werks>-werks .
*
*    SELECT SINGLE  eroed schld
*     FROM wrf1
*     INTO ( ls_data-eroed , ls_data-schld )
*     WHERE locnr = lv_locnr .
*
*    SELECT  SINGLE cogbg
*           FROM zmm_t_abw
*           INTO lv_cogbg
*          WHERE werks = <fs_werks>-werks .
*    "lv_cogbg değeri ile ZMM_D_COGBG domain'ininden çektiğin tabloyu kullanarak açıklamasını bul .
*
*    APPEND ls_data TO lt_data.
*
*  ENDLOOP.
*
**  READ TABLE lt_data ASSIGNING FIELD-SYMBOL(<fs_data>) WITH KEY werks = '1001' .
*
*
*
*  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
*    EXPORTING
*      it_fieldcat = lt_fieldcatalog
*    TABLES
*      t_outtab    = lt_data.
*
*
*  IF sy-subrc <> 0.
*  ENDIF.