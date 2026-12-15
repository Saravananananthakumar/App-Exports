prompt --application/pages/page_00010
begin
--   Manifest
--     PAGE: 00010
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>24127997345443852773
,p_default_application_id=>227180
,p_default_id_offset=>0
,p_default_owner=>'WKSP_SARAVANA'
);
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'WORK_ORDER_DETAILS'
,p_alias=>'WORK-ORDER-DETAILS'
,p_step_title=>'WORK_ORDER_DETAILS'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(108686452912030376308)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(92514860270770281540)
,p_plug_name=>'WORK ORDER DETAILS'
,p_static_id=>'work-order-details'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(108686529786571376346)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(92514861195545281549)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(92514860270770281540)
,p_button_name=>'Back'
,p_static_id=>'back'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Back'
,p_button_position=>'CREATE'
,p_button_redirect_url=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.:::'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(92514860924051281547)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(92514860270770281540)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P10_WORK_ORDER_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(92514861023125281548)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(92514860270770281540)
,p_button_name=>'UPDATE'
,p_static_id=>'update'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Update'
,p_button_position=>'CREATE'
,p_button_condition=>'P10_WORK_ORDER_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(108793494615181759704)
,p_branch_name=>'GO_TO_PAGE11'
,p_branch_action=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'CREATE,UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(92514860507725281543)
,p_name=>'P10_PRODUCT_NAME'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(92514860270770281540)
,p_prompt=>'Product Name'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(108687400821823376384)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(92514860642391281544)
,p_name=>'P10_QUANTITY'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(92514860270770281540)
,p_prompt=>'Quantity'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(108687400821823376384)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(92514860315353281541)
,p_name=>'P10_WORK_ORDER_ID'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(92514860270770281540)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(92514860429467281542)
,p_name=>'P10_WORK_ORDER_NUMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(92514860270770281540)
,p_prompt=>'Wo number'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(108687400821823376384)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(108793494395057759701)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'DML-FORM'
,p_static_id=>'dml-form'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'DOY_CUST_DEMO_PKG.DOY_WO_DETAILS(',
'        LV_WO_ID        => :P10_WORK_ORDER_ID,',
'        LV_WO_NUMBER=>:P10_WORK_ORDER_NUMBER,',
'        LV_PRODUCT_NAME =>:P10_PRODUCT_NAME,',
'        LV_QUANTITY      => :P10_QUANTITY,',
'        LV_WO_FLAG =>''U''',
'    );',
'EXCEPTION',
'WHEN OTHERS THEN',
'RAISE_APPLICATION_ERROR(-20006,DBMS_UTILITY.FORMAT_ERROR_BACkTRACE||''-''||SQLERRM);',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Not Created! Please contact Admin!!'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(92514861023125281548)
,p_process_success_message=>'Successfully Updated!'
,p_internal_uid=>108793494395057759701
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(108793494507868759703)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'DML-insert'
,p_static_id=>'dml-insert'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'LV_WOID NUMBER;',
'BEGIN',
'SELECT MAX(WO_ID)+1 INTO LV_WOID FROM DOY_WORKORDER_TB;',
'',
'DOY_CUST_DEMO_PKG.DOY_WO_DETAILS(',
'        LV_WO_ID        => LV_WOID,',
'        LV_WO_NUMBER=>:P10_WORK_ORDER_NUMBER,',
'        LV_PRODUCT_NAME =>:P10_PRODUCT_NAME,',
'        LV_QUANTITY      => :P10_QUANTITY,',
'        LV_WO_FLAG =>''I''',
'    );',
'EXCEPTION',
'WHEN OTHERS THEN',
'RAISE_APPLICATION_ERROR(-20006,DBMS_UTILITY.FORMAT_ERROR_BACkTRACE||''-''||SQLERRM);',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Not Created! Please contact Admin!!'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(92514860924051281547)
,p_process_success_message=>'Successfully created!'
,p_internal_uid=>108793494507868759703
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(92514860877027281546)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Form-initialization'
,p_static_id=>'form-initialization'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'SELECT  WO_NUMBER, PRODUCT_NAME, QUANTITY ',
'INTO :P10_WORK_ORDER_NUMBER,:P10_PRODUCT_NAME,:P10_QUANTITY ',
'FROM DOY_WORKORDER_TB',
'WHERE WO_ID=:P10_WORK_ORDER_ID;',
'EXCEPTION',
'WHEN OTHERS THEN',
'NULL;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>92514860877027281546
);
wwv_flow_imp.component_end;
end;
/
