prompt --application/pages/page_00007
begin
--   Manifest
--     PAGE: 00007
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
 p_id=>7
,p_name=>'Vendor_location_details'
,p_alias=>'VENDOR-LOCATION-DETAILS'
,p_step_title=>'Vendor_location_details'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(108686452912030376308)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(108767023301753580562)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'N'
,p_plug_template=>wwv_flow_imp.id(108686542162738376352)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(108686426325897376293)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>wwv_flow_imp.id(108687404966936376386)
,p_plug_query_headings_type=>'COLON_DELMITED_LIST'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(108767024057484580611)
,p_plug_name=>'Vendor_Location_Details'
,p_static_id=>'vendor-location-details'
,p_title=>'Vendor Location Details'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(108686463002021376313)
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
 p_id=>wwv_flow_imp.id(108767027269548580614)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(108767024057484580611)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(108767028695683580615)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(108767024057484580611)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P7_VENDOR_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(108767027829061580615)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(108767024057484580611)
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
,p_button_condition=>'P7_VENDOR_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(108767028284330580615)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(108767024057484580611)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P7_VENDOR_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(108767028988765580615)
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(108767024454774580612)
,p_name=>'P7_VENDOR_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(108767024057484580611)
,p_item_source_plug_id=>wwv_flow_imp.id(108767024057484580611)
,p_item_default=>'DOY_VENDOR_TB_VENID_SEQ'
,p_item_default_type=>'SEQUENCE'
,p_source=>'VENDOR_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(108767025242178580613)
,p_name=>'P7_VENDOR_LOCATION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(108767024057484580611)
,p_item_source_plug_id=>wwv_flow_imp.id(108767024057484580611)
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
 p_id=>wwv_flow_imp.id(108767025682142580613)
,p_name=>'P7_VENDOR_MOB_NUMBER'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(108767024057484580611)
,p_item_source_plug_id=>wwv_flow_imp.id(108767024057484580611)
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
 p_id=>wwv_flow_imp.id(108767024859141580612)
,p_name=>'P7_VENDOR_NAME'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(108767024057484580611)
,p_item_source_plug_id=>wwv_flow_imp.id(108767024057484580611)
,p_prompt=>'Vendor Name'
,p_source=>'VENDOR_NAME'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'SELECT VENDOR_NAME||''/''||VENDOR_ID AS DISPLAY,VENDOR_NAME AS RETURN FROM DOY_VENDOR_TB;'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(108687400821823376384)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(108767029453402580616)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(108767024057484580611)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Vendor_location_details'
,p_static_id=>'initialize-form-vendor-location-details'
,p_internal_uid=>108767029453402580616
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(108767029876729580616)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(108767024057484580611)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Vendor_location_details'
,p_static_id=>'process-form-vendor-location-details'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'dml_plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'BEGIN',
    'IF :APEX$ROWSTATUS=''U'' THEN',
    'DOY_CUST_DEMO_PKG.DOY_VENDOR_DETAILS(',
    '    LV_VENDOR_ID => :P7_VENDOR_ID,',
    '    LV_VENDOR_NAME =>:P7_VENDOR_NAME,',
    '    LV_VENDOR_LOCATION =>:P7_VENDOR_LOCATION,',
    '    LV_VENDOR_MOB_NUM =>:P7_VENDOR_MOB_NUMBER,',
    '    LV_VENDOR_DML_FLG =>''U''',
    ');',
    'END IF;',
    'EXCEPTION',
    'WHEN OTHERS THEN',
    'RAISE_APPLICATION_ERROR(-20006,''ERROR OCCURED IN DML OPERATION'');',
    'END;')),
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'target_type', 'PLSQL_CODE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>108767029876729580616
);
wwv_flow_imp.component_end;
end;
/
