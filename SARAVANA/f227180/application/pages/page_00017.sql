prompt --application/pages/page_00017
begin
--   Manifest
--     PAGE: 00017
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
 p_id=>17
,p_name=>'VENDOR DETAILS FORM'
,p_alias=>'VENDOR-DETAILS-FORM'
,p_step_title=>'VENDOR DETAILS FORM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(108686452912030376308)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(108841507354916630503)
,p_plug_name=>'VENDOR DETAILS FORM'
,p_static_id=>'vendor-details-form'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'N'
,p_plug_template=>wwv_flow_imp.id(108686529786571376346)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'DOY_VENDOR_TB'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_query_headings_type=>'COLON_DELMITED_LIST'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(108841510486696630507)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(108841507354916630503)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:15:&SESSION.::&DEBUG.:::'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(108841511844463630508)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(108841507354916630503)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P17_VENDOR_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(108841511049634630507)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(108841507354916630503)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P17_VENDOR_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(108841511417586630507)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(108841507354916630503)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P17_VENDOR_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(108841512185634630508)
,p_branch_name=>'Go To Page '
,p_branch_action=>'f?p=&APP_ID.:15:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(108841507690496630504)
,p_name=>'P17_VENDOR_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(108841507354916630503)
,p_item_source_plug_id=>wwv_flow_imp.id(108841507354916630503)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Vendor Id'
,p_source=>'VENDOR_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_label_alignment=>'RIGHT'
,p_field_template=>wwv_flow_imp.id(108687400821823376384)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(108841508471561630505)
,p_name=>'P17_VENDOR_LOCATION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(108841507354916630503)
,p_item_source_plug_id=>wwv_flow_imp.id(108841507354916630503)
,p_prompt=>'Vendor Location'
,p_source=>'VENDOR_LOCATION'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>500
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(108687400821823376384)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(108841508842474630506)
,p_name=>'P17_VENDOR_MOB_NUMBER'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(108841507354916630503)
,p_item_source_plug_id=>wwv_flow_imp.id(108841507354916630503)
,p_prompt=>'Vendor Mob Number'
,p_source=>'VENDOR_MOB_NUMBER'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_colspan=>6
,p_field_template=>wwv_flow_imp.id(108687400821823376384)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(108841508030018630504)
,p_name=>'P17_VENDOR_NAME'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(108841507354916630503)
,p_item_source_plug_id=>wwv_flow_imp.id(108841507354916630503)
,p_prompt=>'Vendor Name'
,p_source=>'VENDOR_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>500
,p_field_template=>wwv_flow_imp.id(108687400821823376384)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(108841512682494630509)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(108841507354916630503)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form VENDOR DETAILS FORM'
,p_static_id=>'initialize-form-vendor-details-form'
,p_internal_uid=>108841512682494630509
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(108841513000309630509)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(108841507354916630503)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form VENDOR DETAILS FORM'
,p_static_id=>'process-form-vendor-details-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'dml_plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'BEGIN',
    'DOY_CUST_DEMO_PKG.DOY_VENDOR_DETAILS(',
    'LV_VENDOR_ID =>:P17_VENDOR_ID,',
    'LV_VENDOR_NAME =>:P17_VENDOR_NAME,',
    'LV_VENDOR_LOCATION =>:P17_VENDOR_LOCATION,',
    'LV_VENDOR_MOB_NUM =>:P17_VENDOR_MOB_NUMBER,',
    'LV_VENDOR_DML_FLG =>''U''',
    ');',
    'EXCEPTION',
    'WHEN OTHERS THEN',
    'RAISE_APPLICATION_ERROR(-20006,DBMS_UTILITY.FORMAT_ERROR_BACKTRACE||''-''||SQLERRM);',
    'END;')),
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'target_type', 'PLSQL_CODE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(108841511417586630507)
,p_internal_uid=>108841513000309630509
);
wwv_flow_imp.component_end;
end;
/
