prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>24127997345443852773
,p_default_application_id=>227180
,p_default_id_offset=>0
,p_default_owner=>'WKSP_SARAVANA'
);
end;
/
 
prompt APPLICATION 227180 - Demo-App
--
-- Application Export:
--   Application:     227180
--   Name:            Demo-App
--   Exported By:     DEMO
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     11
--       Items:                   19
--       Processes:               13
--       Regions:                 15
--       Buttons:                 17
--     Shared Components:
--       Logic:
--         Build Options:          1
--       Navigation:
--         Lists:                  2
--         Breadcrumbs:            1
--           Entries:              7
--       Security:
--         Authentication:         1
--         Authorization:          1
--       User Interface:
--         Themes:                 1
--         Templates:
--           Page:                10
--           Region:              21
--           Label:                7
--           List:                13
--           Popup LOV:            1
--           Breadcrumb:           1
--           Button:               3
--           Report:              12
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Excluded
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_SARAVANA')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Demo-App')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'DEMO-APP')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'03A4F0F4578BFA5E0D9FB696C562B0BCA2FDE1B2633ECFC7EB04A42F05E5B643'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'21.2'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_direction_right_to_left=>'N'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(108686426098079376293)
,p_application_tab_set=>0
,p_logo_type=>'T'
,p_logo_text=>'Demo-App'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_exact_substitutions_only=>'Y'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_modernization_available=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'Demo-App'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>6
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(108686426888936376294)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>wwv_flow_imp.id(108687391151053376378)
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(108687516445026376532)
,p_nav_bar_list_template_id=>wwv_flow_imp.id(108687390766716376378)
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/shared_components/plugins/template_component/theme_42_avatar
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(108687405360870376387)
,p_plugin_type=>'TEMPLATE COMPONENT'
,p_theme_id=>nvl(wwv_flow_application_install.get_theme_id, '42')
,p_name=>'THEME_42$AVATAR'
,p_display_name=>'Avatar'
,p_apexlang_name=>'avatar'
,p_supported_component_types=>'PARTIAL'
,p_image_prefix=>nvl(wwv_flow_application_install.get_static_plugin_file_prefix('TEMPLATE COMPONENT','THEME_42$AVATAR'),'')
,p_partial_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{if APEX$IS_LAZY_LOADING/}',
'  <span class="t-Avatar is-placeholder{if ?SHAPE/} #SHAPE#{endif/}{if ?SIZE/} #SIZE#{endif/}{if ?CSS_CLASSES/} #CSS_CLASSES#{endif/}"></span>',
'{else/}',
'  {if ?LINK/}<a href="#LINK#" #LINK_ATTR#{else/}<span{endif/} class="t-Avatar{if ?TYPE/} t-Avatar--{if ?IMAGE/}image{else/}{if ?INITIALS/}initials{else/}icon{endif/}{endif/}{endif/}{if ?SHAPE/} #SHAPE#{endif/}{if ?SIZE/} #SIZE#{endif/}{if ?ICON/} #IC'
||'ON#{else/} fa fa-user{endif/}{if ?CSS_CLASSES/} #CSS_CLASSES#{endif/} u-color" {if !IMAGE/}{if DESCRIPTION/} role="img" aria-label="#DESCRIPTION#" title="#DESCRIPTION#"{else/} role="presentation"{endif/}{endif/}>{if IMAGE/}<img src="#IMAGE#" alt="#DE'
||'SCRIPTION#"{if ?DESCRIPTION/} title="#DESCRIPTION#"{endif/} loading="lazy" />{else/}{if ?INITIALS/}#INITIALS#{endif/}{endif/}{if ?LINK/}</a>{else/}</span>{endif/}',
'{endif/}'))
,p_default_escape_mode=>'HTML'
,p_translate_this_template=>false
,p_api_version=>2
,p_standard_attributes=>'REGION_TEMPLATE'
,p_substitute_attributes=>true
,p_reference_id=>wwv_imp_util.get_subscription_id(1564363394689414260,2700,'TEMPLATE COMPONENT',8842,'avatar','universal-theme')
,p_version_scn=>'133929266'
,p_subscribe_plugin_settings=>true
,p_help_text=>'Display an image, icon, or initials. Available as a partial template to display a single row.'
,p_version_identifier=>'1.0'
,p_files_version=>1
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687413398047376396)
,p_plugin_id=>wwv_flow_imp.id(108687405360870376387)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>8
,p_display_sequence=>80
,p_static_id=>'CSS_CLASSES'
,p_prompt=>'CSS Classes'
,p_apexlang_name=>'cssClasses'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_common=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Enter classes to add to this component. You may add multiple classes by separating them with a space.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687407477100376391)
,p_plugin_id=>wwv_flow_imp.id(108687405360870376387)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>55
,p_static_id=>'DESCRIPTION'
,p_prompt=>'Description'
,p_apexlang_name=>'description'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Enter a short description of the image/icon or select a source column from the quick pick options. This will be used as title & alt text for the avatar image/icon.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687408055761376391)
,p_plugin_id=>wwv_flow_imp.id(108687405360870376387)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>5
,p_display_sequence=>50
,p_static_id=>'ICON'
,p_prompt=>'Icon'
,p_apexlang_name=>'icon'
,p_attribute_type=>'ICON'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687405652637376389)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'ICON'
,p_help_text=>'Enter an icon class or use the Pick Icon dialog to select the icon you want to add to display in the avatar.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687407132084376390)
,p_plugin_id=>wwv_flow_imp.id(108687405360870376387)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>20
,p_static_id=>'IMAGE'
,p_prompt=>'Image'
,p_apexlang_name=>'image'
,p_attribute_type=>'MEDIA'
,p_is_required=>false
,p_sample_data_value=>'#APEX_FILES#apex_ui/img/favicons/app-artwork-catalog.png'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687405652637376389)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'IMAGE'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use the Media popup dialog to select a source for the avatar image.</p>',
'',
'<p>Available options include:',
'<ul>',
'<li>URL</li>',
'<li>BLOB Column</li>',
'<li>URL Column</li>',
'</ul>',
'</p>'))
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687407701851376391)
,p_plugin_id=>wwv_flow_imp.id(108687405360870376387)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>40
,p_static_id=>'INITIALS'
,p_prompt=>'Initials'
,p_apexlang_name=>'initials'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>false
,p_escape_mode=>'HTML'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687405652637376389)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'INITIALS'
,p_help_text=>'Select the source column to be displayed within each avatar. Only varchar2 data types are supported.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687408315824376392)
,p_plugin_id=>wwv_flow_imp.id(108687405360870376387)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>6
,p_display_sequence=>60
,p_static_id=>'SHAPE'
,p_prompt=>'Shape'
,p_apexlang_name=>'shape'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_null_text=>'Default'
,p_help_text=>'Select the shape of the avatar. Default inherits the shape set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687409061913376392)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687408315824376392)
,p_display_sequence=>20
,p_display_value=>'Circular'
,p_return_value=>'t-Avatar--circle'
,p_apexlang_name=>'circular'
,p_help_text=>'Displayed within a circular shape.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687409853069376393)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687408315824376392)
,p_display_sequence=>40
,p_display_value=>'No Shape'
,p_return_value=>'t-Avatar--noShape'
,p_apexlang_name=>'noShape'
,p_help_text=>'Displayed inline without a containing shape.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687408641032376392)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687408315824376392)
,p_display_sequence=>10
,p_display_value=>'Rounded'
,p_return_value=>'t-Avatar--rounded'
,p_apexlang_name=>'rounded'
,p_help_text=>'Displayed within a square with rounded corners.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687409409974376393)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687408315824376392)
,p_display_sequence=>30
,p_display_value=>'Square'
,p_return_value=>'t-Avatar--square'
,p_apexlang_name=>'square'
,p_help_text=>'Displayed within a square shape.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687410294133376393)
,p_plugin_id=>wwv_flow_imp.id(108687405360870376387)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>7
,p_display_sequence=>70
,p_static_id=>'SIZE'
,p_prompt=>'Size'
,p_apexlang_name=>'size'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_null_text=>'Default'
,p_help_text=>'Set the size of the avatar. The default inherits the sizing set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687412917456376396)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687410294133376393)
,p_display_sequence=>70
,p_display_value=>'Extra Extra Large'
,p_return_value=>'t-Avatar--xxl'
,p_apexlang_name=>'extraExtraLarge'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687410567886376394)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687410294133376393)
,p_display_sequence=>10
,p_display_value=>'Extra Extra Small'
,p_return_value=>'t-Avatar--xxs'
,p_apexlang_name=>'extraExtraSmall'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687412574494376396)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687410294133376393)
,p_display_sequence=>60
,p_display_value=>'Extra Large'
,p_return_value=>'t-Avatar--xl'
,p_apexlang_name=>'extraLarge'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687410919007376394)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687410294133376393)
,p_display_sequence=>20
,p_display_value=>'Extra Small'
,p_return_value=>'t-Avatar--xs'
,p_apexlang_name=>'extraSmall'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687412109108376395)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687410294133376393)
,p_display_sequence=>50
,p_display_value=>'Large'
,p_return_value=>'t-Avatar--lg'
,p_apexlang_name=>'large'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687411736761376395)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687410294133376393)
,p_display_sequence=>40
,p_display_value=>'Medium'
,p_return_value=>'t-Avatar--md'
,p_apexlang_name=>'medium'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687411393735376395)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687410294133376393)
,p_display_sequence=>30
,p_display_value=>'Small'
,p_return_value=>'t-Avatar--sm'
,p_apexlang_name=>'small'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687405652637376389)
,p_plugin_id=>wwv_flow_imp.id(108687405360870376387)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_static_id=>'TYPE'
,p_prompt=>'Type'
,p_apexlang_name=>'type'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_default_value=>'IMAGE'
,p_sample_data_value=>'IMAGE'
,p_escape_mode=>'HTML'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_help_text=>'Select the type of content that will be displayed in the avatar.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687406797577376390)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687405652637376389)
,p_display_sequence=>30
,p_display_value=>'Icon'
,p_return_value=>'ICON'
,p_apexlang_name=>'icon'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687405924592376389)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687405652637376389)
,p_display_sequence=>10
,p_display_value=>'Image'
,p_return_value=>'IMAGE'
,p_apexlang_name=>'image'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687406309109376390)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687405652637376389)
,p_display_sequence=>20
,p_display_value=>'Initials'
,p_return_value=>'INITIALS'
,p_apexlang_name=>'initials'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110487456259804490140)
,p_plugin_id=>wwv_flow_imp.id(108687405360870376387)
,p_name=>'Link'
,p_static_id=>'LINK'
,p_apexlang_name=>'link'
,p_display_sequence=>10
,p_is_quick_pick=>true
,p_type=>'LINK'
);
end;
/
prompt --application/shared_components/plugins/template_component/theme_42_badge
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(108687414463907376401)
,p_plugin_type=>'TEMPLATE COMPONENT'
,p_theme_id=>nvl(wwv_flow_application_install.get_theme_id, '42')
,p_name=>'THEME_42$BADGE'
,p_display_name=>'Badge'
,p_apexlang_name=>'badge'
,p_supported_component_types=>'PARTIAL:REPORT'
,p_image_prefix=>nvl(wwv_flow_application_install.get_static_plugin_file_prefix('TEMPLATE COMPONENT','THEME_42$BADGE'),'')
,p_partial_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{if APEX$IS_LAZY_LOADING/}',
'  <span class="t-Badge is-placeholder{if ?SIZE/} #SIZE#{endif/}{if ?SHAPE/} #SHAPE#{endif/}"></span>',
'{else/}',
'  {if ?LINK/}<a href="#LINK#" #LINK_ATTR#{else/}<span{endif/} class="t-Badge{if ?STATE/} t-Badge--#STATE#{endif/}{if ?STYLE/} #STYLE#{endif/}{if ?SIZE/} #SIZE#{endif/}{if ?SHAPE/} #SHAPE#{endif/}" role="status" aria-label="#LABEL!STRIPHTML# #VALUE#" '
||'title="#LABEL!STRIPHTML# #VALUE#">',
'    {if ?ICON/}<span class="t-Badge-icon #ICON#" aria-hidden="true"></span>{endif/}',
'    {if LABEL_DISPLAY/}<span class="t-Badge-label">#LABEL#</span>{endif/}',
'    <span class="t-Badge-value">#VALUE#</span>',
'  {if ?LINK/}</a>{else/}</span>{endif/}',
'{endif/}',
''))
,p_default_escape_mode=>'HTML'
,p_translate_this_template=>true
,p_api_version=>1
,p_report_body_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{if !APEX$HAS_MESSAGE/}',
'  <ul class="t-Badges #APEX$COMPONENT_CSS_CLASSES#">#APEX$ROWS#</ul>',
'{endif/}'))
,p_report_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-Badges-item" #APEX$ROW_IDENTIFICATION#>#APEX$PARTIAL#</li>',
''))
,p_report_placeholder_count=>1
,p_standard_attributes=>'REGION_TEMPLATE'
,p_substitute_attributes=>true
,p_reference_id=>wwv_imp_util.get_subscription_id(1564377533892414278,2700,'TEMPLATE COMPONENT',8842,'badge','universal-theme')
,p_version_scn=>'133929097'
,p_subscribe_plugin_settings=>true
,p_help_text=>'Display content within a badge. Available for multiple report rows or a single row.'
,p_version_identifier=>'1.0'
,p_files_version=>1
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687415602552376403)
,p_plugin_id=>wwv_flow_imp.id(108687414463907376401)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>40
,p_static_id=>'ICON'
,p_prompt=>'Icon'
,p_apexlang_name=>'icon'
,p_attribute_type=>'ICON'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Enter an icon class or use the Pick Icon dialog to select the icon you want to add to display in the badge.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687414739510376402)
,p_plugin_id=>wwv_flow_imp.id(108687414463907376401)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_static_id=>'LABEL'
,p_prompt=>'Label'
,p_apexlang_name=>'label'
,p_attribute_type=>'TEXT'
,p_is_required=>true
,p_escape_mode=>'RAW'
,p_is_translatable=>true
,p_help_text=>'Enter a value for the badge label or select a source column from the quick pick options.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687415950677376403)
,p_plugin_id=>wwv_flow_imp.id(108687414463907376401)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>5
,p_display_sequence=>50
,p_static_id=>'LABEL_DISPLAY'
,p_prompt=>'Display Label'
,p_apexlang_name=>'displayLabel'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Specify whether to display or hide the badge label. When set to Yes, the badge label will be displayed in addition to the badge value. When set to No, only the badge value will be displayed.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687417362895376405)
,p_plugin_id=>wwv_flow_imp.id(108687414463907376401)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>7
,p_display_sequence=>70
,p_static_id=>'SHAPE'
,p_prompt=>'Shape'
,p_apexlang_name=>'shape'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_null_text=>'Default'
,p_help_text=>'Select the shape of the badge. Default inherits the shape set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687418052648376405)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687417362895376405)
,p_display_sequence=>20
,p_display_value=>'Circular'
,p_return_value=>'t-Badge--circle'
,p_apexlang_name=>'circular'
,p_help_text=>'Displayed with circular edges.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687417652562376405)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687417362895376405)
,p_display_sequence=>10
,p_display_value=>'Rounded'
,p_return_value=>'t-Badge--rounded'
,p_apexlang_name=>'rounded'
,p_help_text=>'Displayed with rounded corners.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687418430638376406)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687417362895376405)
,p_display_sequence=>30
,p_display_value=>'Square'
,p_return_value=>'t-Badge--square'
,p_apexlang_name=>'square'
,p_help_text=>'Displayed with squared edges.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687418851706376406)
,p_plugin_id=>wwv_flow_imp.id(108687414463907376401)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>8
,p_display_sequence=>80
,p_static_id=>'SIZE'
,p_prompt=>'Size'
,p_apexlang_name=>'size'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_null_text=>'Default'
,p_help_text=>'Set the size of the badge. The default inherits the sizing set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687419921830376407)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687418851706376406)
,p_display_sequence=>30
,p_display_value=>'Large'
,p_return_value=>'t-Badge--lg'
,p_apexlang_name=>'large'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687419508365376407)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687418851706376406)
,p_display_sequence=>20
,p_display_value=>'Medium'
,p_return_value=>'t-Badge--md'
,p_apexlang_name=>'medium'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687419111015376406)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687418851706376406)
,p_display_sequence=>10
,p_display_value=>'Small'
,p_return_value=>'t-Badge--sm'
,p_apexlang_name=>'small'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687415367344376403)
,p_plugin_id=>wwv_flow_imp.id(108687414463907376401)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>30
,p_static_id=>'STATE'
,p_prompt=>'State'
,p_apexlang_name=>'state'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_help_text=>'Select the source column for the state of the badge. Substitute column value with "danger", "warning", "success" or "info" for default styling.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687416242821376404)
,p_plugin_id=>wwv_flow_imp.id(108687414463907376401)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>6
,p_display_sequence=>60
,p_static_id=>'STYLE'
,p_prompt=>'Style'
,p_apexlang_name=>'style'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_null_text=>'Default'
,p_help_text=>'Select the badge style. Default inherits the style set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687416903762376404)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687416242821376404)
,p_display_sequence=>20
,p_display_value=>'Outline'
,p_return_value=>'t-Badge--outline'
,p_apexlang_name=>'outline'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687416544348376404)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687416242821376404)
,p_display_sequence=>10
,p_display_value=>'Subtle'
,p_return_value=>'t-Badge--subtle'
,p_apexlang_name=>'subtle'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687415062102376403)
,p_plugin_id=>wwv_flow_imp.id(108687414463907376401)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>20
,p_static_id=>'VALUE'
,p_prompt=>'Value'
,p_apexlang_name=>'value'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_escape_mode=>'STRIPHTML'
,p_column_data_types=>'VARCHAR2:NUMBER:DATE:INTERVAL_Y2M:INTERVAL_D2S'
,p_is_translatable=>false
,p_help_text=>'Select a source column for the badge value.'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110198896692718478591)
,p_plugin_id=>wwv_flow_imp.id(108687414463907376401)
,p_name=>'Link'
,p_static_id=>'LINK'
,p_apexlang_name=>'link'
,p_display_sequence=>10
,p_type=>'LINK'
);
end;
/
prompt --application/shared_components/plugins/template_component/theme_42_button
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(108687420585427376408)
,p_plugin_type=>'TEMPLATE COMPONENT'
,p_theme_id=>nvl(wwv_flow_application_install.get_theme_id, '42')
,p_name=>'THEME_42$BUTTON'
,p_display_name=>'Button'
,p_apexlang_name=>'button'
,p_image_prefix=>nvl(wwv_flow_application_install.get_static_plugin_file_prefix('TEMPLATE COMPONENT','THEME_42$BUTTON'),'')
,p_partial_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{if MENU_ID/}<button type="button" data-menu="#MENU_ID#"{else/}<a href="#LINK_URL#" #LINK_ATTR#{endif/} class="t-Button{if IS_HOT/} t-Button--hot{endif/}{if IS_ICON_ONLY/} t-Button--noLabel t-Button--icon{else/}{if ICON_CLASSES/} t-Button--iconLeft{e'
||'ndif/}{endif/} #CSS_CLASSES#" title="#LABEL!STRIPHTML#" {if IS_DISABLED/} disabled{endif/}>',
'  {if ?ICON_CLASSES/}<span class="t-Icon t-Icon--left #ICON_CLASSES#" aria-hidden="true"></span>{endif/}<span class="t-Button-label">#LABEL#</span>',
'{if MENU_ID/}</button>{else/}</a>{endif/}',
''))
,p_default_escape_mode=>'HTML'
,p_translate_this_template=>false
,p_api_version=>1
,p_substitute_attributes=>true
,p_reference_id=>wwv_imp_util.get_subscription_id(1568467215199837453,2700,'TEMPLATE COMPONENT',8842,'button','universal-theme')
,p_version_scn=>'76331028'
,p_subscribe_plugin_settings=>true
,p_files_version=>1
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687422038718376411)
,p_plugin_id=>wwv_flow_imp.id(108687420585427376408)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>5
,p_display_sequence=>50
,p_static_id=>'CSS_CLASSES'
,p_prompt=>'CSS Classes'
,p_apexlang_name=>'cssClasses'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687421797904376410)
,p_plugin_id=>wwv_flow_imp.id(108687420585427376408)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>40
,p_static_id=>'ICON_CLASSES'
,p_prompt=>'Icon Classes'
,p_apexlang_name=>'iconClasses'
,p_attribute_type=>'ICON'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687422334129376411)
,p_plugin_id=>wwv_flow_imp.id(108687420585427376408)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>6
,p_display_sequence=>60
,p_static_id=>'IS_DISABLED'
,p_prompt=>'Is Disabled'
,p_apexlang_name=>'isDisabled'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'HTML'
,p_is_translatable=>false
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687422620088376411)
,p_plugin_id=>wwv_flow_imp.id(108687420585427376408)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>7
,p_display_sequence=>70
,p_static_id=>'IS_HOT'
,p_prompt=>'Is Hot'
,p_apexlang_name=>'isHot'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'HTML'
,p_is_translatable=>false
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687422913665376411)
,p_plugin_id=>wwv_flow_imp.id(108687420585427376408)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>8
,p_display_sequence=>80
,p_static_id=>'IS_ICON_ONLY'
,p_prompt=>'Is Icon Only'
,p_apexlang_name=>'isIconOnly'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'HTML'
,p_is_translatable=>false
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687420880382376409)
,p_plugin_id=>wwv_flow_imp.id(108687420585427376408)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_static_id=>'LABEL'
,p_prompt=>'Label'
,p_apexlang_name=>'label'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_escape_mode=>'RAW'
,p_is_translatable=>true
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687421466569376410)
,p_plugin_id=>wwv_flow_imp.id(108687420585427376408)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>30
,p_static_id=>'LINK_ATTR'
,p_prompt=>'Link Attribute'
,p_apexlang_name=>'linkAttribute'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_escape_mode=>'RAW'
,p_is_translatable=>false
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687421195355376410)
,p_plugin_id=>wwv_flow_imp.id(108687420585427376408)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>20
,p_static_id=>'LINK_URL'
,p_prompt=>'Link URL'
,p_apexlang_name=>'linkUrl'
,p_attribute_type=>'LINK'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
);
end;
/
prompt --application/shared_components/plugins/template_component/theme_42_comments
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(108687423252599376412)
,p_plugin_type=>'TEMPLATE COMPONENT'
,p_theme_id=>nvl(wwv_flow_application_install.get_theme_id, '42')
,p_name=>'THEME_42$COMMENTS'
,p_display_name=>'Comments'
,p_apexlang_name=>'comments'
,p_supported_component_types=>'PARTIAL:REPORT'
,p_image_prefix=>nvl(wwv_flow_application_install.get_static_plugin_file_prefix('TEMPLATE COMPONENT','THEME_42$COMMENTS'),'')
,p_partial_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{if APEX$IS_LAZY_LOADING/}',
'  <div class="t-Comments-item{if ?COMMENT_CLASS/} #COMMENT_CLASS#{endif/}">',
'    {if DISPLAY_AVATAR%assigned/}',
'      <div class="t-Comments-icon">',
'        {if ?APEX$SELECTOR%assigned/}<div class="t-Comments-selection is-placeholder"></div>{endif/}',
'        {with/}',
'          SIZE:=t-Avatar--xs',
'          SHAPE:=#AVATAR_SHAPE#',
'        {apply THEME$AVATAR/}',
'      </div>',
'    {endif/}',
'    <div class="t-Comments-body">',
'      <div class="t-Comments-info">',
'        <span class="t-Comments-user is-placeholder"></span>',
'      </div>',
'      <div class="t-Comments-comment is-placeholder"></div>',
'    </div>',
'  </div>',
'{else/}',
'  <div class="t-Comments-item{if ?COMMENT_CLASS/} #COMMENT_CLASS#{endif/}">',
'    {if DISPLAY_AVATAR/}',
'      <div class="t-Comments-icon">',
'        {if ?APEX$SELECTOR%assigned/}<div class="t-Comments-selection">#APEX$SELECTOR#</div>{endif/}',
'        {with/}',
'          TYPE:=#AVATAR_TYPE#',
'          IMAGE:=#AVATAR_IMAGE#',
'          DESCRIPTION:=#AVATAR_DESCRIPTION#',
'          ICON:=#AVATAR_ICON#',
'          INITIALS:=#AVATAR_INITIALS#',
'          SIZE:=t-Avatar--xs',
'          SHAPE:=#AVATAR_SHAPE#',
'          CSS_CLASSES:=u-color',
'          LINK:=#AVATAR_LINK#',
'          LINK_ATTR:=#AVATAR_LINK_ATTR#',
'        {apply THEME$AVATAR/}',
'      </div>',
'    {endif/}',
'    <div class="t-Comments-body">',
'      <div class="t-Comments-info">',
'        <span class="t-Comments-user">{if USER_NAME_LINK/}<a href="#USER_NAME_LINK#" #USER_NAME_LINK_ATTR#>{endif/}#USER_NAME#{if USER_NAME_LINK/}</a>{endif/}</span>',
'        {if COMMENT_DATE/}<span class="t-Comments-date">#COMMENT_DATE#</span>{endif/}',
'        {if ACTIONS/}<span class="t-Comments-actions">#ACTIONS#</span>{endif/}',
'      </div>',
'      <div class="t-Comments-comment">',
'        #COMMENT_TEXT#',
'        {if ATTRIBUTES/}<div class="t-Comments-attributes">#ATTRIBUTES#</div>{endif/}',
'      </div>',
'    </div>',
'  </div>',
'{endif/}'))
,p_default_escape_mode=>'HTML'
,p_translate_this_template=>false
,p_api_version=>1
,p_report_body_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ul class="t-Comments{if ?STYLE/} #STYLE#{endif/} {if APPLY_THEME_COLORS/} u-colors{endif/} #APEX$COMPONENT_CSS_CLASSES#">#APEX$ROWS#</ul>',
''))
,p_report_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-Comments-item" #APEX$ROW_IDENTIFICATION#>#APEX$PARTIAL#</li>',
''))
,p_report_placeholder_count=>3
,p_standard_attributes=>'ROW_SELECTION:REGION_TEMPLATE'
,p_substitute_attributes=>true
,p_reference_id=>wwv_imp_util.get_subscription_id(1564386865908414285,2700,'TEMPLATE COMPONENT',8842,'comments','universal-theme')
,p_subscribe_plugin_settings=>true
,p_is_quick_pick=>true
,p_help_text=>'Display user comments and status updates. Supports avatars. Available for a single row or as a report with multiple rows.'
,p_files_version=>1
);
wwv_flow_imp_shared.create_plugin_attr_group(
 p_id=>wwv_flow_imp.id(110487308699266408131)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_title=>'Avatar'
,p_apexlang_name=>'avatar'
,p_static_id=>'avatar'
,p_display_sequence=>20
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687431209047376426)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'REPORT'
,p_attribute_sequence=>13
,p_display_sequence=>130
,p_static_id=>'APPLY_THEME_COLORS'
,p_prompt=>'Apply Theme Colors'
,p_apexlang_name=>'applyThemeColors'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'Y'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Specify whether to use the Universal Theme colors for avatar and badge row items. When set to Yes, the u-colors class will be applied to each row. When set to No, a default color will be used instead.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687424627938376419)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>40
,p_static_id=>'ATTRIBUTES'
,p_prompt=>'Attributes'
,p_apexlang_name=>'attributes'
,p_attribute_type=>'HTML'
,p_is_required=>false
,p_escape_mode=>'RAW'
,p_is_translatable=>true
,p_help_text=>'Enter some text and/or column substitution strings to be used as the comment attributes.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687426787737376421)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>7
,p_display_sequence=>95
,p_static_id=>'AVATAR_DESCRIPTION'
,p_prompt=>'Description'
,p_apexlang_name=>'description'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>true
,p_attribute_group_id=>wwv_flow_imp.id(110487308699266408131)
,p_help_text=>'Enter a short description of the image/icon or select a source column from the quick pick options. This will be used as title & alt text for the avatar image/icon.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687427344379376421)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>9
,p_display_sequence=>90
,p_static_id=>'AVATAR_ICON'
,p_prompt=>'Icon'
,p_apexlang_name=>'icon'
,p_attribute_type=>'ICON'
,p_is_required=>true
,p_default_value=>'fa-user'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687424919580376419)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'icon'
,p_attribute_group_id=>wwv_flow_imp.id(110487308699266408131)
,p_help_text=>'Enter an icon class or use the Pick Icon dialog to select the icon you want to add to display in the avatar.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687426402735376421)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>6
,p_display_sequence=>60
,p_static_id=>'AVATAR_IMAGE'
,p_prompt=>'Image'
,p_apexlang_name=>'image'
,p_attribute_type=>'MEDIA'
,p_is_required=>true
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687424919580376419)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'image'
,p_attribute_group_id=>wwv_flow_imp.id(110487308699266408131)
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use the Media popup dialog to select a source for the avatar image.</p>',
'',
'<p>Available options include:',
'<ul>',
'<li>URL</li>',
'<li>BLOB Column</li>',
'<li>URL Column</li>',
'</ul>',
'</p>'))
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687427009356376421)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>8
,p_display_sequence=>80
,p_static_id=>'AVATAR_INITIALS'
,p_prompt=>'Initials'
,p_apexlang_name=>'initials'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_sample_data_value=>'JK'
,p_escape_mode=>'STRIPHTML'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687424919580376419)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'initials'
,p_attribute_group_id=>wwv_flow_imp.id(110487308699266408131)
,p_help_text=>'Select the source column to be displayed within each avatar. Only varchar2 data types are supported.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687427612473376422)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>10
,p_display_sequence=>100
,p_static_id=>'AVATAR_SHAPE'
,p_prompt=>'Shape'
,p_apexlang_name=>'shape'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'t-Avatar--rounded'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687429559358376424)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110487308699266408131)
,p_help_text=>'Select the shape of the avatar. Default inherits the shape set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687428357815376422)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687427612473376422)
,p_display_sequence=>20
,p_display_value=>'Circular'
,p_return_value=>'t-Avatar--circle'
,p_apexlang_name=>'circular'
,p_help_text=>'Displayed within a circular shape.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687429128882376423)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687427612473376422)
,p_display_sequence=>40
,p_display_value=>'No Shape'
,p_return_value=>'t-Avatar--noShape'
,p_apexlang_name=>'noShape'
,p_help_text=>'Displayed inline without a containing shape.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687427993205376422)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687427612473376422)
,p_display_sequence=>10
,p_display_value=>'Rounded'
,p_return_value=>'t-Avatar--rounded'
,p_apexlang_name=>'rounded'
,p_help_text=>'Displayed within a square with rounded corners.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687428711173376423)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687427612473376422)
,p_display_sequence=>30
,p_display_value=>'Square'
,p_return_value=>'t-Avatar--square'
,p_apexlang_name=>'square'
,p_help_text=>'Displayed within a square shape.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687424919580376419)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>5
,p_display_sequence=>50
,p_static_id=>'AVATAR_TYPE'
,p_prompt=>'Type'
,p_apexlang_name=>'type'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'icon'
,p_sample_data_value=>'initials'
,p_escape_mode=>'HTML'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687429559358376424)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110487308699266408131)
,p_help_text=>'Select the type of content that will be displayed in the avatar.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687426058960376420)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687424919580376419)
,p_display_sequence=>30
,p_display_value=>'Icon'
,p_return_value=>'icon'
,p_apexlang_name=>'icon'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687425235701376419)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687424919580376419)
,p_display_sequence=>10
,p_display_value=>'Image'
,p_return_value=>'image'
,p_apexlang_name=>'image'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687425669504376420)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687424919580376419)
,p_display_sequence=>20
,p_display_value=>'Initials'
,p_return_value=>'initials'
,p_apexlang_name=>'initials'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687429818071376424)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>14
,p_display_sequence=>45
,p_static_id=>'COMMENT_CLASS'
,p_prompt=>'Comment Class'
,p_apexlang_name=>'commentClass'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Allows you to pass a class onto individual comments. Example using is-active will highlight the specific comment with a different shade.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687424364377376419)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>30
,p_static_id=>'COMMENT_DATE'
,p_prompt=>'Date'
,p_apexlang_name=>'date'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>false
,p_sample_data_value=>'5 minutes ago'
,p_escape_mode=>'HTML'
,p_column_data_types=>'VARCHAR2:DATE'
,p_is_translatable=>false
,p_help_text=>'Select a source column containing a date, date range, or time.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687423770943376418)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_static_id=>'COMMENT_TEXT'
,p_prompt=>'Comment Text'
,p_apexlang_name=>'commentText'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_sample_data_value=>'Praesent vel felis rutrum erat elementum viverra sit amet non odio. Cras vel auctor eros, in malesuada dolor. Nulla tellus magna, ornare consectetur purus id, volutpat egestas felis. Proin lobortis risus massa, nec faucibus arcu malesuada a. Nunc sed'
||' gravida urna. Fusce at ligula sed erat consequat pharetra.'
,p_escape_mode=>'HTML'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_help_text=>'Select a source column containing text for user comments.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687429559358376424)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>11
,p_display_sequence=>110
,p_static_id=>'DISPLAY_AVATAR'
,p_prompt=>'Display Avatar'
,p_apexlang_name=>'displayAvatar'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'Y'
,p_sample_data_value=>'Y'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Specify whether to display or hide the avatar for each row. When set to Yes, an avatar will be displayed with the assigned image, icon, or initials. When set to No, no avatar will be displayed.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687430172583376424)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'REPORT'
,p_attribute_sequence=>12
,p_display_sequence=>120
,p_static_id=>'STYLE'
,p_prompt=>'Style'
,p_apexlang_name=>'style'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'t-Comments--basic'
,p_sample_data_value=>'t-Comments--chat'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_help_text=>'Set the style of the comments.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687430448956376425)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687430172583376424)
,p_display_sequence=>10
,p_display_value=>'Basic'
,p_return_value=>'t-Comments--basic'
,p_apexlang_name=>'basic'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687430806000376425)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687430172583376424)
,p_display_sequence=>20
,p_display_value=>'Chat (Speech Bubbles)'
,p_return_value=>'t-Comments--chat'
,p_apexlang_name=>'chatSpeechBubbles'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687424026716376418)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>20
,p_static_id=>'USER_NAME'
,p_prompt=>'User Name'
,p_apexlang_name=>'userName'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_sample_data_value=>'Joel'
,p_escape_mode=>'HTML'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_help_text=>'Select a source column to be displayed as the user name associated with a comment.'
);
wwv_flow_imp_shared.create_plugin_act_template(
 p_id=>wwv_flow_imp.id(110487441366699509634)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_name=>'Link'
,p_apexlang_name=>'link'
,p_static_id=>'link'
,p_type=>'BUTTON'
,p_template=>'{if !IS_DISABLED/}<a {if CSS_CLASSES/}class="#CSS_CLASSES#"{endif/} href="#LINK_URL#" #LINK_ATTR#>#LABEL#</a>{endif/}'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110487440775194502177)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_name=>'Actions'
,p_static_id=>'ACTIONS'
,p_apexlang_name=>'actions'
,p_display_sequence=>10
,p_type=>'TEMPLATE'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110487496398864484056)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_name=>'Avatar Link'
,p_static_id=>'AVATAR_LINK'
,p_apexlang_name=>'avatarLink'
,p_display_sequence=>20
,p_type=>'LINK'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110487648616577354827)
,p_plugin_id=>wwv_flow_imp.id(108687423252599376412)
,p_name=>'User Name Link'
,p_static_id=>'USER_NAME_LINK'
,p_apexlang_name=>'userNameLink'
,p_display_sequence=>30
,p_type=>'LINK'
);
end;
/
prompt --application/shared_components/plugins/template_component/theme_42_content_row
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(108687433449430376430)
,p_plugin_type=>'TEMPLATE COMPONENT'
,p_theme_id=>nvl(wwv_flow_application_install.get_theme_id, '42')
,p_name=>'THEME_42$CONTENT_ROW'
,p_display_name=>'Content Row'
,p_apexlang_name=>'contentRow'
,p_supported_component_types=>'PARTIAL:REPORT'
,p_image_prefix=>nvl(wwv_flow_application_install.get_static_plugin_file_prefix('TEMPLATE COMPONENT','THEME_42$CONTENT_ROW'),'')
,p_partial_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{if APEX$IS_LAZY_LOADING/}',
'  <div class="t-ContentRow-wrap" aria-hidden="true">',
'    {if ?APEX$SELECTOR%assigned/}<div class="t-ContentRow-selection is-placeholder"></div>{endif/}',
'    {if DISPLAY_BADGE/}',
'      <div class="t-ContentRow-badge #BADGE_COL_WIDTH# #BADGE_POS# #BADGE_ALIGNMENT#">',
'        {with/}',
'          LABEL:=',
'          VALUE:=',
'          SIZE:=#BADGE_SIZE#',
'          SHAPE:=#BADGE_SHAPE#',
'        {apply THEME$BADGE/}',
'      </div>',
'    {endif/}',
'    {if DISPLAY_AVATAR/}',
'      <div class="t-ContentRow-avatar">',
'        {with/}',
'          SHAPE:=#AVATAR_SHAPE#',
'          SIZE:=#AVATAR_SIZE#',
'        {apply THEME$AVATAR/}',
'      </div>',
'    {endif/}',
'    <div class="t-ContentRow-body">',
'      <div class="t-ContentRow-content">',
'        {if ?OVERLINE%assigned/}<div class="t-ContentRow-overline is-placeholder"></div>{endif/}',
'        {if ?TITLE%assigned/}<div class="t-ContentRow-title is-placeholder"></div>{endif/}',
'        {if ?DESCRIPTION%assigned/}<div class="t-ContentRow-description is-placeholder"></div>{endif/}',
'      </div>',
'      {if ?MISC%assigned/}<div class="t-ContentRow-misc is-placeholder"></div>{endif/}',
'      {if ?PRIMARY_ACTIONS%assigned/}<div class="t-ContentRow-actions is-placeholder"></div>{endif/}',
'    </div>',
'  </div>',
'{else/}',
'  {if ?FULL_ROW_LINK/}<a class="t-ContentRow-fullLink" href="#FULL_ROW_LINK#" #FULL_ROW_LINK_ATTR#></a>{endif/}',
'  <div class="t-ContentRow-wrap #ITEM_CSS_CLASSES#">',
'    {if ?APEX$SELECTOR%assigned/}<div class="t-ContentRow-selection">#APEX$SELECTOR#</div>{endif/}',
'    {if DISPLAY_BADGE/}',
'      <div class="t-ContentRow-badge #BADGE_COL_WIDTH# #BADGE_POS# #BADGE_ALIGNMENT#">',
'        {with/}',
'          LABEL_DISPLAY:=#BADGE_LABEL_DISPLAY#',
'          LABEL:=#BADGE_LABEL#',
'          VALUE:=#BADGE_VALUE#',
'          ICON:=#BADGE_ICON#',
'          STATE:=#BADGE_STATE#',
'          SIZE:=#BADGE_SIZE#',
'          STYLE:=#BADGE_STYLE#',
'          SHAPE:=#BADGE_SHAPE#',
'          LINK:=#BADGE_LINK#',
'          LINK_ATTR:=#BADGE_LINK_ATTR#',
'        {apply THEME$BADGE/}',
'      </div>',
'    {endif/}',
'    {if DISPLAY_AVATAR/}',
'      <div class="t-ContentRow-avatar" aria-hidden="true">',
'        {with/}',
'          TYPE:=#AVATAR_TYPE#',
'          IMAGE:=#AVATAR_IMAGE#',
'          DESCRIPTION:=#AVATAR_DESCRIPTION#',
'          INITIALS:=#AVATAR_INITIALS#',
'          ICON:=#AVATAR_ICON#',
'          SHAPE:=#AVATAR_SHAPE#',
'          SIZE:=#AVATAR_SIZE#',
'          CSS_CLASSES:=#AVATAR_CSS_CLASSES#',
'          LINK:=#AVATAR_LINK#',
'          LINK_ATTR:=#AVATAR_LINK_ATTR#',
'        {apply THEME$AVATAR/}',
'      </div>',
'    {endif/}',
'    <div class="t-ContentRow-body">',
'      <div class="t-ContentRow-content">',
'        {if ?OVERLINE/}<div class="t-ContentRow-overline">#OVERLINE#</div>{endif/}',
'        {if ?TITLE/}<h3 class="t-ContentRow-title">{if ?TITLE_LINK/}<a href="#TITLE_LINK#" #TITLE_LINK_ATTR#>{endif/}#TITLE#{if ?TITLE_LINK/}</a>{endif/}</h3>{endif/}',
'        {if ?DESCRIPTION/}<div class="t-ContentRow-description">#DESCRIPTION#</div>{endif/}',
'      </div>',
'      {if ?MISC%assigned/}<div class="t-ContentRow-misc">#MISC#</div>{endif/}',
'      {if ?PRIMARY_ACTIONS/}<div class="t-ContentRow-actions">#PRIMARY_ACTIONS#</div>{endif/}',
'    </div>',
'  </div>',
'{endif/}'))
,p_default_escape_mode=>'HTML'
,p_translate_this_template=>false
,p_api_version=>1
,p_report_body_template=>'<ul class="t-ContentRow{if ?STYLE/} #STYLE#{endif/}{if REMOVE_PADDING/} t-ContentRow--removePadding{endif/}{if HIDE_BORDERS/} t-ContentRow--hideBorders{endif/}{if APPLY_THEME_COLORS/} u-colors{endif/} #APEX$COMPONENT_CSS_CLASSES#">#APEX$ROWS#</ul>'
,p_report_row_template=>'<li class="t-ContentRow-item{if ?ITEM_CLASSES/} #ITEM_CLASSES#{endif/}" #APEX$ROW_IDENTIFICATION#>#APEX$PARTIAL#</li>'
,p_report_placeholder_count=>3
,p_standard_attributes=>'ROW_SELECTION:REGION_TEMPLATE'
,p_substitute_attributes=>true
,p_reference_id=>wwv_imp_util.get_subscription_id(1568468153344837456,2700,'TEMPLATE COMPONENT',8842,'contentRow','universal-theme')
,p_subscribe_plugin_settings=>true
,p_is_quick_pick=>true
,p_help_text=>'Display content in a formatted row with a title, description, and more. Supports avatars and badges. Available for a single row or as a report with multiple rows.'
,p_files_version=>1
);
wwv_flow_imp_shared.create_plugin_attr_group(
 p_id=>wwv_flow_imp.id(110357778641026174614)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_title=>'Appearance'
,p_apexlang_name=>'appearance'
,p_static_id=>'appearance'
,p_display_sequence=>30
);
wwv_flow_imp_shared.create_plugin_attr_group(
 p_id=>wwv_flow_imp.id(110614671259768448128)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_title=>'Avatar'
,p_apexlang_name=>'avatar'
,p_static_id=>'avatar'
,p_display_sequence=>10
);
wwv_flow_imp_shared.create_plugin_attr_group(
 p_id=>wwv_flow_imp.id(110614670704756448127)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_title=>'Badge'
,p_apexlang_name=>'badge'
,p_static_id=>'badge'
,p_display_sequence=>20
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687454291291376468)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'REPORT'
,p_attribute_sequence=>23
,p_display_sequence=>230
,p_static_id=>'APPLY_THEME_COLORS'
,p_prompt=>'Apply Theme Colors'
,p_apexlang_name=>'applyThemeColors'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'Y'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_attribute_group_id=>wwv_flow_imp.id(110357778641026174614)
,p_help_text=>'Specify whether to use the Universal Theme colors for avatar and badge row items. When set to Yes, the u-colors class will be applied to each row. When set to No, a default color will be used instead.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687453929984376467)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>32
,p_display_sequence=>320
,p_static_id=>'AVATAR_CSS_CLASSES'
,p_prompt=>'CSS Classes'
,p_apexlang_name=>'cssClasses'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435568245376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110614671259768448128)
,p_help_text=>'Enter CSS classes to add to the visual. You may add multiple classes by separating them with a space.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687437915287376450)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>9
,p_display_sequence=>115
,p_static_id=>'AVATAR_DESCRIPTION'
,p_prompt=>'Description'
,p_apexlang_name=>'description2'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>true
,p_attribute_group_id=>wwv_flow_imp.id(110614671259768448128)
,p_help_text=>'Enter a short description of the image or select a source column from the quick pick options. This will be used as alt text for the avatar image.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687438502393376451)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>11
,p_display_sequence=>110
,p_static_id=>'AVATAR_ICON'
,p_prompt=>'Icon'
,p_apexlang_name=>'icon'
,p_attribute_type=>'ICON'
,p_is_required=>true
,p_default_value=>'fa-user'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687436188596376449)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'icon'
,p_attribute_group_id=>wwv_flow_imp.id(110614671259768448128)
,p_help_text=>'Enter an icon class or use the Pick Icon dialog to select the icon you want to add to display in the avatar.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687437614130376450)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>8
,p_display_sequence=>80
,p_static_id=>'AVATAR_IMAGE'
,p_prompt=>'Image'
,p_apexlang_name=>'image'
,p_attribute_type=>'MEDIA'
,p_is_required=>true
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687436188596376449)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'image'
,p_attribute_group_id=>wwv_flow_imp.id(110614671259768448128)
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use the Media popup dialog to select a source for the avatar image.</p>',
'',
'<p>Available options include:',
'<ul>',
'<li>URL</li>',
'<li>BLOB Column</li>',
'<li>URL Column</li>',
'</ul>',
'</p>'))
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687438235590376451)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>10
,p_display_sequence=>100
,p_static_id=>'AVATAR_INITIALS'
,p_prompt=>'Initials'
,p_apexlang_name=>'initials'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_escape_mode=>'STRIPHTML'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687436188596376449)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'initials'
,p_attribute_group_id=>wwv_flow_imp.id(110614671259768448128)
,p_help_text=>'Select the source column to be displayed within each avatar. Only varchar2 data types are supported.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687438840497376451)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>12
,p_display_sequence=>120
,p_static_id=>'AVATAR_SHAPE'
,p_prompt=>'Shape'
,p_apexlang_name=>'shape'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'t-Avatar--rounded'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435568245376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110614671259768448128)
,p_help_text=>'Select the shape of the avatar. Default inherits the shape set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687439578066376452)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687438840497376451)
,p_display_sequence=>20
,p_display_value=>'Circular'
,p_return_value=>'t-Avatar--circle'
,p_apexlang_name=>'circular'
,p_help_text=>'Displayed within a circular shape.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687440348156376453)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687438840497376451)
,p_display_sequence=>40
,p_display_value=>'No Shape'
,p_return_value=>'t-Avatar--noShape'
,p_apexlang_name=>'noShape'
,p_help_text=>'Displayed inline without a containing shape.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687439108498376452)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687438840497376451)
,p_display_sequence=>10
,p_display_value=>'Rounded'
,p_return_value=>'t-Avatar--rounded'
,p_apexlang_name=>'rounded'
,p_help_text=>'Displayed within a square with rounded corners.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687439993024376452)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687438840497376451)
,p_display_sequence=>30
,p_display_value=>'Square'
,p_return_value=>'t-Avatar--square'
,p_apexlang_name=>'square'
,p_help_text=>'Displayed within a square shape.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687445318023376459)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>20
,p_display_sequence=>200
,p_static_id=>'AVATAR_SIZE'
,p_prompt=>'Size'
,p_apexlang_name=>'size'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435568245376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110614671259768448128)
,p_null_text=>'Default'
,p_help_text=>'Set the size of the avatar. The default inherits the sizing set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687448050474376461)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687445318023376459)
,p_display_sequence=>70
,p_display_value=>'Extra Extra Large'
,p_return_value=>'t-Avatar--xxl'
,p_apexlang_name=>'extraExtraLarge'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687445686003376459)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687445318023376459)
,p_display_sequence=>10
,p_display_value=>'Extra Extra Small'
,p_return_value=>'t-Avatar--xxs'
,p_apexlang_name=>'extraExtraSmall'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687447616161376461)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687445318023376459)
,p_display_sequence=>60
,p_display_value=>'Extra Large'
,p_return_value=>'t-Avatar--xl'
,p_apexlang_name=>'extraLarge'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687446009404376460)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687445318023376459)
,p_display_sequence=>20
,p_display_value=>'Extra Small'
,p_return_value=>'t-Avatar--xs'
,p_apexlang_name=>'extraSmall'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687447255614376461)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687445318023376459)
,p_display_sequence=>50
,p_display_value=>'Large'
,p_return_value=>'t-Avatar--lg'
,p_apexlang_name=>'large'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687446867704376460)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687445318023376459)
,p_display_sequence=>40
,p_display_value=>'Medium'
,p_return_value=>'t-Avatar--md'
,p_apexlang_name=>'medium'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687446404385376460)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687445318023376459)
,p_display_sequence=>30
,p_display_value=>'Small'
,p_return_value=>'t-Avatar--sm'
,p_apexlang_name=>'small'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687436188596376449)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>7
,p_display_sequence=>70
,p_static_id=>'AVATAR_TYPE'
,p_prompt=>'Type'
,p_apexlang_name=>'type'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'icon'
,p_sample_data_value=>'icon'
,p_escape_mode=>'HTML'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435568245376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110614671259768448128)
,p_help_text=>'Select the type of content that will be displayed in the avatar.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687437201111376450)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687436188596376449)
,p_display_sequence=>30
,p_display_value=>'Icon'
,p_return_value=>'icon'
,p_apexlang_name=>'icon'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687436429559376449)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687436188596376449)
,p_display_sequence=>10
,p_display_value=>'Image'
,p_return_value=>'image'
,p_apexlang_name=>'image'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687436880522376449)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687436188596376449)
,p_display_sequence=>20
,p_display_value=>'Initials'
,p_return_value=>'initials'
,p_apexlang_name=>'initials'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687452541705376466)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>25
,p_display_sequence=>250
,p_static_id=>'BADGE_ALIGNMENT'
,p_prompt=>'Alignment'
,p_apexlang_name=>'alignment'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435866855376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110614670704756448127)
,p_null_text=>'Start'
,p_help_text=>'Changes the alignment of the badge within its column.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687452897877376466)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687452541705376466)
,p_display_sequence=>10
,p_display_value=>'Center'
,p_return_value=>'t-ContentRow-badge--alignCenter'
,p_apexlang_name=>'center'
,p_help_text=>'Aligns the badge to the "center" of its column.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687453225089376466)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687452541705376466)
,p_display_sequence=>20
,p_display_value=>'End'
,p_return_value=>'t-ContentRow-badge--alignEnd'
,p_apexlang_name=>'end'
,p_help_text=>'Aligns the badge to the "end" of its column.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687449920982376463)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>22
,p_display_sequence=>220
,p_static_id=>'BADGE_COL_WIDTH'
,p_prompt=>'Column Width'
,p_apexlang_name=>'columnWidth'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'t-ContentRow-badge--md'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435866855376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110614670704756448127)
,p_null_text=>'Default'
,p_help_text=>'Set the width of the content row columns. Default width is medium.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687451481885376465)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687449920982376463)
,p_display_sequence=>40
,p_display_value=>'Auto'
,p_return_value=>'t-ContentRow-badge--auto'
,p_apexlang_name=>'auto'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687451027768376464)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687449920982376463)
,p_display_sequence=>30
,p_display_value=>'Large'
,p_return_value=>'t-ContentRow-badge--lg'
,p_apexlang_name=>'large'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687450606512376464)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687449920982376463)
,p_display_sequence=>20
,p_display_value=>'Medium'
,p_return_value=>'t-ContentRow-badge--md'
,p_apexlang_name=>'medium'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687450299706376463)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687449920982376463)
,p_display_sequence=>10
,p_display_value=>'Small'
,p_return_value=>'t-ContentRow-badge--sm'
,p_apexlang_name=>'small'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687441650739376455)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>16
,p_display_sequence=>160
,p_static_id=>'BADGE_ICON'
,p_prompt=>'Icon'
,p_apexlang_name=>'icon2'
,p_attribute_type=>'ICON'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435866855376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110614670704756448127)
,p_help_text=>'Enter an icon class or use the Pick Icon dialog to select the icon you want to add to display in the badge.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687440755557376453)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>13
,p_display_sequence=>130
,p_static_id=>'BADGE_LABEL'
,p_prompt=>'Label'
,p_apexlang_name=>'label'
,p_attribute_type=>'TEXT'
,p_is_required=>true
,p_escape_mode=>'RAW'
,p_is_translatable=>true
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435866855376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110614670704756448127)
,p_help_text=>'Enter a value for the badge label or select a source column from the quick pick options.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687442055222376455)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>17
,p_display_sequence=>170
,p_static_id=>'BADGE_LABEL_DISPLAY'
,p_prompt=>'Display Label'
,p_apexlang_name=>'displayLabel'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435866855376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110614670704756448127)
,p_help_text=>'Specify whether to display or hide the badge label. When set to Yes, the badge label will be displayed in addition to the badge value. When set to No, only the badge value will be displayed.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687451863566376465)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>24
,p_display_sequence=>240
,p_static_id=>'BADGE_POS'
,p_prompt=>'Position'
,p_apexlang_name=>'position'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435866855376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110614670704756448127)
,p_null_text=>'Start'
,p_help_text=>'Positions the Badge column to either the "Start" or "End" of the row.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687452174811376465)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687451863566376465)
,p_display_sequence=>10
,p_display_value=>'End'
,p_return_value=>'t-ContentRow-badge--posEnd'
,p_apexlang_name=>'end'
,p_help_text=>'Positions the Badge column to the "end" of the row.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687443430079376457)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>19
,p_display_sequence=>190
,p_static_id=>'BADGE_SHAPE'
,p_prompt=>'Shape'
,p_apexlang_name=>'shape2'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'HTML'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435866855376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110614670704756448127)
,p_null_text=>'Default'
,p_help_text=>'Select the shape of the badge. Default inherits the shape set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687444158241376458)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687443430079376457)
,p_display_sequence=>20
,p_display_value=>'Circular'
,p_return_value=>'t-Badge--circle'
,p_apexlang_name=>'circular'
,p_help_text=>'Displayed with circular edges.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687444976366376459)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687443430079376457)
,p_display_sequence=>40
,p_display_value=>'No Shape'
,p_return_value=>'t-Avatar--noShape'
,p_apexlang_name=>'noShape'
,p_help_text=>'Displayed inline without a containing shape.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687443784450376457)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687443430079376457)
,p_display_sequence=>10
,p_display_value=>'Rounded'
,p_return_value=>'t-Badge--rounded'
,p_apexlang_name=>'rounded'
,p_help_text=>'Displayed with rounded corners.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687444527857376458)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687443430079376457)
,p_display_sequence=>30
,p_display_value=>'Square'
,p_return_value=>'t-Badge--square'
,p_apexlang_name=>'square'
,p_help_text=>'Displayed with squared edges.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687448417116376462)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>21
,p_display_sequence=>210
,p_static_id=>'BADGE_SIZE'
,p_prompt=>'Size'
,p_apexlang_name=>'size2'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435866855376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110614670704756448127)
,p_null_text=>'Default'
,p_help_text=>'Set the size of the badge. The default inherits the sizing set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687449577612376463)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687448417116376462)
,p_display_sequence=>30
,p_display_value=>'Large'
,p_return_value=>'t-Badge--lg'
,p_apexlang_name=>'large'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687449148437376462)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687448417116376462)
,p_display_sequence=>20
,p_display_value=>'Medium'
,p_return_value=>'t-Badge--md'
,p_apexlang_name=>'medium'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687448744635376462)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687448417116376462)
,p_display_sequence=>10
,p_display_value=>'Small'
,p_return_value=>'t-Badge--sm'
,p_apexlang_name=>'small'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687441309671376454)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>15
,p_display_sequence=>150
,p_static_id=>'BADGE_STATE'
,p_prompt=>'State'
,p_apexlang_name=>'state'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435866855376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110614670704756448127)
,p_help_text=>'Select the source column for the state of the badge. Substitute column value with "danger", "warning", "success" or "info" for default styling.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687442362493376456)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>18
,p_display_sequence=>180
,p_static_id=>'BADGE_STYLE'
,p_prompt=>'Style'
,p_apexlang_name=>'style'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435866855376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110614670704756448127)
,p_null_text=>'Default'
,p_help_text=>'Select the badge style. Default inherits the style set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687443022839376457)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687442362493376456)
,p_display_sequence=>20
,p_display_value=>'Outline'
,p_return_value=>'t-Badge--outline'
,p_apexlang_name=>'outline'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687442642859376456)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687442362493376456)
,p_display_sequence=>10
,p_display_value=>'Subtle'
,p_return_value=>'t-Badge--subtle'
,p_apexlang_name=>'subtle'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687441013345376454)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>14
,p_display_sequence=>140
,p_static_id=>'BADGE_VALUE'
,p_prompt=>'Value'
,p_apexlang_name=>'value'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_escape_mode=>'STRIPHTML'
,p_column_data_types=>'VARCHAR2:NUMBER:DATE:INTERVAL_Y2M:INTERVAL_D2S'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687435866855376448)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110614670704756448127)
,p_help_text=>'Select a source column for the badge value.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687434981978376447)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>30
,p_static_id=>'DESCRIPTION'
,p_prompt=>'Description'
,p_apexlang_name=>'description'
,p_attribute_type=>'HTML'
,p_is_required=>false
,p_sample_data_value=>'Nunc sit amet nunc quis magna ornare suscipit. Etiam aliquet maximus sapien, at sagittis sem gravida nec.'
,p_escape_mode=>'RAW'
,p_is_translatable=>true
,p_help_text=>'Enter some text and/or column substitution strings to be used as the description in each row.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687435568245376448)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>5
,p_display_sequence=>50
,p_static_id=>'DISPLAY_AVATAR'
,p_prompt=>'Display Avatar'
,p_apexlang_name=>'displayAvatar'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Specify whether to display or hide the avatar for each row. When set to Yes, an avatar will be displayed with the assigned image, icon, or initials. When set to No, no avatar will be displayed.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687435866855376448)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>6
,p_display_sequence=>60
,p_static_id=>'DISPLAY_BADGE'
,p_prompt=>'Display Badge'
,p_apexlang_name=>'displayBadge'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Specify whether to display or hide the badge for each row. When set to Yes, a badge will be displayed in each row. When set to No, no badge will be displayed.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687455284861376469)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'REPORT'
,p_attribute_sequence=>28
,p_display_sequence=>280
,p_static_id=>'HIDE_BORDERS'
,p_prompt=>'Hide Borders'
,p_apexlang_name=>'hideBorders'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_attribute_group_id=>wwv_flow_imp.id(110357778641026174614)
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687453679540376467)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>31
,p_display_sequence=>310
,p_static_id=>'ITEM_CSS_CLASSES'
,p_prompt=>'Item CSS Classes'
,p_apexlang_name=>'itemCssClasses'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687435209568376448)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>40
,p_static_id=>'MISC'
,p_prompt=>'Miscellaneous'
,p_apexlang_name=>'miscellaneous'
,p_attribute_type=>'HTML'
,p_is_required=>false
,p_escape_mode=>'RAW'
,p_is_translatable=>true
,p_help_text=>'Enter miscellaneous content such as additional text and/or column substitution strings to display in each row.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687434349013376447)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_static_id=>'OVERLINE'
,p_prompt=>'Overline'
,p_apexlang_name=>'overline'
,p_attribute_type=>'HTML'
,p_is_required=>false
,p_sample_data_value=>'Category'
,p_escape_mode=>'RAW'
,p_is_translatable=>true
,p_help_text=>'Enter some text and/or column substitution strings to display at the top of each row above the title and description.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687455513545376469)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'REPORT'
,p_attribute_sequence=>30
,p_display_sequence=>300
,p_static_id=>'REMOVE_PADDING'
,p_prompt=>'Remove Padding'
,p_apexlang_name=>'removePadding'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_attribute_group_id=>wwv_flow_imp.id(110357778641026174614)
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687454590350376468)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'REPORT'
,p_attribute_sequence=>27
,p_display_sequence=>270
,p_static_id=>'STYLE'
,p_prompt=>'Style'
,p_apexlang_name=>'style2'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'HTML'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110357778641026174614)
,p_null_text=>'Default'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687454857666376468)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687454590350376468)
,p_display_sequence=>10
,p_display_value=>'Compact'
,p_return_value=>'t-ContentRow--styleCompact'
,p_apexlang_name=>'compact'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687434665434376447)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>20
,p_static_id=>'TITLE'
,p_prompt=>'Title'
,p_apexlang_name=>'title'
,p_attribute_type=>'HTML'
,p_is_required=>false
,p_sample_data_value=>'Lorem ipsum dolor sit amet'
,p_escape_mode=>'RAW'
,p_is_translatable=>true
,p_help_text=>'Enter some text and/or column substitution strings to be used as the title in each row.'
);
wwv_flow_imp_shared.create_plugin_act_template(
 p_id=>wwv_flow_imp.id(110495885149984269742)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_name=>'Button'
,p_apexlang_name=>'button'
,p_static_id=>'button'
,p_type=>'BUTTON'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{with/}',
'LINK_URL:=#LINK_URL#',
'LINK_ATTR:=#LINK_ATTR#',
'LABEL:=#LABEL#',
'ICON_CLASSES:=#ICON_CLASSES#',
'CSS_CLASSES:=#CSS_CLASSES#',
'IS_HOT:=#IS_HOT#',
'IS_ICON_ONLY:=#IS_ICON_ONLY#',
'IS_DISABLED:=#IS_DISABLED#',
'{apply THEME$BUTTON/}'))
);
wwv_flow_imp_shared.create_plugin_act_template(
 p_id=>wwv_flow_imp.id(110495886409504273890)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_name=>'Menu'
,p_apexlang_name=>'menu'
,p_static_id=>'menu'
,p_type=>'MENU'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{with/}',
'MENU_ID:=#MENU_ID#',
'LABEL:=#LABEL#',
'ICON_CLASSES:=#ICON_CLASSES#',
'CSS_CLASSES:=#CSS_CLASSES#',
'IS_HOT:=#IS_HOT#',
'IS_DISABLED:=#IS_DISABLED#',
'IS_ICON_ONLY:=#IS_ICON_ONLY#',
'{apply THEME$BUTTON/}',
'#MENU#'))
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110495883214917224756)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_name=>'Avatar Link'
,p_static_id=>'AVATAR_LINK'
,p_apexlang_name=>'avatarLink'
,p_display_sequence=>10
,p_type=>'LINK'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110198933635088511312)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_name=>'Badge Link'
,p_static_id=>'BADGE_LINK'
,p_apexlang_name=>'badgeLink'
,p_display_sequence=>50
,p_type=>'LINK'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110482970822039946113)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_name=>'Full Row Link'
,p_static_id=>'FULL_ROW_LINK'
,p_apexlang_name=>'fullRowLink'
,p_display_sequence=>40
,p_type=>'LINK'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110495884548307238613)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_name=>'Primary Actions'
,p_static_id=>'PRIMARY_ACTIONS'
,p_apexlang_name=>'primaryActions'
,p_display_sequence=>20
,p_type=>'TEMPLATE'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110482291521309863009)
,p_plugin_id=>wwv_flow_imp.id(108687433449430376430)
,p_name=>'Title Link'
,p_static_id=>'TITLE_LINK'
,p_apexlang_name=>'titleLink'
,p_display_sequence=>30
,p_type=>'LINK'
);
end;
/
prompt --application/shared_components/plugins/template_component/theme_42_media_list
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(108687460970122376479)
,p_plugin_type=>'TEMPLATE COMPONENT'
,p_theme_id=>nvl(wwv_flow_application_install.get_theme_id, '42')
,p_name=>'THEME_42$MEDIA_LIST'
,p_display_name=>'Media List'
,p_apexlang_name=>'mediaList'
,p_supported_component_types=>'PARTIAL:REPORT'
,p_image_prefix=>nvl(wwv_flow_application_install.get_static_plugin_file_prefix('TEMPLATE COMPONENT','THEME_42$MEDIA_LIST'),'')
,p_partial_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{if APEX$IS_LAZY_LOADING/}',
'  <div class="t-MediaList-itemWrap">',
'    {if ?APEX$SELECTOR%assigned/}<div class="t-MediaList-selection is-placeholder"></div>{endif/}',
'    {if DISPLAY_AVATAR/}',
'      <div class="t-MediaList-iconWrap" aria-hidden="true">',
'        {with/}',
'          SIZE:=t-Avatar--xs',
'          SHAPE:=#AVATAR_SHAPE#',
'        {apply THEME$AVATAR/}',
'      </div>',
'    {endif/}',
'    <div class="t-MediaList-body">',
'      {if ?TITLE%assigned/}<div class="t-MediaList-title is-placeholder"></div>{endif/}',
'      {if ?DESCRIPTION%assigned/}<div class="t-MediaList-desc is-placeholder"></div>{endif/}',
'    </div>',
'    {if DISPLAY_BADGE%assigned/}',
'      {with/}',
'        LABEL:=',
'        VALUE:=',
'        SHAPE:=#BADGE_SHAPE#',
'        STYLE:=#BADGE_STYLE#',
'      {apply THEME$BADGE/}',
'    {endif/}',
'  </div>',
'{else/}',
'  {if LINK/}<a href="#LINK#" #LINK_ATTR#{else/}<div{endif/} class="t-MediaList-itemWrap{if ?DESCRIPTION/} t-MediaList-itemWrap--showDesc{endif/}">',
'    {if ?APEX$SELECTOR%assigned/}<div class="t-MediaList-selection">#APEX$SELECTOR#</div>{endif/}',
'    {if DISPLAY_AVATAR/}',
'      <div class="t-MediaList-iconWrap" aria-hidden="true">',
'        {with/}',
'          TYPE:=#AVATAR_TYPE#',
'          IMAGE:=#AVATAR_IMAGE#',
'          DESCRIPTION:=#AVATAR_DESCRIPTION#',
'          ICON:=#AVATAR_ICON#',
'          INITIALS:=#AVATAR_INITIALS#',
'          CSS_CLASSES:=u-color',
'          SHAPE:=#AVATAR_SHAPE#',
'        {apply THEME$AVATAR/}',
'      </div>',
'    {endif/}',
'    <div class="t-MediaList-body">',
'      {if ?TITLE/}<h3 class="t-MediaList-title">#TITLE#</h3>{endif/}',
'      {if ?DESCRIPTION/}<p class="t-MediaList-desc">#DESCRIPTION#</p>{endif/}',
'    </div>',
'    {if DISPLAY_BADGE/}',
'      {with/}',
'        LABEL_DISPLAY:=#BADGE_LABEL_DISPLAY#',
'        LABEL:=#BADGE_LABEL#',
'        VALUE:=#BADGE_VALUE#',
'        ICON:=#BADGE_ICON#',
'        STATE:=#BADGE_STATE#',
'        SIZE:=t-Badge--md',
'        STYLE:=#BADGE_STYLE#',
'        SHAPE:=#BADGE_SHAPE#',
'      {apply THEME$BADGE/}',
'    {endif/}',
'  {if LINK/}</a>{else/}</div>{endif/}',
'{endif/}'))
,p_default_escape_mode=>'HTML'
,p_translate_this_template=>false
,p_api_version=>1
,p_report_body_template=>'<ul class="t-MediaList t-MediaList--showIcons{if ?LAYOUT/} #LAYOUT!ATTR#{endif/}{if ?SIZE/} #SIZE!ATTR#{endif/}{if APPLY_THEME_COLORS/} u-colors{endif/} #APEX$COMPONENT_CSS_CLASSES#">#APEX$ROWS#</ul>'
,p_report_row_template=>'<li class="t-MediaList-item" #APEX$ROW_IDENTIFICATION#>#APEX$PARTIAL#</li>'
,p_report_placeholder_count=>3
,p_standard_attributes=>'ROW_SELECTION:REGION_TEMPLATE'
,p_substitute_attributes=>true
,p_reference_id=>wwv_imp_util.get_subscription_id(1564403634518414297,2700,'TEMPLATE COMPONENT',8842,'mediaList','universal-theme')
,p_subscribe_plugin_settings=>true
,p_is_quick_pick=>true
,p_help_text=>'Display report content in a formatted media list. Supports avatars and badges. Available for a single row or as a report with multiple rows.'
,p_files_version=>1
);
wwv_flow_imp_shared.create_plugin_attr_group(
 p_id=>wwv_flow_imp.id(110487479355883260131)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_title=>'Avatar'
,p_apexlang_name=>'avatar'
,p_static_id=>'avatar'
,p_display_sequence=>10
);
wwv_flow_imp_shared.create_plugin_attr_group(
 p_id=>wwv_flow_imp.id(110487478800871260130)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_title=>'Badge'
,p_apexlang_name=>'badge'
,p_static_id=>'badge'
,p_display_sequence=>20
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687474534136376495)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'REPORT'
,p_attribute_sequence=>20
,p_display_sequence=>200
,p_static_id=>'APPLY_THEME_COLORS'
,p_prompt=>'Apply Theme Colors'
,p_apexlang_name=>'applyThemeColors'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'Y'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Specify whether to use the Universal Theme colors for avatar and badge row items. When set to Yes, the u-colors class will be applied to each row. When set to No, a default color will be used instead.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687464650970376485)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>7
,p_display_sequence=>95
,p_static_id=>'AVATAR_DESCRIPTION'
,p_prompt=>'Description'
,p_apexlang_name=>'description2'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>true
,p_attribute_group_id=>wwv_flow_imp.id(110487479355883260131)
,p_help_text=>'Enter a short description of the image/icon or select a source column from the quick pick options. This will be used as title & alt text for the avatar image/icon.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687465236136376486)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>9
,p_display_sequence=>90
,p_static_id=>'AVATAR_ICON'
,p_prompt=>'Icon'
,p_apexlang_name=>'icon'
,p_attribute_type=>'ICON'
,p_is_required=>true
,p_default_value=>'fa-user'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687462853956376484)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'icon'
,p_attribute_group_id=>wwv_flow_imp.id(110487479355883260131)
,p_help_text=>'Enter an icon class or use the Pick Icon dialog to select the icon you want to add to display in the avatar.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687464348696376485)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>6
,p_display_sequence=>60
,p_static_id=>'AVATAR_IMAGE'
,p_prompt=>'Image'
,p_apexlang_name=>'image'
,p_attribute_type=>'MEDIA'
,p_is_required=>true
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687462853956376484)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'image'
,p_attribute_group_id=>wwv_flow_imp.id(110487479355883260131)
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use the Media popup dialog to select a source for the avatar image.</p>',
'',
'<p>Available options include:',
'<ul>',
'<li>URL</li>',
'<li>BLOB Column</li>',
'<li>URL Column</li>',
'</ul>',
'</p>'))
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687464990475376486)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>8
,p_display_sequence=>80
,p_static_id=>'AVATAR_INITIALS'
,p_prompt=>'Initials'
,p_apexlang_name=>'initials'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_escape_mode=>'STRIPHTML'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687462853956376484)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'initials'
,p_attribute_group_id=>wwv_flow_imp.id(110487479355883260131)
,p_help_text=>'Select the source column to be displayed within each avatar. Only varchar2 data types are supported.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687465512626376486)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>10
,p_display_sequence=>100
,p_static_id=>'AVATAR_SHAPE'
,p_prompt=>'Shape'
,p_apexlang_name=>'shape'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'t-Avatar--rounded'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687462215357376483)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110487479355883260131)
,p_help_text=>'Select the shape of the avatar. Default inherits the shape set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687466279663376487)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687465512626376486)
,p_display_sequence=>20
,p_display_value=>'Circular'
,p_return_value=>'t-Avatar--circle'
,p_apexlang_name=>'circular'
,p_help_text=>'Displayed within a circular shape.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687467020183376488)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687465512626376486)
,p_display_sequence=>40
,p_display_value=>'No Shape'
,p_return_value=>'t-Avatar--noShape'
,p_apexlang_name=>'noShape'
,p_help_text=>'Displayed inline without a containing shape.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687465899374376487)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687465512626376486)
,p_display_sequence=>10
,p_display_value=>'Rounded'
,p_return_value=>'t-Avatar--rounded'
,p_apexlang_name=>'rounded'
,p_help_text=>'Displayed within a square with rounded corners.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687466677247376487)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687465512626376486)
,p_display_sequence=>30
,p_display_value=>'Square'
,p_return_value=>'t-Avatar--square'
,p_apexlang_name=>'square'
,p_help_text=>'Displayed within a square shape.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687462853956376484)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>5
,p_display_sequence=>50
,p_static_id=>'AVATAR_TYPE'
,p_prompt=>'Type'
,p_apexlang_name=>'type'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'icon'
,p_sample_data_value=>'icon'
,p_escape_mode=>'HTML'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687462215357376483)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110487479355883260131)
,p_help_text=>'Select the type of content that will be displayed in the avatar.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687463957934376485)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687462853956376484)
,p_display_sequence=>30
,p_display_value=>'Icon'
,p_return_value=>'icon'
,p_apexlang_name=>'icon'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687463129661376484)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687462853956376484)
,p_display_sequence=>10
,p_display_value=>'Image'
,p_return_value=>'image'
,p_apexlang_name=>'image'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687463582140376484)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687462853956376484)
,p_display_sequence=>20
,p_display_value=>'Initials'
,p_return_value=>'initials'
,p_apexlang_name=>'initials'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687468344365376489)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>14
,p_display_sequence=>140
,p_static_id=>'BADGE_ICON'
,p_prompt=>'Icon'
,p_apexlang_name=>'icon2'
,p_attribute_type=>'ICON'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687462507443376483)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110487478800871260130)
,p_help_text=>'Enter an icon class or use the Pick Icon dialog to select the icon you want to add to display in the badge.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687467440373376488)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>11
,p_display_sequence=>110
,p_static_id=>'BADGE_LABEL'
,p_prompt=>'Label'
,p_apexlang_name=>'label'
,p_attribute_type=>'TEXT'
,p_is_required=>true
,p_escape_mode=>'RAW'
,p_is_translatable=>true
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687462507443376483)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110487478800871260130)
,p_help_text=>'Enter a value for the badge label or select a source column from the quick pick options.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687468622563376489)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>15
,p_display_sequence=>150
,p_static_id=>'BADGE_LABEL_DISPLAY'
,p_prompt=>'Display Label'
,p_apexlang_name=>'displayLabel'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687462507443376483)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110487478800871260130)
,p_help_text=>'Specify whether to display or hide the badge label. When set to Yes, the badge label will be displayed in addition to the badge value. When set to No, only the badge value will be displayed.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687470098969376491)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>17
,p_display_sequence=>170
,p_static_id=>'BADGE_SHAPE'
,p_prompt=>'Shape'
,p_apexlang_name=>'shape2'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687462507443376483)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110487478800871260130)
,p_null_text=>'Default'
,p_help_text=>'Select the shape of the badge. Default inherits the shape set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687470704603376491)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687470098969376491)
,p_display_sequence=>20
,p_display_value=>'Circular'
,p_return_value=>'t-Badge--circle'
,p_apexlang_name=>'circular'
,p_help_text=>'Displayed with circular edges.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687470389307376491)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687470098969376491)
,p_display_sequence=>10
,p_display_value=>'Rounded'
,p_return_value=>'t-Badge--rounded'
,p_apexlang_name=>'rounded'
,p_help_text=>'Displayed with rounded corners.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687471177345376492)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687470098969376491)
,p_display_sequence=>30
,p_display_value=>'Square'
,p_return_value=>'t-Badge--square'
,p_apexlang_name=>'square'
,p_help_text=>'Displayed with squared edges.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687468077297376489)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>13
,p_display_sequence=>130
,p_static_id=>'BADGE_STATE'
,p_prompt=>'State'
,p_apexlang_name=>'state'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687462507443376483)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110487478800871260130)
,p_help_text=>'Select the source column for the state of the badge. Substitute column value with "danger", "warning", "success" or "info" for default styling.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687468963780376490)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>16
,p_display_sequence=>160
,p_static_id=>'BADGE_STYLE'
,p_prompt=>'Style'
,p_apexlang_name=>'style'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687462507443376483)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110487478800871260130)
,p_null_text=>'Default'
,p_help_text=>'Select the badge style. Default inherits the style set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687469619969376490)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687468963780376490)
,p_display_sequence=>20
,p_display_value=>'Outline'
,p_return_value=>'t-Badge--outline'
,p_apexlang_name=>'outline'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687469276235376490)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687468963780376490)
,p_display_sequence=>10
,p_display_value=>'Subtle'
,p_return_value=>'t-Badge--subtle'
,p_apexlang_name=>'subtle'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687467785694376488)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>12
,p_display_sequence=>120
,p_static_id=>'BADGE_VALUE'
,p_prompt=>'Value'
,p_apexlang_name=>'value'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_escape_mode=>'STRIPHTML'
,p_column_data_types=>'VARCHAR2:NUMBER:DATE:INTERVAL_Y2M:INTERVAL_D2S'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687462507443376483)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110487478800871260130)
,p_help_text=>'Select a source column for the badge value.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687461905930376483)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>20
,p_static_id=>'DESCRIPTION'
,p_prompt=>'Description'
,p_apexlang_name=>'description'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>false
,p_sample_data_value=>'Nunc sit amet nunc quis magna ornare suscipit. Etiam aliquet maximus sapien, at sagittis sem gravida nec.'
,p_escape_mode=>'HTML'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_help_text=>'Select a source column to be used for the row description.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687462215357376483)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>30
,p_static_id=>'DISPLAY_AVATAR'
,p_prompt=>'Display Avatar'
,p_apexlang_name=>'displayAvatar'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Specify whether to display or hide the avatar for each row. When set to Yes, an avatar will be displayed with the assigned image, icon, or initials. When set to No, no avatar will be displayed.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687462507443376483)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>40
,p_static_id=>'DISPLAY_BADGE'
,p_prompt=>'Display Badge'
,p_apexlang_name=>'displayBadge'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Specify whether to display or hide the badge for each row. When set to Yes, a badge will be displayed in each row. When set to No, no badge will be displayed.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687471566179376492)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'REPORT'
,p_attribute_sequence=>18
,p_display_sequence=>180
,p_static_id=>'LAYOUT'
,p_prompt=>'Layout'
,p_apexlang_name=>'layout'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_null_text=>'Default'
,p_help_text=>'Select the number of grid columns the media list content will display in. Horizontal Span will display all columns in a single horizontal row.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687471890333376492)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687471566179376492)
,p_display_sequence=>10
,p_display_value=>'2 Column Grid'
,p_return_value=>'t-MediaList--cols t-MediaList--2cols'
,p_apexlang_name=>'2ColumnGrid'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687472274033376493)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687471566179376492)
,p_display_sequence=>20
,p_display_value=>'3 Column Grid'
,p_return_value=>'t-MediaList--cols t-MediaList--3cols'
,p_apexlang_name=>'3ColumnGrid'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687472619932376493)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687471566179376492)
,p_display_sequence=>30
,p_display_value=>'4 Column Grid'
,p_return_value=>'t-MediaList--cols t-MediaList--4cols'
,p_apexlang_name=>'4ColumnGrid'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687473065752376494)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687471566179376492)
,p_display_sequence=>40
,p_display_value=>'5 Column Grid'
,p_return_value=>'t-MediaList--cols t-MediaList--5cols'
,p_apexlang_name=>'5ColumnGrid'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687473482959376494)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687471566179376492)
,p_display_sequence=>50
,p_display_value=>'Horizontal Span'
,p_return_value=>'t-MediaList--horizontal'
,p_apexlang_name=>'horizontalSpan'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687473885624376494)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'REPORT'
,p_attribute_sequence=>19
,p_display_sequence=>190
,p_static_id=>'SIZE'
,p_prompt=>'Size'
,p_apexlang_name=>'size'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_null_text=>'Default'
,p_help_text=>'Set the size of media list items.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687474107741376495)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687473885624376494)
,p_display_sequence=>10
,p_display_value=>'Large'
,p_return_value=>'t-MediaList--large force-fa-lg'
,p_apexlang_name=>'large'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687461616093376482)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_static_id=>'TITLE'
,p_prompt=>'Title'
,p_apexlang_name=>'title'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_sample_data_value=>'Lorem ipsum dolor sit amet'
,p_escape_mode=>'HTML'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_help_text=>'Select a source column to be used as the title.'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110487682408040406759)
,p_plugin_id=>wwv_flow_imp.id(108687460970122376479)
,p_name=>'Link'
,p_static_id=>'LINK'
,p_apexlang_name=>'link'
,p_display_sequence=>10
,p_type=>'LINK'
);
end;
/
prompt --application/shared_components/plugins/template_component/theme_42_timeline
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(108687477424482376500)
,p_plugin_type=>'TEMPLATE COMPONENT'
,p_theme_id=>nvl(wwv_flow_application_install.get_theme_id, '42')
,p_name=>'THEME_42$TIMELINE'
,p_display_name=>'Timeline'
,p_apexlang_name=>'timeline'
,p_supported_component_types=>'PARTIAL:REPORT'
,p_image_prefix=>nvl(wwv_flow_application_install.get_static_plugin_file_prefix('TEMPLATE COMPONENT','THEME_42$TIMELINE'),'')
,p_partial_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div{if ?CSS_CLASSES/} class="#CSS_CLASSES#"{endif/}>',
'  <div class="t-Timeline-wrap">',
'    {if ?APEX$SELECTOR%assigned/}<div class="t-Timeline-selection">#APEX$SELECTOR#</div>{endif/}',
'    <div class="t-Timeline-user">',
'      {if DISPLAY_AVATAR/}',
'        {with/}',
'          TYPE:=#AVATAR_TYPE#',
'          IMAGE:=#AVATAR_IMAGE#',
'          DESCRIPTION:=#AVATAR_DESCRIPTION#',
'          INITIALS:=#AVATAR_INITIALS#',
'          ICON:=#AVATAR_ICON#',
'          SHAPE:=#AVATAR_SHAPE#',
'          SIZE:=',
'          LINK:=#AVATAR_LINK#',
'          LINK_ATTR:=#AVATAR_LINK_ATTR#',
'        {apply THEME$AVATAR/}',
'      {endif/}',
'      <div class="t-Timeline-userinfo">',
'        <span class="t-Timeline-username">{if ?USER_NAME_LINK/}<a href="#USER_NAME_LINK#" #USER_NAME_LINK_ATTR#>{endif/}#USER_NAME#{if ?USER_NAME_LINK/}</a>{endif/}</span>',
'        <span class="t-Timeline-date">#DATE#</span>',
'      </div>',
'    </div>',
'    <div class="t-Timeline-content">',
'      {if DISPLAY_BADGE/}',
'        <div class="t-Timeline-typeWrap">',
'          {with/}',
'            LABEL_DISPLAY:=#BADGE_LABEL_DISPLAY#',
'            LABEL:=#BADGE_LABEL#',
'            VALUE:=#BADGE_VALUE#',
'            ICON:=#BADGE_ICON#',
'            STATE:=#BADGE_STATE#',
'          {apply THEME$BADGE/}',
'        </div>',
'      {endif/}',
'      <div class="t-Timeline-body">',
'        <h3 class="t-Timeline-title">{if ?TITLE_LINK/}<a href="#TITLE_LINK#" #TITLE_LINK_ATTR#>{endif/}#TITLE#{if ?TITLE_LINK/}</a>{endif/}</h3>',
'        {if ?DESCRIPTION/}<p class="t-Timeline-desc">#DESCRIPTION#</p>{endif/}',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_default_escape_mode=>'HTML'
,p_translate_this_template=>false
,p_api_version=>1
,p_report_body_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ul class="t-Timeline{if ?STYLE/} #STYLE#{endif/}{if APPLY_THEME_COLORS/} u-colors{endif/} #APEX$COMPONENT_CSS_CLASSES#">#APEX$ROWS#</ul>',
''))
,p_report_row_template=>'<li class="t-Timeline-item" #APEX$ROW_IDENTIFICATION#>#APEX$PARTIAL#</li>'
,p_report_placeholder_count=>3
,p_standard_attributes=>'ROW_SELECTION:REGION_TEMPLATE'
,p_substitute_attributes=>true
,p_reference_id=>wwv_imp_util.get_subscription_id(1601817836543095628,2700,'TEMPLATE COMPONENT',8842,'timeline','universal-theme')
,p_subscribe_plugin_settings=>true
,p_is_quick_pick=>true
,p_help_text=>'Display a series of events. Supports avatars and badges. Available for a single row or as a report with multiple rows.'
,p_files_version=>1
);
wwv_flow_imp_shared.create_plugin_attr_group(
 p_id=>wwv_flow_imp.id(110834560963458483454)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_title=>'Avatar'
,p_apexlang_name=>'avatar'
,p_static_id=>'avatar'
,p_display_sequence=>10
);
wwv_flow_imp_shared.create_plugin_attr_group(
 p_id=>wwv_flow_imp.id(110834560408446483453)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_title=>'Badge'
,p_apexlang_name=>'badge'
,p_static_id=>'badge'
,p_display_sequence=>20
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687489347720376513)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'REPORT'
,p_attribute_sequence=>21
,p_display_sequence=>210
,p_static_id=>'APPLY_THEME_COLORS'
,p_prompt=>'Apply Theme Colors'
,p_apexlang_name=>'applyThemeColors'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'Y'
,p_sample_data_value=>'Y'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Specify whether to use the Universal Theme colors for avatar and badge row items. When set to Yes, the u-colors class will be applied to each row. When set to No, a default color will be used instead.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687481791421376506)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>9
,p_display_sequence=>115
,p_static_id=>'AVATAR_DESCRIPTION'
,p_prompt=>'Description'
,p_apexlang_name=>'description2'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>true
,p_attribute_group_id=>wwv_flow_imp.id(110834560963458483454)
,p_help_text=>'Enter a short description of the image/icon or select a source column from the quick pick options. This will be used as title & alt text for the avatar image/icon.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687482309976376506)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>11
,p_display_sequence=>110
,p_static_id=>'AVATAR_ICON'
,p_prompt=>'Icon'
,p_apexlang_name=>'icon'
,p_attribute_type=>'ICON'
,p_is_required=>true
,p_default_value=>'fa-user'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687479938343376504)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'icon'
,p_attribute_group_id=>wwv_flow_imp.id(110834560963458483454)
,p_help_text=>'Enter an icon class or use the Pick Icon dialog to select the icon you want to add to display in the avatar.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687481453440376506)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>8
,p_display_sequence=>80
,p_static_id=>'AVATAR_IMAGE'
,p_prompt=>'Image'
,p_apexlang_name=>'image'
,p_attribute_type=>'MEDIA'
,p_is_required=>true
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687479938343376504)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'image'
,p_attribute_group_id=>wwv_flow_imp.id(110834560963458483454)
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use the Media popup dialog to select a source for the avatar image.</p>',
'',
'<p>Available options include:',
'<ul>',
'<li>URL</li>',
'<li>BLOB Column</li>',
'<li>URL Column</li>',
'</ul>',
'</p>'))
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687482083298376506)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>10
,p_display_sequence=>100
,p_static_id=>'AVATAR_INITIALS'
,p_prompt=>'Initials'
,p_apexlang_name=>'initials'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_escape_mode=>'STRIPHTML'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687479938343376504)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'initials'
,p_attribute_group_id=>wwv_flow_imp.id(110834560963458483454)
,p_help_text=>'Select the source column to be displayed within each avatar. Only varchar2 data types are supported.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687482662519376507)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>12
,p_display_sequence=>120
,p_static_id=>'AVATAR_SHAPE'
,p_prompt=>'Shape'
,p_apexlang_name=>'shape'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'t-Avatar--circle'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687479322538376504)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110834560963458483454)
,p_help_text=>'Select the shape of the avatar. Default inherits the shape set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687483389196376507)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687482662519376507)
,p_display_sequence=>20
,p_display_value=>'Circular'
,p_return_value=>'t-Avatar--circle'
,p_apexlang_name=>'circular'
,p_help_text=>'Displayed within a circular shape.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687484191625376508)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687482662519376507)
,p_display_sequence=>40
,p_display_value=>'No Shape'
,p_return_value=>'t-Avatar--noShape'
,p_apexlang_name=>'noShape'
,p_help_text=>'Displayed inline without a containing shape.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687482956807376507)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687482662519376507)
,p_display_sequence=>10
,p_display_value=>'Rounded'
,p_return_value=>'t-Avatar--rounded'
,p_apexlang_name=>'rounded'
,p_help_text=>'Displayed within a square with rounded corners.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687483763985376508)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687482662519376507)
,p_display_sequence=>30
,p_display_value=>'Square'
,p_return_value=>'t-Avatar--square'
,p_apexlang_name=>'square'
,p_help_text=>'Displayed within a square shape.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687479938343376504)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>7
,p_display_sequence=>70
,p_static_id=>'AVATAR_TYPE'
,p_prompt=>'Type'
,p_apexlang_name=>'type'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'icon'
,p_sample_data_value=>'icon'
,p_escape_mode=>'HTML'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687479322538376504)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110834560963458483454)
,p_help_text=>'Select the type of content that will be displayed in the avatar.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687481052770376505)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687479938343376504)
,p_display_sequence=>30
,p_display_value=>'Icon'
,p_return_value=>'icon'
,p_apexlang_name=>'icon'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687480279641376505)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687479938343376504)
,p_display_sequence=>10
,p_display_value=>'Image'
,p_return_value=>'image'
,p_apexlang_name=>'image'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687480638310376505)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687479938343376504)
,p_display_sequence=>20
,p_display_value=>'Initials'
,p_return_value=>'initials'
,p_apexlang_name=>'initials'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687485442558376509)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>16
,p_display_sequence=>160
,p_static_id=>'BADGE_ICON'
,p_prompt=>'Icon'
,p_apexlang_name=>'icon2'
,p_attribute_type=>'ICON'
,p_is_required=>false
,p_sample_data_value=>'fa-check-circle-o'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687479687159376504)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110834560408446483453)
,p_help_text=>'Enter an icon class or use the Pick Icon dialog to select the icon you want to add to display in the badge.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687484580789376508)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>13
,p_display_sequence=>130
,p_static_id=>'BADGE_LABEL'
,p_prompt=>'Label'
,p_apexlang_name=>'label'
,p_attribute_type=>'TEXT'
,p_is_required=>true
,p_escape_mode=>'RAW'
,p_is_translatable=>true
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687479687159376504)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110834560408446483453)
,p_help_text=>'Enter a value for the badge label or select a source column from the quick pick options.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687485791112376510)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>17
,p_display_sequence=>170
,p_static_id=>'BADGE_LABEL_DISPLAY'
,p_prompt=>'Display Label'
,p_apexlang_name=>'displayLabel'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687479687159376504)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110834560408446483453)
,p_help_text=>'Specify whether to display or hide the badge label. When set to Yes, the badge label will be displayed in addition to the badge value. When set to No, only the badge value will be displayed.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687487152148376511)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>19
,p_display_sequence=>190
,p_static_id=>'BADGE_SHAPE'
,p_prompt=>'Shape'
,p_apexlang_name=>'shape2'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'HTML'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687479687159376504)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110834560408446483453)
,p_null_text=>'Default'
,p_help_text=>'Select the shape of the badge. Default inherits the shape set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687487803641376512)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687487152148376511)
,p_display_sequence=>20
,p_display_value=>'Circular'
,p_return_value=>'t-Badge--circle'
,p_apexlang_name=>'circular'
,p_help_text=>'Displayed with circular edges.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687487451606376511)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687487152148376511)
,p_display_sequence=>10
,p_display_value=>'Rounded'
,p_return_value=>'t-Badge--rounded'
,p_apexlang_name=>'rounded'
,p_help_text=>'Displayed with rounded corners.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687488236786376512)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687487152148376511)
,p_display_sequence=>30
,p_display_value=>'Square'
,p_return_value=>'t-Badge--square'
,p_apexlang_name=>'square'
,p_help_text=>'Displayed with squared edges.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687485103547376509)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>15
,p_display_sequence=>150
,p_static_id=>'BADGE_STATE'
,p_prompt=>'State'
,p_apexlang_name=>'state'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>false
,p_sample_data_value=>'is-removed'
,p_escape_mode=>'ATTR'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687479687159376504)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110834560408446483453)
,p_help_text=>'Select the source column for the state of the badge. Substitute column value with "danger", "warning", "success" or "info" for default styling.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687486031480376510)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>18
,p_display_sequence=>180
,p_static_id=>'BADGE_STYLE'
,p_prompt=>'Style'
,p_apexlang_name=>'style'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687479687159376504)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_lov_type=>'STATIC'
,p_attribute_group_id=>wwv_flow_imp.id(110834560408446483453)
,p_null_text=>'Default'
,p_help_text=>'Select the badge style. Default inherits the style set by the containing template.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687486723913376511)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687486031480376510)
,p_display_sequence=>20
,p_display_value=>'Outline'
,p_return_value=>'t-Badge--outline'
,p_apexlang_name=>'outline'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687486336089376510)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687486031480376510)
,p_display_sequence=>10
,p_display_value=>'Subtle'
,p_return_value=>'t-Badge--subtle'
,p_apexlang_name=>'subtle'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687484841300376509)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>14
,p_display_sequence=>140
,p_static_id=>'BADGE_VALUE'
,p_prompt=>'Value'
,p_apexlang_name=>'value'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_sample_data_value=>'Closed'
,p_escape_mode=>'STRIPHTML'
,p_column_data_types=>'VARCHAR2:NUMBER:DATE:INTERVAL_Y2M:INTERVAL_D2S'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(108687479687159376504)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_attribute_group_id=>wwv_flow_imp.id(110834560408446483453)
,p_help_text=>'Select a source column for the badge value.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687478444913376503)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>20
,p_static_id=>'DATE'
,p_prompt=>'Date'
,p_apexlang_name=>'date'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_sample_data_value=>'1 hour ago'
,p_escape_mode=>'HTML'
,p_column_data_types=>'VARCHAR2:NUMBER:DATE:INTERVAL_Y2M:INTERVAL_D2S'
,p_is_translatable=>false
,p_help_text=>'Select a source column containing a date, date range, or time.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687479039001376503)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>40
,p_static_id=>'DESCRIPTION'
,p_prompt=>'Description'
,p_apexlang_name=>'description'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>false
,p_sample_data_value=>'Nunc sit amet nunc quis magna ornare suscipit. Etiam aliquet maximus sapien, at sagittis sem gravida nec.'
,p_escape_mode=>'HTML'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_help_text=>'Select a source column to be used for the row description.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687479322538376504)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>5
,p_display_sequence=>50
,p_static_id=>'DISPLAY_AVATAR'
,p_prompt=>'Display Avatar'
,p_apexlang_name=>'displayAvatar'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_sample_data_value=>'Y'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Specify whether to display or hide the avatar for each row. When set to Yes, an avatar will be displayed with the assigned image, icon, or initials. When set to No, no avatar will be displayed.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687479687159376504)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>6
,p_display_sequence=>60
,p_static_id=>'DISPLAY_BADGE'
,p_prompt=>'Display Badge'
,p_apexlang_name=>'displayBadge'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_sample_data_value=>'Y'
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_help_text=>'Specify whether to display or hide the badge for each row. When set to Yes, a badge will be displayed in each row. When set to No, no badge will be displayed.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687488673655376512)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'REPORT'
,p_attribute_sequence=>20
,p_display_sequence=>200
,p_static_id=>'STYLE'
,p_prompt=>'Style'
,p_apexlang_name=>'style2'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_escape_mode=>'ATTR'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_null_text=>'Default'
,p_help_text=>'Set the style of timeline items.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(108687488957541376513)
,p_plugin_attribute_id=>wwv_flow_imp.id(108687488673655376512)
,p_display_sequence=>10
,p_display_value=>'Compact'
,p_return_value=>'t-Timeline--compact'
,p_apexlang_name=>'compact'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687478749401376503)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>30
,p_static_id=>'TITLE'
,p_prompt=>'Title'
,p_apexlang_name=>'title'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_sample_data_value=>'Lorem ipsum dolor sit amet'
,p_escape_mode=>'HTML'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_help_text=>'Select a source column to be used as the title.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(108687478169938376502)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_static_id=>'USER_NAME'
,p_prompt=>'User Name'
,p_apexlang_name=>'userName'
,p_attribute_type=>'SESSION STATE VALUE'
,p_is_required=>true
,p_sample_data_value=>'User'
,p_escape_mode=>'HTML'
,p_column_data_types=>'VARCHAR2'
,p_is_translatable=>false
,p_help_text=>'Select a source column to be displayed as the user name associated with a timeline event.'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110715772918607260082)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_name=>'Avatar Link'
,p_static_id=>'AVATAR_LINK'
,p_apexlang_name=>'avatarLink'
,p_display_sequence=>10
,p_type=>'LINK'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110482330308644692040)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_name=>'Title Link'
,p_static_id=>'TITLE_LINK'
,p_apexlang_name=>'titleLink'
,p_display_sequence=>25
,p_type=>'LINK'
);
wwv_flow_imp_shared.create_plugin_act_position(
 p_id=>wwv_flow_imp.id(110596741671632955641)
,p_plugin_id=>wwv_flow_imp.id(108687477424482376500)
,p_name=>'User Name Link'
,p_static_id=>'USER_NAME_LINK'
,p_apexlang_name=>'userNameLink'
,p_display_sequence=>15
,p_type=>'LINK'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686421875736376290)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'15598548157287'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686422118731376291)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'15598548157292'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686422409017376291)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'15598548157293'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686422757661376291)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER',
  'show_coordinates', 'N')).to_clob
,p_version_scn=>'15598548157293'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686423018631376291)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'15598548157298'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686423357424376291)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'15598548157298'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686423611866376291)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'15598548157303'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686423925168376292)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'15598548157311'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686424296757376292)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'15598548157313'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686424539098376292)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'15598548157323'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686424857921376292)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'N')).to_clob
,p_version_scn=>'15598548157324'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686425154658376292)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'15598548157325'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(108686425463705376293)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'15598548157328'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7743607148851637)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'15599294854243'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(108687516445026376532)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'15598548161802'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(108687528657758376553)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(108687529132047376554)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(108687528657758376553)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(108687529550783376555)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(108687528657758376553)
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(108686426888936376294)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'15598602417495'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(108687527159774376551)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(108847945229417767193)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Vendor Details Report'
,p_static_id=>'vendor-details-report'
,p_list_item_link_target=>'f?p=&APP_ID.:20:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'20'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(108787764117407987749)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Wok order report'
,p_static_id=>'wok-order-report'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'11'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B8000000017352474200AECE1CE90000133149444154785EED9D797894459EC7BFF576EEEE74C8D939082480810484E130808004641D44077748DA05129D8CE3C4637775';
wwv_flow_imp.g_varchar2_table(2) := '66F5717467BC667D9E71C7F562676757745C44429CC9E1A8A8786138325C2272048808214008B949D29DBEDF5AABA15902E974F7FBBEDDE9867AFFCBD3F5ABDFAFBEF54955BD6F5D04FCE10AC85080C8B0E5A65C0170803804B214E000C9928F1B738038';
wwv_flow_imp.g_varchar2_table(3) := '03B214E000C9928F1B73803803B214E000C9928F1B73803803B214E000C9928F1B73803803B214E000C9928F1B73803803B214E000C9928F1B072540EDF72C8DA562A49A52410D875503A8D40051538718752D5419510966801A018711AA080321A29108';
wwv_flow_imp.g_varchar2_table(4) := '1663F29BEFF7055BF98715200A90CE1585E345013329C14C4A493E012603080F36A182241E1B05F613602701DD2588D8995851DD40003A5CF10514A016BD3E994462B620D29994907C80DE00206EB80A7F95F8ED01C86E0271A72862A7CD2ED465565676';
wwv_flow_imp.g_varchar2_table(5) := '05AA6C010388B536AD2B8B961282C700DC18A8025E5B7E481D057D5E575EF561A05A25BF0344CBCAC25B8D9DA584E2511092736D55E8B095B68152F2824E13BF96AC5E6DF367147E05A8E36E7D86DD41DF23C0747F1682E73DB80294E22B6A234BD22A2B';
wwv_flow_imp.g_varchar2_table(6) := 'DBFDA591DF006A29D6E709A09F02C8F057F03C5F2F1420F498E8C01D6915D5F55EA4F639895F006A5BA19F4B05BA810F907DAE0F7F19F40822B923B9A272B3D20E1407E842CBB31B408CD2C1F2FC6429D02F8A345FE996485180CE94FD2846658C64F0E4';
wwv_flow_imp.g_varchar2_table(7) := 'C92A2A37F69702F50EB5253F7DF507FD4A395014A0D6E2A235007EA254703C1FBF28F096AEBCAA54A99C1503A86DA5BE9412FABF4A05C6F3F19F0284929FA6ACAF64FFECB21F45003AA5D7474744D06600F1B223E2190442812E87DA92A94457A60840AD';
wwv_flow_imp.g_varchar2_table(8) := 'C585F703E4BF035172EE432905E803BAF2EAFF919B9B6C80D814455B71D16100E3E506C3ED03A700013D9C5C5E3D51EE94876C80DA4AF48B29A51F07AEE8DC93520A10426E4D5957B9514E7EB2016A2DD66F04E80FE504C16D874B01F289AEBC72B11CEF';
wwv_flow_imp.g_varchar2_table(9) := 'B2006A2C2D8D8AB1198C0004394170DB615340B45A8926B3B2D22435025900B594141508145F4A75CEED865F01916041DABAAA5AA991C802A8AD58FF3805FD9D54E7DC6EF81520204FA494573E2F35125900B51617FD15C01D529D73BBA050E03D5D79D5';
wwv_flow_imp.g_varchar2_table(10) := 'DF4B8D443240175EDFD93A9344A9CEB95D5028D0AA2BAF4A951A896480DA4AF5A9D4465BA43AE676C1A340B4CA91A45DFB6EA794882403D4B9A270A25D2007A538E536C1A540984827254A5C702619A096E265370810760597143C1A290A8810F3D3CA6B';
wwv_flow_imp.g_varchar2_table(11) := 'D8321C9F1FE900ADD0CF17042AF9F5CFE748B981DF14104552902671B5A26480F81486DFEA33E019AB804549E5555F48712C19A0D69545CB40502DC529B7092E05E4CC894906A8BDA4A858A458175C52F06824294051A85B5F5523C5563240D7C20AC4B3';
wwv_flow_imp.g_varchar2_table(12) := '2613080874D157F7990E024149F2BAAAF28002D45A5C580290B7A5380D059B930623BAAD5667A8F1111118A5518742D89262E4004992CDBDD10983113D562B1275E73FD076B69EC58888088CBE4A21E200290850639F01BD361BE212129033F72667CEDF';
wwv_flow_imp.g_varchar2_table(13) := '6EDB8A9EAE4E68C3C3911DAB51D05B7064C50152A81E4E19FBD165B140A38DC384F905508587397376D8EC38B2A516869E1E24444622537D75ED99E400290050BBD98C33FD26C4686291C7E0898C1890ABC362C5A1DA2FD16F34202326064951910A780D';
wwv_flow_imp.g_varchar2_table(14) := '8E2C384032EBA1D76A43A3C180E89818E4152C44981B38EC2633EA6B37C16C32614CAC06B1E157C7416A1C201900D9458A233D3D10014CBE7911A2B4DA217333759FC381DA4D508160C2082D5444F2971019512B6BCA0192A1E7F13E03FA6C368CCECD43';
wwv_flow_imp.g_varchar2_table(15) := '6A6EAE5739B51C3A8493470E232E221C599AD01F547380BCAAF62B137559AC3865343A07CD7937DF0CE2656B42458A439BBE80A1B7C7F96ACF5EF143F9E10049A83D57D7E50030C58BAEEB7217E69E5EECDBF439C2AE82AE8C032401A0D3C67E745A2CC8';
wwv_flow_imp.g_varchar2_table(16) := 'CA9B04DD04699B6ACF1E3E8CA6C38790121585B49868095104870907C8C77A303B1C68E8E94544641472F267025E765D97BBA154C4D19D3B60B55A9137220EE142686E8FE300F90890EB6BB38F6643260FE5F9320E900F24B85A9F84AC6C64CC99E783A5';
wwv_flow_imp.g_varchar2_table(17) := 'FBA4CD755BD175A231645B210E900F18341BFBD161B160C6C3FF8211F317F860E93EE9B9DA4DF86AD5CBCE651FA9D1A13716E2007989814829EACFF500820A0BDE7E0744A1E9086A36E3CBBB56404545672B146A0F07C8CB1A6313A56CC2347BDE7C8CFD';
wwv_flow_imp.g_varchar2_table(18) := 'E5A35E5A7997ECE88BBF4753DD56646B34D04684D6140707C8BB3A866BF03CEBD74F43337D865B2BB1DF84B60FDF475F53A3338D362B1BC94B964218E255DDB06B27763CFF5C48CED67380BC0088755F07BB7B10A95163EEDA0AB716D69327B1E7D9A760';
wwv_flow_imp.g_varchar2_table(19) := 'EC1EB851531D9F88E9CFFE1B224666BAB5DD52B21CA2C98489F1A1D58D7180BC00C835E39E73EBED18F5F3FB06B5A00E115F3FF2107A9B9B31E1F6DBA11D3B0E6CDAA2AFF1180E6FD880F8CC4CFCE085574054837FEF697AED8F38FAC9C7B84E1B8B98B0';
wwv_flow_imp.g_varchar2_table(20) := 'F36B8942E1E10079514B67FAFBD16EB660EEEF5E40D4F809835AF41FD88FBF3DFD6B8CBB693E5266E40F48D3FAD52E1CDBB219739EFB7744E70D7E8EBAA9FE20EA9E7C0269D1D14809A185F81C202F003AD6DB07A3DD8E9B6B3E709BBAE3C30FF0CD9F56';
wwv_flow_imp.g_varchar2_table(21) := '63F2B24268B2C60C486738711CFB6BAA31ADEC01242C5E32780B66B5E18BE5CB426E113E07C80B80EABBCF213C360E73D6B8DF48D2BB6D2B76BDF47B4C5C721BE2260C6C65CE1D3984431F7D88FC471F87F6C6396E3D6EBD6B3904B319397143AF2BF222';
wwv_flow_imp.g_varchar2_table(22) := 'E48025E1007990DA2E8ACEEF3F8959D998FAD22AB7A9ED6D6DD87CFFCF9CE9AE5B56E8DC13C61E0A8A6F6BAAD075A209056FAC812A21C16D1E7B1E7A103DA74F6352C2880BD601E340B2230E9007E9FAED761CEDED43C6B419C8FDCDD343A63EFB970A1C';
wwv_flow_imp.g_varchar2_table(23) := '7C673D62E2E3919439CA799B6DE7A993E8EFEEC6F5C5774357A81FD2FED0334FE2CCFE6F426A5A8303E40120B6E290AD3C1CB7E816643DF8CF43A71629DA37BC87036FBF05D16177A655858563D25D3F41F26D4B0161E825ACC756BD8CC6DA4DC8D16A11';
wwv_flow_imp.g_varchar2_table(24) := '1DA692DC2A04D29003E441ED73562B9A0C46E415DD89F49577795D37D6A62610950A613A1D88970BE89BDF5E83C3EF5687D4A27B0E9007245C4B57A7963D8044376F505E53E52161C786F7F1CD9BAF87D452570E904780CECF814DBDF73E242EB95D2956';
wwv_flow_imp.g_varchar2_table(25) := '06CDA7E3A30FF0CD1BAB91A95623E1B2BD657E752C23730E9007F1BA2D569C341A91577827D28BBDEFC2A4D449F3BAB770B8A68AB7409EC40BA5D339D85E7736913A76E12264FFD3C39E8A26EBF7E3AB5EC6F1DA4D7C0CE449C55002E8E26BFCD4E9C87D';
wwv_flow_imp.g_varchar2_table(26) := 'F2194F4593F5BBEB359EBF857990319400626F60EC4D2C617416A6BDFC9FB200F164CC3E24769F3E1552D3197C0C3444ADBAE06149A234B198BB76BD27062EFEDE7FF08073B361F4C4495EDB6C29BE1356D3F9CB6F42E54C210E909BEA751D1495923112';
wwv_flow_imp.g_varchar2_table(27) := 'A228A2A3E50C16BCF1D69053119766B5A3EC1E2740335FFB935700D9DBDB517BDF3D484ACF804008DA9A4F8704441CA0CBAA974D3F9CB8705054525A3AC6CC9A85EEA6261CFD7A0F663CF44B8C2858E81510DB7FCE6EC72698FDBA779751777FF119F6FC';
wwv_flow_imp.g_varchar2_table(28) := 'D72AE44C9F8111A346E1F88E1D4E68E32E9C6E16ACC73070802EC381C1D363B32149978AB1B36F744E3FB0A359F67CFC21B26F2AC0D85F3CE217805CEBA2A7DFF62384B16F4022C577DBFFE63C228F419415A447E471802EC1A1CD64468BC984F8E4645C';
wwv_flow_imp.g_varchar2_table(29) := '77E3DC01AB07EBBFF81C368703F3DEAA600D8BC7C7A7164814B1B96439A2A2A290B7F0FF5B38D1EEC0D1BA6D38D7D911B40BCD38401750609B06BFEDE94564740C262DFABB8B47D4B94869A9AFC7C9862398F71FAF2072CC584501321FFD16DB7EF50846';
wwv_flow_imp.g_varchar2_table(30) := 'E7E6223577E05A227644DEFECF3E85CD6CC6F8B85844AA826B929503E45CB303273C0CA2493715409D74E53566FD9D9D38B0B91693EF2A45CA8F0B1505A8B5EA2F38B0FE6D4C5EB010D1F1F157E46D686B43FDB6AD8856A9705D9CD69B06D0637C4A25E0';
wwv_flow_imp.g_varchar2_table(31) := '000130D8EC38D6D7076D7C3C72170C3E48A614F87AC3FBD0A4E830E3D53F7A5C9AE16D17C616E3EFFAC73298BABB30FDF6A56EBB47D685B2833AC76963A10EA245F71C20B6E8CB62013BB22533673CD227B9FF6EE3EAC6F21F790C5A0F7BE3BD05A8674B';
wwv_flow_imp.g_varchar2_table(32) := '2D76BFF222464FC845AA9B05F7ACB568DEBF1FA7BF3B8A516A35E28368A2950304A0856D06349B913B7B0EB469EE6F7074586DD8BBF123C4EA523DB6425E012452EC7AB00CFDDD9DF8C1E225578CBB2EED667ACE9CC1911DDB836E0F3D070870B63EAC15';
wwv_flow_imp.g_varchar2_table(33) := '9AB27011A23CEC4F6F6B684063FD41CC7CEC09C4CEBAD1ED50C21B805C0BF1C74C9A8CE49CEB861C9698CEF560FFA6CF91181989914174D63407C84780D8ABF5BE8D1F41939E81692FAE723B66F1089048B1FBA10761EEECC494C58BDD6E387451C501BA';
wwv_flow_imp.g_varchar2_table(34) := 'E4FF2BD826537D698158313A8E1DC7B17D7B31EBF1DF40C34E291BE4F10450EFF63AEC7AE1798C9B3A0D89D9D91E5F8A38405711406CCBF2BE4F3E46985A83992FAD8230C871BD4301241A8DD8F1D003A0160BAEBF65318887C5F64C3A0ED0550410EBC6';
wwv_flow_imp.g_varchar2_table(35) := '1AB66E416F7717D2A74C45DE53BFBDA22B730B103BE6F7B76CFBCE3EC425242267EE3C085EECC0E0005D2500D9CD1634D46D757E936127CD3B28C5E4E2BB9172D99E2F7700B9F68EB96C63E3E29033679EDB2B12F8186890DE3D54C74096BE3E34D46D83';
wwv_flow_imp.g_varchar2_table(36) := 'A9BFDFB9E83D3D26C6F905DB4A29E63CF73CA22F9986180C20E7010A4FFD2B2208716E5F668736B05D1FEC9E8D0973E721628893EB790B14E22D90B1A31347B6D7C16EB30D98D8EC67139EBDBD88D26831EBA557119694E42CE9F67B4B9DDDDAECD7D738';
wwv_flow_imp.g_varchar2_table(37) := 'FF665B9F773CFA30CC06C3808D83AE09DCB0F070E4CE9DE7DCD53AD8C3010A6180D847BC869D3B40291D74C744ABC90C76476AB4568BAC45B7202C3A060D3595CE128F5FA687DDD48FC6CF3E85B9AF77D05975D7E6452208189F3F1371E9E95730C4010A';
wwv_flow_imp.g_varchar2_table(38) := '5180DABF3B8AC6FDFB9DAB04D98D83EEE6A118400C24770F5B01C2CEFD7177122B3B3E86EDFE60A7A18D9932054963C70DC88A03146A005136FFB40FA78F7D870841706EB5F1B494820DA8D98C3E9B786D32189C251EADD138B7C4335B4FD73B315BB60F';
wwv_flow_imp.g_varchar2_table(39) := 'DF268A18396E1C32AE9F72F1ED8E03144200392C369CD8B31B1D675B10A30A73B63C615E7CABB9B4C938C48E04067C3EBA971D27C32032391C604B6AB3A6CF802A229C7F07BA54DC607D0BBBBCFB616F5A236362BCBECA490980581EAC1B635FC75D5787';
wwv_flow_imp.g_varchar2_table(40) := '5F9A2F9F0B03106C00B1EDCBEC1C68F6B0B10EEBB2D83A64CD858B73DD0E6C86F88101C0C63D1932263ED93A257685B855149D50B1875DDCCB9773AC2C5A06826A2915C36D824C018A42DDFAAA1A295179B1B47CF06CDB4AF48B29A51F4B71CA6D824B01';
wwv_flow_imp.g_varchar2_table(41) := '42C8AD29EB2A374A894A32402D2BF4F30581D64A71CA6D824B015124056915959BA544251DA0E265370810764971CA6D824B0111627E5A79CD6E29514906A87345E144BB400E4A71CA6D824B8130914E4AACA8AE97129564805A572E1B03221C93E294DB';
wwv_flow_imp.g_varchar2_table(42) := '049902541CAB5B5F735C4A5492016A2BD5A7521B6D91E294DB049702249CA4A5ACA93C2B252AC9007D5556169E69ECEA65A7A64871CC6D824601F329758276C6EAD5362911490688393B5B52544B28E64B71CC6D8243014AB039755D5581D4686401D45A';
wwv_flow_imp.g_varchar2_table(43) := '52F4CCF7F7000C7DF4BBD4C8B85D6014207856B7AE4AF2B97FB2006A29292A1028BE0C4C49B9177F2820122C485B5725F97B9E2C801A4B4BA3626C866E3E0EF247D506244F737FB8263E7BCD1AF78BA03C84210B20E738A8B8F01D02F20F01292E77A2A8';
wwv_flow_imp.g_varchar2_table(44) := '0214F4CFA9E5D5CBE564AA0040CB661108DBE504C16D8747010A71766A79CD0E39DE6503C49CB71617B12006DFDE29273A6EEB4F0576EACAAB66C975A008406757162D2704EEAF42961B25B7575C014AB122757DD53B72335604205A5010D69691C42E59';
wwv_flow_imp.g_varchar2_table(45) := '1F2937206E1F10059A539A3BB2486DEDF90BD1643C8A00E41C4CAF2CBA8310FC55462CDC34400A50912E4DADA8767FFBB00F71280610F3D9B6B2F0154A887F6F33F1A1703CE9950A104A5F4D595FFD0BA5B45114205A5616DE6EECAEA3A037281520CF47';
wwv_flow_imp.g_varchar2_table(46) := '390508509BAC4EB885489CF71A2C124501620E5A962FCF1254F6BDECAA08E58ACE735240815688E153741515AD0AE475310BC501727665CB0BA752156A0092A564B03C2FC90A348138EED0AD7B779FE41CDC18FA0520E6EBF4DD3F4E0C7784BD03D0454A';
wwv_flow_imp.g_varchar2_table(47) := '07CDF3F341018A4DB630C79D23D7BEDBE98395D749FD06108B80EAF5AAB608FA87EF5FD2EEF73A229E5049055E4CB1925F91CA4A8792995E9A975F0172396A2D2EBC1F20AF0288F0574178BE03143051909FA69657FED9DFBA04042056888EBBF5190E07';
wwv_flow_imp.g_varchar2_table(48) := '7E4621DE4B4032FD5DB06B34FFD3A078431546DE485A5BD91C080D020690AB30E7BB352CFDFE85ED3E80DEE2BC908B3F72147010423E22C06B49166CF46777355890C35A795D7A7D9C3DDC314514545309A553014C03900B204C8EA257B12D9B7A380C8A';
wwv_flow_imp.g_varchar2_table(49) := 'BD9460AF4A247B116DF93AF9CDF7FB86ABCCC30A90BB42B7DFB334968A916A4A05351C560DA05203444D1DE235B1809FA80433408D80C30855848110D148048B7138417157574109D070FD3771BFBE2BC001F25D336E7189021C208E832C053840B2E4E3';
wwv_flow_imp.g_varchar2_table(50) := 'C61C20CE802C053840B2E4E3C61C20CE802C053840B2E4E3C61C20CE802C053840B2E4E3C61C20CE802C053840B2E4E3C61C20CE802C053840B2E4E3C6FF07C9E70D090E4E00DA0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(108687517957158376537)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C07000000017352474200AECE1CE90000172249444154785EED5D797C545596FEAA5295A5AAB29218D624100249D8C22E841DA647B06D47ED197BDA1FDDAEA8EDB8E1EEA8';
wwv_flow_imp.g_varchar2_table(2) := 'AD3DFA6B75D4B15D5BC6C651DB1EA7B57550C78D456411901D9290100249208440C85295AA54A5AA52F3BBF7BDAA1421A9F75E550508F7DCBF92AA73B7EF9CAFDE7DF7DE738EAEE1BA9FFB4085101014011D114050CDD3B4390244003204A111200208AD';
wwv_flow_imp.g_varchar2_table(3) := '7E9A3C11806C406804880042AB9F264F04201B101A012280D0EAA7C91301C8068446800820B4FA69F24400B201A111200208AD7E9A3C11806C406804880042AB9F264F04201B101A012280D0EAA7C91301C8068446800820B4FA69F24400B201A1112002';
wwv_flow_imp.g_varchar2_table(4) := '08AD7E9A3C11806C406804880042AB9F264F04201B101A012280D0EAA7C91301C8068446800820B4FA69F24400B201A111200208AD7E9A3C11806C406804880042AB9F264F04201B101A012280D0EAA7C91301C8068446800820B4FA69F24400B201A111';
wwv_flow_imp.g_varchar2_table(5) := '200208AD7E9A3C11806C406804880042AB9F264F04201B101A012280D0EAA7C91301C8068446800820B4FA69F24400B201A111200208AD7E9A3C11806C406804880042AB9F264F04201B101A012280D0EAA7C91301CE930DB83B3B51DB66E7BD6759CC30';
wwv_flow_imp.g_varchar2_table(6) := 'EAF5E7692462774B04380FFA77793B5165B38191801566FCB98989888B21129C6B751001CE31E24EAF1755561B3C3EDF193D1B747AE42659101F13738E47247677448073A87F87C78BC3361BBCB2F12798CDBCF776BBB4148AD1E9F89320C1402438576A';
wwv_flow_imp.g_varchar2_table(7) := '21029C23A4ED1E0F0EDBDAD01964FC8573E7F1DECBBE5F7F060946245A603218CED1C8C4EE8608700EF4DFE6F6F035BFBF98CC8928983B0786F878FE91C7E9C481EF37C0619764F4D0614492056622419F6B8708D0C710B317DE4AAB35B0ECB12425217F';
wwv_flow_imp.g_varchar2_table(8) := 'F61CC4C4C59DD1B3D7E542D9FAF570D8DBF8E7069D0E79C94988A5DDA13ED51011A00FE1656BFD83AD5674C8BB3D71090918B760E159C6EF1F027B1294AC5D0797AB9D7F14171383BCA444FE6E40A56F102002F40DAE607B3C87AD36B4793CD22FBAD188';
wwv_flow_imp.g_varchar2_table(9) := '71F31720D66209D9A3CB6A43C9F7DFC1E37673398BC180DCA4C43E1A25354B04E8231B386A77A0C9E5E2ADEB743A8C9D3B0FA6B43455BD394E9F46E9860DE8F449E70419F171186C32A9AA4B42DA10200268C34B9574A3D3853A8723209B7FE90C240F1E';
wwv_flow_imp.g_varchar2_table(10) := 'ACAAAE5FA8B5AE0EE5DBB606EA0C339B90D6EDBD41538324DC23024480281B46BBC7CB5F7AFDC75C23C68E47C6A8BCB07A3959518123A525D25304E02FC5097450161696BD55220244114E9FCF878A561B5C9D5EDE6AFAA0C1C89D3123A21EAAB66E45E3';
wwv_flow_imp.g_varchar2_table(11) := 'F13ADE063B251E959CC4C940253A081001A283236F852D7BD8F28715BEE3B3E82788314676A0E575BBB17FCD6AB8DAA59DA14BE2E331C89410C5518BDD1411204AFA0F3EEC62BFD063E7CD57FDD2AB34047B237B295ECF9755ACED91494930D1750925D8';
wwv_flow_imp.g_varchar2_table(12) := '547D4F045005536821B6DF5FD16A0DDCEECC2E28C4C0828228B4DCD5447D69296A2BCAA5A78B3E06A39313F9EE1295C810200244861FAF7DD46E4793AB83FFCD4E7AC72C5804E8A36C9C9D3EEC5FBD3A705D223D2E0E43CCB4351AA9FA88001122C8767D';
wwv_flow_imp.g_varchar2_table(13) := '0E5AAD8156C6CD5B00535A6A84ADF65C9D2D854A36ACE75F327AB11762BA3E1D19D44480C8F0C321AB0DECA6272B03B373903D7972842D86AE5EBD633B1A6A6BB95092D188E189A14F96FB74301741E34480089468ED70E3489B7C79CD6844D1DF2F464C';
wwv_flow_imp.g_varchar2_table(14) := 'AC31821695AB7A9D2EEC59FD4DE0AAC4C8A444BA35AA0C5BAF12448030C1633B32ECC5D7E595F6FCF3264E42DAF0E161B6A6ADDAE9C3877168CF6E5E89F90DB00B7354C2438008101E6E38ED72E198BDEBBA4398CD44A55AB6C58C94D8D8A8B4255A2344';
wwv_flow_imp.g_varchar2_table(15) := '803034CEBCBA0EB458E1912FAB85D14454AB309F818294E4A8B6294A63448030347DDAE9C2B1A0CB6E613411F52AF414080F52224018B895B7B4C2253BB94CBBEF412415CF0EA395C8AB58376DC48F2F3DCF1B62EE93EC85988A36048800DAF082CDEDE6';
wwv_flow_imp.g_varchar2_table(16) := 'CEEDACC42726A178E5FBD09DA7783E3E6F277EB86929DAE57388514949145142A33E89001A013B626B8355F6D61AFB8B5F62E03FFDB3C616A22B5EFFE10728FDEB87BC51E62FC0FC06A8A8478008A01E2BEEDBCB963FFC529A4E87792BDF474CF2F97DF9';
wwv_flow_imp.g_varchar2_table(17) := 'F49E3E8DF5CB6E00BB8ACDA24914A626930FB1069D1201348075DCD18E534E27AF91336B0E462E7F4043EDBE13ADFCF76751B36533EF605042022E4990C2AD5051468008A08C5140A2ACA53570E3B3F899E7905050A8A176DF893A4AF6E387271EE51D30';
wwv_flow_imp.g_varchar2_table(18) := '8F317647888A3A048800EA7042BBD7CB439CB0624A1B80996FFF97CA9A678A799B9A70E28B5568ADAE46F3E1C3FCCBD41123903C7C38065EFE33C4A8749CEFDEF9E6EBD9CB700BFF784C4A0A0CD1BE8D1AD66C2FFC4A4400953A6A6877E284EC9535EAB2';
wwv_flow_imp.g_varchar2_table(19) := '25C85A76BBCA9A5D626D3B7760F7CB2FC025C702EDDE409CD98C89F7DC0FCBE4299ADBAE7EE3551C5AF32DAF470EF4EAE12302A8C4AAD26A8343BEF579E9238FC332759ACA9A9258E3979F63CFDB2B54D59978CB6D18B0F87255B27E21DBD61FB0EDF9DF';
wwv_flow_imp.g_varchar2_table(20) := 'F37F938D46E4D02D5155F8110154C0C43CBE4A9B5BF8EE8F5EAFC7FC0F3E822E4EFDDD9B8EA3B5D8B4FC6E747AA56BD319B9233174CA54C40F19C2FF77D6D5E1D88EED38557588FF1F633062D6CBAFC1A821944AA7A31DDF2DBD56DA0D6271885252400E';
wwv_flow_imp.g_varchar2_table(21) := '63CACA25022863C4BDBD98D7172B838B26A1F089A754D49244D861D5EEFBEE42536D0DFF7FE88422642DFCBB1EEBD7AE5D8D637BF7F0EF068CC845D1732F693A642B79E2519C28D9CFEBB308D389C6BEBD9AAD1A840B589008A04239C151DE8A6E5E86F4';
wwv_flow_imp.g_varchar2_table(22) := '2557A8A82589B41F28C3E67F7D88FFCDD6F8936EBD1DBA5E029BF8E0C3CEB7DE44874CB659CFBD88F8BC51AAFB3AB5EA53EC7D772597CF4C88C7C0048A1EA1041E1140092100C1EBFFD9CFBF84B891EA035DB56E588FED2FBFC87B1932A108D9BDFCFAFB';
wwv_flow_imp.g_varchar2_table(23) := '8751BD76358ECB4F01ADF78C9C15E5D8F488743641EF012A14CB0E341BAEFBF999B97AD4D5134A6A5F135BFF4B302DFCCBC7D0C59F19DA3C1418A73E5F85BDEFBCCD45728B6721737AE8405927B66DC1E1CD9BB87CD14DCB907EB9FAA74DA7DD8E754B7F';
wwv_flow_imp.g_varchar2_table(24) := '213D6DF431C84FA1F300254325022820C4E2FB97B7B67229737A0666AC9096186A8B7DE70E6C79467A6750F50458F32D8EEFDBCBE5673CFE14CC1327A9ED8ACB6DBEF157686F69E67F8F4F4BA528720AE8110114006AED70A35AF6FB1D32690A0A1EFBAD';
wwv_flow_imp.g_varchar2_table(25) := '2683647775BEBBE57AE957D96CC1A45B6F0BFD0EF0C737D021FB1ACCFFD37B8849D51661A2ECC9C7717C9FF4229D4701B414754504508028F800ACE0AA6B3064A964CC5A4AC5EF9FC6D1EDDB789550BB40356BBE459DFCEB3F6CCA548C7EF4092DDD70D9';
wwv_flow_imp.g_varchar2_table(26) := 'A32BFF13155F7CC6FF1E6636234DC376ADE6CE2E820A44000525B264D6CD1D52D0AB2977DE8394F90B35AB9D5D7FD8F89B65F074487143CF3E07388663DBB7E3D4E12AFEBD212E0EB35F5F11D6B588E6D5DF62E79BAFF276288EA8B2AA88000A1831E717';
wwv_flow_imp.g_varchar2_table(27) := 'E604C3CACCDFFE1B4C138A9451ED41A2E9EB2FB16BC59BAAEA4EBAED0EA4FDE43255B2DD8582DF39C83F40194222800246C181AFB4EECB776FBA2FEF02F9FB0A3E77A0AD50228032020A122CF60FCBEECECA9C57DE40ECD06111B5C96F83FEDFE7683D52';
wwv_flow_imp.g_varchar2_table(28) := '85A6AA2AE8630C48C9C941CA885C642EF96958CB9EE00175541FC186E577F18F28BF98B2AAE809A080D18196D64096C7792BDE81213D5D19D5F328E16968C0FADB6FE62320DF006545100114306297E03C7276F705EF7F08BDD9AC8CEA7994E8B45AB1EE';
wwv_flow_imp.g_varchar2_table(29) := 'FAEBF8088C7A3D0A295E50486D1001148C755F537320DFD7A28F3F8B7ED8F32893C5E77663EDB557F356D9ADD071A92951EEE1E26A8E08A081000BFFFA297486C8521EF5B5F9F8DC1EACBDF62ADE0D0BA1CE4E83A9F48E001140C13A4A9A5BC0FC015859';
wwv_flow_imp.g_varchar2_table(30) := 'F0EE5FA04FBCB0834F75DA6C58F7EB5FF2F1B20CF363E909404BA0487E014B9B5B033140E7BDB512868C8C489AEBF3BA9E9327B1FEB69BE81D4025D2F4045000AABCC51A487B3AE7E5D7119B95A512DAF323D651538D0DF7DEC93B67D963465384087A02';
wwv_flow_imp.g_varchar2_table(31) := '44628A671C843DFB02E2478D8EA4B93EAF1B7C1046E700CA70D313400123761394DD0865E5D2871F8365DA746554CFA344B0733CCB19C0A24653A197E0B06D20F82ED0841B6E46C6155786DDD6B9A878EA7F3FC1DEF7DEE15D510E3165C4E90910022396';
wwv_flow_imp.g_varchar2_table(32) := '01866582F197518B2F47D62DB729A37A1E25AAFFF83A0E7DFB75600403E2E2309402E6F6AA1122402FD004E7FEF58B688D08713E7850FAE463A8977D0AFCFD13096809A4C916BBFFF2FB2B27666662FA9B927F6FA4C5DBDC8CD2179EE5CD8CB9FF61CD9E';
wwv_flow_imp.g_varchar2_table(33) := '5FBDF5BF75D98D686B3C75D6D744829E11A32740375CBA1B7FE6B02C341C95F2F2B2B2E893CF23B57D5E3F38529CD6502BA106B0E6EA2E27FACC61C3D070F468409CB2CB9F8D1C11200893EECB9ECCAC2C644F9E8A831BBF474B6323979CF3D22B88CD89';
wwv_flow_imp.g_varchar2_table(34) := '3C1D6AC3DF3EC2FE0FDEE36D8EBBEE57C8BCE61F232696ABEA10363E702F6F2735230379B3E6A0666757626DF639739164AE925424048800B2257437FE413939C89A38995FA8A92F2B436DF9012E39F1E65B3160C94F23B69FBE20C0A92F5661EF4A6989';
wwv_flow_imp.g_varchar2_table(35) := '969D5F808185856037F96A77EF447D757560CC44822EF511019823B9DDCEC31FFACB9011B9DC79DD1F53C4D6D0803239564FF6A53391F7E0231724012A9E7D1A477F949CEFC7CC9A0DCB259748E32412F4AA2FE109D07DCD3F342F0F43C68D3F03B04E8F';
wwv_flow_imp.g_varchar2_table(36) := '07DB3F5BC53F8B359930E7CFFF73E111A0D3870D4BAF45070BE1AED361EA1557426F88E91AA70F3CEE689DEC78CFBEA07702C197402CDD114B7BE42F59A3F33168CC981E8DBB6CED5AD85AA50414D1B81314ED2550477535362C97EE0025A7A6217FFEFC';
wwv_flow_imp.g_varchar2_table(37) := '1EE751B77F1F8E555606BE1B6C32214343A4BB88997F813520EC1380657A64191FD5183F93395156861AF93D60C2AF6F44C695D29DFB704BB40970F2938FB1EFCFEFF2E1E4148E41667E7EAF433BBE7F3F8E561E0C7C2F7224692109D0E9F381F9FAFA5D';
wwv_flow_imp.g_varchar2_table(38) := '1D0766E7207BF2E490B6ECB45AB177CD6A2E9396331C935E7A255CDBE7F5A24D80ED77DC8AD6FAE3BCED49972D86D1143A5D6ACD8E1D3821876C37E8F4284849E21E64A215210970B2DD897A39DD9125391963162E52A5F7D235ABD12627A59EF7E6DB30';
wwv_flow_imp.g_varchar2_table(39) := '6466AAAAD793503409D0515B8B0DF7DCC1BB494C4E41E14275C1BB4A56AF86DD26E53D1B644AE081B4442B42122038DB63E1CC62240E1CA84AEF272B2A70A4B484CB469A243B9A04084E963D62EC78648C5217BEBDF5F871946FDDC2E723AA03BD7004B0';
wwv_flow_imp.g_varchar2_table(40) := '7B3C6077FC59894B4840D1E225AA8C9F0975D81DD8FDCD575CDE949226658A0C331B63B408C032D06CB9E506385A9AF8B8262FBE1C06B579827DC09EAFBF844B7E1A8A184C5738020427BB1E366A34068F1DAB9A004CB06CDD3AD8E4F0E3D31F7C148997';
wwv_flow_imp.g_varchar2_table(41) := '868EF7DF5BE3D1228075F326FCF8E273BC9BE40103903F779EA6F9D4EDDD8B63726E321163890A47802AAB0D6D72B6C771F3E6C3A4312F6F534D352A77EEE4469659508871CF48C6A7B5448B007B1EB8178DB2018F9A320DA959DA22D7D91B4FA364C37A';
wwv_flow_imp.g_varchar2_table(42) := '3E7C96538CED088954842340B08FEFD49FFDC39987452A34EFEBF461CF575FA2C3E5E4D273FEE355C466E7A8A879A6483408E0AC3C884D0FDD1758CE4DB86C31741A7772BC1D6EEC90C3A98BE8432C1C0182035D4DBFFA1ACD86CB2A9CAAACC4E1FDFB78';
wwv_flow_imp.g_varchar2_table(43) := 'DD11F31660C45DD205342D251A04A87AF9451C917FBD73274C407AEE482D43E0B2EC1DE2C7559FF2BF450CA3221C01F63649E983580997005EB787BF3C7ADC6EE8F47ACC79ED2D1855EE24F9FB8E9400EEBA3A7C7FD7ED80CF87D8D8584CB86C89E6A799';
wwv_flow_imp.g_varchar2_table(44) := '7F2CDB3EF95B0093098205D2220268FECD942AD49796A2B6A29CFF3D6CDA748C7EF8314D2D454A8060CFAFECC2420CCC2FD0D47FB03011206CE8FA5FC5683C01D8ACBD6E37F67DF3353AE4EC31C54F3F870476FD58658984008E7D7BF1C39312E18CC658';
wwv_flow_imp.g_varchar2_table(45) := '142D5E0C7D04211B89002A95763188458B000C8BA6234750B97B1787855F8F78E10FAACF05C226800FD8B5FC4EB0DD2856464D9E82D4ECEC885443048808BEFE55399A0460F7ECCBBEEB3A179872F772A4CCEDF916667794C22540F3BA35D8F9DA1F7873';
wwv_flow_imp.g_varchar2_table(46) := '892929286439CB22BCC24304E85F361CD168A34A0000EDCDCDD8F7DD3A3EA6784B2266BEFE96AA00BAE110C0DBD2822D77FD06CE36E9247BFC8245488842FC7F22404426D5BF2A479B006CF6353B77E284BC24193A652AF255A4370D8700C12FBEDC6573';
wwv_flow_imp.g_varchar2_table(47) := '52E81BAC6A354304508BD44520D71704A82F2945ED4169478895C9FF7237521784BE61AA95004DDF7C855D6FBD11E82394F38E56351101B422D68FE5A34900762A5CB36B071A6ABBC2A630680CC638CC7AF50D18FC3EB93DE0A58500EEFA7A6CBAFB0E78';
wwv_flow_imp.g_varchar2_table(48) := '3D528C527FE1512B264D812ECC0B79FE768800FDD8A0B50E3D5A0460DBA087B66C414B50102A7692EA4FA6312067388A9E7D01BAD8D81E87A896003EA70BBB1E5A8E66393651701FACE1D4F40CE4CE988118A3512B1401792240D8D0F5BF8AD12080DBE1';
wwv_flow_imp.g_varchar2_table(49) := '40F9C68D70D8BB5C2A59E435E654C2D2AABA3B3B3930D9338B9177FFC3E113C007F0480FDBA5480FECCE3E8BF75FEF683F2366A9C96C41FEECD98A5E60BD698B08D0FFEC38EC11474A004753132A7ED81C3800633B90CCB13C5D762C7778BCDCDFC027A7';
wwv_flow_imp.g_varchar2_table(50) := 'D61BBFF47A5C72D5D9778ED43C014E7CF4214AFEFB033E57D6CFC8A42498E4480F8D4E178E3B1C81047EEC3A447EF12C24A46ACF09460408DB9CFA5FC54808D07AAC0E15DBB7C127E70CD34387EC44330F431E5C9871D6391CD2473A1D663CF13B98599C';
wwv_flow_imp.g_varchar2_table(51) := 'A1A0A2440096557EEB334F056A0C362520A39BCB2273ECAFB1D9D129D380DD4B1A3D651A92870ED1A418228026B8FAB7705804F001272A0EA0A6AC2C3079B61C6177E7D915E29E4A759B1DADF23509F63D8B2897523C1B31C9C95CBC3702B0BDFEE6CD1B';
wwv_flow_imp.g_varchar2_table(52) := 'B1E74F2B02CD261B8DC8E9E59E7EBBD7CBA35BF8975DAC524EE15864E6ABCF644304E8DF36AD69F45A09C0767AAA776CC7C9635D416659067666FC06BDBED7BE59E409F63ED021BF0F681A649070ACBCEE0F15B181193F23012383BF68D921220284AB9D';
wwv_flow_imp.g_varchar2_table(53) := '7E584F0B0198B348E596CD683D7D3A3053B6DC616987D48410618659D36607F3430EA7980D06DE177BDA28154638F6D4B1B9BBB64A998B64DECC62C51D22228012BA17D1F76A09D0D16647F9A68D6877D803B30FD7679645A06B737BD0EEF1C2ED937688';
wwv_flow_imp.g_varchar2_table(54) := '7A2BCCD8D913C662349CB5E657A306F6627CCAD995D52681ED1015CF426C885C61440035C85E24326A08C0FC64CBB76CE60E2FACB01D189666282D2E2E6A2834B43B71428EC630302101996A2339A8184193CB0516F3544AEFCD0EE68C28289ED5ABFF33';
wwv_flow_imp.g_varchar2_table(55) := '114005A8178B8812011A0F1D4255508A21B6D4196EB1F05FE46896BE24001B275B0AB125115B1AF94BEE8422A4E7E69E350D224034357B81B7D513019CAD56B43536E2F8A18368B7772D79D80BE8F0103B3D914CB5AF09C0C6E6947788825FC44D160B06';
wwv_flow_imp.g_varchar2_table(56) := '8FCC8379403AE2E524DA44804834D9CFEA061320D4D0D90B688E85EDF44478D9BE974ECE050158D79E4E1F8EB4B5C1A1F2459C7C82FB99416B1DEEFEA696C0C1514F75D9AF3EBBD2C0924CF76539E974F22B0DAC9C8BB89CEC45FC84C31972EEEC606F5C';
wwv_flow_imp.g_varchar2_table(57) := '5A4A5F4EFB826B5B38A7F89E3240FA775DCC06239263C3BF54A645BB6C79C29270B312EA404D4B9B4AB26C29C44EA959DF2EAFF7AC330A1113660847002523A1EFC54280082096BE69B6DD1020029049088D00114068F5D3E48900640342234004105AFD';
wwv_flow_imp.g_varchar2_table(58) := '34792200D980D008100184563F4D9E0840362034024400A1D54F932702900D088D00114068F5D3E48900640342234004105AFD34792200D980D008100184563F4D9E0840362034024400A1D54F932702900D088D00114068F5D3E4890064034223400410';
wwv_flow_imp.g_varchar2_table(59) := '5AFD34792200D980D008100184563F4D9E0840362034024400A1D54F932702900D088D00114068F5D3E48900640342234004105AFD34792200D980D008100184563F4D9E0840362034024400A1D54F932702900D088D00114068F5D3E489006403422340';
wwv_flow_imp.g_varchar2_table(60) := '04105AFD34792200D980D008100184563F4D9E0840362034024400A1D54F932702900D088D00114068F5D3E48900640342234004105AFD34792200D980D008100184563F4DFEFF01E053F0884CE7AE1D0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(108687518293615376538)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A866000000017352474200AECE1CE90000200049444154785EED9D797C54D5D9C77FF7CE64CF2421904C12242C09FB2A2E6CA288A855B10A248224B8BD6E686DADB5D6DAF6';
wwv_flow_imp.g_varchar2_table(2) := '159756EDA27DB5ADC5AD5512C4268894BA5505441011501064DFB7641220EB2499CCCC3DEFE7DC994C261092B9B3DCB977E6397F69B8E79CE7F99E737F73EE599E238012112002514B40885ACFC9712240044002409D80084431011280286E7C729D0890';
wwv_flow_imp.g_varchar2_table(3) := '00501F2002514C8004208A1B9F5C27022400D40788401413200188E2C627D789000900F5012210C5044800A2B8F1C975224002407D80084431011280286E7C729D089000501F2002514C8004208A1B9F5C27022400D40788401413200188E2C627D78900';
wwv_flow_imp.g_varchar2_table(4) := '0900F5012210C5044800A2B8F1C975224002407D80084431011280286E7C729D089000501F2002514C8004208A1B9F5C27022400D40788401413200188E2C627D789000900F5012210C5044800CE687CF6C03571B50D710976C4C41B04438CC1E134B63A';
wwv_flow_imp.g_varchar2_table(5) := '25A35310634449328A06668464206E5A7C694427939C82431245878149F65883E8701A0D0E2773DA63606F4933D99A85973EB469D1F470D914951DD9327B761E0CCED110D86840180DA02F804C0039E16A08AA57550227005401380CB0AD60C25640DA62';
wwv_flow_imp.g_varchar2_table(6) := '5EFCEE0155ADD0406551210055730BC730915D0F264C03D805009234C09E4CD01E012B13B009123E1544E70A73C9B2ADDA3331B81645A4007C5F58189B11234D6322A63386E902843EC1C546A5450981830263FF960461C5A956E18BE16565AD91E67744';
wwv_flow_imp.g_varchar2_table(7) := '0940557161BEC4D81D02700B80DE91D658E44F58091C1718DE8428FC23B3A46C5F582D0962E5BA1780AAC2C264C44A373141B81D0C9704910D154504CE45E00B81096FC08EF2CCB2B2463D63D2B500588A0A6700EC2900C3F5DC0864BB3E093060B3C0D8';
wwv_flow_imp.g_varchar2_table(8) := 'AFCC8B977EAC4F0FA0CFDB812B8A0BA6884C780660E3F50A9EEC8E2402C25792C07E995D52BE5A6F5EE96A04200FF7E3D8AB8C618EDE4093BD5141A0446815E6EBE9B340370260292E9808864500064445572227F5494060FB45499C9DB1B86CB31E1CD0';
wwv_flow_imp.g_varchar2_table(9) := '8500588A0B6E01C3AB0062F500956C8C7A02AD107097B9A4FC2DAD93D0B4003040A89E5BF03413F098D641927D44E04C0202F0746669F96FB44C46B302C037F3F48A656F0398A96580641B11E89200C35B27EDC25D5ADD44A449016053A618AB7BF75AC6';
wwv_flow_imp.g_varchar2_table(10) := '80E9D4BD88400410F877E6F193B384D5AB1D5AF345930260292A580CE066ADC1227B884000044ACCA5E5F302C81F92AC9A13004B71C1B360F84548BCA542894038090878CE5C52FE68384DE8649E423BE65416153C28002F68C722B28408049700037E9A';
wwv_flow_imp.g_varchar2_table(11) := '555AFEE7E096EA7F699A1901588A664E02C4350044FFDDA19C4440F3049C82244CC97CBB6CAD162CD58400C833FE71D20E30214F0B50C80622106202FB4EB60AC3B5B032A00901A0EFFE1077372A5E7B0434321F107601A89C3763842019B6003068AF95';
wwv_flow_imp.g_varchar2_table(12) := 'C822221032024E06E1FCACD2B26D21ABC18782C32E0096A282F700DCE083ADF40811883402CBCDA5E53786D3A9B00A80FB80CFBA7002A0BA89403809089230399C1382E11580A202FEF24F0C670350DD44209C049880CFB34ACAA784CB86B00980A578D6';
wwv_flow_imp.g_varchar2_table(13) := '8D60C2B270394EF51201AD101004E19ACC92B28FC2614FD804A0B2B860B5C07059389CA63A89809608847314101601383177665F83201E844E439269A9F3902D1141803151C8CB5A54C6DF0955535804C0525CB0000C8FABEA29554604B44C40C013E692';
wwv_flow_imp.g_varchar2_table(14) := 'F2056A9BA8BA00F0201F5545055CE9F8755C9488001170113898595A9E27004C4D20AA0B4065D1CCF102C4F56A3A497511013D106090266495BEFB959AB6AA2E00B4ED57CDE6A5BA7445200C9F01EA0B4051E11680DFCA4B8908108133086C309796AB7A';
wwv_flow_imp.g_varchar2_table(15) := 'D785AA02503D674E8E64701CA3D97FEAF844A053022CA655E8915E5656A7161F5505A06A6EE16D4C60FF50CB39AA8708E88D0063B8396B71F912B5EC5655002C45057F07708F5ACE513D44408704169A4BCBEF55CB6EB50580CF708E53CB39AA8708E890';
wwv_flow_imp.g_varchar2_table(16) := '80AAF300AA09005BB040ACDABB9D5FA59CA0C346219389805A049A32078E30090B16486A54A89A0054CD2D1CC304F6AD1A4E511D4440CF040C121BDAEBEDA5BBD4F0413501B014CDBA17105E56C329AA8308E899809A13812A0A004D00EAB95392ED2A12';
wwv_flow_imp.g_varchar2_table(17) := '50315EA08A0250F811C0AE561123554504F44A40B550616A0A00ED00D46B7724BB5526206C3597968D51A3521505A0A01280590DA7A80E22A0730216736979961A3EA822000B162C10E7EFDD6E036054C329AA8308E89C803D73E08878359602551180EA';
wwv_flow_imp.g_varchar2_table(18) := '3B7E68926CB1F53A6F14329F08A846C0596F4BCA59B1A229D415AA220035B7DD98D66A37D684DA192A9F08440A81D818478F1EFF7CAF36D4FEA8220095F366640A92C1126A67A87C2210290498E834672D5A56156A7F541180EAE299D912134F84DA192A';
wwv_flow_imp.g_varchar2_table(19) := '9F08440A01519072324ADEAD08B53FAA08C0F13937F4311A628E84DA192A9F08440A0187D39EDB7BC9F2A3A1F6471501A89873633FD160543DE471A8E151F94420540424A7A37FF692F70E85AAFCB672551100CBADB3F3E070EE0BB533543E1188180246';
wwv_flow_imp.g_varchar2_table(20) := '43BEF9CD77F687DA1F5504E0E4BCD9439D927347A89DA1F29511703257046A83A04A3750665C943F2D1A0C8333DE7A674FA831A8D2F227E6CD1E6A200108755B2A2ABFB6B515C7ACAE65E63E4949488D8D51949F1E0E2D01A7E81C96B368D9CED0D6A2D2';
wwv_flow_imp.g_varchar2_table(21) := 'D55C2400A16E4665E5F397FF48A3D5730305FF15E89B9C4C22A00C63489F26010829DEE82DFCCC97DF7B322837390969B1B1D10B47439E930068A83122C594D3B6561CB55A3DEE242425C9FFDDECF5B7DCA424F488231108779B930084BB0522ACFED336';
wwv_flow_imp.g_varchar2_table(22) := '9BFCCDDF76F11C7FF9875D3645BE896EC79AD51E11E09F037C4E804420BC1D800420BCFC23AAF6532D361C6B6A3F57929864C2D0CB2E85313E5EF6D3D1DC829D5FAC41536383C7EF3E4989488F8B8B280E7A728604404FADA5615BEBED761C6A68F4FCF2';
wwv_flow_imp.g_varchar2_table(23) := '27A7A460C8E44B6138E3E576B6D8B063CDE71E11E023817EA664A4C4D0EA40389A9704201CD423ACCE268713FBEB1B20B95F7FF9E5BF740A0CE758F2E322B06BED1A34D6BB4E6E8B103030D584788321C2C868DF1D1200EDB791A62DB44B12F6D435C0C1';
wwv_flow_imp.g_varchar2_table(24) := '5CE1E5131213317CCA5418E2BB1ED67311D8B6EA33D89A9BE57C31A288412926184551D3FE469A71240091D6A22AFA233186BDF50D68713AE55A0D4623465D7E05624DC93E5961ABAFC7B695ABE0941C2EF13018909F6282483B067DE2178C8748008241';
wwv_flow_imp.g_varchar2_table(25) := '310ACBE0B3FC071B1AD160B7CBDE0B828061974C46724686221A0D160B767EB90ECCBD5D98CF05F4F751401455440F774A8004803A865F048E3735E1640B0FBFE84A03CFBF00E9FDFBF955D6A9FD07B06F6BFB654E99F1F1C84EA49BDDFC82A930130980';
wwv_flow_imp.g_varchar2_table(26) := '4260F438E45FFD030DFCFA4557CAEED70FB9632F0808CDA14D1B6139D21ECA21CF6442720CC5760D08AA0F9949007C80448FB41370480CBBEBEA3D937E89C9260C9F7A0544636033F892C389ED9F7DE2D928C4270507A7A6D009C210773E128010038EB4';
wwv_flow_imp.g_varchar2_table(27) := 'E2F92F7FDB77BF288818356D1AE24CA6A0B8D9224F0AAE8424B92615F97981BEC9AE6DC4944243800420345C23B2D453EE6DBE6DCEE59F3F163DFBF70FAAAF67CE07D09981A0E23DAB301280D0F28D98D25B2509BB6BEB3D9B7D7A6565236FE2C490F8B7';
wwv_flow_imp.g_varchar2_table(28) := '7FFD7A9CAC70C576E54144F8A700FF24A0147C022400C1671A9125F2F5FE26876BBDDE18138331575D03435C68B6EF3A6DADD8F2DF8FE0702F31261B8DC84B09CE674644364E004E910004002F5AB2F2B3FD871BDB8FF78662E87F26CB333F05F8DE003A';
wwv_flow_imp.g_varchar2_table(29) := '2F10FC1E4702107CA6115522DFF0B3ABB60EFC138027536A1A864DBD22E4319EF8BEA01D9F7DE2392FC0CF09F04F014AC1254002105C9E11571ADFECC337FDB4A55153A721212D55153F9B4E9FC6B6D5AB3C75D18460F0B19300049F69C494C8F7FAEFAC';
wwv_flow_imp.g_varchar2_table(30) := 'AD83C3BD4D37181B7E94C239BC69132A8F1C96B3C58A2286A4A5429508B34A0DD5E9F324003A6D3835CCB634B7A0D27D5A4F1EFEA7A5C118A36E182F87BD150DB5ED7757F64E4C44AF6E4E1AAAC12652EA20018894960CB21F3C96FF8EDA3AF051809692';
wwv_flow_imp.g_varchar2_table(31) := '511030342D954E0C06A9514800820432D28AA96C6A86A5A545936EE5242620C31D664C9306EAC82812001D35969AA67E5FC3BFFD5D33FF7D2EBC18698387A859FD5975D5ECDE89639B367AE602F8288052E00448000267187125D4D85A71C41DC29B9FF3';
wwv_flow_imp.g_varchar2_table(32) := '9FF2EA3F61484F0FAB9FCE53A7B0FAEEDB3D7103685F40709A830420381C23AA943D75F5687647F9C91D3F01831E794C13FEED7EF6691CFD7A836C0B050E094E939000048763C494C2B7FBF26DBF6D69E213BF45E2C8519AF0AF69EB167CF9C46F645BF8';
wwv_flow_imp.g_varchar2_table(33) := '52E0E0D454C419E88C40208D43021008BD08CCCBEFF2AB696D953D4BCDCEC1457F5918F25D7F3E6364C086F977A2A1CA2267E113817C429092FF044800FC67177139F9D2DFF69AF635F7B1F7DC87F4ABAFD1949FA73EF80FBE7D6DA16C133F2938A2479A';
wwv_flow_imp.g_varchar2_table(34) := 'A6ECD39B3124007A6BB110DAEB3DF917139F804BDF580421089B6EECC78FC956C7F43E2F60EBA5A666ACB9631E1CADAE7884034CC930D1A5227E732501F01B5DE465F41EFEF7BFEC72E4FDE421BF9D3CFDF18738F0E1FBA83B72B8C3F5E069B97DD1FF9A';
wwv_flow_imp.g_varchar2_table(35) := 'E948BFFA077E97BDEF4FBFC7A1755FD06780DF04DB339200040162A414C187FFFC3380A78B7EFA73A44EBE54B16BCC66C381BFBD84835F7CDE65DEFE932FC380FB7F0CC18F6BC26B57AFC4A6175F90CB8F130D189246A7041537943B030980BFE4222C9F';
wwv_flow_imp.g_varchar2_table(36) := 'D5E1C03EAFD9FFA96F2E86E847ACBFAD8F3E8CEA3DBB7DA293316808463FFB079F9EF57EC8595B8B5577CCF3FC6908AD062866D8968104C06F749195B1A2A91955EEADBFFEBE9895FF7A1BDB972CF680310F1E82DE632F405C76B6FC375B45058E7DB319';
wwv_flow_imp.g_varchar2_table(37) := '55BB77799E1939771ECC05372986F9EDC30FE2D481FD723E3A20A4189F27030980FFEC222A270FF5DD76C5D7889B8B9155385B917FB64307B1F6673FF1ECD4EB3B61227A4F98D46919C7D7AFC3E1F55FCAFFC6771A4E7EE12F88CDCD55545FC592527CFF';
wwv_flow_imp.g_varchar2_table(38) := 'AF25721E3E09C827032929274002A09C59C4E5E0B1FEBFF73A723BF9F7CF232E7FA0223F0FBDFC12F67DF25F394F6A6E2E8615DC04E11C27F719187694FF0B75EE8B4006FDE05AE4DE3D5F517D2DBB7761ED2F7FEEC9333ABD87A2FCF4B08B000900F584';
wwv_flow_imp.g_varchar2_table(39) := '0E37FDF05FE42BCA9603A2B2B01B5B7FF130AAF7BABEFD875E7B1D7A0C19D625D99A5D3BB0F383F7E567CC438761E46F9F53D412CCE1C0CAD9333D230E1E2E8CAE17578490044039AEC8CC51DDD282134DAE6BBAD3FBF5C7D8E75F54ECE8E73717C06E73';
wwv_flow_imp.g_varchar2_table(40) := 'ADCD8F9D772BE23332BB2CA3A5BA0ADF2C7A537E262E3109934B5CC3792569F34FEE47CD51D77562FC02117E91082565046804A08C57443E1D8CF5FF8D3F9A8FBA13AE0D3F638A6F4162A6B94B56564B25B6962E929F49EB7D1E2E7CE965C56CF7BFF047';
wwv_flow_imp.g_varchar2_table(41) := 'CF72235D28AA181F8D00FC431679B9BC4FFF8D9A771B3267CC52ECA4F7CBD87FD225C81E37A1CB324E6C588F43EBD6CACFF4BF740AF21EFC99E23A2D4BCBB0ADF42D391F9D0E548C8F04C03F649197EBBBD3B5E013733C8D7FEC7F917CE1458A9DAC7EEF';
wwv_flow_imp.g_varchar2_table(42) := '5D6C7DEB1F723E435C1C2EB8E34E1813123B2DC7D16CC5E6D75F87D3BD9D77F4ED7722E3FA1B14D7D9B8F16B7CF5CC53723E1E309482842846489380CA9145560EBEF4C79700DBD294BFBD0A63569662279D353558F7C07CB436B92E10E1270907DF38E3';
wwv_flow_imp.g_varchar2_table(43) := '2C11B03759B167F932D45554C8CFC5259B30E9AF0BFDDA7464AFA8C0E7F7DFEDB175648F348A15A8B0E5680E4021B0487BBCDE6EC7C186468F5BD396AEF0FBF86FFD97EBF0F51F9FF594C5D711B2478EF2CC0734592A51B17D9BE76C803CE2F8D5E348BE';
wwv_flow_imp.g_varchar2_table(44) := 'E042BFB0B2D6567C36A7FD738556029463240150CE2CA272785FFB658C8DC39425E501F977ECCD37B06BF9329FCA1856301B39738B7D7AF65C0F7D36F37A8FA0E4A79890643406545EB465260188B6163FC3DFD3361B8E5A5D37FF24F5CAC08457DE0898';
wwv_flow_imp.g_varchar2_table(45) := '48F3F7DBF1ED9FFE80A6DAD39D9695D4B317C63CF833240C1F11705DEBEFBC0DD6D3A7E472FA2727232536341796066CA8460B2001D068C3A86596F7D55FE97DFB61EC0B2F05A56AC96A8575DB77683A7614F5470E43144524F7C945E279E72169E41888';
wwv_flow_imp.g_varchar2_table(46) := '418AE4B3F9C7F7A1E6D851D966BA3A4C79D391002867165139BC6FFFC91E310AC39FFCADAEFCDBF6EB4761D9F1BD6C331D0A52DE742400CA9945540EEF53807DC74FC4C0477EA92BFF763FF3348E6E74450ACE4A488039215E57F687DB58128070B74098';
wwv_flow_imp.g_varchar2_table(47) := 'EB3F6E6DC249F716DEFC2BAF42BFF90F84D92265D51F78E9CF38B0EA333913050955C68E3F4D02A09C5944E5E8200057FD00FDEEBD5F57FE1DFADB4BD8F7A9EB1462AFB838F44EEA7CF391AE9C52D158120015616BB12A7E08881F06E2A9DF259722FFA1';
wwv_flow_imp.g_varchar2_table(48) := 'F623B65AB4F74C9BF6FEF1591CFE729DFC673A0FA0BCC5480094338BA81CDE9780F61E7B2186FEFA715DF9B7E3C9C77162CB37B2CDE6840464D11C80A2F6230150842BF21EAE6A6E4145B3EB28B03FE7F2C34D64EBA33F47F51E578831BA3558796B9000';
wwv_flow_imp.g_varchar2_table(49) := '28671651394EDB5A71D47D11A8BFB100C20964D38FEF432DED03F0BB094800FC46171919EB5BED38D8E83A0B60CAC8C4B885AFEBCA31EF9D80744988F2A6230150CE2CA272785F06CA77EB4D2D5FAE1FFF24092B6F9A014992649B07A5A620C160D08FFD';
wwv_flow_imp.g_varchar2_table(50) := '1AB0940440038D104E130E375AC10F04B5A5290BDF803123239C26F95CB7BDB2129FDF7797E7791E128C8706A3E43B011200DF5945D4933CFC077FF9EBBC5E7EEEA096AE03EF0EB875CB3758FF64C7558B54B708280B69DA5D4D91FBEF240091DBB65D7A';
wwv_flow_imp.g_varchar2_table(51) := '76E62F7FDBC363EFBD1FE957F97F6F5F67955AB77C2BFF3969CCF941A5ED7D53B077C13412F01D330980EFAC22E6C9335F7E83C108A7D321FB37F48699E87DEBED41F3B57EED17F8FAF9DFCBE55DFCF34791728ECB42FCA9F0E8EBAF60F7FB2BE4ACDE3E';
wwv_flow_imp.g_varchar2_table(52) := 'F0FF2711F08D2809806F9C22E6A9438D8DA86BB57BFCC9EAD307C93D7B619FFB573A7BC4480C7FF27741F3F7C86B0BB1E783FFC8E50DBEEE7AF4F99FF6105E8156B2EDB14760D9B5532E26FFFCB16838590DCB51D7D1601201DFE89200F8C649F74FF16F';
wwv_flow_imp.g_varchar2_table(53) := 'FE430D8DE021C0DA52464E6FF41F371EB6867A6CFDF413F9CFA2C188CB97944308D26CFA91571762CF872E011874ED74E4DE794F505832BB1D2BE71682399D727963A65D8958530A0E6EF80AD5278E7BEAE0D182FB9992CF714751504CD175212400BA6E';
wwv_flow_imp.g_varchar2_table(54) := '3EDF8C3FF7CB3F4EBE9B8FC7D4DAFC9F7FC3E116874B9EFB13E2070EF2ADF06E9E0A950034EFDA89758F3D22D76E341A71C10F5D5185196338B07E3D4E56BA828EF2442270EE462201084A37D76E219DBDFCBDB2B23160C204D7CBEF4EFBD77F8993EE48';
wwv_flow_imp.g_varchar2_table(55) := 'BDA3EFB81319D39587E9EE8C42A804C03B0C79AFEC1CE44D68BF8780490C07BE2211F0A5579200F84249C7CFF0617F9DD7B0BFA7D98C7C3E1177C6DD7FD57BF6E2C0F6EF644F73C74FC0A0471E0B8AD7A11280DDBF7B0A47377D2DDB98376A347AE5E777';
wwv_flow_imp.g_varchar2_table(56) := 'B45762D8B77E1D4E592C9EBFF325C27EB44FA003271280A074736D16E27DD4975B98CE5FFEF1132118C4B30C6E3A7D1ADB56AF92FF9E90928649FF745DDB15680A8900480C6B6E9983D6265730D351974F45428FB36F07664E097BD6AD45EDC96A8F1B14';
wwv_flow_imp.g_varchar2_table(57) := '34A4638B920004DAC3359ADF3BDA2F3731AD5706064E9A04B18BC9BD6F56AC80DDEEDA1538F90F2F202EEF8C5F553F7C0D8500B4ECD98DB58F3E2C5B131B178FF3AFBBEE9C96490E27F67EB9AE8308F4494A427A1C5D24CAA19100F8D1A9B59EC52E49D8';
wwv_flow_imp.g_varchar2_table(58) := '595BEFB9EE2B21290923A64E8318D375CCFC635BB6E0F881FDB27B436F9C89DEB704BE1F20140270EC1FAF61D70AD79985F3F207A2F7A8515D3689B3D58E1DAB56A2C9EA3AF42442C0D0B41418C5B347425A6FDB60DB4702106CA21A288FC7F9E723009E';
wwv_flow_imp.g_varchar2_table(59) := 'F80CF9C8A9D310EBC3B7AFF5E4496C5FF3B99C2FB1473A26BEF6A6DFB704B56108BA003060EDAD456869745D673672CAE5484C4FEF96BAADA101DB56AD84D3E1DAF0D4332E0EE751F8301A0174DB7374F680CD7DD79FEBAA4F60C08891C818E4E3921E03';
wwv_flow_imp.g_varchar2_table(60) := 'B67CF0016C36578090494F3F878461C30222106C01E0978EACFB8D2B72B13CFCBFF63A9F45AA6AF76E1CFC7EBB9C97AF7FF0ABC4E282B4DF21204861CC4C238030C20F45D5DE137F710909187DD535100CBE1F8D39B1ED3B1CDDBB57366DD035D3917B57';
wwv_flow_imp.g_varchar2_table(61) := '601B77822D00475E79197B3EFA40B62F77F010640F1FEE33463E1FB0F5E38FD06A73C540A418823407E073E7D1CB83FCA65F7EE32F4FFD860D8379C85045A637D7D4E0BB552B5DBFB0898998FCDA9B10E2FD8FB51F4C01602D2DF8E2CE5B3DB3FFA3A74E';
wwv_flow_imp.g_varchar2_table(62) := '437C5AAA22FF2A76ECC011F7F6611E3B80C71088E6442380086A7D87C4F07D6DADC7A39153A62231FDECE5B1EE5CDEB1F23334B8CB39FFCE7BD0F3DAE9DD6539E7BF0753004EBEBF025B5E7F45AE2B393515C3AF98A6D82EEBC953D8BE66B527DF881E69';
wwv_flow_imp.g_varchar2_table(63) := '30786D88525CA0CE339000E8BC01BDCD6FB43BB0BFA1C1F3A78B67CCECB0DBCF57576B8F1DC3EEAF5DB7ED98323230EEE5D7CFDA38E46B59C11200BEA6FFD5FC3B6175AFE90F193F01A93939BE9AE1794EB23BB0D1BD82C0FF98673221B99BD511C595E8';
wwv_flow_imp.g_varchar2_table(64) := '280309808E1AAB3B5379708F438D56D7F03D3616E74FBFBEBB2C9DFE3BDF4FFFDD471FA1A5D9B5D166DC238FC134BE7DABAD9242832500F5EBD6E2EB3F3D2757CD973547F19805BE4F6D743079D3BF977B5603A2FD4661120025BD59E3CF7A47F8F57788';
wwv_flow_imp.g_varchar2_table(65) := 'DCE6E2A903073C478433F20762F4EF9FF7CBFB6009C0B70F3F8853EE3D0A03C78E058F60EC6FFAFED34FD058EF5A468CF61B854900FCED451ACC77CA66C331ABEB573BB5474F0CB97C8ADF564A4E27B67EF8015ADD21C326FCEF937E45F4098600346EDA';
wwv_flow_imp.g_varchar2_table(66) := '88AF7EF7A4676433E6DAE910CE38CBA0C4D15DAB56A2AEA646CEC2F702F03D01D19A480022A8E58329001C0B0FB67168C70E97A0E49C878B5EFC2BA070F75CA002C0CFFB7F7DFF3D68A8721DEAE93F7C0432070F0EA8D54800DAF1910004D495B49539D8';
wwv_flow_imp.g_varchar2_table(67) := '02C027CCB67EFCA167143076FE8F907EE5D58A9C0E54004E7DF83EBE7DF5EFAE5FFFB8788CBEFA6A88C6AEB73477672009000940777D4497FF1E6C01E0104E1D3C887DDFBAEEDE8B4F3661E2C2D7212624F8CC27100190AC56ACBDE70ECFBAFFC00B2E44';
wwv_flow_imp.g_varchar2_table(68) := '7ADFBE3ED77DAE074900480002EE445A2C201402C018B0FD93FFA2A9D1B5BC38E89AEB907BD7BD3EBB1F88001CFAFB5FB1EFBF1FC97525A7B8D7FDFD9CF9F73698048004C0E70EACA707432100DCFFC6EA6A7CFFC51A0F8A494F3F8B8461BE6DC1F55700';
wwv_flow_imp.g_varchar2_table(69) := '9AB67D872F1FFF95A7CE91974D4162CF9E41690E12001280A07424AD15122A01E07EEEE771F62A4EC82E27F5EC85712FFECDA74F017F04800FFDD7FF683E9AEB5C33F53C78E980F1E383869B04800420689D494B05855200EA8E1FC7AE0D5F79DCCD9F76';
wwv_flow_imp.g_varchar2_table(70) := '15FADDF740B7EEFB2300075E7C010756BBCE23F03464DC78A4F6EEDD6D5DBE3EB073D52AD4D79C961FA76540E7B09C45CB5CB1D5439882F0E5D6BD7527E6CD1E6A909CAE75AB284CA11280FA8A0AECDEB00192E43A64D496263EFE1412478FE992B45201';
wwv_flow_imp.g_varchar2_table(71) := 'B06EDE84F5BF7DA2439906D18041E3C621253B3B28AD4A2380768CB40C18942EA58D42422100D57BF6E0E0F66D3C72F85929DE948209CFBF084317DFE64A04C0515D85F50FFD1836AB6B3BB377E2BF20FD95C436E8A24948004800B4F1C606D98AA00A80';
wwv_flow_imp.g_varchar2_table(72) := 'C470E89B4DB01C39E2B1324614E5DB77F9D5623CEC184F3DFB0FC098DFFD01C23962ECF92A00ACC5866F7EF1106A8EBAEA8B1144F43575AC8BFF3DBB5F3FE48E19EBF7E1245E0609000940905F3D6D14172C0170DAEDD8B77E7D87409AF10603F24CC972';
wwv_flow_imp.g_varchar2_table(73) := '1C3DABC381FDF50D9E5141DF4B2EC5C0877EDE29049F048001BB9F7D1A4737BA4E20F25FFBBC1413928C46382409FB1B1A3D310EF8BFF300A7F91326C2E0E7293E120012006DBCB141B6C23B12B0BF6701ECD626EC5ABB164DD6F663C5267EBD56721244';
wwv_flow_imp.g_varchar2_table(74) := 'AF73F395CD2DB034BB4287F1346ADE6DC89C31EB2C8F7C1180CAB277B0FDED124FDEAC84049813DA8390488CC9A71C1BBCEE37484A4EC1E04B262126315131C55DAB56A1CE3D09D8272911E9741680260115F7220D66087404C0EF06D8F5E53AD8DD0780';
wwv_flow_imp.g_varchar2_table(75) := 'B88BFCE5E02F4967E94043638797F2C29F3C84B4CB2EEFF0680701E824C458CDCA4FB1F92FFFE7C9C3C5668029B9D3FA8E5AADE0271EDB524C6C2C864EBAA4D33B01BA6A1E6F01A055005A05D0E0ABEC9F49818C00EA8E1DC7EE8D1BE4BBF5DA52764202';
wwv_flow_imp.g_varchar2_table(76) := '32BD7E89CFB4CAC918F6D6D5C3E69E0FE0FF6E1E361CBD868D80E8FE55ADE49775EEDB2367CDC81F84AC71AEF57CA7AD0527B76F47D5AEF6459B38D18081A9A62E23F45435B7A0C26BE4218822065F74B1A265421A01B4B724AD02F8F7AE6932975F2300';
wwv_flow_imp.g_varchar2_table(77) := '065876B79FFA6B738C4FF6A5C5767F79068F3FB8BFBE110EE69A14F437190511F929C93E45E9AD6D6D952722BD9392538234022001F0B79F6A3A9F5201E097681EDAB41155C78E7AFCE2F1F1FA9B92E509385F135F11E0DFE84DEE98FBBEE66B7B2ED160';
wwv_flow_imp.g_varchar2_table(78) := '443F5312F82A83AF894F441E6C68041F85B425736E2EFA8EBDB0DB580134094802E06B3FD3D5734A3E01F86D39FCF2CCDA53A73C3EC68AA2FCFDED6FACFCBA563B9A1D0E343B9DE013773CF1CF83B62543FE82C7B95F723EA1C8A3F226188D488D8DF18B';
wwv_flow_imp.g_varchar2_table(79) := '33BF0381CF43B47A7D82A4F5EC89FC89936088397799F4094002E05787D37A265F4700AD8D56EC5AFB059A9BDA87D1FC651C90628231C811727984226E174FA1B88D872F137211E0A2E31951242563C8E4C9E75C21A011000980D6DF65BFECF345001A2A';
wwv_flow_imp.g_varchar2_table(80) := '2BB167E3D770782DA9A5C4C4C81B7CBC97F9FC32A0934CA116005E251F6DF039817A2F9FF80AC1C08B2E86C96C3ECB2A3A0B400210ACFEADA972CEF509E068B1C1DEDC04CBBE7DB0B877DAB519DE2B2E0EBD4378479E1A02D0E68B775D9E79813EB930E7';
wwv_flow_imp.g_varchar2_table(81) := 'E7CBA301A37B6562E7CA55A8AF751D06A27D00B40CA8A997381063BC4700DD95C377DB6527262023805B7FBAAB83FFBB9A02C0EBE3CB8495CDCD9D9E5DE8CC5EDA074002E04B3FD6C53335B6561CE9E420CD99C6F3EF7DFEABAF64A6DF5F00DE771572B1';
wwv_flow_imp.g_varchar2_table(82) := 'C949F43D9C98BF75F215022E3C6D57A475550E85052701F0B79F692E1F9F10DB5557DF6169CCDB48FEE2F39D7DBDE2D50B83ED7D5B51BE7B7FBF5AE0AA5B6CA8B1D93A4C107AD7CD273C87A4A5D2D560140F40AD2E19FA7AF84E3EABA37D469C4FEAF3E5';
wwv_flow_imp.g_varchar2_table(83) := '37BEC417AEE4604C3EE013CE3BF8F852215F8EF4DA3610D55782B5F58588DA09587DCBEC4192D3B93B5C1D9DEA25D9C6A57C0000073B4944415402BA236034E49BDF7C677FA8ED56252290E5D6D9797038F785DA192A9F08440A01C9E9E89FBDE4BD43A1';
wwv_flow_imp.g_varchar2_table(84) := 'F6471501A89873633FD1603C186A67A87C221029041C4E7B6EEF25CBDBF78287C8315504E0F89C1BFA180D31ED216C42E40C154B042285802848391925EF5684DA1F5504A0BA7866B6C44457EC6A4A448008744B80894E73D6A26555DD3E18E003AA0840';
wwv_flow_imp.g_varchar2_table(85) := 'CD6D37A6B5DA8DAE60F294880011E896406C8CA3478F7FBE57DBED83013EA08A00B0C2C2D8AA58E63A7942890810816E0964B60A714259597B98A56E73F8F7802A02C04DB31417B48041BD9D2EFEF1A05C4420FC0404D8CC25E5EDC1174368917A025054';
wwv_flow_imp.g_varchar2_table(86) := 'C0973402BF42368430A86822A0110287CDA5E5FDD4B0454D01E0F7578D53C329AA8308E8990013F0795649F914357C505300DE0370831A4E511D4440CF0418D83B59A54BE7A8E1837A02505CF02C187EA18653540711D0350101CF994BCA1F55C307D504';
wwv_flow_imp.g_varchar2_table(87) := 'A0726EC11C41C0DB6A38457510013D13600C37672D2E5FA2860FAA09C0C99B670D718A42C86F3A51031AD541044249C020B1A1BDDE5EBA2B9475B495AD9A00B0050BC4AABDDBED00C277FE550DA2540711088C4053E6C0112661C182C02E74F0D106D504';
wwv_flow_imp.g_varchar2_table(88) := '80DB63292AE0AA36D847DBE83122108D0436984BCB5DD734A990541580CAA2594B0408B355F08BAA20027A25B0D05C5A7EAF5AC6AB2A0096A259F702C2CB6A3947F51001FD1160F3CDA54BFFAE96DDAA0AC0A9A299E73920F263C1AAD6AB164CAA870804';
wwv_flow_imp.g_varchar2_table(89) := '4880894EE379194B96A8767256F517D15254B80560A3030445D98940041210B69A4BCBC6A8E998FA02401B82D46C5FAA4B4F0454DC00D486457501A8282E982232ACD253BB90AD44400D020CD284ACD277F99919D592EA02C0EEBE3BA6CA7A7A2F9D0C54';
wwv_flow_imp.g_varchar2_table(90) := 'AD8DA9227D10389279FC649EB07AB5434D73551700EE9CA5B86001181E57D351AA8B08689A808027CC25E50BD4B6312C027062EECCBE0641E45182C352BFDA90A93E22D00D01875314F2721695A91E38376C2FA0A5A8F023805D4D5D830810012C379796';
wwv_flow_imp.g_varchar2_table(91) := 'DF180E0E6113009A0C0C4773539D5A242009B83CBBA47C75386C0B9B00C87301340A08479B539D9A22207C6C2E2DFB41B84C0AAF0014CF180D66D8122EE7A95E22106E020CC2A8ACD2B26DE1B223AC02E01A051450A8B070B53ED51B6E0261FBF66F733C';
wwv_flow_imp.g_varchar2_table(92) := 'EC0250555C98CF18FB164072B85B83EA27022A12B0C261186D7E27F4370077E553D805801B575954F0A000BCA0227CAA8A08849980BAA7FECEE5AC26048015161AAAE2D86A305C12E656A1EA89800A048475E6D2324DF4754D0800274E9F022AF43BAA42';
wwv_flow_imp.g_varchar2_table(93) := '0B043431F4D7CC1C80778B588A67CD0213FE457103B5D04FC98610109000A1C05C5AB62C0465FB55A46646006DD65715153ECAC09EF1CB1BCA4404344C80013FCD2A2DFFB3964CD49C00C89382730BDE1004DCAE2550640B11088480C0D8FF652E5EFA60';
wwv_flow_imp.g_varchar2_table(94) := '20658422AF2605403E32DC78FA7D08B832144E539944406502CB32078E28502BD4B712DF342900DC8113775F9F68B0C62D0230538943F42C11D01881E5CE24DBDC9C57563469CC2ED91CCD0A00378E01427551C1930CF8B516E1914D44A02B020C78C65C';
wwv_flow_imp.g_varchar2_table(95) := '5AFE2B41EECADA4C9A1680366496E2825BC0F00600833631925544A003815630DC615E5C5EAA752EBA10000EB172DEAC718224BC49370B69BD4B45BD7DDB4491DD91B168E9263D90D08D007098076FBB2D3ED1D1F828181E0310A307C06463D410B083E1';
wwv_flow_imp.g_varchar2_table(96) := 'D9CCE4F4A784575EE17760EA22E94A00DA8856DF327B1093A43F32C6AED7056532329209F0EFFBA58220FC32B3A46C9FDE1CD5A50078E6068A664E020CCF016C92DEC093BDFA272000ABE1640F652E59CA4FB3EA32E95A00DA885716CD1C2F40B80F8270';
wwv_flow_imp.g_varchar2_table(97) := '1318E274D91264B43E0808B0012807935E3697BEBB4E1F469FDBCA88108036F74EDC7C732F8360BF0D22BB174CC8D37BE390FD9A227000C042A714F346CEDB6F9FD494650118135102E0CDC13277D6D510841F32B0EB05087D02604459A39400033B2A08';
wwv_flow_imp.g_varchar2_table(98) := 'F80F202E3397947D1289182256003A8841F18CD14C325C2F08C29500BB004052243626F91430012B206C86C03E15246145E6E2B2888F571915027066B7B0CC9D390010C740E0B7140BFCA6E2BE003201E404DC85A8003D10E0D76F5701380CB0AD60C256';
wwv_flow_imp.g_varchar2_table(99) := '380D5BC31D9E2B1CE0A25200BA02CD1EB826AEB6212EC18E987883608831389CC656A764740A628C284946D1C08C900CC42D1CBDB5BB3A4527939C82431245878149F65883E8701A0D0E2773DA63606F4933D99A85973EE4937894DC04A8235357200251';
wwv_flow_imp.g_varchar2_table(100) := '4C8004208A1B9F5C27022400D40788401413200188E2C627D789000900F5012210C5044800A2B8F1C975224002407D80084431011280286E7C729D089000501F2002514C8004208A1B9F5C27022400D40788401413200188E2C627D789000900F5012210';
wwv_flow_imp.g_varchar2_table(101) := 'C5044800A2B8F1C975224002407D80084431011280286E7C729D089000501F2002514C8004208A1B9F5C27022400D40788401413200188E2C627D789000900F5012210C5044800A2B8F1C975224002407D80084431011280286E7C729D089000501F2002';
wwv_flow_imp.g_varchar2_table(102) := '514CE0FF01F76B68F1A408BD1C0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(108687518503709376539)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000000017352474200AECE1CE900000253494441545847ED95EF6B525118C7BF777AFD91CB4BD3D4CD28DC28DD72AB1886360646FD09BD2B7A13158C5E8C82A2A05E44';
wwv_flow_imp.g_varchar2_table(2) := '0423D69B285810D15F12CB91B87E306BA85B35AB2DE78FDCA6E8E6D5EB4E78AC17422FCEBD3822B8CF9BE7FE38E77C3FE7CBF39CC365CE9E21F887C1A900AA03AA03FFB503D9DF27888D537E90283E07F200ECFE1300013291302C8D0705A108A0549360';
wwv_flow_imp.g_varchar2_table(3) := '3C360C93D54225CBB99FA844DFC3A4D5CA46900DD0D867B222C2EAEA6D11CB2F2DC165D4EF3C40B15A43CFAD3B307AFA5BC4B66231A427EEA19397E7826C07727A23061E4F81882292534F2884EBF218385E87F8954BB05645592EC806D8F41EC181F16B';
wwv_flow_imp.g_varchar2_table(4) := 'A8ADA6909F7E49C52CC153E01D0E7C7BF800BB621F7716A0163C8D9E73E7A94821F40A5C0707F3C8287D4FBD780E3ED484620DD90E888151ECBB70F1AFEB2F3F7B0A437886559B8E9305B0265621B97A71F8EE7D3AB95E28D0AC11049AE76FDF84EE6B12';
wwv_flow_imp.g_varchar2_table(5) := '7BF43A6608668046EFF3FD0328ADAFC333314905B6E23180E39A1DB14D10BF71159D5D5D901271E66E6006C89B76C3E9F36163790542F024CC81911680E2EB191443D3109C4EACCC4660DD2C33B9C00C50703861F7B841B609BEBC9DC5D1C947A87C5EA4';
wwv_flow_imp.g_varchar2_table(6) := '0E185C7D98BB3E8EBE611F2DCA4C2201219D6A2F40B1DB099BDBDDACF66814C2713F04EF20052844E7507CF706DD4343F47F766101E6D51FED07D87BF010D2F31F60C866B14108CCFE0008014A9130048E43C56687C33B88DCA7C5F6037CD7F0D082C052';
wwv_flow_imp.g_varchar2_table(7) := 'AD42AFE9A0BB2B4B12CD7F2E21B15E475E6740E3EBFE7AADBD0E30ADA6601073112A589B698A0AA03AA03AF00B2CA20D107E4D77890000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(108687517674402376535)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA000000017352474200AECE1CE90000200049444154785EEDDD077C1C57813FF0DF16ED6AAB64D9926C499625CB726F715CE3380D8E7AF41E925C805003843442480F21';
wwv_flow_imp.g_varchar2_table(2) := '1542CD1138E02E90838383038E7F2E21241052DC7B2FB225D9962CC9962C697BFF7FDE2686C4D1ECCCAE76F7CDEEFCE6F3E1C3719E7DE5FBC6DEDFCECC7BCFD4FFD1F7A7C0830214A0000528400143099818000C35DEEC2C052840010A50202DC000C00B';
wwv_flow_imp.g_varchar2_table(3) := '810214A00005286040010600030E3ABB4C010A508002146000E03540010A5080021430A000038001079D5DA600052840010A3000F01AA000052840010A18508001C08083CE2E53800214A000051800780D50800214A000050C28C00060C0416797294001';
wwv_flow_imp.g_varchar2_table(4) := '0A5080020C00BC062840010A5080020614600030E0A0B3CB14A0000528400106005E0314A00005284001030A30001870D0D9650A50800214A0000300AF010A50800214A080010518000C38E8EC32052840010A50800180D700052840010A50C080020C00';
wwv_flow_imp.g_varchar2_table(5) := '061C7476990214A0000528C000C06B800214A00005286040010600030E3ABB4C010A508002146000E03540010A5080021430A000038001079D5DA600052840010A3000F01AA000052840010A18508001C08083CE2E53800214A000051800780D50800214';
wwv_flow_imp.g_varchar2_table(6) := 'A000050C28C00060C04167972940010A5080020C00BC062840010A5080020614600030E0A0B3CB14A0000528400106005E0314A00005284001030A30001870D0D9650A50800214A0000300AF010A50800214A080010518000C38E8EC32052840010A5080';
wwv_flow_imp.g_varchar2_table(7) := '0180D700052840010A50C080020C00061C7476990214A0000528C000C06B800214A00005286040010600030E3ABB4C010A508002146000E03540010A5080021430A000038001079D5DA600052840010A3000F01AA000052840010A18508001C08083CE2E';
wwv_flow_imp.g_varchar2_table(8) := '53800214A000051800780D50800214A000050C28C00060C04167972940010A5080020C00BC062840010A5080020614600030E0A0B3CB14A0000528400106005E0314A00005284001030A30001870D0D9650A50800214A0000300AF010A50800214A08001';
wwv_flow_imp.g_varchar2_table(9) := '0518000C38E8EC32052840010A50800180D700052840010A50C080020C00061C7476990214A0000528C000C06B800214A00005286040010600030E3ABB4C010A508002146000E03540010A5080021430A000038001079D5DA600052840010A3000F01AA0';
wwv_flow_imp.g_varchar2_table(10) := '00052840010A18508001C08083CE2E53800214A000051800780D50800214A000050C28C00060C04167972940010A5080020C00BC062840010A5080020614600030E0A0B3CB14A0000528400106005E0314A00005284001030A30001870D0D9650A508002';
wwv_flow_imp.g_varchar2_table(11) := '14A0000300AF010A50800214A080010518000C38E8EC32052840010A50800180D700052840010A50C080020C00061C7476990214A0000528C000C06B800214A00005286040010600030E3ABB4C010A508002146000E03540010A5080021430A000038001';
wwv_flow_imp.g_varchar2_table(12) := '079D5DA600052840010A3000F01AA000052840010A18508001C08083CE2E53800214A000051800780D50800214A000050C28C00060C04167972940010A5080020C00BC062840010A5080020614600030E0A0B3CB14A0000528400106005E0314A0000528';
wwv_flow_imp.g_varchar2_table(13) := '4001030A30001870D0D9650A50800214A0000300AF010A50800214A080010518000C38E8EC32052840010A50800180D700052840010A50C080020C00061C7476990214A0000528C000C06B800214A00005286040010600030E3ABB4C010A508002146000';
wwv_flow_imp.g_varchar2_table(14) := 'E03540010A5080021430A000038001079D5DA600052840010A3000F01AA000052840010A18508001C08083CE2E53800214A000051800780D50800214A000050C28C00060C04167972940010A5080020C00BC062840010A5080020614600030E0A0B3CB14';
wwv_flow_imp.g_varchar2_table(15) := 'A0000528400106005E0314A00005284001030A30001870D0D9650A50800214A0000300AF010A50800214A080010518000C38E8EC32052840010A50800180D700052840010A50C080020C00061C7476990214A0000528C000C06B800214A0000528604001';
wwv_flow_imp.g_varchar2_table(16) := '0600030E3ABB4C010A508002146000E03540010A5080021430A000038001079D5DA600052840010A3000F01AA000052840010A18508001C08083CE2E53800214A000051800780D50800214A000050C28C00060C04167972940010A5080020C00BC062840';
wwv_flow_imp.g_varchar2_table(17) := '010A5080020614600030E0A0B3CB14A0000528400106005E0314A00005284001030A30001870D0D9650A50800214A0000300AF010A50800214A080010518000C38E8EC32052840010A50800180D700052840010A50C080020C00061C7476990214A00005';
wwv_flow_imp.g_varchar2_table(18) := '28C000C06B800214A00005286040010600030E3ABB4C010A508002146000E03540010A5080021430A000038001079D5DA600052840010A3000F01AA000052840010A18508001C08083CE2E53800214A000051800780D50800214A000050C28C00060C041';
wwv_flow_imp.g_varchar2_table(19) := '67972940010A5080020C00BC062840010A5080020614600030E0A0B3CB14A0000528400106005E0314A00005284001030A30001870D0D9650A50800214A0000300AF010A50800214A080010518000C38E8EC3205CE08A40098C841010A18528001C090C3';
wwv_flow_imp.g_varchar2_table(20) := 'CE4E1B5920994AE15438025F2C061100AA6C15A8B6D95061361B99857DA780E10418000C37E4ECB0910542F104BAFC7E4493C9D730D8CC664C73BBE1B45A8CCCC3BE53C050020C00861A6E76D6C80223D1187A83C1D77DF99F31B19ACC6872395065B319';
wwv_flow_imp.g_varchar2_table(21) := '99897DA780610418000C33D4ECA89105C4EDFE6E7F008994B8E9AF7C5498CC687439D38F0578508002E52DC00050DEE3CBDE51004391087A022124D34FFCD50FF1526093CB851A3BEF04A86BF10C0A94AE000340E98E1D5B4E015501F1B25F5F28A4FACB';
wwv_flow_imp.g_varchar2_table(22) := 'FFEC82CC30A1DE5989BACA4AD53A78020528509A020C00A5396E6C3505320A88DFFAA7C2619C088634FEEE7F7D71E24EC0648703750E86005E6E142847010680721C55F6C9F002E2653FF1EB5FDB4DFFCC5C93ECF6F47B013C284081F212600028AFF164';
wwv_flow_imp.g_varchar2_table(23) := '6F0C2E20E6F8F785C2E95FFFF9F8F23FC339D16E47134380C1AF2E76BFDC041800CA6D44D91F430B885BFE03E1B02603ABC3095334825822A1E9FCDACA4A34381D9ACEE54914A080FE051800F43F466C21055405C4AFFD9E4030FDC6BF965FFE1327D5A2';
wwv_flow_imp.g_varchar2_table(24) := '61E93258C3211C3D780083BDBDAA75881318023431F1240A9484000340490C131B4901650171DB7F201446BFC65FFE55B5B598B16C39ACAFBCE11F0B87D1B979334E0FF4AB328B1703C5CC80C9BC13A06AC51328A077010600BD8F10DB47810C02677EF9';
wwv_flow_imp.g_varchar2_table(25) := '0F46229A9C6AEA27A36DE54A982DAF5DF2379948E2F086F518EA3BA1A99C7A47657A86000F0A50A0740518004A77ECD872830B885FFE3DC1104E6BBCED3F694A03A6895FFE0AEBFDC7C3111CDBB90303C78F6992ADB1DB31952F066AB2E24914D0A30003';
wwv_flow_imp.g_varchar2_table(26) := '801E47856DA2808A8058D1572CF0A3F585BF9AC953307DC54A582C9977FC8B47A2E8DABA058327B4BD13201E074CE1E3005EAF142849010680921C3636DAE802D9BCED5FD7D88469CB96C1AC71BBDF542289CECD1B71B2A74713F3142E16A4C989275140';
wwv_flow_imp.g_varchar2_table(27) := '6F020C007A1B11B687022A02E2797FAFC6B5FD273536A265E972D55FFE6757998846716CF76EF47775AA8E87583658DC05985469573D9727508002FA116000D0CF58B02514501510BBFA75FAFC9AA6FA892FFFD6652B60368B77F7B33F12B1188E6CD982';
wwv_flow_imp.g_varchar2_table(28) := 'A15EF53B012204B47ADC705758B3AF889FA00005A4083000486167A514C85E603416C3717F10B15452F5C353A6B5A0E99C25397FF99FA920954CA17BEB16F41FED56ADD36A32619A9B2140158A27504027020C003A190836830299042289048EF8FC8826';
wwv_flow_imp.g_varchar2_table(29) := 'D5BFFC6BC56DFF71FCF23FBB1D89583C3D3BA0BFBB4B75901C160B9ADD2E549E35CD50F5833C81021428BA000340D1C9592105B213882593E818F569FAF2AFA9ABC78CF356C394E36D7FA5962523511CDAB801C32707541B2F42C00CAF0766536E8F1E54';
wwv_flow_imp.g_varchar2_table(30) := '2BE00914A0405E041800F2C2C84228501881442A856E7F00E2D9BFDAE1F67A3173CD85A8B0DBD44ECDE9CF6391280EFEF5AFF007FDAA9FAFB6D9D26B043004A852F1040A481360009046CF8A29A02E70D41FC0E96854F544ABDD8EB9175E0487DBAD7AEE';
wwv_flow_imp.g_varchar2_table(31) := '784E089C1A44C7A68D088782AAC5707AA02A114FA08054010600A9FCAC9C02CA02A7C211F404D5BF682D363B662F5B0E777D5D51387DBDBD38B0712312C9CCBB088A07004D2E176A0A7447A2289D6525142863010680321E5C76AD740546A3311C0D0420';
wwv_flow_imp.g_varchar2_table(32) := '1E01643A4C6633DACF5D8609539B8ADAD9A1EE6E1CDEBA056239E24C87981E38A3CA03F15E000F0A50405F020C00FA1A0FB68602102FFD1D1EF521A2E18DFFB6739660524B2B20E17DBBFE7DFBD0B56FAFEA88392D56B4785CA8D0B812A16A813C810214';
wwv_flow_imp.g_varchar2_table(33) := 'C88B0003405E18590805F223207EF18B857E02F1B86A818D6D33D0B47091942F7FD138F1DBFFF8F66DE83D7244B5ADDE8A0AB478DC32728A6ADB7802058C2AC00060D49167BF752720BE50FB82DA36F8A96D6840CBF295E35EE867BC0862A1A0C31B3760';
wwv_flow_imp.g_varchar2_table(34) := '50C36A8162FB60B18D300F0A50401F020C00FA1807B68202102FFDF50683AACBFC7A27D562E6F215B0E864EDFD642289032FBE80D1C153AAA328960B16770378508002F2051800E48F015B4001841289F4737FB597FE5C2E17669DBF06152E97AED46281';
wwv_flow_imp.g_varchar2_table(35) := '20F6AD5D8B906F2463BBEC664BFA7D00AE14A8ABE163630C2AC00060D08167B7F523104F26D1E90B2098C8FCDCBFC262C5AC0B2F84ABBA5A3F8D7F554B828343D8BF7E2D629148C6F6B9AD56B4793DBAEC031B4501230930001869B4D9575D0A1C0F0421';
wwv_flow_imp.g_varchar2_table(36) := 'B6F8553B662D5B81EA224FF7536BD3D97F7EBAF7040EAE5FABFA31BE0FA04AC4132850700106808213B3020A280B0C45A2E80904915479F2DF306B0E9AE6CE85DE97D74FA55238B67D3B4E74669E19608209CD6E27C492C13C28400139020C0072DC592B';
wwv_flow_imp.g_varchar2_table(37) := '05104D247168D487B8CAF6BEEEAA2ACCB9F02298ADD6925013BB07EEFDEB5F10F4FB32B657BC0FD0E675737D8092185536B21C051800CA7154D927DD0B8897FDBA7C7EF855E6FB5B6D36CCBBE0225496D833F3E0D069EC7BE905C4553631AA7A657D00DD';
wwv_flow_imp.g_varchar2_table(38) := '0F181B48813214600028C3416597F42F7042C37C7F93C984190B17A1A6AD4DFF1D1AA385A78E1EC5E1CD9B54DB3ECDEDE2A30055259E4081FC0B3000E4DF94255220A3803F16C7119F4F75BE7F7D4B2B5ACE59226DA5BFF10EA3D826A073C37A9C545924';
wwv_flow_imp.g_varchar2_table(39) := 'C86A3263BAD7CDFD02C60BCECF53204B0106802CC1783A05C62320D6F917CFFDC57F673ADC6E37665DFC06582B4AE3B9BF525F12D128F6BFF03CFC2399D70710FB05B457716AE078AE2D7E9602D90A3000642BC6F329300E01B1D2DFC970E6297F166B05';
wwv_flow_imp.g_varchar2_table(40) := '66AF3E1FEE8935E3A8493F1F1DEDEFC7A14D1B118F463336AAD1E9C4249DAC6EA81F3DB6840285136000289C2D4BA6C06B0446A23174FB0348A9DCFC6F993B0FF5B36797955E5F4707BA77EEC8D8273135B0DDEB81C3CAAD83CB6AF0D919DD0A3000E876';
wwv_flow_imp.g_varchar2_table(41) := '68D8B0721248A652383822B6F84D64ECD6A4290D685BBE02B098CBA9FB10FDEF58BB16A7FBFB32F64BEC13D0EC76C1A2F7050FCA6A74D819A30A30001875E4D9EFA209885DFEC4623F6AABFD55DAED987DC185B07BCAF359783414C6BE175E40D83F9AD1';
wwv_flow_imp.g_varchar2_table(42) := 'BEDEE1C064EE1A58B4EB931519578001C0B863CF9E174960381A4DDFFACF7CFFDB84B9ABCE8367F2E422B54A4E35C3C78FE3E096CD482594EF849800CCACF272C3203943C45A0D24C00060A0C166578B2F20DEF6EFD2B0D1CF9496564C5DB204E2CBAF9C';
wwv_flow_imp.g_varchar2_table(43) := '8FF452C1DBB6E1445767C66E7A2A2AD0EA76EB7EE9E3721E2BF6ADFC051800CA7F8CD94389023DC1204EA9BCF5EF70BB316FF51A585C4E892D2D5ED5B160103BFFFC34E219EE0288D64CF7B82182000F0A50A030020C00857165A914403891C0C19151D5';
wwv_flow_imp.g_varchar2_table(44) := '057F669EB304135A5B0D2536D8711887776ECF68E3B05830DDEB81952F041AEADA60678B27C000503C6BD6642001F1D6FB517F00232A6BE1D7D6D5A175D56A98CAECAD7FD5A14E01875EF81B864E9DCA78EA049B2D3D2B80070528907F010680FC9BB244';
wwv_flow_imp.g_varchar2_table(45) := '0A40BCF82702809801A07498CD162CBCE822D8ABAB0D29163E7912BBD7AF43422524CDF47AB9368021AF1076BAD0020C00851666F9861310BFFE0F8FFA105479C6DDD4D28AC6254B0CE7F3EA0EF7EDD983EE03FB331A548BBB002E27C4E6483C284081FC';
wwv_flow_imp.g_varchar2_table(46) := '093000E4CF922551202DD0170CA13F1CCEA8E1116BFD9FBF0616A7315EFC53C210BFFE773DFD274422999747E68E81FCCB4581FC0B3000E4DF94251A58209A48E2C0C828922AAFFECD5B791EDC0D530C2CF58FAE9FEEEAC6A1AD9B338AD9CC66CCAEF2F2';
wwv_flow_imp.g_varchar2_table(47) := '2E00AF180AE4518001208F982CCAD802E279FF89600827557EFDD7D54F46CBAA553099CB6BB9DF5C475FAC0DD0FDC2F3E8577921708AC3813AAE10982B333F4781D7093000F0A2A0409E04FCB1383A7DFE8CBFFEC586378BDFF006D8AAAAF2546B791413';
wwv_flow_imp.g_varchar2_table(48) := '39750ABBD6ADCDF842A0D81F606E7515CC7C17A03C069DBD902EC000207D08D8807211102FFEF9E3F18CDD699EDE86298B17974B97F3D68F540A38B57F2F8EECDB97B1CC7A4725263B1C79AB970551C0C8020C00461E7DF63D6F0281783CFDE67FA6697F';
wwv_flow_imp.g_varchar2_table(49) := 'AEAA6AB4AD580587DBD82FFE8D852EDCA281607AB3A048D0AF382E1566335A3D6E88458278508002E3136000189F1F3F4D81B4C02131ED4FE5D7FF9499B33079CE5C6E753BC6352302402A9544EFBE7DE83B7820E355555B59890627EF02F0AF1E05C62B';
wwv_flow_imp.g_varchar2_table(50) := 'C000305E417EDEF00223D118BAFCCABF5A5F0D64315B60ABAC447AD71F71DF9B475A209902E291081249E55D02CF5089770166557921EE06F0A0000572176000C8DD8E9FA400C4A23FE2C53FB567FFA4CAAFC044BB1D8D6271A0FC16CBD2286028010600';
wwv_flow_imp.g_varchar2_table(51) := '430D373B9B6F81D391288E058248A96EF993EF9A8D5D9E1926CCA8F2F05D00635F06ECFD38051800C609C88F1B5B402CFA2376FDE3517C811ABB1D530DB28572F17559A3110418008C30CAEC634104B279F65F900618BC50F12E408BDB0D7785D5E012EC';
wwv_flow_imp.g_varchar2_table(52) := '3E0572136000C8CD8D9F32B88078F67FC4E78798FEC7439E80D82848EC13C0830214C85E8001207B337E820210CFFE8F060294902C205605147B04704680E48160F52529C0005092C3C646CB141093F73A34CCFB77B85CA870B9F1F29C3F1ED90B24D38B';
wwv_flow_imp.g_varchar2_table(53) := '03850399A7588A9501C50A813C284081EC041800B2F3E2D914802F26E6FD07D25300958E196F7E2B5A3EF95980EBD6E77EC59880542C86233FF9113A9F7E4AB11CB153609BC7039B85EB02E48ECD4F1A518001C088A3CE3E8F4B40CCFB1F8DC514CBB0BA';
wwv_flow_imp.g_varchar2_table(54) := '5C5879F36DA89C3B6F5CF5F0C32F0B44BABBB0F1969B1009061549B85320AF160A642FC00090BD193F61608148220131F52FD31A7E8D8B1663F6CDB7C364AB30B054FEBA9E8A4671F0DBDFC0B1F5EB32DE0510AB0372A7C0FCB9B3A4F217600028FF3166';
wwv_flow_imp.g_varchar2_table(55) := '0FF328702218C24038AC58A2B9C286655FB8069EF32FC863AD2CCABF6903D6DF778F228478CBA2D1E9C4C44A3BB12840018D020C001AA1781A05C4823F62C7BF788667FF9EC6462CBBFB3E98274C20581E05923E1FB6DD7E0B4E77772A965A69B1606695';
wwv_flow_imp.g_varchar2_table(56) := '97AF5CE6D19D4595B7000340798F2F7B97478193E1307A8321E5124D262CF8C865A87FFF07F3582B8B4A0B245338F9FBDF62C7E38F650469F77AE0B47261205E3514D022C000A04589E7500048FFFACFB4E98F7B522D96DC72076CD3A6D1AB000289A121';
wwv_flow_imp.g_varchar2_table(57) := 'ACBFFE8B088D8C28965E57598929DC2AB800FA2CB21C051800CA7154D9A7BC0B04E32FDFFE4F6678FDAFFD923762DAE7AFC97BDD2CF06581543C81AE7FFB010EFFF94F8A24E23180581ED8CE2981BC6C28A02AC000A04AC41328001C0F04311889285298';
wwv_flow_imp.g_varchar2_table(58) := '2C169C77CBED702C5E42AE020A840E1DC4DA9BAE578C61E265C026970B35765B015BC1A229501E020C00E5318EEC45010562C9647AEA5F22C3CB7F75B3E760FE576F87D92D56FEE351288154288CBD77DF8E1307F62956E1ADA840AB87E350A83160B9E5';
wwv_flow_imp.g_varchar2_table(59) := '23C000503E63C99E144860381A45B75F79DD7FF1ABF3DCCF7D01D56F7C53815AC062FF2E900246D7BE808DDF7C5011C50C136657737F005E3514501360005013E29F1B5E407CF98B10A074543735E39C5BEF80A5AECEF056C500105302D75D733542C3A7';
wwv_flow_imp.g_varchar2_table(60) := '15AB6B703A505BC9FD018A311EACA3740518004A77ECD8F2220888ED7E4500108F01948E39EFFF201A2FBDBC08AD61156981640ABDBF7C1C7B7FFB6B4510F132A09812C8950179CD50405980018057070532080C84C23811529EFBEF985083A537DF0AFB';
wwv_flow_imp.g_varchar2_table(61) := '8C763A165120DED78797BEF859C4E271C55ADBBD5E38AD9622B68A5551A0B40418004A6BBCD8DA220B1C1A1945309150ACB5F5A24BD0F6C56B8BDC2A5687441207BF713F8E6E50DE1F801B04F13AA140660106005E21145010882793D83B3C9271E39FE5';
wwv_flow_imp.g_varchar2_table(62) := '377E05DE55AB4BCB50EC64944C22257E3D9B4C30895FC926334A6D0D5DDFE64DD870EFDD8AF62EAB353D1BC0C22D994BEBFA646B8B26C00050346A56546A024391088E0594B7A075354EC5B25B6E8775F2645D772D397C1AB163C730BA7D2B7C3D3D88C6';
wwv_flow_imp.g_varchar2_table(63) := 'A28846A2E9DBE729A460ABB0C15E694785CD0E6F6B2B3C3367A162EA34DDEF6790181DC58B9FB90AB1F0D88F68AC26139ADD2E782AB82BA3AE2F50364E9A000380347A56AC6781642A852E7F00BE584CB199532FB808B3BE74BD3EBB914C2176A207832F';
wwv_flow_imp.g_varchar2_table(64) := '3C8FFEED5B71FAD831C443CA61E6359D309950DB3E139397AD40CD8A95A8689AAACB3E8A95010F7DEB211C5DF79262FB6A2BED68703A75D97E368A02B2051800648F00EBD7A540443C631E19555CFA57CCFD5FF499AB31E94D6FD15DFBE3FDFD38F9B7BF';
wwv_flow_imp.g_varchar2_table(65) := 'E0F0934F223CA23C554E4BC39DB5F598FEA637A1F6828B61A9ADD5F291A29E33F4CCD3D8FAAFDF53AC53CC069855E52D6A9B5819054A458001A054468AED2CAAC0603882E341E55FCC56AB15ABEEFF06ECD3DB8ADAAE8C952592F0EDDC8E5D3FF91182BD';
wwv_flow_imp.g_varchar2_table(66) := '3D796D97BB712A667FE043A8BEE0C2BC963BDEC262FD7DF8DBE73E0528ACD22882DAECEA2AD8CCE6F156C5CF53A0EC041800CA6E48D9A17C08A82DFE3365F112CCB9F606983D9E7C5437EE3252E130FA9EFA3FEC7DFC31A432AC59309E8A2C763BE67CF8';
wwv_flow_imp.g_varchar2_table(67) := 'A3A87FFB3B60D2C996BBA944021BBFF839F84EF42A76ADC9E5C444BB7D3C5DE767295096020C006539ACECD47804C4A23F8747FD882495A7FFCDBFEC5F30F9BDEF1F4F3579FB6C321040D77FFD278E3CF1C7BC9599A9A0E96FFB67B45EF62F30E961A5BD';
wwv_flow_imp.g_varchar2_table(68) := '1470EC173FC7810C8B0255DB6C98EA727251A0A25C1DACA4940418004A69B4D8D6A2080C45A2E80904336EFD7BDEBD0FC2397B4E51DA93A992542482CEFFFC198EFCBFFF2D6A5B66BCE35D68F9D85545AD53A9B2E0FE7D587FCB57904C8DBD5AA3980628';
wwv_flow_imp.g_varchar2_table(69) := '5605B45BB828902E068C8DD08D0003806E86820DD18B80DAEDFF09D3DBB0E8CB5F8555F6DAFFC914FAFFF47FD8F56F8F169DCE643663FEE557A2FE5DEF297ADD6757980C85B0E1339F40C0E7536C4B8BDB8D2A1BA7034A1F2C364057020C00BA1A0E3646';
wwv_flow_imp.g_varchar2_table(70) := '0F02FB864710CDF01CBDFDCD6FC3B44F7D56FAC239FEDDBBB1E1EEDB5E5ED047C3E1ACAD43FDAC59A86A6A826D420D2C0E47FA53895008D1D34318397E1C7D070E20747240436980782760D94DB7C0BDF81C4DE717ECA4540A1DDF7C105D6B5F54AC82D3';
wwv_flow_imp.g_varchar2_table(71) := '010BA6CF824B588001A084078F4DCFBF80A6D5FFAEBD01DE3572DF864F0C0D61F3D7EF86AFF3B02A82ABB6162DE79D8FAA36316341BC17AF7C888581460E77A07BED4B089C3CA95AB6B7653A96DE731FCC92E7DA0F3FFF1C367FFB9B8AED755BAD68F3EA';
wwv_flow_imp.g_varchar2_table(72) := 'E3854D55549E40812209300014099AD59486C04834862EBF5FB1B19535355879D7BDB036364AEDD0C053FF879DE2D6BFC2F4B7338D6B5CB418CD6F78234C59AEF32B8240F7B3CFA077C776D57E2EF8F855A8FFE777A99E57C813E24343F8DBA73F0E312B';
wwv_flow_imp.g_varchar2_table(73) := '60ACA3C26CC6748F1B625D001E14A0C0CB020C00BC1228F02A01F1F2DFA94844D1A461D90ACCB9EE4698244E2B8B0F0C60E3DDB7ABCEF59FBEEA3C4C1EE73E057DEB5EC49175CA1BEE08287B4D0DCE7BE8DBB04C9820EF5A4AA5B0F5862F61A8F3C8986D';
wwv_flow_imp.g_varchar2_table(74) := '1001A8D1E5E074407923C49A7528C000A0C3416193E40888E7FE5D3E3F421976FF5B70E52750FFCE77CB69E02BB59E7CFA29EC78F4918C6D683EE71C345DFCC6BCB4F3D85F9EC1B1EDDB329635FFA35760F2FB3E9097FA722DE4C47FFD027B7EFD4BC58F';
wwv_flow_imp.g_varchar2_table(75) := '8BE980D3DCAE5C8BE7E7285076020C006537A4EC50AE0262DDFF2E5F4071FA9FD85C66D5C3DF857D5A4BAE558CFB73499F0F3B1FBC0FA7F6EC522CCB5B5707B14E413E8FDD3F7F0CA3195E0EAC696DC3926F7E3B9F55665D56A4A3032F7DE57A24155EE0';
wwv_flow_imp.g_varchar2_table(76) := '14AB01CEAEAA121B20F2A00005F80880D70005FE21702A1C414F86E57FEBDA6762DE4DB7C05253238D2D72E82036DC770FA2C3CA6BFC2F7CF77BE1CEF312C5BE231DD8F5FBDF29F65BCC2838FFC18751D1D824CD466C71FCD2C7AF40687464CC3688EFFD';
wwv_flow_imp.g_varchar2_table(77) := '39D55510EF03F0A00005F80E00AF010AFC5DE0782088C10CCFFFDBDFF676345FF631982AE52D2B7BEAC927B03DC3BC7F776D1D165E9EDF5FFF678076FCFC310414EE02982C162CBCE263A87D87C4970153C0AEBB6F437F861717C582404E9D2C63CCBF7A';
wwv_flow_imp.g_varchar2_table(78) := '14902DC04700B24780F5EB46E0F0A80FFE0C73EA177DEC2AB95F70008E3CF21D1C79F61945B3B6F32F40FDF2150531EDDBB81E475E7C41B1ECD60B2F46DB35D715A46EAD851E7BFC6738F0BBDF28CE8E98EA72A1C66ED35A1CCFA340590B300094F5F0B2';
wwv_flow_imp.g_varchar2_table(79) := '735A0592A9140E8EF832AEFFBFF296DBE13E7799D6220B72DE816F3E88632F297F099FF3914BE1985298298AA1DE1E6CFBAF5F28F66BF29C7998FFF5FB0BD26FAD850E3DFF1CB67FFF3B482A04B9DACA4A34385F5E008907058C2EC00060F42B80FD4F0B';
wwv_flow_imp.g_varchar2_table(80) := '04E30974FA7C886798577FC1B7BE0FDBB46952C576DD7327FAB76E516CC3CACF7D1EE6CAC27CC125C321ACFFD7EF2BD65DDDD484A5DFFD81549F484F0FD6DF700D620A8F723C151568763961E57B0052C78995EB438001401FE3C0564816102F00F60683';
wwv_flow_imp.g_varchar2_table(81) := '4829B4C35AE9C0F9DFFEBED4F5FF53F104B6DC710B86F7ED51D43AEFBA1B0B2AB9F6E18714CB774E9C84558FFE18E27D005947321CC1BA4F5C815028386613C44C00311590EF01C81A21D6AB270106003D8D06DB224DE0A83F80D3D1A862FD750B1662FE';
wwv_flow_imp.g_varchar2_table(82) := 'F537C1ECF54A6BA378CB7DEBEDB76068EF6EC536ACBAEE86AC57FDD3DA21B13AE0BA87BFA178BA63C204ACFEF1CFD4561BD65A5D6EE7A5801D5FBA1A278F1D55FC7CB3CB85097C0F20375F7EAAAC041800CA6A38D9995C04C4F3FF43A33E84332C0034F3';
wwv_flow_imp.g_varchar2_table(83) := '9DEFC1D48F5C0693E42F8E5DF7DC85FEAD9B15BBB9E2B357C3E270E6C2A0FA997828888D3F505E80A8AAB109CBBE4B552766000020004944415427F71180E844C7035F47D786F58AFDA9775462F22B1B21A9769A2750A08C051800CA7870D9356D028954';
wwv_flow_imp.g_varchar2_table(84) := '0A620740F1DF631D62FEF8E2CF5C8D896F7A8BB6020B78D6C16F3E88A3195E025CFCA18FC059A0B9F8819EE3D8F12BE595F626CF998BF95F7FA080BDD75674FFAF7E815D19DAC91501B539F2ACF217600028FF31660F550462C9643A00283DFF37C38495';
wwv_flow_imp.g_varchar2_table(85) := '5FBB17CE79F3A55B1E79E4BB38F2EC9F15DB31FDFC3598BC7C6541DA7962C37A7466081F2DAB5663C68D5F2948DDD914EA5BF712367DFB612463633FD27159AD98C19D01B321E5B9652AC00050A603CB6E691708C4E3E818F5297E402C01BCFA7B8FA2A2';
wwv_flow_imp.g_varchar2_table(86) := 'A1417BA1053A73E077BFC1CE9F3FA658BAB7BE1E625DFE421CBB7EFE187C1996035E78E965A87BFF870A51755665C6FAFAF0E2755F40221C1EF37376B305B3AABD59EE8F9855137832054A428001A02486898D2CA4C070348A6E7F40B10A4F6D1D96DEF7';
wwv_flow_imp.g_varchar2_table(87) := '90D42580CF342EB46B27D6DE751B520AEBDD8BF316BFE7BD70B6B6E595CC7FB8033BFFA0BC14B0D966C3EAAFDD077BFBCCBCD69B4B61A9580C2F7CF263882A2C092C96029E55E585859B02E4C2CBCF9491000340190D26BB929BC0C957A6002A7DBA61D9';
wwv_flow_imp.g_varchar2_table(88) := '72CCFEC27530EB6027B9E4F03076DCFF750C1EDC9F21B0D462C1E557E68631C6A7C4DBFFBB7EF61FF09F3AA55866757333967EEB11B933005ED5BACDD77D11C35D9D63B6577CF18B47009512A72BE66D70581005C621C000300E3C7EB43C04C4FC7F1102';
wwv_flow_imp.g_varchar2_table(89) := '948E59EF793FA616687DFD5C04FB7FFF3FD8F5B37FCFF8D17C6E077CF4D93FE37886F5F5C5F67AF33EF0214CF9F04773E94E413E73E81B0FA07BED8B63962DDEE96876BB5065AB2848DD2C9402A522C000502A23C576164CA0CBE7C7482CA658FE922F7C';
wwv_flow_imp.g_varchar2_table(90) := '093517BFA160F5675B70ACB7171BEEBE0DE181818C1F9DBEEA3C4C5EB53ADBE25F73FE89B52FA273FDBA8C65D8AAABB1FAE1EFC1525D3DAEBAF2F9E1FEDFFC0ABB7FF1F8982F768A591D621A609DA3329F55B22C0A949C000340C90D191B9C4F81502281';
wwv_flow_imp.g_varchar2_table(91) := 'E3FE208289B862B1ABEFFF261C33E53FDB7E7503FB7FF75BECFAF97FA852342E5A8CE637BC31EBC581C46DFFEE679F416FA65FFEA276930973DFF701345C7AB96A5B8A79827FF3266C79F841C4145E04ACB1DBD1E4748AE6F3A080610518000C3BF4ECB8';
wwv_flow_imp.g_varchar2_table(92) := '10F0C56210DB0047155EAA4BCF00F8E14F51316992AEC0128383D87CD76DF01D3FA6DA2E776D2DDACE5F0397C61703C50B7F475E7A21E333FF3395BA1B1AB0E21BDF81A9525FBFA6E3274F62C30DD720E41B7B7687DB6A458BC7CD170155AF1E9E50CE02';
wwv_flow_imp.g_varchar2_table(93) := '0C00E53CBAEC9BAAC0E948341D00920AAB005455556189B8BD3D61826A59C53E61F8CF4F61738695F9CE6E4FCDE4C998D83E13AEC646D826D4C0F2CA6A78895010D1D3A7E1EFE9C1E0C18338DDDFA7A92BE2CDFF733FF379545D74B1A6F38B7992D83761';
wwv_flow_imp.g_varchar2_table(94) := 'E3A73F0EDFE9A131AB155301DBBC6E8819013C286054010600A38E3CFB9D16109B00F504C7DE3846FC797DD354CCBDFB5E5D3DDF3E337462BA5BEF2F1EC7BE3FFC4FD147D3643261F63FBF0B8D577E42376FFE9F8DB0E5739FC4E9BEB1C38CB8B3D35EE5';
wwv_flow_imp.g_varchar2_table(95) := '85D81C8807058C2AC00060D49167BFD3027DA110FA43632F1823FEBC71E62CCCFAEAED723701CA3056A968149D8FFD14479E7CA2A8233A75E52ACCBAFE2B8045BF5FA0DBAFB91AA714360532C18459551ED83915B0A8D70D2BD397000380BEC683AD29B2';
wwv_flow_imp.g_varchar2_table(96) := '404F2088530A7BC78BA6B42E5B81D6CF5F03B3C753E49669AF2E158DA1E3D1EFA3FBB9BF68FF50AE679A4C685CB214B36FFC0A4C365BAEA514E573BBBE7203FA0F1E50AC6B6695170E0680A28C052BD1A70003803EC785AD2A92C0B140004311E56D8067';
wwv_flow_imp.g_varchar2_table(97) := 'BFF5ED68F8C86530BBDD456A516ED5883B01BDBFF935F6FFCF6F904A26722B44E553964A07DADFF12E347DE852C0ACFFD7E7F7DD751B7A32CC6268F77AE0B45A0B62C54229500A020C00A5304A6C63C104D4D60098FBEEF7A2E1A3FFA2EB5BDDAFC639FD';
wwv_flow_imp.g_varchar2_table(98) := 'DC5FB1FBB19F2232329C5733475D3DE67DE432545F78515ECB2D64611D0FDD87AE756B15AB98EE71C353C1C5800A39062C5BDF020C00FA1E1FB6AEC00287477DF0C795D700D0CB0637D9308885827A9FF85F1C79F61924A2CA2B1C6A29D3E6F1A2E5820B';
wwv_flow_imp.g_varchar2_table(99) := 'D1F8FE0FC15255A5E523BA39A7EBFBDF41C75F9E516CCF34B70B626B601E1430AA00038051479EFD4E0B1C18194538A17CCB7CC9559F46CDDBFEB924B562DD5D38F1E41338BE613D22913092B1185219FA2A3A69B25860B656C039B1060D0B17A3FE9FDE';
wwv_flow_imp.g_varchar2_table(100) := '0C5BEBF492ECFFB11F3D8A034F29BF1CD9E47262A2DD5E927D63A329900F0106807C28B28C9215D83F3C8A488667E6CBBE782DAA2EBAA464FB976E780A081FEEC0F0F6AD183ED281A83F80583088906F14E68A0AD81D4ED85C4E54B8DCA86E9B819A652B';
wwv_flow_imp.g_varchar2_table(101) := '606B9AAADBE97D5A07E3C47FFE0C7B7EFBDF8AA74F713A50A7B3058CB4F68DE751201F020C00F9506419252BA0760760E54DB7C0BD6265C9F62F63C353E2277F79764DF46AE077BFC5CE0CCB25D73B2AD37B02F0A080510518008C3AF2EC775A402D00AC';
wwv_flow_imp.g_varchar2_table(102) := 'BAF54EB8969C4BAD121418FCD393D8F5F86388070263B6BEB6B2120D4E0680121C5A36394F020C0079826431A527207E001F54790760F5D71F8063CEDCD2EB1C5B8CE1179EC78E7F7B1431FFD8FB0188E7FFE23D001E1430AA00038051479EFD4EAFFE7F';
wwv_flow_imp.g_varchar2_table(103) := '40E51D8035DFFC0EEC25FA129CD18738D471081BEFB913B1D1D13129C48E805319008C7E9918BAFF0C00861E7E63775E4B00B8F0911FA2624A83B1A14AB4F7E1EE6E6CB8E316C44647C6ECC1049B0DCD6E5789F68ECDA6C0F8051800C66FC8124A54404B';
wwv_flow_imp.g_varchar2_table(104) := '00B8F847FF0E8BCEB6022E51EEA2373B363080755FB91ED1E1B11745AAAAA8486F09CC83024615600030EAC8B3DFAA8F00CC66332EFCE14F619938915A2528101F19C1BAEBBE8888C296C0DE8A0AB4320094E0C8B2C9F9126000C89724CB293901B53B00';
wwv_flow_imp.g_varchar2_table(105) := '968A0AAC79E447B0F20E40C98DAD6870321CC6BA2F5D8DD0C0C098ED17CB008BE5807950C0A8020C00461D79F65BFD0E80B502173CF243586B6BA9558202896010EBAFFB224203FD8A0140DC0128E3A5104A70D4D8E4620A300014539B75E94A207D0760';
wwv_flow_imp.g_varchar2_table(106) := '64141185E5714D26132E128F0078074057E3A6B531F1E161ACBFE11A8487867807402B1ACF3394000380A1869B9D3D5B406D21A08B7EF4EF7C0450A2974DB4AF0F1B6EBE51716744BE0350A203CB66E74D8001206F942CA81405D402C085DF7F14150D8D';
wwv_flow_imp.g_varchar2_table(107) := 'A5D835C3B73972EC28D6DFF655C569809C0560F84BC4F0000C0086BF048C0D2056020C65D8216FCD37BE0DFBF43663239568EFFD3BB663CBC30F21E61B7B2120B115B0D8129807058C2AC00060D49167BFD3026A0160F5D7EE8363DE7C6A95A0C0F0F3CF';
wwv_flow_imp.g_varchar2_table(108) := '61C78F7F8898DF3F66EB6BEC364C75310094E0D0B2C979126000C813248B294D01B500B0EAABB7C3B574596976CEE0AD1E7CEA096CFBD1A38A0ADC0BC0E01708BB0F06005E0486163834EA43301E5734587EED8DF0AEB9C0D046A5DAF9FEDFFE3776FDE7';
wwv_flow_imp.g_varchar2_table(109) := 'CF18004A7500D9EE820B3000149C9815E859E0F0A80FFE0C0160E9E7BE80EA37BE49CF5D60DB14047A7FFE1FD8FBBBDF2AFA4CB2DBD1C8CD8078FD18588001C0C083CFAE039D3E3F466331458A733EF1494C7CFB3B49558202C7FEED8738F0E4FF536C79';
wwv_flow_imp.g_varchar2_table(110) := 'BDA312931D8E12EC199B4C81FC083000E4C791A594A840B73F80E16854B1F50B3FFC51D47DF0C325DA3B6337BBEB7BDF46C75F9F554468703A505B59696C24F6DED0020C00861E7E76BE2710C4A948441162DE3BDF8329577E9C50252870E8817BD1BD61';
wwv_flow_imp.g_varchar2_table(111) := '9D62CBC50C0031138007058C2AC00060D49167BFD302FDA130FA4221458D996F7C139A2EFF18CCDC34A6E4AE987D77DC8A9E5D3B14DBDDEA76C36BAB28B97EB1C114C897000340BE24594E490A0C4622381E082AB67DDA394BD0F6A51B60F6784AB27F46';
wwv_flow_imp.g_varchar2_table(112) := '6EF4CE1BAFC5C0E10E4582195E0F5C56AB9189D877830B300018FC02307AF747A25174F9038A0C93EAEAB1F0C18761F67A8D4E555AFD4FA5B0E5739FC4E9FEB17702149D99E9F5C261B59456BFD85A0AE4518001208F982CAAF404FCB1388EF87CE9AD81';
wwv_flow_imp.g_varchar2_table(113) := 'C73ADC763B963EF223586B6A4AAF73066E71D21FC0C62F7C1AFE91913115C416C0B3AABCB05B18000C7C9918BEEB0C0086BF048C0D20F601E818F121A910016C6633567EF707B03534181BAAC47A1FEDEAC4C6DBBE8A7060EC65802D261366567921C697';
wwv_flow_imp.g_varchar2_table(114) := '07058C2AC00060D49167BFD30203A1304E647809509CB3F2B6BBE03E6709C54A48C0F7FC73D8F6E8238886C38AADE634C0121A5036B520020C00056165A1A52020960016EB004493C98CCD3DE7D39FC3C437BFB514BAC436BE2230F0CBC7B1FBBF7FAD78';
wwv_flow_imp.g_varchar2_table(115) := '67479C267EFD37B99CF0547026002F1C630A30001873DC0DDF6B5F2C967EF92F99527AFAFF0FA2B9EFFB00A6BCFF4330D9ED86772B1580CE6F3C80236B5F547CB7E34C3FC4A38016B71BEE0ACE062895B1653BF327C000903F4B96542202A3D1187A8241';
wwv_flow_imp.g_varchar2_table(116) := 'D55FFE67BAD3BC6215667CEE0B9C0A5822E32B9AB9FBA6EBD177E8A0A6165B4D664C753BE1E59D004D5E3CA97C041800CA672CD9130D02E2B67FA72F80782AF36DFF57175535A106E77EE3DB304F98A0A1069E225B20954C62C3C72E87DF37AAB9291566';
wwv_flow_imp.g_varchar2_table(117) := '339A5D2EDE09D02CC613CB418001A01C46917DD024207EF91F0B882F7FF5DBFEAF2ED061B361E5F71E85A5B656533D3C49AE406264042F5DFD294483CA0B3C8DD542F138609ADBC57702E40E1F6B2FA200034011B159953C0131DF5F7CF9ABBDF037560B';
wwv_flow_imp.g_varchar2_table(118) := 'C5AFC3D5DFFD01AC65361530951441280553994D858B7677E3A5AFDC804444790680D295285E0C145B04F37180BCBFABACB978020C00C5B3664D920482F1447ADBDF6C6EFBBFBAA9E297E1CA9B6F8363E932493DC86FB5E13DBBD1FBBFBFC7D091C34898';
wwv_flow_imp.g_varchar2_table(119) := 'CC98D4DA8AA6F77D00F699B3F25B91A4D27C7FFB2B36FDE0FB4866D8E53153D3ACE2C5408F9BCB044B1A3F565B3C010680E259B3260902A3B118C48E7FB9FCF23FD35C334C38F7339F45D59B4A7F2A6068F72E6CB8F356C4CF9AFA58E97261D92D77C03E';
wwv_flow_imp.g_varchar2_table(120) := '7B8E8451CA6F95A71EFF1976FCE17F904A24722E988F0372A6E3074B488001A084068B4DCD4E40EB3C7FB552C5B2B1F3DEF55ED47FF472984A7CF3984377DD8EEE1DDBC6EC72FB256F44F3673F0F53892F8F7BEC817B7120C336C06AE37DE6CFB94E8056';
wwv_flow_imp.g_varchar2_table(121) := '299E57AA020C00A53A726C77468140FA6D7F3F121A5EF813CFC0C56DDF58865F8C2D4B9761FAE7AF85D95BC2BB022693D8F8B1CB30EAF38D69573B6B36E65DF765584BFC65C703D77E01C7BABB14AF8F0AA713F16050758D005180B813D0CAC701FCD7A6';
wwv_flow_imp.g_varchar2_table(122) := '4C051800CA74608DDC2D71DBBF3710444465853F61E4A8AC44C3E225489E1E42D7C1034829040697DD8EE5DFF95758EAEA4A9636158D61D3555760D43FF6FAF8952E37967FFD01D89A9B4BB68F499F0FDBAFFE148614FA683299D0BC78099CC938BA3A3A';
wwv_flow_imp.g_varchar2_table(123) := '100A28EF04790641AC13D0ECE68A81257B51B0E18A020C00BC38CA4A40BCF0D7EDF76B7AE66F7338D0BEE45CB8EAEA11F7FBB07FC3060447C7DE3D2EFD22E0AD77C251C27B02A422516CFAE49518F58F7D07C06AAFC479F73F04DBB49692BD26825B3661';
wwv_flow_imp.g_varchar2_table(124) := 'DB43F723A4F002A0C7E546DBC517C36EAD80EFE4491CDEBC09110DB305C4E3003145D059E28F804A7660D9F08208300014849585CA1010CBFB1EF50735BDED6FB7DB316BD579709CD9E63799C4E1AD5B71EA68B762D3975EF13154BFFBBD32BA96973A8D';
wwv_flow_imp.g_varchar2_table(125) := '1000FA7FFA6FD8F3C41F159778AE6F6844F38A95308B173B00848687B1EF8517108B45558DC59D80560F43802A144F281901068092192A3634938098E77F3C7DDB5FFDCD6F87D389B6152BE13A6B65BFFEC347D0A5F0829CA87BD6EA3568FCF4E76076BB';
wwv_flow_imp.g_varchar2_table(126) := '4B72308C1000F6DF700D8E1F39A2383E6D73E761D2ECD9AFF9F380B813B0758BA6C70176B325BD8110F70E28C9BF026CF459020C00BC244A5E209BE57D6D4E27662D5B01E7C49AD7F5DB3F741A7B9EFB8BA2C7246F15163CF870C9BE0750EE0120150A61';
wwv_flow_imp.g_varchar2_table(127) := 'D355576234A4BC02E0C2F356C33179F2EBC77E600087366D4254E3E300B18190C36A29F9BF3BEC80B10518008C3DFE25DFFB6CE6F9578A67FE2BCF837342F598FD8E4663D8F3D49388C66363FEB978FE7BEE9DF7C03E775E49BA957B0088EED98D7577DE';
wwv_flow_imp.g_varchar2_table(128) := '8658223EE6F8D83C5E2C3CEF3C585CAE31FF5C3C0E38F0D28B884422AAE32B1E07B4785C5C2C48558A27E859800140CFA3C3B665141053FD8EFAB52DEF6B773831F3BCD570567915CB4C265338F2FC73181C1A1AF31CF18FFEA28F5F85096F7F47498E4C';
wwv_flow_imp.g_varchar2_table(129) := '5907801430FC9BFFC2965FFE022985097E350D4D98B174294C197EB9FB0787D0B97533820A53255F3DF095160B1A9D7C1C50927F19D8E8B40003002F84921410B7FD8F689CE76F77B9D2B7FD1D35EABBF9F5EFDA852E856D64C57B63ED17BF0153AFFA0C';
wwv_flow_imp.g_varchar2_table(130) := '4C8ECA92732BEB00904CA1EBAE5B7178D74EC5F9FD53E72F40C3CC99AAE3161C1CC401F13820A86D8A609BD70D11067850A0D40418004A6DC4D85E6473DBDFE172BDFCC25FF5D8B7FDCFE60CF4F561CFFAF54829BC4C3871D2242CFCFA8325B933603907';
wwv_flow_imp.g_varchar2_table(131) := '8054388CED9FFE3806157EB98B699CB3CE5F038FC6458E4223A338F8E2F3086B781CC0AD84F98F52A90A300094EAC819B4DD59CDF3172FFC9DBF06CE2CDEDA4F44A2D8FECCD3882BFCC32FE683AFBAF7415494E0C639E51C00A25D9D587FE3B5882AACE6';
wwv_flow_imp.g_varchar2_table(132) := '5869B562DE9BDE026BA55DF3DF9CC0D0E9F43A01218575135E5D90981D30D5EDE43B019A7579A21E041800F4300A6C8326816CDEF67778BC98B962252A7358BA77EF73CFC1373438669BC46380959FFF225C97FC93A636EBE9A4B20D002960E4FFFE884D';
wwv_flow_imp.g_varchar2_table(133) := '3FF9912277F5841ACCBAF04220CBAD8FC5E380439B3721AC61C54071976186D7C3C7017ABAE8D9968C020C00BC404A42209248A45FF80B6AD8E1CDE5F160FAF215705655E5D4B7EE6DDBD0D7A93C977CC15BDF8EFA4F7E26A7B2657EA86C03403289630F';
wwv_flow_imp.g_varchar2_table(134) := 'DE8B031B3728F24E9D390B0DF3E603AF2C0094CD380487477068DD4B088742AA1F1333459A5D4ED8F94E80AA154F902FC000207F0CD80215811480C3A33E88B7FED50EBBD389D9E75F884AB753ED54C53F1FEAEEC6E12D5B9054789D6CEAACD99871FD4D';
wwv_flow_imp.g_varchar2_table(135) := 'B04C9A94731D323E58AE01403CFFDF75F5A73070FAF4D8776DCC66CC5EB90ADE31E6FF6B1D87E0F0303A366D42C837AAFA91AA8A0A34BB5D309B72481BAAA5F3040AE44F8001207F962CA90002E2CBFF782080A188FA52AD2E8F17ED2B56C29EC36DFF57';
wwv_flow_imp.g_varchar2_table(136) := '373D34741A075E7C1E1185C0E1B05AB1F4F6BB619FBFA0003D2E5C91E51A00A2FBF761F36D372BDE1DB2DA6C98FF4F6F86DD6E1B176E78E8340E6EDD8CD0A87A08A8B6D9D2218011605CE4FC70810518000A0CCCE2C727D01F0AA34FCBAD578F076DCB57';
wwv_flow_imp.g_varchar2_table(137) := '669CE7AFB525E28BB263D3460C0DF48FFD8B12C0E2F77F10132FBD5C6B91BA38AF2C03400A1878EC27D8F3C73F286EFD5C5D3D01ED175FF2F7F5FFC7331801712760DD5A4D8F03C41A0193B278E9703CEDE26729908B0003402E6AFC4C51044E47A238AA';
wwv_flow_imp.g_varchar2_table(138) := 'E1E5AB4AB71B732EBA04365B457EDA9502FAF6ED43F7FEBD8AE54D9B3317D3AFFB322C1327E6A7CE2294528E0120158960D7173F8B81932715055BDA67A27E41FEEED68829820736AC434461CBE1330D11BFFEC55D007137800705F428C000A0C751619B';
wwv_flow_imp.g_varchar2_table(139) := '205EFA3B38E2537C0E7F86C8E174A17DF5F97078F2BB418F78F16BD75F9E511C0997CD86736FBD03B6F90B4B66B4CA310044F7EDC5BADB6E462C991C731CCC162B16AC5A85CABABABC8E93981D7070F3664402FE8CE58A69A3626680582B800705F426C0';
wwv_flow_imp.g_varchar2_table(140) := '00A0B711617BD2AFDEF5048218545984C562B562E6B2E5F04E99927735B12CF0DE3FFF0901853B1062CAD7C2F7BE1F133F7A45DEEB2E548165170092290C3DF6136CFBE31F1457FFF34E9A84D9ABCF87A9006FE50FF7F5E1D0BA7548A6C60E1F67C691EF';
wwv_flow_imp.g_varchar2_table(141) := '0314EA8A66B9E315600018AF203F9F77015F2C862E7F40714FF733158A2FFF0953A7E6BDFE3305F6EFD983AE03FB15CB9F3A670E665C7753C93C0628B700206EFFEFBFF60BE8E93BA138462DF316A07E96FAF2BFB95E44A7BABAD25B09AB1DE22E80CB6A';
wwv_flow_imp.g_varchar2_table(142) := '553B8D7F4E81A20A300014959B956911383432AA3ADFBF71F61C34CD999BD3BC6E2D6D10E7444646B1EBB9BF22A1B0BB5CA5CD8EE5B7DC0EDB82D2780C506E0120B2770F36DF710B420A6B4388CD9BE65E72091C39AE07A1E53A49A580A33B77A0EF7047';
wwv_flow_imp.g_varchar2_table(143) := 'C6D3AB6C364C733961E2D4402DAC3CA748020C0045826635DA0486A35174FB336FC23269F214B4AE5C05B3B9C093AC52C09EBF3E0BFFF0F0988D17B59FF3DEF7A3E6B27FD1D639C967955500482671F2B19F626786DBFF35132761C69A353015F8F97B32';
wwv_flow_imp.g_varchar2_table(144) := '91C0A18D1B317CA237E3084F75395163D7BE14B1E4CB85D51B408001C000835C2A5D4CA4523838328AA8C20B5DA21F5687130BD7AC414516EBFB8FA7FFFDFBF7A36BEF1EC5225AE7CC43CBB53794C4A240E5140052E108F6DD780D7A7B7A14C7A67DF112';
wwv_flow_imp.g_varchar2_table(145) := 'D44C6F1DCFF06BFE6C3818C2EE679E4622C36255E245C0D9555E2E10A4599527165A8001A0D0C22C5FB3C0C97018BDC1CCCBAD362F588829EDED9ACB1CEF89E9AD61D7AD43341A19B328AFD38985D77F1995E79C3BDEAA0AFEF9720A00D1BD7BB029C3ED';
wwv_flow_imp.g_varchar2_table(146) := '7FB3D58A456F7A336C95C5DBB6B97FDF3E74ED539E3A2A06986B0314FC326705590830006481C5530B27104E2470C4E7579CCE256AAE74BA31FFE28B6119E78A6ED9F442CC06E8DCB00EA74E8CFDA2991926CC7FCB5B51F7A9CF6653AC9473CB260088DB';
wwv_flow_imp.g_varchar2_table(147) := 'FF3FFB77ECFAE31F145F14AD99548B196B2E40311FB9276209ECF8F3538885C38AE32BEE02B4735AA094EB9F95BE5E80018057852E044E044318C8F00FA76864FBF295A8696A2C7A7B873A8FE0D0B66D8AF536CF9E8DB61B6E86A5A6A6E86DCBA6C27209';
wwv_flow_imp.g_varchar2_table(148) := '00A950087B6EBC167DBD196EFF2F5C889A19C5BB5374661C060E77A073C78E8CC332D9E140BDA3787726B2B94678AEB10418008C35DEBAEDED81915188BB004A87A77A0266E76939D76C11A28120B63FFD1452E295EF310E97D38525D7DD00FB92A5D916';
wwv_flow_imp.g_varchar2_table(149) := '5DD4F3CB250044F6ECC6BADB6F415C61FEBDDDE1C4FCD5E7C33ACE3D2172199C64348A036BD76254613B6951A6DB6A459B84B6E5D21F7EA6BC051800CA7B7C4BA2776215B77DC3238A8BB988B7B8679FBB14DE02CEF9CF0425BEF70FBDF83C4E2B2C372B';
wwv_flow_imp.g_varchar2_table(150) := '6603CCBBE8124CBEFA1AC0A2DF15DF52B138367DE20A8CFA7D6376D76AAFC479F73F04DBB416DD5E37A9781C033FF91176FDE949C536D6363763FAD265D2FA307CF4280E6CDEA458BF581D70BAC703BB8EAF156978ACB8A8020C0045E5666563098C44C5';
wwv_flow_imp.g_varchar2_table(151) := 'C23FCA4BAA3AAA2660FEF9E7C35CC467FF67B7536C11DCB165B3624899505B874537DF0A6B4B71DE3ACFE54A4A45A3D874D595251D0012FDFDD876EDE7319CE17151FBF215A8696ACA85282F9F894763D8FDE73F21A2B092A5786FA4313D25907B04E405';
wwv_flow_imp.g_varchar2_table(152) := '9C85E42CC00090331D3F980F017153BD3718C4A9F0D86FD98B3AA64C6F43F3E2C5F9A82EE732C43FEABBFEFC34A291B15FF0127701967EE852547DE82339D751E80F96C32380A1DFFE1ADBFEF371A414A298589C69CE2597C0E674169A53B17CF1A8E8F8';
wwv_flow_imp.g_varchar2_table(153) := '964DE83D7A4CF19C09AF6C172CAD91AC98020018007819481510B7FFBB7C01041556DB135FAC33962E474D73E196FCD50A7078FD7A9CCAF0E259D3F436CCBCFD6E98BD5EAD4516F5BC520F00C94000BB6FB9090347BB15DDA6B4B662EAE225457DFB7FAC';
wwv_flow_imp.g_varchar2_table(154) := 'C6F87A8E63DF860D8A778CC46380D9D55528F0525645BDBE5859E909300094DE9895558B03F1380E8FFA157FD1D92C16CCB9E48DA8CCF36E7FB9200EF7F6E2E0C60D48292C5464B7D9B0F8CA4FC0F396B7E5527CC13F53EA0120F8B7E7B0F1BB0F23AEF0';
wwv_flow_imp.g_varchar2_table(155) := '32A6009C7FD1C570E96036463C1CC18EA79F425C616120F1C53FB7BA1AD642AF6659F0AB8A1594B2000340298F5E19B45D6DE9DF9ADA5AB489657F2B2AA4F7361E8BE1F0860D181EE8576C8BD87CA6EDB6BB60B2C96FEFD98D2CE500900A06D1F5E0D771';
wwv_flow_imp.g_varchar2_table(156) := '78E74E457BD7841ACCBBF862DDFCAADEF3ECB3F08F8CBD8CB4E844BBD70BA7D522FDBA66038C2BC00060DCB1D745CFC5B3FF9E6050B12D4DB3E7A271F66C4027BF94868EF7E0D0C6F58AEDAD7438B1ECDA1B6097F816BA52E34A390084376DC0C607EE55';
wwv_flow_imp.g_varchar2_table(157) := '5C26DA2CDEAC3F6709264E9BA68BEB5A34E2C8A68D38794CF93D80368F07EE0AEE10A89B0133604318000C38E87AEA725F2884FE90F2CA693356ACC4C4C6E22FFEA364944824B0F34F4F219AE12DF479E7ADC694EBBF52D09D0A7319C3520D00A9701827';
wwv_flow_imp.g_varchar2_table(158) := '7EF03DEC7DE179C56E7B264EC2ECD5AB219600D6CBD1B36F1F8E67581A789ADB856A1B6702E865BC8CD80E0600238EBA8EFA7C3C10C4A0C27429F126D79CD56BE0ADABD5518B81FE4387D0B54BF956F484AA6A2CF8F2CDB089ED8A7574946A00881ED88F';
wwv_flow_imp.g_varchar2_table(159) := 'ADB7DD0C7F868D76DACE5D8A493AFAF52F86BDEFE04174EFDEA57805705F001DFDE530685318000C3AF07AE9B6D8FA57BC0730D62116009A77E1C5704DA8D64B73D3ED88C7E2D8F7CC9F110C293FBA58F8D6B7A1EE93FADA1FA05403407ADDFF3FFC4E71';
wwv_flow_imp.g_varchar2_table(160) := 'DD7F87CB8539175E848A226EFCA3E5821CECEA44C7D6AD8AA7D65556628AD3A1A5289E438182083000148495856A15E8F4F9311A8B290680056FF82738743003E0EC069ED8B307470FEC57EC66FDE4C99873CB1DB036CA5B90E6ECC695620088F7F660D7';
wwv_flow_imp.g_varchar2_table(161) := '3D7762B0AF4FD1BA75C122D4B5CFD07AC915EDBCE19E5E1CD8B04EB13EB110D05497AB68ED614514385B800180D7845481C3A33EC55BBB668B050BDFFC16D875F6CB4E80454747B1E7A5971055B80B20767D5B2C1606FAC087A4FABEBAF2520C00A3FFFB';
wwv_flow_imp.g_varchar2_table(162) := '7B6CFA8F9F28CEA7B756D8B0F8CD6F85C5A69F67FF67CCFD0303E8D8BC091185F745BC151598EA72C26AD6EFF2D1BAB978D99082083000148495856A1110AB008A0020D60218EB305B2BB0E82D6F854D8753EA447B4FEC3F80A37B772B76B5A1791AE6DC';
wwv_flow_imp.g_varchar2_table(163) := 'FF4D982AED5A380A7E4EA9058084F8027DE83E1C3BDCA16833A5753A9ACF39A7E076B954101C1C44E7F6ED8A53015D562B9A5C4E545A381530175F7E66FC020C00E3376409390A2453291CF6F911540800569B0D0BDEFC56D8743A552A1A8E60FB934F28';
wwv_flow_imp.g_varchar2_table(164) := 'EE1268355B70EE6597C3F3EEF7E52894DF8F955A0010BFFEB73CF653241416FEB1D91D9873FEF9A8ACD2E7CA8BE1D151746DDB8A91C1C13107527CF18B3B004E1DCD5CC8EF15C7D2F42EC000A0F7112AE3F6957A0010F7A58F6CDE8493C78E2AFF426D6C';
wwv_flow_imp.g_varchar2_table(165) := 'C4EC5BEE8465F264E923594A0120DE731C7BEFBB070319965E9ED2D28AE6254BA4BB2A3520118BA163ED5A0C0F9E1AF3148B0295659300001C7E49444154C984568F1BE24E000F0AC810600090A1CE3AD302251F0000048647B0EFB9BF20A1B03CB0D964';
wwv_flow_imp.g_varchar2_table(166) := 'C28277BC13B5575E257DD44B29000CFEE271ECF8CDAF91547CFA0FCCBFE042B8264D92EEAAD480643C81436B5FC4F0A9B10380D8155004002E06A4DB212CFB86310094FD10EBB783E51000C4DDE9C32FFC0D830AFFC80BFDEAAA6A2CBEE36EE95B05974A';
wwv_flow_imp.g_varchar2_table(167) := '00881D3A881D0FDE8B61855BE7C2B4B6B109ADCB96414C15D5EBC100A0D79161BBCE083000F05A9026500E0140E0F97B7AB06783F2F2C0269830EFE24B30F90B5F92662D2A2E8500908A4631F0931FA6B75E563AC4463AF32EB808AE4913A57AAA55CE00';
wwv_flow_imp.g_varchar2_table(168) := 'A026C43F972DC000207B040C5C7FB9048094B8D5BB71034EF79D501C4D47450596DDF135D8E6CE9336E2A51000C23B7760DB7D5F434069754800DE9A89E9857F74B3EB8FC288320048BBD459B1460106008D503C2DFF02E51200844C70E02476BFF87C86';
wwv_flow_imp.g_varchar2_table(169) := '27D6C0CC254BD07CEB5DF987D458A2DE0380D8F1EFE8F7BE854319EEA658AC1598BD6A15DCB5FA5A1E7AAC216000D07861F23469020C00D2E85971390500A452E8DAB205FD47BB95EF0258AD5872C34D702C5F2965F0F51E0042EBD762F3C30F219261CD';
wwv_flow_imp.g_varchar2_table(170) := 'FFA6B6196858B448EF3FFED3E3CB0020E53267A5590830006481C553F32B50560140AC0E180C61DF5F9E45381A51846A6E6FC7CCFBBE29657B633D0780E4C8080EDD7367C6457F2AEC9598BFE602D8BC9EFC5E88052A8D01A040B02C366F020C0079A364';
wwv_flow_imp.g_varchar2_table(171) := '41D90A945B0010FD3FB56F1F0E67D802564CFD5AF1B9CFC3F5C63765CB35EEF3F51C00FC7F79061B1EF91E52A9A4623FDB162FC1A4E9ADE3762856010C00C592663DB90A3000E42AC7CF8D5BA01C0340221AC5BEE79F47607444D1A7BEAE1EF3BFF57D98';
wwv_flow_imp.g_varchar2_table(172) := '1C95E336CCA600BD0600B1E4EF817BEE40EFF1E38ADDF1565563CE256FD0FD8B7FAFEE000340365727CF9521C00020439D75A605CA3100887E8D9EE8C3FE756B91527825504C635BF6D1CBE17DDF078B7A25E835000CFDF7AFB0E357BF505E4CC96CC69C';
wwv_flow_imp.g_varchar2_table(173) := '95ABE0D6C16A8AD90C180340365A3C57860003800C75D659D60140BC107874EB169CE8567E217082D389C5DFF8362C93A714ED6AD0630088751CC2D67BEE822FC31D93C94D53D1BC7C7949BCF8C73B0045BB9C59511E041800F280C822721328D73B0042';
wwv_flow_imp.g_varchar2_table(174) := '23EC0F62EFB34F2396488C8923EE02B4CC5F88B6BBEE014CE27F15FED05B00480582E87CE01E1CD9BD4BB1F362BBDF05175D0C9BC75D78A03CD7C03B007906657179176000C83B290BD42A50CE014018F4EDDC89EE8E438A1C6285C0E59FF8243C6F7F87';
wwv_flow_imp.g_varchar2_table(175) := '56B2719DA7B700206EFD6FFFD52F914C8E1D9244675B162C407DFBCC71F55BD687190064C9B35EAD020C005AA5785EDE05CA3D00244361EC79F179047D3E45BB2AF128E0EB0FA0625A4BDE7DCF2E504F0120BA6F2F763C702F4632DCFAF7385D9875C91B';
wwv_flow_imp.g_varchar2_table(176) := '60B15514DCA61015300014429565E6538001209F9A2C2B2B81720F0002E37477373AB66CC9B8ABDD8C050B31EDD63B61AA28EC179D5E02402A1CC6C1BB6EC5B1030732DC1D01662D5B8EAAA953B3BAA6F4743203809E46836D194B800180D78534012304';
wwv_flow_imp.g_varchar2_table(177) := '80542C8EAECD9B3070A257D159EC0B7FCE1557A2FA9DEF2DE83437BD0480C15F3E8E6DBFF935C4CB924AC7E4C646342F5B0193B938EF4714E22F010340215459663E051800F2A9C9B2B2123042001020A73A3B7178DBD68C36368B152BBF7E3F6C336765';
wwv_flow_imp.g_varchar2_table(178) := '6598CDC97A0800E1DDBBB0E3A1FBE0CBF05844F469C6C2459838634636DDD3DDB90C00BA1B1236E82C0106005E12D2040C13008E1DC3E14D1B559D9BE7CE43FB576F87C9E9543D37971364078054288CFDB7DE849ECE23AACD2FB555FFC6EA100380EA30';
wwv_flow_imp.g_varchar2_table(179) := 'F304C9020C009207C0C8D5977B0048A6809E7D7B71E2C07EA432DCEE3E730D984D262CBEFC5F50F32EF12820FFB7BE650780819FFD14BB7FFFFB8CEF439CB13099CD98D23E134D73E696EC6300060023FFEB561A7D6700288D712ACB5696730088279238';
wwv_flow_imp.g_varchar2_table(180) := 'B6633B06BA3AB31A3B87D58A655FBB0FB659B3B3FA9C9693650680C8DE3DD878CF9D8884C35A9AFAF773EADADAD13C770E2C057E4132AB46693C99014023144F9326C000208D9E15976B0088C7E2E8D8B80123FD7D390D72D3BCF998F9E5AFC2ECC9EFAE';
wwv_flow_imp.g_varchar2_table(181) := '77B202402A14C2AE1BAFC5406F4F4E1E9EC993D17EEE3254D86D397D5ED687180064C9B35EAD020C005AA5785EDE05CA3100044E0FE3F0964D088D8E8ECB6BC1073F8CFA0F5E9AD76D83A50480640A3D3FF921F63FF984C2CE08DA989CDE2AB42D5B0E67';
wwv_flow_imp.g_varchar2_table(182) := '9557DB0774701603800E06814DC828C000C00B449A40B90500DFE0103A366D4034181CB7A9981AB8F4DA1BE039FF82719775A600190160F4E9A7B0F5C73F443C1E1F773F6C0E27669CBB149EBADA7197558C0218008AA1CC3AC623C000301E3D7E765C02';
wwv_flow_imp.g_varchar2_table(183) := 'E514004E1D3B8E235B3723A5B0F67F2E50951E2F967EF96654CE9B9FCBC75FF799620780C8C103D874D76D0887427969BF28C46CB162FAD26598D8D890B7320B55100340A164596EBE041800F225C972B216288700205EEE1F38B01FDDFBF721954CAA1A';
wwv_flow_imp.g_varchar2_table(184) := '8877FB6BEC765498CD082512188946337EA6AEA515736FB809D68646D5B2D54E286600480C0F63E74DD763F0E440C666594D664CAAB4239248E0B48AC5998284E1D4B9F3503F7316CC3A5E28880140ED8AE49FCB166000903D0206AEBFD403403216C7D1';
wwv_flow_imp.g_varchar2_table(185) := 'BD7BD17FA423E3AA76AFFEE2AAADACC414A723FDFF8A25933838E2433C953938B4AD5E83699FFAECB85F0A2C560010F3FD0FDE77378E65D8E54FF45F84A0E91E372A2D96F434C9FE7018FD21EDB304A6CC6847E3DC79B0582DBAFC5BC400A0CB6161A35E';
wwv_flow_imp.g_varchar2_table(186) := '25C000C0CB419A40290780482882EE1DDB705AE39BED628EFF549713D5B6D7BEC92EEE001CF50733CE8D17BF78E7BDF703A8FFF0A53059AD398F575102402281DEFFF831F63EF1FF54DBD9E276A3EAAC8D7E86A3511C0B0421AE0D2D47D59406B42D5D86';
wwv_flow_imp.g_varchar2_table(187) := '8A8ADC5DB4D493CB390C00B9A8F133C514600028A636EB7A8D40A90680A0CF8FCE8DEBE11F19D134A236B3194D2E273C0A73D9FB82A1F4AFDF4C8719262CBBF67A78D65CA8A9CEB14E2A78004801237F7D069B1FF91E522A7735C49D908657EE849CDDD6';
wwv_flow_imp.g_varchar2_table(188) := 'D1680CDD8180E610E09E5083D625E7EA6E86000340CE972A3F58240106802241B39AD70B946200183D791207D7AF472296F9D9FD99DEDA2D16B4BA5D10FFAD7488DFBA9D3E3F7CB158C6CBC4E1F5E2DCEB6F42E58285395D4E850E00E17D7BB1E1EEDB11';
wwv_flow_imp.g_varchar2_table(189) := '8B4432B6CF69B16046951799D63A14EF0474FA028824139AFA6A737B3063D12278EAEB359D5F8C9318008AA1CC3AC623C000301E3D7E765C02A516004EF5F4A273D34624357E29895FFCD3DC2E88297D6A473C99C4A1511FA22A2F124E689A8A45377D15';
wwv_flow_imp.g_varchar2_table(190) := 'D6C626B5225FF7E7850C0089D3A7B1F9CBD7C2373898B15DE2A5BF568F0B4E0D8F3284456F208811956074A642734505DACE5D8A9A067DCC106000C8FA12E5078A2CC00050647056F70F81520900E271F4898307707CEF1E4D6BFA8B1E56D96CE92F7FF5';
wwv_flow_imp.g_varchar2_table(191) := 'AFFE7F789C8E44713CA8FEFC5B6C933BE3EA2FC2ECCD6E519C42058064308883F7DF83E32A2FFD899E8ADBFEE2F6BFD6435C23C70341887703B4BD1500B42E5888BAF676AD5514EC3C068082D1B2E03C093000E40992C5642F500A012021DEF4DFB71703';
wwv_flow_imp.g_varchar2_table(192) := '1D873475507CE14F763850E7D0FE25F7EA820742619CD0306F7EEE3BDF8329975E06D3592F15666A642A1AC5A6ABAEC4A8DF37E669567B25CEBBFF21D8A6B568EAAB384994D9F3F3C7B0FF89FF55FDCC44BB3DFD2E442EC7C970182782216D21C064C2E4';
wwv_flow_imp.g_varchar2_table(193) := '9656342D5A0C8BC469820C00B98C343F534C010680626AB3AED708E83D00C4A3311CD9B615A77B8E6B1A39717BBBDE51999ED79EEB214CBAFD018CAADCF636C184791FFC10EADFFD3E9834FEA24EC5E2D8F8892BE0CB5300106BFC0FFCE177D8FDDFFFA5';
wwv_flow_imp.g_varchar2_table(194) := '7A67C46DB562BAD793D51D91B30DC58C89E38190EAB4C9339F9B34B51953179F039BA419020C00B9FE2DE0E78A25C000502C69D6F33A013D0780B0CF8F831BD6695ED35F7CF98B697EDEB3A6B5E532ECF1540A074746D3EB04A81DADABCFC7B44B2F87B5';
wwv_flow_imp.g_varchar2_table(195) := '7E8AEABE01A9781C6BAFF82842E1B1972AAEB05762D543DF82AD49E5FD82641262A19FCE1FFF005DEBD7AB351176B378EEEFCEF822A46A21AF9CE08FC5D38F04B4BE1CE8AAAA42FB8A55B0BB5D5AABC8DB790C0079A364410512600028102C8B5517D06B';
wwv_flow_imp.g_varchar2_table(196) := '0018ED1FC0919DDB11F18D7DABFCEC9E895FB753DD2E88E97EF93AC4179D981990D470D3DBEEF160FA5BDE06574B2BEC531A5031A106A9C43FC2837807513C3FB778ABF0D70FBC4BB144F112DD8A071E46656D2DC4FB02AF79E69E88233E3A8A485F2F46';
wwv_flow_imp.g_varchar2_table(197) := '3A0EE1E8737F45646458B5BBE24E8558ECC79DC75FE1E2BA39E2F323A0717F814A970BAD4B97C13B71A26A7BF3790203403E355956210418000AA1CA323509E82D00882FBC61F1A6FFF66D8845B4AD4837C166C364A723AF5FFE67F0862291F4A238391D';
wwv_flow_imp.g_varchar2_table(198) := '67CF3CD0B8B0CEDFEB1AEFE781F4EDFEF1BC0F91A9DF89540AC702018C44334F9D3C534645850DD3D23304A68CEB31443663C100908D16CF9521C00020439D75A605F41400C4977FDFC18338AAE14DF633C3275E6A6B74390BFA85D2E5175F72DAD61CD0';
wwv_flow_imp.g_varchar2_table(199) := 'DB6525563D1433210A7988C701832AEB0E9CA9DF643663DADCF9A89BD95ED0313B531F034021479E65E7438001201F8A2C232701BD04003107FFE8B66D38D9DDA5A91FE9CD685C2E4CB0BF76595F4D1FCEF2A4F42F5D110234CE85CFB2F8829D2ED64068';
wwv_flow_imp.g_varchar2_table(200) := '763961CDE36311A5C68AFD03FA43DA6608984C664C6C6D45EBFC053017780F010680825D5E2C384F020C0079826431D90BE8210044E3091CDDBC09835AD7F48709CD6E677A9E7FB10EB1208EF8A5ABB65260B1DAA3568F58E4A7C5ED4A6FF653AC438480';
wwv_flow_imp.g_varchar2_table(201) := '3E0DD327FF7EF7665A0B5AE62F80B580218E01A058A3CF7A72156000C8558E9F1BB780EC0010F6075E7ED35FE39AFE62453FF136BB4BC32A76E3C639AB00B15B9E581F5FEB33EF7CD7AFB53CF14E8498EB2F363F2AF6215E0A3CEA0FA8AEA678A65DCEEA';
wwv_flow_imp.g_varchar2_table(202) := '6ACC5A751E6C8E977767CCF7C100906F5196976F0106807C8BB23CCD023203C0C8C95338B26D0BA27EBFA6F68A2D6B9B5D2E380A7CDB385363849778DE2D7EED8A47037A3AC434C8DA4A7B7A0D04195FFE672CC26237C26048F3DD125BA503B356AE82B3';
wwv_flow_imp.g_varchar2_table(203) := '6642DE391900F24ECA02F32CC00090675016A75D40560018EAEB43E7962D886B7CD3DF2B9E676B5CD35F7BEF733F534C113C110C229448689824987B3D5A3F29A641D63B1C799DEAA7B5EEB1CE13EB2788D9135A1F99586C76CC58BA14D593278FA7DAD7';
wwv_flow_imp.g_varchar2_table(204) := '7D960120AF9C2CAC00020C0005406591DA04640480BE8E0E1CDDB55375E5BA333DA8ABAC4CAFEE27F357AD92A6F8B52B6E7B87E3897418103BE8893B0385BA37206EEA8B97FAC4DD10B1B88FC36A85D36A49FF6FBD1DE9591DC1100654B6593ED36ED1B7';
wwv_flow_imp.g_varchar2_table(205) := 'E6C5E7A0BE753AF2F5F48201406F5705DB73B6000300AF096902C50C00C944023DBB76A1B7F308A0E1F6B978DE2F36AD116BFA17FF6976764322DE0F10AB078A2FFF33FF797517455FC48242A3D118C4DA0299028298DA286EE38B5FD1C9579D280C4408';
wwv_flow_imp.g_varchar2_table(206) := 'B29A4DE9DD0DC57FF4188A5E2D279A3F148EA027BD8780B658D4307316A6CC9E036B1E1EF5300064771DF3ECE20B300014DF9C35BE2250AC00108F447078FB760C6B5CD35F7CB9353A9D4599E657CC8B41CC2610AB0B8A3B07631DE20B7D4E95B72853F7';
wwv_flow_imp.g_varchar2_table(207) := '8AD9EFF42E8B81A0A6551545BB26B5B460DA8285B056548CAB990C00E3E2E3878B20C0005004645631B640310240301842E7C6F5F00F0D691A06BBD9925EBC46E6CB7E9A1A9AC349E2EE80584237A8B084AE0800ED5E8F2E6FE9E7D0DDD77C24144FA0CB';
wwv_flow_imp.g_varchar2_table(208) := 'EFD73C43C03D7122DA96AF44658EBB3A8ACA1900C63B6AFC7CA10518000A2DCCF215050A1900C40D5FFFA95338BC7E3D22D188A651108BD788296CF95CD35F53C5453A496D0D7D1100DA3C6E8879FCE578887724C4CA8A4A7740CEEEB3C3ED45F3E245A8';
wwv_flow_imp.g_varchar2_table(209) := 'AEABCB8983012027367EA888020C0045C46655AF15285400482653E83F7A14C777ED4052E30A7AE24D7F31C7BF9C0FA3070031B66A7741CE1E7FB3DD8EA699B3503FBD0D664B760B1B310094F3DFA6F2E81B0340798C6349F6424B0058F496B7697E214B';
wwv_flow_imp.g_varchar2_table(210) := 'BCB4E61F3E8DA33B77203038A8C944BCDC265EF69BE22CCC62309A1A51A49318005E861621402C1824A6096A7B3510F0D4D6A161DE7C78264C8045E35BA1F1581C1D6B5FC2C8E0A93147D88C971796CAE74E8945BA94584D9908300094C940966237D402';
wwv_flow_imp.g_varchar2_table(211) := '80C564C6A277BC03152AB7A44539C19151F41F3C8053C78F6545D1E074A40380110E0680D78EB25850692014D6FC72A0C96AC5A4C626D4B7CF84D3E3519D2E180E067178DD3AF815B64D660030C2DF3A7DF7910140DFE353D6AD530B00622FF919CB96C3';
wwv_flow_imp.g_varchar2_table(212) := '5B5DF5F294B357E6B6C5120984231184C462388140FABF83A74E22A171CEB74015EBD48BE7FDE2D6BF510E0680D78FF4682C96BE1B90CDCA8A56A7139555D5707AABE0743B516977C061B7C35A617DF91AB55890B25A71BAB313470F1C402C3EF696C50C';
wwv_flow_imp.g_varchar2_table(213) := '0046F99BA7DF7E3200E8776CCABE656A014000984D6654565821969A31994C482493100140CC7B179FCFE5705AAC687039A4ACE99F4B7BF3F5190680B125C5624A3D81975756CCF6104F03C475693599D277AAC41452B12E830814E1583CE3DD0506806C';
wwv_flow_imp.g_varchar2_table(214) := 'B5797EBE051800F22DCAF2340B6809009A0BD378A28C9DEA3436ADE0A7310028138B1902DDFE404E2120D7816300C8558E9FCB97000340BE24594ED602C50C00E21F5BB1AA9FD8B046EF2BD8650DA9F1030C0099A1C42FF7BE5018A722919CEF2E691C8A';
wwv_flow_imp.g_varchar2_table(215) := 'F4690C00D968F1DC42083000144295656A121077F03B467D0826E29ACECFF524BBC58226A7D3F06F5B8B072687477DE9FD03C63AC48E7ED33DEEB25C04299B6B67381A4DEF23104926B3F958D6E70A6F310B40ECA7C083023204180064A8B3CEB480F842';
wwv_flow_imp.g_varchar2_table(216) := '3A34325AB0DBAE67A6F8E975331F19978108007E8500E0B0885510DDB06739DF5D463F0A5DA778862F66090C86239A670964DB2697D59ADE62DA46EF6CE9787E9E041800F204C962721310CF5DC52FAE7C1EE20D7FB1A98D916FF72B798AE57047A263BF';
wwv_flow_imp.g_varchar2_table(217) := '955E2316BD713A55A7B7E573ACF45E96D81449040161164FE5F78E408DDDF68AB7C68505F48EC5F6959C000340C90D59793558FCC37A341018F73357F14FA8B8D52F96F39D60B319FE36B6D2552236C611DE671FE279F40CAF876E0A70E2B189B013D306';
wwv_flow_imp.g_varchar2_table(218) := 'E349B1B7E2F80E71BD4EF7780CFF586A7C8AFCF478051800C62BC8CF8F5B406C532BEE02887F6463AFDE8356A164B309E9E95662CD7EF1A52F9EA18ADBA9E2FFE6A12E20AC7DB1787A4DFC443295FED217774CB8229DBA9DF8E28F2612F0C7E2E94757C2';
wwv_flow_imp.g_varchar2_table(219) := '50DC25108F0CD42E5DB1944585C99CF61621D56B33CE1A14EAB23C43860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A5080';
wwv_flow_imp.g_varchar2_table(220) := '0214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC00020790058';
wwv_flow_imp.g_varchar2_table(221) := '3D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A50408600';
wwv_flow_imp.g_varchar2_table(222) := '03800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A5080';
wwv_flow_imp.g_varchar2_table(223) := '0214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC00020790058';
wwv_flow_imp.g_varchar2_table(224) := '3D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A50408600';
wwv_flow_imp.g_varchar2_table(225) := '03800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A5080';
wwv_flow_imp.g_varchar2_table(226) := '0214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC00020790058';
wwv_flow_imp.g_varchar2_table(227) := '3D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A50408600';
wwv_flow_imp.g_varchar2_table(228) := '03800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A5080';
wwv_flow_imp.g_varchar2_table(229) := '0214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC00020790058';
wwv_flow_imp.g_varchar2_table(230) := '3D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A50408600';
wwv_flow_imp.g_varchar2_table(231) := '03800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A5080';
wwv_flow_imp.g_varchar2_table(232) := '0214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC00020790058';
wwv_flow_imp.g_varchar2_table(233) := '3D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A50408600';
wwv_flow_imp.g_varchar2_table(234) := '03800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A5080';
wwv_flow_imp.g_varchar2_table(235) := '0214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC00020790058';
wwv_flow_imp.g_varchar2_table(236) := '3D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A50408600';
wwv_flow_imp.g_varchar2_table(237) := '03800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A5040860003800C75D649010A5080';
wwv_flow_imp.g_varchar2_table(238) := '0214902CC000207900583D052840010A5040860003800C75D649010A50800214902CC000207900583D052840010A504086C0FF075ABDE0F02ACAD9AE0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(108687518854143376541)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(108687520198395376542)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'15598548161604'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(108687520474933376543)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(108686426325897376293)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(108686426587512376294)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(108838193616791561201)
,p_short_name=>'VENDOR DETAILS REPORT'
,p_static_id=>'vendor-details-report'
,p_link=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>13
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(108841343209189927163)
,p_short_name=>'VENDOR DETAILS REPORT'
,p_static_id=>'vendor-details-report-2'
,p_link=>'f?p=&APP_ID.:15:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>15
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(108847946165356767195)
,p_short_name=>'Vendor Details Report'
,p_static_id=>'vendor-details-report-3'
,p_link=>'f?p=&APP_ID.:20:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>20
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(108767023807032580563)
,p_short_name=>'Vendor_location_details'
,p_static_id=>'vendor-location-details'
,p_link=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>7
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(108787765057098987752)
,p_short_name=>'Wok order report'
,p_static_id=>'wok-order-report'
,p_link=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>11
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(108784759251602946801)
,p_short_name=>'WORK_ORDER_DETAILS'
,p_static_id=>'work-order-details'
,p_link=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(108687493600540376520)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'24.1'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>wwv_flow_imp.id(108687492899613376519)
,p_default_page_template=>wwv_flow_imp.id(108686452912030376308)
,p_default_dialog_template=>wwv_flow_imp.id(108686447713868376305)
,p_error_template=>wwv_flow_imp.id(108686437729404376300)
,p_printer_friendly_template=>wwv_flow_imp.id(108686452912030376308)
,p_login_template=>wwv_flow_imp.id(108686437729404376300)
,p_default_button_template=>wwv_flow_imp.id(108687403324028376385)
,p_default_region_template=>wwv_flow_imp.id(108686529786571376346)
,p_default_chart_template=>wwv_flow_imp.id(108686529786571376346)
,p_default_form_template=>wwv_flow_imp.id(108686529786571376346)
,p_default_reportr_template=>wwv_flow_imp.id(108686529786571376346)
,p_default_wizard_template=>wwv_flow_imp.id(108686529786571376346)
,p_default_menur_template=>wwv_flow_imp.id(108686542162738376352)
,p_default_listr_template=>wwv_flow_imp.id(108686529786571376346)
,p_default_irr_template=>wwv_flow_imp.id(108686519945795376341)
,p_default_report_template=>wwv_flow_imp.id(108687368183618376365)
,p_default_label_template=>wwv_flow_imp.id(108687400821823376384)
,p_default_menu_template=>wwv_flow_imp.id(108687404966936376386)
,p_default_list_template=>wwv_flow_imp.id(108687384719158376374)
,p_default_top_nav_list_temp=>wwv_flow_imp.id(108687396536116376381)
,p_default_side_nav_list_temp=>wwv_flow_imp.id(108687391151053376378)
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>wwv_flow_imp.id(108686465806812376314)
,p_default_dialogr_template=>wwv_flow_imp.id(108686463002021376313)
,p_default_option_label=>wwv_flow_imp.id(108687400821823376384)
,p_default_required_label=>wwv_flow_imp.id(108687402181696376385)
,p_default_navbar_list_template=>wwv_flow_imp.id(108687390766716376378)
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/24.1/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4070917134413059350,2000,'universal-theme',8842)
,p_version_scn_master=>'UT_REFRESH_REQUIRED'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(108687492651223376519)
,p_theme_id=>42
,p_name=>'Redwood Light'
,p_static_id=>'redwood-light'
,p_css_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/oracle-fonts/oraclesans-apex#MIN#.css?v=#APEX_VERSION#',
'#THEME_FILES#css/Redwood#MIN#.css?v=#APEX_VERSION#'))
,p_is_public=>true
,p_is_accessible=>false
,p_theme_roller_input_file_urls=>'#THEME_FILES#less/theme/Redwood-Theme.less'
,p_theme_roller_output_file_url=>'#THEME_FILES#css/Redwood-Theme#MIN#.css?v=#APEX_VERSION#'
,p_theme_roller_read_only=>true
,p_reference_id=>wwv_imp_util.get_subscription_id(2596426436825065489,2010,'redwood-light',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(108687492899613376519)
,p_theme_id=>42
,p_name=>'Vita'
,p_static_id=>'vita'
,p_is_public=>true
,p_is_accessible=>true
,p_theme_roller_input_file_urls=>'#THEME_FILES#less/theme/Vita.less'
,p_theme_roller_output_file_url=>'#THEME_FILES#css/Vita#MIN#.css?v=#APEX_VERSION#'
,p_theme_roller_read_only=>true
,p_reference_id=>wwv_imp_util.get_subscription_id(2719875314571594493,2010,'vita',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(108687493056157376519)
,p_theme_id=>42
,p_name=>'Vita - Dark'
,p_static_id=>'vita-dark'
,p_is_public=>true
,p_is_accessible=>false
,p_theme_roller_input_file_urls=>'#THEME_FILES#less/theme/Vita-Dark.less'
,p_theme_roller_output_file_url=>'#THEME_FILES#css/Vita-Dark#MIN#.css?v=#APEX_VERSION#'
,p_theme_roller_read_only=>true
,p_reference_id=>wwv_imp_util.get_subscription_id(3543348412015319650,2010,'vita-dark',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(108687493232479376519)
,p_theme_id=>42
,p_name=>'Vita - Red'
,p_static_id=>'vita-red'
,p_is_public=>true
,p_is_accessible=>false
,p_theme_roller_input_file_urls=>'#THEME_FILES#less/theme/Vita-Red.less'
,p_theme_roller_output_file_url=>'#THEME_FILES#css/Vita-Red#MIN#.css?v=#APEX_VERSION#'
,p_theme_roller_read_only=>true
,p_reference_id=>wwv_imp_util.get_subscription_id(1938457712423918173,2010,'vita-red',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(108687493445745376519)
,p_theme_id=>42
,p_name=>'Vita - Slate'
,p_static_id=>'vita-slate'
,p_is_public=>true
,p_is_accessible=>false
,p_theme_roller_input_file_urls=>'#THEME_FILES#less/theme/Vita-Slate.less'
,p_theme_roller_output_file_url=>'#THEME_FILES#css/Vita-Slate#MIN#.css?v=#APEX_VERSION#'
,p_theme_roller_read_only=>true
,p_reference_id=>wwv_imp_util.get_subscription_id(3291983347983194966,2010,'vita-slate',8842,null,'universal-theme')
);
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687507047871376527)
,p_theme_id=>42
,p_name=>'BUTTON_SET'
,p_static_id=>'button-set'
,p_display_name=>'Button Set'
,p_display_sequence=>40
,p_template_types=>'BUTTON'
,p_help_text=>'Enables you to group many buttons together into a pill. You can use this option to specify where the button is within this set. Set the option to Default if this button is not part of a button set.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687402807761376385)
,p_theme_id=>42
,p_name=>'ICON_HOVER_ANIMATION'
,p_static_id=>'icon-hover-animation'
,p_display_name=>'Icon Hover Animation'
,p_display_sequence=>55
,p_template_types=>'BUTTON'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687404030413376386)
,p_theme_id=>42
,p_name=>'ICON_POSITION'
,p_static_id=>'icon-position'
,p_display_name=>'Icon Position'
,p_display_sequence=>50
,p_template_types=>'BUTTON'
,p_help_text=>'Sets the position of the icon relative to the label.'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687505232623376526)
,p_theme_id=>42
,p_name=>'SIZE'
,p_static_id=>'size'
,p_display_name=>'Size'
,p_display_sequence=>10
,p_template_types=>'BUTTON'
,p_help_text=>'Sets the size of the button.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687503600654376525)
,p_theme_id=>42
,p_name=>'SPACING_BOTTOM'
,p_static_id=>'spacing-bottom'
,p_display_name=>'Spacing Bottom'
,p_display_sequence=>100
,p_template_types=>'BUTTON'
,p_help_text=>'Controls the spacing to the bottom of the button.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687504032264376525)
,p_theme_id=>42
,p_name=>'SPACING_LEFT'
,p_static_id=>'spacing-left'
,p_display_name=>'Spacing Left'
,p_display_sequence=>70
,p_template_types=>'BUTTON'
,p_help_text=>'Controls the spacing to the left of the button.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687504486068376525)
,p_theme_id=>42
,p_name=>'SPACING_RIGHT'
,p_static_id=>'spacing-right'
,p_display_name=>'Spacing Right'
,p_display_sequence=>80
,p_template_types=>'BUTTON'
,p_help_text=>'Controls the spacing to the right of the button.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687504840592376526)
,p_theme_id=>42
,p_name=>'SPACING_TOP'
,p_static_id=>'spacing-top'
,p_display_name=>'Spacing Top'
,p_display_sequence=>90
,p_template_types=>'BUTTON'
,p_help_text=>'Controls the spacing to the top of the button.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687505647346376526)
,p_theme_id=>42
,p_name=>'STYLE'
,p_static_id=>'style'
,p_display_name=>'Style'
,p_display_sequence=>30
,p_template_types=>'BUTTON'
,p_help_text=>'Sets the style of the button. Use the "Simple" option for secondary actions or sets of buttons. Use the "Remove UI Decoration" option to make the button appear as text.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687503245612376525)
,p_theme_id=>42
,p_name=>'TYPE'
,p_static_id=>'type'
,p_display_name=>'Type'
,p_display_sequence=>20
,p_template_types=>'BUTTON'
,p_null_text=>'Normal'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687508450964376527)
,p_theme_id=>42
,p_name=>'WIDTH'
,p_static_id=>'width'
,p_display_name=>'Width'
,p_display_sequence=>60
,p_template_types=>'BUTTON'
,p_help_text=>'Sets the width of the button.'
,p_null_text=>'Auto - Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687495205791376521)
,p_theme_id=>42
,p_name=>'BOTTOM_MARGIN'
,p_static_id=>'bottom-margin'
,p_display_name=>'Bottom Margin'
,p_display_sequence=>220
,p_template_types=>'FIELD'
,p_help_text=>'Set the bottom margin for this field.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687512298058376529)
,p_theme_id=>42
,p_name=>'DISPLAY_TEXT_STYLE'
,p_static_id=>'display-text-style'
,p_display_name=>'Display Text Style'
,p_display_sequence=>400
,p_template_types=>'FIELD'
,p_help_text=>'Determines the display style for Display Only & Read Only display items.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687513298628376530)
,p_theme_id=>42
,p_name=>'ITEM_POST_TEXT'
,p_static_id=>'item-post-text'
,p_display_name=>'Item Post Text'
,p_display_sequence=>30
,p_template_types=>'FIELD'
,p_help_text=>'Adjust the display of the Item Post Text'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687513678280376530)
,p_theme_id=>42
,p_name=>'ITEM_PRE_TEXT'
,p_static_id=>'item-pre-text'
,p_display_name=>'Item Pre Text'
,p_display_sequence=>20
,p_template_types=>'FIELD'
,p_help_text=>'Adjust the display of the Item Pre Text'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687497298345376522)
,p_theme_id=>42
,p_name=>'LEFT_MARGIN'
,p_static_id=>'left-margin'
,p_display_name=>'Left Margin'
,p_display_sequence=>220
,p_template_types=>'FIELD'
,p_help_text=>'Set the left margin for this field.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687514018055376530)
,p_theme_id=>42
,p_name=>'RADIO_GROUP_DISPLAY'
,p_static_id=>'radio-group-display'
,p_display_name=>'Item Group Display'
,p_display_sequence=>300
,p_template_types=>'FIELD'
,p_help_text=>'Determines the display style for radio and check box items.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687401152200376384)
,p_theme_id=>42
,p_name=>'REQUIRED_INDICATOR'
,p_static_id=>'required-indicator'
,p_display_name=>'Required Indicator'
,p_display_sequence=>1
,p_template_types=>'FIELD'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687499252050376523)
,p_theme_id=>42
,p_name=>'RIGHT_MARGIN'
,p_static_id=>'right-margin'
,p_display_name=>'Right Margin'
,p_display_sequence=>230
,p_template_types=>'FIELD'
,p_help_text=>'Set the right margin for this field.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687512660968376530)
,p_theme_id=>42
,p_name=>'SIZE'
,p_static_id=>'size'
,p_display_name=>'Size'
,p_display_sequence=>10
,p_template_types=>'FIELD'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687501227924376524)
,p_theme_id=>42
,p_name=>'TOP_MARGIN'
,p_static_id=>'top-margin'
,p_display_name=>'Top Margin'
,p_display_sequence=>200
,p_template_types=>'FIELD'
,p_help_text=>'Set the top margin for this field.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687381667403376373)
,p_theme_id=>42
,p_name=>'ANIMATION'
,p_static_id=>'animation'
,p_display_name=>'Animation'
,p_display_sequence=>80
,p_template_types=>'LIST'
,p_help_text=>'Sets the hover and focus animation.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687377810589376371)
,p_theme_id=>42
,p_name=>'BADGE_SIZE'
,p_static_id=>'badge-size'
,p_display_name=>'Badge Size'
,p_display_sequence=>70
,p_template_types=>'LIST'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687379622918376372)
,p_theme_id=>42
,p_name=>'BODY_TEXT'
,p_static_id=>'body-text'
,p_display_name=>'Body Text'
,p_display_sequence=>40
,p_template_types=>'LIST'
,p_help_text=>'Determines the height of the card body.'
,p_null_text=>'Auto'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687391873995376379)
,p_theme_id=>42
,p_name=>'COLLAPSE_STYLE'
,p_static_id=>'collapse-style'
,p_display_name=>'Collapse Mode'
,p_display_sequence=>30
,p_template_types=>'LIST'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687398498465376382)
,p_theme_id=>42
,p_name=>'DESKTOP'
,p_static_id=>'desktop'
,p_display_name=>'Desktop'
,p_display_sequence=>90
,p_template_types=>'LIST'
,p_help_text=>'Determines the display for a desktop-sized screen'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687385859412376375)
,p_theme_id=>42
,p_name=>'DISPLAY_ICONS'
,p_static_id=>'display-icons'
,p_display_name=>'Display Icons'
,p_display_sequence=>30
,p_template_types=>'LIST'
,p_null_text=>'No Icons'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687383685385376374)
,p_theme_id=>42
,p_name=>'ICON_SHAPE'
,p_static_id=>'icon-shape'
,p_display_name=>'Icon Shape'
,p_display_sequence=>60
,p_template_types=>'LIST'
,p_help_text=>'Determines the shape of the icon.'
,p_null_text=>'Circle'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687382230535376373)
,p_theme_id=>42
,p_name=>'ICONS'
,p_static_id=>'icons'
,p_display_name=>'Icons'
,p_display_sequence=>20
,p_template_types=>'LIST'
,p_null_text=>'No Icons'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687399447628376383)
,p_theme_id=>42
,p_name=>'LABEL_DISPLAY'
,p_static_id=>'label-display'
,p_display_name=>'Label Display'
,p_display_sequence=>50
,p_template_types=>'LIST'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687375403562376370)
,p_theme_id=>42
,p_name=>'LAYOUT'
,p_static_id=>'layout'
,p_display_name=>'Layout'
,p_display_sequence=>30
,p_template_types=>'LIST'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687397819622376382)
,p_theme_id=>42
,p_name=>'MOBILE'
,p_static_id=>'mobile'
,p_display_name=>'Mobile'
,p_display_sequence=>100
,p_template_types=>'LIST'
,p_help_text=>'Determines the display for a mobile-sized screen'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687388011363376376)
,p_theme_id=>42
,p_name=>'SIZE'
,p_static_id=>'size'
,p_display_name=>'Size'
,p_display_sequence=>1
,p_template_types=>'LIST'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687376608214376370)
,p_theme_id=>42
,p_name=>'STYLE'
,p_static_id=>'style'
,p_display_name=>'Style'
,p_display_sequence=>10
,p_template_types=>'LIST'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687514891323376531)
,p_theme_id=>42
,p_name=>'CONTENT_PADDING'
,p_static_id=>'content-padding'
,p_display_name=>'Content Padding'
,p_display_sequence=>1
,p_template_types=>'PAGE'
,p_help_text=>'Sets the Content Body padding for the page.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686428346785376295)
,p_theme_id=>42
,p_name=>'DIALOG_SIZE'
,p_static_id=>'dialog-size'
,p_display_name=>'Size'
,p_display_sequence=>1
,p_template_types=>'PAGE'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686439209659376301)
,p_theme_id=>42
,p_name=>'PAGE_BACKGROUND'
,p_static_id=>'page-background'
,p_display_name=>'Page Background'
,p_display_sequence=>20
,p_template_types=>'PAGE'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686440030791376301)
,p_theme_id=>42
,p_name=>'PAGE_LAYOUT'
,p_static_id=>'page-layout'
,p_display_name=>'Page Layout'
,p_display_sequence=>10
,p_template_types=>'PAGE'
,p_null_text=>'Floating (Default)'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686429342240376296)
,p_theme_id=>42
,p_name=>'PAGE_POSITION'
,p_static_id=>'page-position'
,p_display_name=>'Position'
,p_display_sequence=>1
,p_template_types=>'PAGE'
,p_help_text=>'Sets the position of the page.'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686477647558376320)
,p_theme_id=>42
,p_name=>'ACCENT'
,p_static_id=>'accent'
,p_display_name=>'Accent'
,p_display_sequence=>30
,p_template_types=>'REGION'
,p_help_text=>'Set the Region''s accent. This accent corresponds to a Theme-Rollable color and sets the background of the Region''s Header.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686461563155376312)
,p_theme_id=>42
,p_name=>'ALERT_DISPLAY'
,p_static_id=>'alert-display'
,p_display_name=>'Alert Display'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_help_text=>'Sets the layout of the Alert Region.'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686461168362376312)
,p_theme_id=>42
,p_name=>'ALERT_ICONS'
,p_static_id=>'alert-icons'
,p_display_name=>'Alert Icons'
,p_display_sequence=>2
,p_template_types=>'REGION'
,p_help_text=>'Sets how icons are handled for the Alert Region.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686460592891376312)
,p_theme_id=>42
,p_name=>'ALERT_TITLE'
,p_static_id=>'alert-title'
,p_display_name=>'Alert Title'
,p_display_sequence=>40
,p_template_types=>'REGION'
,p_help_text=>'Determines how the title of the alert is displayed.'
,p_null_text=>'Visible - Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686460114363376311)
,p_theme_id=>42
,p_name=>'ALERT_TYPE'
,p_static_id=>'alert-type'
,p_display_name=>'Alert Type'
,p_display_sequence=>3
,p_template_types=>'REGION'
,p_help_text=>'Sets the type of alert which can be used to determine the icon, icon color, and the background color.'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686523208811376342)
,p_theme_id=>42
,p_name=>'ALIGNMENT'
,p_static_id=>'alignment'
,p_display_name=>'Alignment'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_help_text=>'This sets the vertical alignment of the region.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686481241404376322)
,p_theme_id=>42
,p_name=>'ANIMATION'
,p_static_id=>'animation'
,p_display_name=>'Animation'
,p_display_sequence=>10
,p_template_types=>'REGION'
,p_help_text=>'Sets the animation when navigating within the Carousel Region.'
,p_null_text=>'Fade'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686476406414376320)
,p_theme_id=>42
,p_name=>'BODY_HEIGHT'
,p_static_id=>'body-height'
,p_display_name=>'Body Height'
,p_display_sequence=>10
,p_template_types=>'REGION'
,p_help_text=>'Sets the Region Body height. You can also specify a custom height by modifying the Region''s CSS Classes and using the height helper classes "i-hXXX" where XXX is any increment of 10 from 100 to 800.'
,p_null_text=>'Auto - Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686479249038376321)
,p_theme_id=>42
,p_name=>'BODY_OVERFLOW'
,p_static_id=>'body-overflow'
,p_display_name=>'Body Overflow'
,p_display_sequence=>2
,p_template_types=>'REGION'
,p_help_text=>'Determines the scroll behavior when the region contents are larger than their container.'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686469212808376316)
,p_theme_id=>42
,p_name=>'BODY_PADDING'
,p_static_id=>'body-padding'
,p_display_name=>'Body Padding'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_help_text=>'Sets the Region Body padding for the region.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686495696753376329)
,p_theme_id=>42
,p_name=>'BODY_STYLE'
,p_static_id=>'body-style'
,p_display_name=>'Body Style'
,p_display_sequence=>20
,p_template_types=>'REGION'
,p_help_text=>'Controls the display of the region''s body container.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686517297401376340)
,p_theme_id=>42
,p_name=>'CALLOUT_POSITION'
,p_static_id=>'callout-position'
,p_display_name=>'Callout Position'
,p_display_sequence=>10
,p_template_types=>'REGION'
,p_help_text=>'Determines where the callout for the popup will be positioned relative to its parent.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686490273919376326)
,p_theme_id=>42
,p_name=>'COLLAPSIBLE_BUTTON_ICONS'
,p_static_id=>'collapsible-button-icons'
,p_display_name=>'Collapsible Button Icons'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_help_text=>'Determines which arrows to use to represent the icons for the collapse and expand button.'
,p_null_text=>'Arrows'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686489433514376326)
,p_theme_id=>42
,p_name=>'COLLAPSIBLE_ICON_POSITION'
,p_static_id=>'collapsible-icon-position'
,p_display_name=>'Collapsible Icon Position'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_help_text=>'Determines the position of the expand and collapse toggle for the region.'
,p_null_text=>'Start'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686489001962376326)
,p_theme_id=>42
,p_name=>'DEFAULT_STATE'
,p_static_id=>'default-state'
,p_display_name=>'Default State'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_help_text=>'Sets the default state of the region.'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686508366788376335)
,p_theme_id=>42
,p_name=>'DIALOG_SIZE'
,p_static_id=>'dialog-size'
,p_display_name=>'Size'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686498137880376330)
,p_theme_id=>42
,p_name=>'DISPLAY_ICON'
,p_static_id=>'display-icon'
,p_display_name=>'Display Icon'
,p_display_sequence=>50
,p_template_types=>'REGION'
,p_help_text=>'Display the Hero Region icon.'
,p_null_text=>'Yes (Default)'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686478893352376321)
,p_theme_id=>42
,p_name=>'HEADER'
,p_static_id=>'header'
,p_display_name=>'Header'
,p_display_sequence=>20
,p_template_types=>'REGION'
,p_help_text=>'Determines the display of the Region Header which also contains the Region Title.'
,p_null_text=>'Visible - Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686494893432376328)
,p_theme_id=>42
,p_name=>'HEADING_FONT'
,p_static_id=>'heading-font'
,p_display_name=>'Heading Font'
,p_display_sequence=>100
,p_template_types=>'REGION'
,p_help_text=>'Sets the font-family of the heading for this region.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687493877883376520)
,p_theme_id=>42
,p_name=>'HEADING_LEVEL'
,p_static_id=>'heading-level'
,p_display_name=>'Heading Level'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686549037722376355)
,p_theme_id=>42
,p_name=>'HIDE_STEPS_FOR'
,p_static_id=>'hide-steps-for'
,p_display_name=>'Hide Steps For'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686498914660376330)
,p_theme_id=>42
,p_name=>'ICON_SHAPE'
,p_static_id=>'icon-shape'
,p_display_name=>'Icon Shape'
,p_display_sequence=>60
,p_template_types=>'REGION'
,p_help_text=>'Determines the shape of the icon.'
,p_null_text=>'Rounded Corners'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686528459030376345)
,p_theme_id=>42
,p_name=>'ICON_SIZE'
,p_static_id=>'icon-size'
,p_display_name=>'Icon Size'
,p_display_sequence=>3
,p_template_types=>'REGION'
,p_null_text=>'Initial'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686500774189376331)
,p_theme_id=>42
,p_name=>'IMAGE_FILTER'
,p_static_id=>'image-filter'
,p_display_name=>'Filter'
,p_display_sequence=>40
,p_template_types=>'REGION'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686502365084376332)
,p_theme_id=>42
,p_name=>'IMAGE_RATIO'
,p_static_id=>'image-ratio'
,p_display_name=>'Ratio'
,p_display_sequence=>10
,p_template_types=>'REGION'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686503520490376333)
,p_theme_id=>42
,p_name=>'IMAGE_SCALE'
,p_static_id=>'image-scale'
,p_display_name=>'Scale'
,p_display_sequence=>20
,p_template_types=>'REGION'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686504544366376333)
,p_theme_id=>42
,p_name=>'IMAGE_SHAPE'
,p_static_id=>'image-shape'
,p_display_name=>'Shape'
,p_display_sequence=>30
,p_template_types=>'REGION'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687510828780376529)
,p_theme_id=>42
,p_name=>'ITEM_PADDING'
,p_static_id=>'item-padding'
,p_display_name=>'Item Spacing'
,p_display_sequence=>100
,p_template_types=>'REGION'
,p_help_text=>'Sets the padding around items within this region.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687510074022376528)
,p_theme_id=>42
,p_name=>'ITEM_SIZE'
,p_static_id=>'item-size'
,p_display_name=>'Item Size'
,p_display_sequence=>110
,p_template_types=>'REGION'
,p_help_text=>'Sets the size of the form items within this region.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687511670323376529)
,p_theme_id=>42
,p_name=>'ITEM_WIDTH'
,p_static_id=>'item-width'
,p_display_name=>'Item Width'
,p_display_sequence=>120
,p_template_types=>'REGION'
,p_help_text=>'Sets the width of the form items within this region.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687510488251376528)
,p_theme_id=>42
,p_name=>'LABEL_ALIGNMENT'
,p_static_id=>'label-alignment'
,p_display_name=>'Label Alignment'
,p_display_sequence=>130
,p_template_types=>'REGION'
,p_help_text=>'Set the label text alignment for items within this region.'
,p_null_text=>'Right'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687509636046376528)
,p_theme_id=>42
,p_name=>'LABEL_POSITION'
,p_static_id=>'label-position'
,p_display_name=>'Label Position'
,p_display_sequence=>140
,p_template_types=>'REGION'
,p_help_text=>'Sets the position of the label relative to the form item.'
,p_null_text=>'Inline - Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686540494495376351)
,p_theme_id=>42
,p_name=>'LAYOUT'
,p_static_id=>'layout'
,p_display_name=>'Layout'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686526323621376344)
,p_theme_id=>42
,p_name=>'LOGIN_HEADER'
,p_static_id=>'login-header'
,p_display_name=>'Login Header'
,p_display_sequence=>10
,p_template_types=>'REGION'
,p_help_text=>'Controls the display of the Login region header.'
,p_null_text=>'Icon and Title (Default)'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687495649334376521)
,p_theme_id=>42
,p_name=>'REGION_BOTTOM_MARGIN'
,p_static_id=>'region-bottom-margin'
,p_display_name=>'Bottom Margin'
,p_display_sequence=>210
,p_template_types=>'REGION'
,p_help_text=>'Set the bottom margin for this region.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687497650541376522)
,p_theme_id=>42
,p_name=>'REGION_LEFT_MARGIN'
,p_static_id=>'region-left-margin'
,p_display_name=>'Left Margin'
,p_display_sequence=>220
,p_template_types=>'REGION'
,p_help_text=>'Set the left margin for this region.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686513881051376338)
,p_theme_id=>42
,p_name=>'REGION_POSITION'
,p_static_id=>'region-position'
,p_display_name=>'Position'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_help_text=>'Sets the position of the region.'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687499695441376523)
,p_theme_id=>42
,p_name=>'REGION_RIGHT_MARGIN'
,p_static_id=>'region-right-margin'
,p_display_name=>'Right Margin'
,p_display_sequence=>230
,p_template_types=>'REGION'
,p_help_text=>'Set the right margin for this region.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686494017370376328)
,p_theme_id=>42
,p_name=>'REGION_TITLE'
,p_static_id=>'region-title'
,p_display_name=>'Region Title'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_help_text=>'Sets the source of the Title Bar region''s title.'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687501645790376524)
,p_theme_id=>42
,p_name=>'REGION_TOP_MARGIN'
,p_static_id=>'region-top-margin'
,p_display_name=>'Top Margin'
,p_display_sequence=>200
,p_template_types=>'REGION'
,p_help_text=>'Set the top margin for this region.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686529241159376345)
,p_theme_id=>42
,p_name=>'RESULT_APPEARANCE'
,p_static_id=>'result-appearance'
,p_display_name=>'Result Appearance'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687515210532376531)
,p_theme_id=>42
,p_name=>'SORT_ORDER_ALIGNMENT'
,p_static_id=>'sort-order-alignment'
,p_display_name=>'Sort Order Alignment'
,p_display_sequence=>145
,p_template_types=>'REGION'
,p_help_text=>'Sets the alignment of the sort order item.'
,p_null_text=>'Default (Start)'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686468882088376316)
,p_theme_id=>42
,p_name=>'STYLE'
,p_static_id=>'style'
,p_display_name=>'Style'
,p_display_sequence=>40
,p_template_types=>'REGION'
,p_help_text=>'Determines how the region is styled. Use the "Remove Borders" template option to remove the region''s borders and shadows.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686540810558376351)
,p_theme_id=>42
,p_name=>'TAB_STYLE'
,p_static_id=>'tab-style'
,p_display_name=>'Tab Style'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686541603082376351)
,p_theme_id=>42
,p_name=>'TABS_SIZE'
,p_static_id=>'tabs-size'
,p_display_name=>'Tabs Size'
,p_display_sequence=>1
,p_template_types=>'REGION'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686475699769376319)
,p_theme_id=>42
,p_name=>'TIMER'
,p_static_id=>'timer'
,p_display_name=>'Timer'
,p_display_sequence=>2
,p_template_types=>'REGION'
,p_help_text=>'Sets the timer for when to automatically navigate to the next region within the Carousel Region.'
,p_null_text=>'No Timer'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687368409355376366)
,p_theme_id=>42
,p_name=>'ALTERNATING_ROWS'
,p_static_id=>'alternating-rows'
,p_display_name=>'Alternating Rows'
,p_display_sequence=>10
,p_template_types=>'REPORT'
,p_help_text=>'Shades alternate rows in the report with slightly different background colors.'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686556265361376359)
,p_theme_id=>42
,p_name=>'ANIMATION'
,p_static_id=>'animation'
,p_display_name=>'Animation'
,p_display_sequence=>70
,p_template_types=>'REPORT'
,p_help_text=>'Sets the hover and focus animation.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686550266439376356)
,p_theme_id=>42
,p_name=>'BADGE_SIZE'
,p_static_id=>'badge-size'
,p_display_name=>'Badge Size'
,p_display_sequence=>10
,p_template_types=>'REPORT'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686554467961376358)
,p_theme_id=>42
,p_name=>'BODY_TEXT'
,p_static_id=>'body-text'
,p_display_name=>'Body Text'
,p_display_sequence=>40
,p_template_types=>'REPORT'
,p_help_text=>'Determines the height of the card body.'
,p_null_text=>'Auto'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687360854559376361)
,p_theme_id=>42
,p_name=>'COL_ACTIONS'
,p_static_id=>'col-actions'
,p_display_name=>'Actions'
,p_display_sequence=>150
,p_template_types=>'REPORT'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687361684121376362)
,p_theme_id=>42
,p_name=>'COL_CONTENT_DESCRIPTION'
,p_static_id=>'col-content-description'
,p_display_name=>'Description'
,p_display_sequence=>130
,p_template_types=>'REPORT'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687363422732376363)
,p_theme_id=>42
,p_name=>'COL_CONTENT_TITLE'
,p_static_id=>'col-content-title'
,p_display_name=>'Title'
,p_display_sequence=>120
,p_template_types=>'REPORT'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687362084368376362)
,p_theme_id=>42
,p_name=>'COL_ICON'
,p_static_id=>'col-icon'
,p_display_name=>'Icon'
,p_display_sequence=>110
,p_template_types=>'REPORT'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687362447746376362)
,p_theme_id=>42
,p_name=>'COL_MISC'
,p_static_id=>'col-misc'
,p_display_name=>'Misc'
,p_display_sequence=>140
,p_template_types=>'REPORT'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687362874890376362)
,p_theme_id=>42
,p_name=>'COL_SELECTION'
,p_static_id=>'col-selection'
,p_display_name=>'Selection'
,p_display_sequence=>100
,p_template_types=>'REPORT'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687359636777376361)
,p_theme_id=>42
,p_name=>'COMMENTS_STYLE'
,p_static_id=>'comments-style'
,p_display_name=>'Comments Style'
,p_display_sequence=>10
,p_template_types=>'REPORT'
,p_help_text=>'Determines the style in which comments are displayed.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687361251928376362)
,p_theme_id=>42
,p_name=>'CONTENT_ALIGNMENT'
,p_static_id=>'content-alignment'
,p_display_name=>'Content Alignment'
,p_display_sequence=>90
,p_template_types=>'REPORT'
,p_null_text=>'Center (Default)'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687364097654376363)
,p_theme_id=>42
,p_name=>'DISPLAY_ITEMS'
,p_static_id=>'display-items'
,p_display_name=>'Display Items'
,p_display_sequence=>20
,p_template_types=>'REPORT'
,p_null_text=>'Inline (Default)'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687364468027376363)
,p_theme_id=>42
,p_name=>'DISPLAY_LABELS'
,p_static_id=>'display-labels'
,p_display_name=>'Display Labels'
,p_display_sequence=>30
,p_template_types=>'REPORT'
,p_null_text=>'Inline (Default)'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686558445993376360)
,p_theme_id=>42
,p_name=>'ICON_SHAPE'
,p_static_id=>'icon-shape'
,p_display_name=>'Icon Shape'
,p_display_sequence=>60
,p_template_types=>'REPORT'
,p_help_text=>'Determines the shape of the icon.'
,p_null_text=>'Circle'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686557043854376359)
,p_theme_id=>42
,p_name=>'ICONS'
,p_static_id=>'icons'
,p_display_name=>'Icons'
,p_display_sequence=>20
,p_template_types=>'REPORT'
,p_help_text=>'Controls how to handle icons in the report.'
,p_null_text=>'No Icons'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687371446943376367)
,p_theme_id=>42
,p_name=>'LABEL_WIDTH'
,p_static_id=>'label-width'
,p_display_name=>'Label Width'
,p_display_sequence=>10
,p_template_types=>'REPORT'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686550654085376356)
,p_theme_id=>42
,p_name=>'LAYOUT'
,p_static_id=>'layout'
,p_display_name=>'Layout'
,p_display_sequence=>30
,p_template_types=>'REPORT'
,p_help_text=>'Determines the layout of Cards in the report.'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687515826516376531)
,p_theme_id=>42
,p_name=>'PAGINATION_DISPLAY'
,p_static_id=>'pagination-display'
,p_display_name=>'Pagination Display'
,p_display_sequence=>10
,p_template_types=>'REPORT'
,p_help_text=>'Controls the display of pagination for this region.'
,p_null_text=>'Default'
,p_is_advanced=>'Y'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687369432159376366)
,p_theme_id=>42
,p_name=>'REPORT_BORDER'
,p_static_id=>'report-border'
,p_display_name=>'Report Border'
,p_display_sequence=>30
,p_template_types=>'REPORT'
,p_help_text=>'Controls the display of the Report''s borders.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687369082246376366)
,p_theme_id=>42
,p_name=>'ROW_HIGHLIGHTING'
,p_static_id=>'row-highlighting'
,p_display_name=>'Row Highlighting'
,p_display_sequence=>20
,p_template_types=>'REPORT'
,p_help_text=>'Determines whether you want the row to be highlighted on hover.'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108687366612552376365)
,p_theme_id=>42
,p_name=>'SIZE'
,p_static_id=>'size'
,p_display_name=>'Size'
,p_display_sequence=>35
,p_template_types=>'REPORT'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
wwv_flow_imp_shared.create_template_opt_group(
 p_id=>wwv_flow_imp.id(108686552626692376357)
,p_theme_id=>42
,p_name=>'STYLE'
,p_static_id=>'style'
,p_display_name=>'Style'
,p_display_sequence=>10
,p_template_types=>'REPORT'
,p_help_text=>'Determines the overall style for the component.'
,p_null_text=>'Default'
,p_is_advanced=>'N'
);
end;
/
prompt --application/shared_components/user_interface/template_options
begin
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687507246855376527)
,p_theme_id=>42
,p_name=>'PILL'
,p_static_id=>'pill'
,p_display_name=>'Inner Button'
,p_display_sequence=>20
,p_css_classes=>'t-Button--pill'
,p_group_id=>wwv_flow_imp.id(108687507047871376527)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687507461127376527)
,p_theme_id=>42
,p_name=>'PILLEND'
,p_static_id=>'pillend'
,p_display_name=>'Last Button'
,p_display_sequence=>30
,p_css_classes=>'t-Button--pillEnd'
,p_group_id=>wwv_flow_imp.id(108687507047871376527)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687507659005376527)
,p_theme_id=>42
,p_name=>'PILLSTART'
,p_static_id=>'pillstart'
,p_display_name=>'First Button'
,p_display_sequence=>10
,p_css_classes=>'t-Button--pillStart'
,p_group_id=>wwv_flow_imp.id(108687507047871376527)
,p_template_types=>'BUTTON'
,p_help_text=>'Use this for the start of a pill button.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687505435031376526)
,p_theme_id=>42
,p_name=>'LARGE'
,p_static_id=>'large'
,p_display_name=>'Large'
,p_display_sequence=>30
,p_css_classes=>'t-Button--large'
,p_group_id=>wwv_flow_imp.id(108687505232623376526)
,p_template_types=>'BUTTON'
,p_help_text=>'A large button.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687508211882376527)
,p_theme_id=>42
,p_name=>'SMALL'
,p_static_id=>'small'
,p_display_name=>'Small'
,p_display_sequence=>20
,p_css_classes=>'t-Button--small'
,p_group_id=>wwv_flow_imp.id(108687505232623376526)
,p_template_types=>'BUTTON'
,p_help_text=>'A small button.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687509003262376528)
,p_theme_id=>42
,p_name=>'TINY'
,p_static_id=>'tiny'
,p_display_name=>'Tiny'
,p_display_sequence=>10
,p_css_classes=>'t-Button--tiny'
,p_group_id=>wwv_flow_imp.id(108687505232623376526)
,p_template_types=>'BUTTON'
,p_help_text=>'A very small button.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687503852480376525)
,p_theme_id=>42
,p_name=>'LARGEBOTTOMMARGIN'
,p_static_id=>'largebottommargin'
,p_display_name=>'Large'
,p_display_sequence=>20
,p_css_classes=>'t-Button--gapBottom'
,p_group_id=>wwv_flow_imp.id(108687503600654376525)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687506222217376526)
,p_theme_id=>42
,p_name=>'SMALLBOTTOMMARGIN'
,p_static_id=>'smallbottommargin'
,p_display_name=>'Small'
,p_display_sequence=>10
,p_css_classes=>'t-Button--padBottom'
,p_group_id=>wwv_flow_imp.id(108687503600654376525)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687504204675376525)
,p_theme_id=>42
,p_name=>'LARGELEFTMARGIN'
,p_static_id=>'largeleftmargin'
,p_display_name=>'Large'
,p_display_sequence=>20
,p_css_classes=>'t-Button--gapLeft'
,p_group_id=>wwv_flow_imp.id(108687504032264376525)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687506472509376526)
,p_theme_id=>42
,p_name=>'SMALLLEFTMARGIN'
,p_static_id=>'smallleftmargin'
,p_display_name=>'Small'
,p_display_sequence=>10
,p_css_classes=>'t-Button--padLeft'
,p_group_id=>wwv_flow_imp.id(108687504032264376525)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687504628924376526)
,p_theme_id=>42
,p_name=>'LARGERIGHTMARGIN'
,p_static_id=>'largerightmargin'
,p_display_name=>'Large'
,p_display_sequence=>20
,p_css_classes=>'t-Button--gapRight'
,p_group_id=>wwv_flow_imp.id(108687504486068376525)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687506627121376527)
,p_theme_id=>42
,p_name=>'SMALLRIGHTMARGIN'
,p_static_id=>'smallrightmargin'
,p_display_name=>'Small'
,p_display_sequence=>10
,p_css_classes=>'t-Button--padRight'
,p_group_id=>wwv_flow_imp.id(108687504486068376525)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687505008614376526)
,p_theme_id=>42
,p_name=>'LARGETOPMARGIN'
,p_static_id=>'largetopmargin'
,p_display_name=>'Large'
,p_display_sequence=>20
,p_css_classes=>'t-Button--gapTop'
,p_group_id=>wwv_flow_imp.id(108687504840592376526)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687506852843376527)
,p_theme_id=>42
,p_name=>'SMALLTOPMARGIN'
,p_static_id=>'smalltopmargin'
,p_display_name=>'Small'
,p_display_sequence=>10
,p_css_classes=>'t-Button--padTop'
,p_group_id=>wwv_flow_imp.id(108687504840592376526)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687505876784376526)
,p_theme_id=>42
,p_name=>'DISPLAY_AS_LINK'
,p_static_id=>'display-as-link'
,p_display_name=>'Display as Link'
,p_display_sequence=>30
,p_css_classes=>'t-Button--link'
,p_group_id=>wwv_flow_imp.id(108687505647346376526)
,p_template_types=>'BUTTON'
,p_help_text=>'This option makes the button appear as a text link.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687506055513376526)
,p_theme_id=>42
,p_name=>'NOUI'
,p_static_id=>'noui'
,p_display_name=>'Remove UI Decoration'
,p_display_sequence=>20
,p_css_classes=>'t-Button--noUI'
,p_group_id=>wwv_flow_imp.id(108687505647346376526)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687508040067376527)
,p_theme_id=>42
,p_name=>'SIMPLE'
,p_static_id=>'simple'
,p_display_name=>'Simple'
,p_display_sequence=>10
,p_css_classes=>'t-Button--simple'
,p_group_id=>wwv_flow_imp.id(108687505647346376526)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687503419415376525)
,p_theme_id=>42
,p_name=>'DANGER'
,p_static_id=>'danger'
,p_display_name=>'Danger'
,p_display_sequence=>30
,p_css_classes=>'t-Button--danger'
,p_group_id=>wwv_flow_imp.id(108687503245612376525)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687507807924376527)
,p_theme_id=>42
,p_name=>'PRIMARY'
,p_static_id=>'primary'
,p_display_name=>'Primary'
,p_display_sequence=>10
,p_css_classes=>'t-Button--primary'
,p_group_id=>wwv_flow_imp.id(108687503245612376525)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687508818381376528)
,p_theme_id=>42
,p_name=>'SUCCESS'
,p_static_id=>'success'
,p_display_name=>'Success'
,p_display_sequence=>40
,p_css_classes=>'t-Button--success'
,p_group_id=>wwv_flow_imp.id(108687503245612376525)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687509229939376528)
,p_theme_id=>42
,p_name=>'WARNING'
,p_static_id=>'warning'
,p_display_name=>'Warning'
,p_display_sequence=>20
,p_css_classes=>'t-Button--warning'
,p_group_id=>wwv_flow_imp.id(108687503245612376525)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687508685415376528)
,p_theme_id=>42
,p_name=>'STRETCH'
,p_static_id=>'stretch'
,p_display_name=>'Stretch'
,p_display_sequence=>10
,p_css_classes=>'t-Button--stretch'
,p_group_id=>wwv_flow_imp.id(108687508450964376527)
,p_template_types=>'BUTTON'
,p_help_text=>'Stretches button to fill container'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687514491854376530)
,p_theme_id=>42
,p_name=>'STRETCH_FORM_ITEM'
,p_static_id=>'stretch-form-item'
,p_display_name=>'Stretch Form Item'
,p_display_sequence=>10
,p_css_classes=>'t-Form-fieldContainer--stretchInputs'
,p_template_types=>'FIELD'
,p_help_text=>'Stretches the form item to fill its container.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687495452097376521)
,p_theme_id=>42
,p_name=>'FBM_LARGE'
,p_static_id=>'fbm-large'
,p_display_name=>'Large'
,p_display_sequence=>40
,p_css_classes=>'margin-bottom-lg'
,p_group_id=>wwv_flow_imp.id(108687495205791376521)
,p_template_types=>'FIELD'
,p_help_text=>'Adds a large bottom margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687496090610376521)
,p_theme_id=>42
,p_name=>'FBM_MEDIUM'
,p_static_id=>'fbm-medium'
,p_display_name=>'Medium'
,p_display_sequence=>30
,p_css_classes=>'margin-bottom-md'
,p_group_id=>wwv_flow_imp.id(108687495205791376521)
,p_template_types=>'FIELD'
,p_help_text=>'Adds a medium bottom margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687496407893376522)
,p_theme_id=>42
,p_name=>'FBM_NONE'
,p_static_id=>'fbm-none'
,p_display_name=>'None'
,p_display_sequence=>10
,p_css_classes=>'margin-bottom-none'
,p_group_id=>wwv_flow_imp.id(108687495205791376521)
,p_template_types=>'FIELD'
,p_help_text=>'Removes the bottom margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687496875357376522)
,p_theme_id=>42
,p_name=>'FBM_SMALL'
,p_static_id=>'fbm-small'
,p_display_name=>'Small'
,p_display_sequence=>20
,p_css_classes=>'margin-bottom-sm'
,p_group_id=>wwv_flow_imp.id(108687495205791376521)
,p_template_types=>'FIELD'
,p_help_text=>'Adds a small bottom margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687512496239376529)
,p_theme_id=>42
,p_name=>'DISPLAY_TEXT_STYLE_BOLD'
,p_static_id=>'display-text-style-bold'
,p_display_name=>'Bold'
,p_display_sequence=>10
,p_css_classes=>'t-Form-fieldContainer--boldDisplay'
,p_group_id=>wwv_flow_imp.id(108687512298058376529)
,p_template_types=>'FIELD'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687513083268376530)
,p_theme_id=>42
,p_name=>'DISPLAY_TEXT_STYLE_NORMAL'
,p_static_id=>'display-text-style-normal'
,p_display_name=>'Normal'
,p_display_sequence=>20
,p_css_classes=>'t-Form-fieldContainer--normalDisplay'
,p_group_id=>wwv_flow_imp.id(108687512298058376529)
,p_template_types=>'FIELD'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687513435720376530)
,p_theme_id=>42
,p_name=>'POST_TEXT_BLOCK'
,p_static_id=>'post-text-block'
,p_display_name=>'Display as Block'
,p_display_sequence=>10
,p_css_classes=>'t-Form-fieldContainer--postTextBlock'
,p_group_id=>wwv_flow_imp.id(108687513298628376530)
,p_template_types=>'FIELD'
,p_help_text=>'Displays the Item Post Text in a block style immediately after the item.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687513863115376530)
,p_theme_id=>42
,p_name=>'PRE_TEXT_BLOCK'
,p_static_id=>'pre-text-block'
,p_display_name=>'Display as Block'
,p_display_sequence=>10
,p_css_classes=>'t-Form-fieldContainer--preTextBlock'
,p_group_id=>wwv_flow_imp.id(108687513678280376530)
,p_template_types=>'FIELD'
,p_help_text=>'Displays the Item Pre Text in a block style immediately before the item.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687497400788376522)
,p_theme_id=>42
,p_name=>'FLM_LARGE'
,p_static_id=>'flm-large'
,p_display_name=>'Large'
,p_display_sequence=>40
,p_css_classes=>'margin-left-lg'
,p_group_id=>wwv_flow_imp.id(108687497298345376522)
,p_template_types=>'FIELD'
,p_help_text=>'Adds a large left margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687498076870376522)
,p_theme_id=>42
,p_name=>'FLM_MEDIUM'
,p_static_id=>'flm-medium'
,p_display_name=>'Medium'
,p_display_sequence=>30
,p_css_classes=>'margin-left-md'
,p_group_id=>wwv_flow_imp.id(108687497298345376522)
,p_template_types=>'FIELD'
,p_help_text=>'Adds a medium left margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687498410365376523)
,p_theme_id=>42
,p_name=>'FLM_NONE'
,p_static_id=>'flm-none'
,p_display_name=>'None'
,p_display_sequence=>10
,p_css_classes=>'margin-left-none'
,p_group_id=>wwv_flow_imp.id(108687497298345376522)
,p_template_types=>'FIELD'
,p_help_text=>'Removes the left margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687498810737376523)
,p_theme_id=>42
,p_name=>'FLM_SMALL'
,p_static_id=>'flm-small'
,p_display_name=>'Small'
,p_display_sequence=>20
,p_css_classes=>'margin-left-sm'
,p_group_id=>wwv_flow_imp.id(108687497298345376522)
,p_template_types=>'FIELD'
,p_help_text=>'Adds a small left margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687514285599376530)
,p_theme_id=>42
,p_name=>'DISPLAY_AS_PILL_BUTTON'
,p_static_id=>'display-as-pill-button'
,p_display_name=>'Display as Pill Button'
,p_display_sequence=>10
,p_css_classes=>'t-Form-fieldContainer--radioButtonGroup'
,p_group_id=>wwv_flow_imp.id(108687514018055376530)
,p_template_types=>'FIELD'
,p_help_text=>'Displays the radio buttons to look like a button set / pill button.  Note that the the radio buttons must all be in the same row for this option to work.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687499472458376523)
,p_theme_id=>42
,p_name=>'FRM_LARGE'
,p_static_id=>'frm-large'
,p_display_name=>'Large'
,p_display_sequence=>40
,p_css_classes=>'margin-right-lg'
,p_group_id=>wwv_flow_imp.id(108687499252050376523)
,p_template_types=>'FIELD'
,p_help_text=>'Adds a large right margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687500034637376523)
,p_theme_id=>42
,p_name=>'FRM_MEDIUM'
,p_static_id=>'frm-medium'
,p_display_name=>'Medium'
,p_display_sequence=>30
,p_css_classes=>'margin-right-md'
,p_group_id=>wwv_flow_imp.id(108687499252050376523)
,p_template_types=>'FIELD'
,p_help_text=>'Adds a medium right margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687500437663376523)
,p_theme_id=>42
,p_name=>'FRM_NONE'
,p_static_id=>'frm-none'
,p_display_name=>'None'
,p_display_sequence=>10
,p_css_classes=>'margin-right-none'
,p_group_id=>wwv_flow_imp.id(108687499252050376523)
,p_template_types=>'FIELD'
,p_help_text=>'Removes the right margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687500820029376524)
,p_theme_id=>42
,p_name=>'FRM_SMALL'
,p_static_id=>'frm-small'
,p_display_name=>'Small'
,p_display_sequence=>20
,p_css_classes=>'margin-right-sm'
,p_group_id=>wwv_flow_imp.id(108687499252050376523)
,p_template_types=>'FIELD'
,p_help_text=>'Adds a small right margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687512884211376530)
,p_theme_id=>42
,p_name=>'LARGE_FIELD'
,p_static_id=>'large-field'
,p_display_name=>'Large'
,p_display_sequence=>10
,p_css_classes=>'t-Form-fieldContainer--large'
,p_group_id=>wwv_flow_imp.id(108687512660968376530)
,p_template_types=>'FIELD'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687514636424376530)
,p_theme_id=>42
,p_name=>'X_LARGE_SIZE'
,p_static_id=>'x-large-size'
,p_display_name=>'X Large'
,p_display_sequence=>20
,p_css_classes=>'t-Form-fieldContainer--xlarge'
,p_group_id=>wwv_flow_imp.id(108687512660968376530)
,p_template_types=>'FIELD'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687501422586376524)
,p_theme_id=>42
,p_name=>'FTM_LARGE'
,p_static_id=>'ftm-large'
,p_display_name=>'Large'
,p_display_sequence=>40
,p_css_classes=>'margin-top-lg'
,p_group_id=>wwv_flow_imp.id(108687501227924376524)
,p_template_types=>'FIELD'
,p_help_text=>'Adds a large top margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687502002038376524)
,p_theme_id=>42
,p_name=>'FTM_MEDIUM'
,p_static_id=>'ftm-medium'
,p_display_name=>'Medium'
,p_display_sequence=>30
,p_css_classes=>'margin-top-md'
,p_group_id=>wwv_flow_imp.id(108687501227924376524)
,p_template_types=>'FIELD'
,p_help_text=>'Adds a medium top margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687502452605376524)
,p_theme_id=>42
,p_name=>'FTM_NONE'
,p_static_id=>'ftm-none'
,p_display_name=>'None'
,p_display_sequence=>10
,p_css_classes=>'margin-top-none'
,p_group_id=>wwv_flow_imp.id(108687501227924376524)
,p_template_types=>'FIELD'
,p_help_text=>'Removes the top margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687502839178376525)
,p_theme_id=>42
,p_name=>'FTM_SMALL'
,p_static_id=>'ftm-small'
,p_display_name=>'Small'
,p_display_sequence=>20
,p_css_classes=>'margin-top-sm'
,p_group_id=>wwv_flow_imp.id(108687501227924376524)
,p_template_types=>'FIELD'
,p_help_text=>'Adds a small top margin for this field.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687509400707376528)
,p_theme_id=>42
,p_name=>'DEFERRED_PAGE_RENDERING'
,p_static_id=>'deferred-page-rendering'
,p_display_name=>'Deferred Page Rendering'
,p_display_sequence=>1
,p_css_classes=>'t-DeferredRendering'
,p_template_types=>'PAGE'
,p_help_text=>'Defer page rendering until all page components have finished loading.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687515034042376531)
,p_theme_id=>42
,p_name=>'REMOVE_PADDING'
,p_static_id=>'remove-padding'
,p_display_name=>'Remove Padding'
,p_display_sequence=>1
,p_css_classes=>'t-PageBody--noContentPadding'
,p_group_id=>wwv_flow_imp.id(108687514891323376531)
,p_template_types=>'PAGE'
,p_help_text=>'Removes padding from the content region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687494616749376521)
,p_theme_id=>42
,p_name=>'H4'
,p_static_id=>'h4'
,p_display_name=>'H4'
,p_display_sequence=>40
,p_css_classes=>'js-headingLevel-4'
,p_group_id=>wwv_flow_imp.id(108687493877883376520)
,p_template_types=>'REGION'
,p_help_text=>'H4'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687494044180376520)
,p_theme_id=>42
,p_name=>'HEADING_LEVEL_H1'
,p_static_id=>'heading-level-h1'
,p_display_name=>'H1'
,p_display_sequence=>10
,p_css_classes=>'js-headingLevel-1'
,p_group_id=>wwv_flow_imp.id(108687493877883376520)
,p_template_types=>'REGION'
,p_help_text=>'H1'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687494205486376521)
,p_theme_id=>42
,p_name=>'HEADING_LEVEL_H2'
,p_static_id=>'heading-level-h2'
,p_display_name=>'H2'
,p_display_sequence=>20
,p_css_classes=>'js-headingLevel-2'
,p_group_id=>wwv_flow_imp.id(108687493877883376520)
,p_template_types=>'REGION'
,p_help_text=>'H2'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687494477457376521)
,p_theme_id=>42
,p_name=>'HEADING_LEVEL_H3'
,p_static_id=>'heading-level-h3'
,p_display_name=>'H3'
,p_display_sequence=>30
,p_css_classes=>'js-headingLevel-3'
,p_group_id=>wwv_flow_imp.id(108687493877883376520)
,p_template_types=>'REGION'
,p_help_text=>'H3'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687494804167376521)
,p_theme_id=>42
,p_name=>'HEADING_LEVEL_H5'
,p_static_id=>'heading-level-h5'
,p_display_name=>'H5'
,p_display_sequence=>50
,p_css_classes=>'js-headingLevel-5'
,p_group_id=>wwv_flow_imp.id(108687493877883376520)
,p_template_types=>'REGION'
,p_help_text=>'H5'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687495046855376521)
,p_theme_id=>42
,p_name=>'HEADING_LEVEL_H6'
,p_static_id=>'heading-level-h6'
,p_display_name=>'H6'
,p_display_sequence=>60
,p_css_classes=>'js-headingLevel-6'
,p_group_id=>wwv_flow_imp.id(108687493877883376520)
,p_template_types=>'REGION'
,p_help_text=>'H6'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687511033020376529)
,p_theme_id=>42
,p_name=>'FORMREMOVEPADDING'
,p_static_id=>'formremovepadding'
,p_display_name=>'None'
,p_display_sequence=>20
,p_css_classes=>'t-Form--noPadding'
,p_group_id=>wwv_flow_imp.id(108687510828780376529)
,p_template_types=>'REGION'
,p_help_text=>'Removes spacing between items.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687511298590376529)
,p_theme_id=>42
,p_name=>'FORMSLIMPADDING'
,p_static_id=>'formslimpadding'
,p_display_name=>'Slim'
,p_display_sequence=>10
,p_css_classes=>'t-Form--slimPadding'
,p_group_id=>wwv_flow_imp.id(108687510828780376529)
,p_template_types=>'REGION'
,p_help_text=>'Reduces form item spacing.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687511471550376529)
,p_theme_id=>42
,p_name=>'FORMSTANDARDPADDING'
,p_static_id=>'formstandardpadding'
,p_display_name=>'Standard'
,p_display_sequence=>5
,p_css_classes=>'t-Form--standardPadding'
,p_group_id=>wwv_flow_imp.id(108687510828780376529)
,p_template_types=>'REGION'
,p_help_text=>'Uses the standard spacing between items.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687510261300376528)
,p_theme_id=>42
,p_name=>'FORMSIZELARGE'
,p_static_id=>'formsizelarge'
,p_display_name=>'Large'
,p_display_sequence=>10
,p_css_classes=>'t-Form--large'
,p_group_id=>wwv_flow_imp.id(108687510074022376528)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687512069488376529)
,p_theme_id=>42
,p_name=>'FORMSIZEXLARGE'
,p_static_id=>'formsizexlarge'
,p_display_name=>'X Large'
,p_display_sequence=>20
,p_css_classes=>'t-Form--xlarge'
,p_group_id=>wwv_flow_imp.id(108687510074022376528)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687511889287376529)
,p_theme_id=>42
,p_name=>'STRETCH_FORM_FIELDS'
,p_static_id=>'stretch-form-fields'
,p_display_name=>'Stretch Form Fields'
,p_display_sequence=>10
,p_css_classes=>'t-Form--stretchInputs'
,p_group_id=>wwv_flow_imp.id(108687511670323376529)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687510661105376528)
,p_theme_id=>42
,p_name=>'FORMLEFTLABELS'
,p_static_id=>'formleftlabels'
,p_display_name=>'Left'
,p_display_sequence=>20
,p_css_classes=>'t-Form--leftLabels'
,p_group_id=>wwv_flow_imp.id(108687510488251376528)
,p_template_types=>'REGION'
,p_help_text=>'Align form labels to left.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687509871902376528)
,p_theme_id=>42
,p_name=>'SHOWFORMLABELSABOVE'
,p_static_id=>'showformlabelsabove'
,p_display_name=>'Show Form Labels Above'
,p_display_sequence=>10
,p_css_classes=>'t-Form--labelsAbove'
,p_group_id=>wwv_flow_imp.id(108687509636046376528)
,p_template_types=>'REGION'
,p_help_text=>'Show form labels above input fields.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687495829135376521)
,p_theme_id=>42
,p_name=>'RBM_LARGE'
,p_static_id=>'rbm-large'
,p_display_name=>'Large'
,p_display_sequence=>40
,p_css_classes=>'margin-bottom-lg'
,p_group_id=>wwv_flow_imp.id(108687495649334376521)
,p_template_types=>'REGION'
,p_help_text=>'Adds a large bottom margin to the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687496230017376522)
,p_theme_id=>42
,p_name=>'RBM_MEDIUM'
,p_static_id=>'rbm-medium'
,p_display_name=>'Medium'
,p_display_sequence=>30
,p_css_classes=>'margin-bottom-md'
,p_group_id=>wwv_flow_imp.id(108687495649334376521)
,p_template_types=>'REGION'
,p_help_text=>'Adds a medium bottom margin to the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687496667274376522)
,p_theme_id=>42
,p_name=>'RBM_NONE'
,p_static_id=>'rbm-none'
,p_display_name=>'None'
,p_display_sequence=>10
,p_css_classes=>'margin-bottom-none'
,p_group_id=>wwv_flow_imp.id(108687495649334376521)
,p_template_types=>'REGION'
,p_help_text=>'Removes the bottom margin for this region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687497022873376522)
,p_theme_id=>42
,p_name=>'RBM_SMALL'
,p_static_id=>'rbm-small'
,p_display_name=>'Small'
,p_display_sequence=>20
,p_css_classes=>'margin-bottom-sm'
,p_group_id=>wwv_flow_imp.id(108687495649334376521)
,p_template_types=>'REGION'
,p_help_text=>'Adds a small bottom margin to the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687497864388376522)
,p_theme_id=>42
,p_name=>'RLM_LARGE'
,p_static_id=>'rlm-large'
,p_display_name=>'Large'
,p_display_sequence=>40
,p_css_classes=>'margin-left-lg'
,p_group_id=>wwv_flow_imp.id(108687497650541376522)
,p_template_types=>'REGION'
,p_help_text=>'Adds a large right margin to the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687498266757376522)
,p_theme_id=>42
,p_name=>'RLM_MEDIUM'
,p_static_id=>'rlm-medium'
,p_display_name=>'Medium'
,p_display_sequence=>30
,p_css_classes=>'margin-left-md'
,p_group_id=>wwv_flow_imp.id(108687497650541376522)
,p_template_types=>'REGION'
,p_help_text=>'Adds a medium right margin to the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687498639345376523)
,p_theme_id=>42
,p_name=>'RLM_NONE'
,p_static_id=>'rlm-none'
,p_display_name=>'None'
,p_display_sequence=>10
,p_css_classes=>'margin-left-none'
,p_group_id=>wwv_flow_imp.id(108687497650541376522)
,p_template_types=>'REGION'
,p_help_text=>'Removes the left margin from the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687499098163376523)
,p_theme_id=>42
,p_name=>'RLM_SMALL'
,p_static_id=>'rlm-small'
,p_display_name=>'Small'
,p_display_sequence=>20
,p_css_classes=>'margin-left-sm'
,p_group_id=>wwv_flow_imp.id(108687497650541376522)
,p_template_types=>'REGION'
,p_help_text=>'Adds a small left margin to the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687499893322376523)
,p_theme_id=>42
,p_name=>'RRM_LARGE'
,p_static_id=>'rrm-large'
,p_display_name=>'Large'
,p_display_sequence=>40
,p_css_classes=>'margin-right-lg'
,p_group_id=>wwv_flow_imp.id(108687499695441376523)
,p_template_types=>'REGION'
,p_help_text=>'Adds a large right margin to the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687500208532376523)
,p_theme_id=>42
,p_name=>'RRM_MEDIUM'
,p_static_id=>'rrm-medium'
,p_display_name=>'Medium'
,p_display_sequence=>30
,p_css_classes=>'margin-right-md'
,p_group_id=>wwv_flow_imp.id(108687499695441376523)
,p_template_types=>'REGION'
,p_help_text=>'Adds a medium right margin to the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687500643790376524)
,p_theme_id=>42
,p_name=>'RRM_NONE'
,p_static_id=>'rrm-none'
,p_display_name=>'None'
,p_display_sequence=>10
,p_css_classes=>'margin-right-none'
,p_group_id=>wwv_flow_imp.id(108687499695441376523)
,p_template_types=>'REGION'
,p_help_text=>'Removes the right margin from the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687501023941376524)
,p_theme_id=>42
,p_name=>'RRM_SMALL'
,p_static_id=>'rrm-small'
,p_display_name=>'Small'
,p_display_sequence=>20
,p_css_classes=>'margin-right-sm'
,p_group_id=>wwv_flow_imp.id(108687499695441376523)
,p_template_types=>'REGION'
,p_help_text=>'Adds a small right margin to the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687501836039376524)
,p_theme_id=>42
,p_name=>'RTM_LARGE'
,p_static_id=>'rtm-large'
,p_display_name=>'Large'
,p_display_sequence=>40
,p_css_classes=>'margin-top-lg'
,p_group_id=>wwv_flow_imp.id(108687501645790376524)
,p_template_types=>'REGION'
,p_help_text=>'Adds a large top margin to the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687502289172376524)
,p_theme_id=>42
,p_name=>'RTM_MEDIUM'
,p_static_id=>'rtm-medium'
,p_display_name=>'Medium'
,p_display_sequence=>30
,p_css_classes=>'margin-top-md'
,p_group_id=>wwv_flow_imp.id(108687501645790376524)
,p_template_types=>'REGION'
,p_help_text=>'Adds a medium top margin to the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687502627180376525)
,p_theme_id=>42
,p_name=>'RTM_NONE'
,p_static_id=>'rtm-none'
,p_display_name=>'None'
,p_display_sequence=>10
,p_css_classes=>'margin-top-none'
,p_group_id=>wwv_flow_imp.id(108687501645790376524)
,p_template_types=>'REGION'
,p_help_text=>'Removes the top margin for this region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687503097525376525)
,p_theme_id=>42
,p_name=>'RTM_SMALL'
,p_static_id=>'rtm-small'
,p_display_name=>'Small'
,p_display_sequence=>20
,p_css_classes=>'margin-top-sm'
,p_group_id=>wwv_flow_imp.id(108687501645790376524)
,p_template_types=>'REGION'
,p_help_text=>'Adds a small top margin to the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687515423602376531)
,p_theme_id=>42
,p_name=>'SORT_CENTER'
,p_static_id=>'sort-center'
,p_display_name=>'Center'
,p_display_sequence=>10
,p_css_classes=>'t-Region-orderBy--center'
,p_group_id=>wwv_flow_imp.id(108687515210532376531)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687515622921376531)
,p_theme_id=>42
,p_name=>'SORT_END'
,p_static_id=>'sort-end'
,p_display_name=>'End'
,p_display_sequence=>20
,p_css_classes=>'t-Region-orderBy--end'
,p_group_id=>wwv_flow_imp.id(108687515210532376531)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687516027631376531)
,p_theme_id=>42
,p_name=>'HIDE_WHEN_ALL_ROWS_DISPLAYED'
,p_static_id=>'hide-when-all-rows-displayed'
,p_display_name=>'Hide when all rows displayed'
,p_display_sequence=>10
,p_css_classes=>'t-Report--hideNoPagination'
,p_group_id=>wwv_flow_imp.id(108687515826516376531)
,p_template_types=>'REPORT'
,p_help_text=>'This option will hide the pagination when all rows are displayed.'
);
end;
/
prompt --application/shared_components/user_interface/templates/page/drawer
begin
wwv_flow_imp_shared.create_template(
 p_id=>wwv_flow_imp.id(108686427193813376294)
,p_theme_id=>42
,p_name=>'Drawer'
,p_static_id=>'drawer'
,p_internal_name=>'DRAWER'
,p_is_popup=>true
,p_javascript_code_onload=>'apex.theme42.initializePage.modalDialog();'
,p_header_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html class="no-js #RTL_CLASS# page-&APP_PAGE_ID. app-&APP_ALIAS." lang="&BROWSER_LANGUAGE." #TEXT_DIRECTION#>',
'<head>',
'  <meta http-equiv="x-ua-compatible" content="IE=edge" />',
'  <meta charset="utf-8">',
'  <title>#TITLE#</title>',
'  #APEX_CSS#',
'  #THEME_CSS#',
'  #TEMPLATE_CSS#',
'  #THEME_STYLE_CSS#',
'  #APPLICATION_CSS#',
'  #PAGE_CSS#',
'  #FAVICONS#',
'  #HEAD#',
'  <meta name="viewport" content="width=device-width, initial-scale=1.0" />',
'</head>',
'<body class="t-Drawer-page t-PageTemplate--drawer #DIALOG_CSS_CLASSES# #PAGE_CSS_CLASSES#" #TEXT_DIRECTION# #ONLOAD#>',
'#FORM_OPEN#'))
,p_box=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Drawer" role="dialog" aria-label="#TITLE#">',
'  <div class="t-Drawer-header">#REGION_POSITION_01#</div>',
'  <div class="t-Drawer-bodyWrapperOut">',
'    <div class="t-Drawer-bodyWrapperIn">',
'      <div class="t-Drawer-body" role="main">#SUCCESS_MESSAGE##NOTIFICATION_MESSAGE##GLOBAL_NOTIFICATION##BODY#</div>',
'    </div>',
'  </div>',
'  <div class="t-Drawer-footer">#REGION_POSITION_03#</div>',
'</div>'))
,p_footer_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#FORM_CLOSE#',
'#DEVELOPER_TOOLBAR#',
'#APEX_JAVASCRIPT#',
'#GENERATED_CSS#',
'#THEME_JAVASCRIPT#',
'#TEMPLATE_JAVASCRIPT#',
'#APPLICATION_JAVASCRIPT#',
'#PAGE_JAVASCRIPT#  ',
'#GENERATED_JAVASCRIPT#',
'</body>',
'</html>'))
,p_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--success t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Success" role="region" aria-labelledby="page_success_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$APEX.TASK.EVENT.ACTION.SUCCESS"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_success_id" class="u-vh">#SUCCESS_MESSAGE_HEADING#</h2>',
'        </div>',
'         <div class="t-Alert-title" role="alert">#SUCCESS_MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_notification_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--warning t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Notification" role="region" aria-labelledby="page_warning_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$WARNING"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_warning_id" class="u-vh">#ERROR_MESSAGE_HEADING#</h2>',
'        </div>',
'        <div class="t-Alert-body" role="alert">#MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_region_table_cattributes=>' summary="" cellpadding="0" border="0" cellspacing="0" width="100%"'
,p_breadcrumb_def_reg_pos=>'REGION_POSITION_01'
,p_theme_class_id=>11
,p_preset_template_options=>'js-dialog-class-t-Drawer--pullOutEnd'
,p_error_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--danger t-Alert--wizard t-Alert--defaultIcons">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-body">',
'        <h1 class="t-Alert-errorTitle">#MESSAGE#</h1>',
'        <p>#ADDITIONAL_INFO#</p>',
'        <div class="t-Alert-inset">#TECHNICAL_INFO#</div>',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      <button class="a-Error-back t-Button t-Button--hot w50p t-Button--large" type="button">#OK#</button>',
'    </div>',
'  </div>',
'</div>'))
,p_grid_type=>'FIXED'
,p_grid_max_columns=>12
,p_grid_always_use_max_columns=>true
,p_grid_has_column_span=>true
,p_grid_always_emit=>true
,p_grid_emit_empty_leading_cols=>true
,p_grid_emit_empty_trail_cols=>false
,p_grid_default_label_col_span=>2
,p_grid_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'#ROWS#',
'</div>'))
,p_grid_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="row #CSS_CLASSES#">',
'#COLUMNS#',
'</div>'))
,p_grid_column_template=>'<div class="col col-#COLUMN_SPAN_NUMBER# #CSS_CLASSES# #FIRST_LAST_COLUMN_ATTRIBUTES#" #ATTRIBUTES#>#CONTENT#</div>'
,p_grid_first_column_attributes=>'col-start'
,p_grid_last_column_attributes=>'col-end'
,p_dialog_js_init_code=>'apex.theme42.dialog(#PAGE_URL#,{title:#TITLE#,w:#DIALOG_WIDTH#,mxw:#DIALOG_MAX_WIDTH#,modal:#IS_MODAL#,dialog:#DIALOG#,dlgCls:''t-Drawer-page--standard ''+#DIALOG_CSS_CLASSES#,#DIALOG_ATTRIBUTES#},#PAGE_CSS_CLASSES#,#TRIGGERING_ELEMENT#)'
,p_dialog_js_close_code=>'apex.theme42.dialog.close(#IS_MODAL#,#TARGET#)'
,p_dialog_js_cancel_code=>'apex.theme42.dialog.cancel(#IS_MODAL#)'
,p_dialog_height=>'auto'
,p_dialog_width=>'720'
,p_dialog_max_width=>'960'
,p_dialog_browser_frame=>'MODAL'
,p_reference_id=>wwv_imp_util.get_subscription_id(1659739787629394056,2510,'drawer',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686429976050376296)
,p_theme_id=>42
,p_name=>'REMOVE_BODY_PADDING'
,p_static_id=>'remove-body-padding'
,p_display_name=>'Remove Body Padding'
,p_display_sequence=>20
,p_page_template_id=>wwv_flow_imp.id(108686427193813376294)
,p_css_classes=>'t-Dialog--noPadding'
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686428528921376295)
,p_theme_id=>42
,p_name=>'DRAWER_SIZE_EXTRA_LARGE'
,p_static_id=>'drawer-size-extra-large'
,p_display_name=>'Extra Large'
,p_display_sequence=>40
,p_page_template_id=>wwv_flow_imp.id(108686427193813376294)
,p_css_classes=>'js-dialog-class-t-Drawer--xl'
,p_group_id=>wwv_flow_imp.id(108686428346785376295)
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686428782289376296)
,p_theme_id=>42
,p_name=>'DRAWER_SIZE_LARGE'
,p_static_id=>'drawer-size-large'
,p_display_name=>'Large'
,p_display_sequence=>30
,p_page_template_id=>wwv_flow_imp.id(108686427193813376294)
,p_css_classes=>'js-dialog-class-t-Drawer--lg'
,p_group_id=>wwv_flow_imp.id(108686428346785376295)
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686428905543376296)
,p_theme_id=>42
,p_name=>'DRAWER_SIZE_MEDIUM'
,p_static_id=>'drawer-size-medium'
,p_display_name=>'Medium'
,p_display_sequence=>20
,p_page_template_id=>wwv_flow_imp.id(108686427193813376294)
,p_css_classes=>'js-dialog-class-t-Drawer--md'
,p_group_id=>wwv_flow_imp.id(108686428346785376295)
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686429134041376296)
,p_theme_id=>42
,p_name=>'DRAWER_SIZE_SMALL'
,p_static_id=>'drawer-size-small'
,p_display_name=>'Small'
,p_display_sequence=>10
,p_page_template_id=>wwv_flow_imp.id(108686427193813376294)
,p_css_classes=>'js-dialog-class-t-Drawer--sm'
,p_group_id=>wwv_flow_imp.id(108686428346785376295)
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686429519180376296)
,p_theme_id=>42
,p_name=>'POSITION_END'
,p_static_id=>'position-end'
,p_display_name=>'End'
,p_display_sequence=>20
,p_page_template_id=>wwv_flow_imp.id(108686427193813376294)
,p_css_classes=>'js-dialog-class-t-Drawer--pullOutEnd'
,p_group_id=>wwv_flow_imp.id(108686429342240376296)
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686429798431376296)
,p_theme_id=>42
,p_name=>'POSITION_START'
,p_static_id=>'position-start'
,p_display_name=>'Start'
,p_display_sequence=>10
,p_page_template_id=>wwv_flow_imp.id(108686427193813376294)
,p_css_classes=>'js-dialog-class-t-Drawer--pullOutStart'
,p_group_id=>wwv_flow_imp.id(108686429342240376296)
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686427402345376295)
,p_page_template_id=>wwv_flow_imp.id(108686427193813376294)
,p_name=>'Content Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'contentBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686428074813376295)
,p_page_template_id=>wwv_flow_imp.id(108686427193813376294)
,p_name=>'Dialog Footer'
,p_placeholder=>'REGION_POSITION_03'
,p_apexlang_name=>'dialogFooter'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686427741508376295)
,p_page_template_id=>wwv_flow_imp.id(108686427193813376294)
,p_name=>'Dialog Header'
,p_placeholder=>'REGION_POSITION_01'
,p_apexlang_name=>'dialogHeader'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/page/left_and_right_side_columns
begin
wwv_flow_imp_shared.create_template(
 p_id=>wwv_flow_imp.id(108686433739524376298)
,p_theme_id=>42
,p_name=>'Left and Right Side Columns'
,p_static_id=>'left-and-right-side-columns'
,p_internal_name=>'LEFT_AND_RIGHT_SIDE_COLUMNS'
,p_is_popup=>false
,p_javascript_code_onload=>'apex.theme42.initializePage.bothSideCols();'
,p_header_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html class="no-js #RTL_CLASS# page-&APP_PAGE_ID. app-&APP_ALIAS." lang="&BROWSER_LANGUAGE." #TEXT_DIRECTION#>',
'<head>',
'  <meta http-equiv="x-ua-compatible" content="IE=edge" />',
'  <meta charset="utf-8">  ',
'  <title>#TITLE#</title>',
'  #APEX_CSS#',
'  #THEME_CSS#',
'  #TEMPLATE_CSS#',
'  #THEME_STYLE_CSS#',
'  #APPLICATION_CSS#',
'  #PAGE_CSS#',
'  #FAVICONS#',
'  #HEAD#',
'  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>',
'</head>',
'<body class="t-PageBody t-PageBody--showLeft no-anim t-PageTemplate--leftRightCol #PAGE_CSS_CLASSES#" #TEXT_DIRECTION# #ONLOAD# id="t_PageBody">',
'<script #APEX_CSP_NONCE_ATTRIBUTE#>(sessionStorage.getItem("ORA_WWV_apex.toggleCore.right.&APP_ID..&APP_PAGE_ID..preferenceForExpanded") === "true") ? document.getElementById(''t_PageBody'').classList.add(''js-rightExpanded'') : document.getElementById('''
||'t_PageBody'').classList.add(''js-rightCollapsed'')</script>',
'<a href="#main" id="t_Body_skipToContent">&APP_TEXT$UI_PAGE_SKIP_TO_CONTENT.</a>',
'#FORM_OPEN#',
'<header class="t-Header" id="t_Header" role="banner">',
'  #REGION_POSITION_07#',
'  <div class="t-Header-branding">',
'    <div class="t-Header-controls">',
'      <button class="t-Button t-Button--icon t-Button--header t-Button--headerTree" aria-label="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL"." title="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL"." id="t_Button_navControl" type="button"><span class="t-Header-'
||'controlsIcon" aria-hidden="true"></span></button>',
'    </div>',
'    <div class="t-Header-logo">',
'      <a href="#HOME_LINK#" class="t-Header-logo-link">#LOGO#</a>',
'      #AFTER_LOGO#',
'    </div>',
'    <div class="t-Header-navBar">',
'      <div class="t-Header-navBar--start">#BEFORE_NAVIGATION_BAR#</div>',
'      <div class="t-Header-navBar--center">#NAVIGATION_BAR#</div>',
'      <div class="t-Header-navBar--end">#AFTER_NAVIGATION_BAR#</div>',
'    </div>',
'  </div>',
'  <div class="t-Header-nav">#TOP_GLOBAL_NAVIGATION_LIST##REGION_POSITION_06#</div>',
'</header>',
''))
,p_box=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body">',
'  #SIDE_GLOBAL_NAVIGATION_LIST#',
'  <div class="t-Body-main">',
'    <div class="t-Body-title" id="t_Body_title">#REGION_POSITION_01#</div>',
'    <div class="t-Body-side" id="t_Body_side">#REGION_POSITION_02#</div>',
'    <div class="t-Body-content" id="t_Body_content">',
'      <main id="main" class="t-Body-mainContent">',
'        #SUCCESS_MESSAGE##NOTIFICATION_MESSAGE##GLOBAL_NOTIFICATION#',
'        <div class="t-Body-fullContent">#REGION_POSITION_08#</div>',
'        <div class="t-Body-contentInner">#BODY#</div>',
'      </main>',
'      <footer class="t-Footer" id="t_Footer" role="contentinfo">',
'        <div class="t-Footer-body">',
'          <div class="t-Footer-content">#REGION_POSITION_05#</div>',
'          <div class="t-Footer-apex">',
'            <div class="t-Footer-version">#APP_VERSION#</div>',
'            <div class="t-Footer-customize">#CUSTOMIZE#</div>',
'            #BUILT_WITH_LOVE_USING_APEX#',
'          </div>',
'        </div>',
'        <div class="t-Footer-top">',
'          <a href="#top" class="t-Footer-topButton" id="t_Footer_topButton" title="&"APP_TEXT$APEX.UI.BACK_TO_TOP"." aria-label="&"APP_TEXT$APEX.UI.BACK_TO_TOP"."><span class="a-Icon icon-up-chevron" aria-hidden="true"></span></a>',
'        </div>',
'      </footer>',
'    </div>',
'  </div>',
'  <div class="t-Body-actions" id="t_Body_actions">',
'    <button class="t-Body-actionsToggle" title="#EXPAND_COLLAPSE_SIDE_COL_LABEL#" id="t_Button_rightControlButton" type="button"><span class="t-Body-actionsControlsIcon" aria-hidden="true"></span></button>',
'    <div class="t-Body-actionsContent" role="complementary">#REGION_POSITION_03#</div>',
'  </div>',
'</div>',
'<div class="t-Body-inlineDialogs" id="t_Body_inlineDialogs">#REGION_POSITION_04#</div>'))
,p_footer_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#FORM_CLOSE#',
'#DEVELOPER_TOOLBAR#',
'#APEX_JAVASCRIPT#',
'#GENERATED_CSS#',
'#THEME_JAVASCRIPT#',
'#TEMPLATE_JAVASCRIPT#',
'#APPLICATION_JAVASCRIPT#',
'#PAGE_JAVASCRIPT#  ',
'#GENERATED_JAVASCRIPT#',
'</body>',
'</html>'))
,p_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--success t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Success" role="region" aria-labelledby="page_success_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$APEX.TASK.EVENT.ACTION.SUCCESS"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_success_id" class="u-vh">#SUCCESS_MESSAGE_HEADING#</h2>',
'        </div>',
'         <div class="t-Alert-title" role="alert">#SUCCESS_MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_notification_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--warning t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Notification" role="region" aria-labelledby="page_warning_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$WARNING"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_warning_id" class="u-vh">#ERROR_MESSAGE_HEADING#</h2>',
'        </div>',
'        <div class="t-Alert-body" role="alert">#MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_navigation_bar=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ul class="t-NavigationBar" data-mode="classic">',
'  <li class="t-NavigationBar-item">',
'    <span class="t-Button t-Button--icon t-Button--noUI t-Button--header t-Button--navBar t-Button--headerUser">',
'      <span class="t-Icon a-Icon icon-user"></span>',
'      <span class="t-Button-label">&APP_USER.</span>',
'    </span>',
'  </li>#BAR_BODY#',
'</ul>'))
,p_navbar_entry=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavigationBar-item">',
'  <a class="t-Button t-Button--icon t-Button--header t-Button--navBar" href="#LINK#">',
'    <span class="t-Icon #IMAGE#"></span>',
'    <span class="t-Button-label">#TEXT#</span>',
'  </a>',
'</li>'))
,p_region_table_cattributes=>' summary="" cellpadding="0" border="0" cellspacing="0" width="100%"'
,p_sidebar_def_reg_pos=>'REGION_POSITION_03'
,p_breadcrumb_def_reg_pos=>'REGION_POSITION_01'
,p_theme_class_id=>17
,p_error_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--danger t-Alert--wizard t-Alert--defaultIcons">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-body">',
'        <h1 class="t-Alert-errorTitle">#MESSAGE#</h1>',
'        <p>#ADDITIONAL_INFO#</p>',
'        <div class="t-Alert-inset">#TECHNICAL_INFO#</div>',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      <button class="a-Error-back t-Button t-Button--hot w50p t-Button--large" type="button">#OK#</button>',
'    </div>',
'  </div>',
'</div>'))
,p_grid_type=>'FIXED'
,p_grid_max_columns=>12
,p_grid_always_use_max_columns=>true
,p_grid_has_column_span=>true
,p_grid_always_emit=>true
,p_grid_emit_empty_leading_cols=>true
,p_grid_emit_empty_trail_cols=>false
,p_grid_default_label_col_span=>2
,p_grid_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'#ROWS#',
'</div>'))
,p_grid_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="row #CSS_CLASSES#">',
'#COLUMNS#',
'</div>'))
,p_grid_column_template=>'<div class="col col-#COLUMN_SPAN_NUMBER# #CSS_CLASSES# #FIRST_LAST_COLUMN_ATTRIBUTES#" #ATTRIBUTES#>#CONTENT#</div>'
,p_grid_first_column_attributes=>'col-start'
,p_grid_last_column_attributes=>'col-end'
,p_dialog_browser_frame=>'MODAL'
,p_reference_id=>wwv_imp_util.get_subscription_id(2525203692562657055,2510,'left-and-right-side-columns',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686437603253376300)
,p_theme_id=>42
,p_name=>'STICKY_HEADER_ON_MOBILE'
,p_static_id=>'sticky-header-on-mobile'
,p_display_name=>'Sticky Header on Mobile'
,p_display_sequence=>100
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_css_classes=>'js-pageStickyMobileHeader'
,p_template_types=>'PAGE'
,p_help_text=>'This will position the contents of the Breadcrumb Bar region position so it sticks to the top of the screen for small screens.'
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686434057028376299)
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_name=>'After Logo'
,p_placeholder=>'AFTER_LOGO'
,p_apexlang_name=>'afterLogo'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686434399936376299)
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_name=>'After Navigation Bar'
,p_placeholder=>'AFTER_NAVIGATION_BAR'
,p_apexlang_name=>'afterNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686437038011376300)
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_name=>'Banner'
,p_placeholder=>'REGION_POSITION_07'
,p_apexlang_name=>'banner'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686434621769376299)
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_name=>'Before Navigation Bar'
,p_placeholder=>'BEFORE_NAVIGATION_BAR'
,p_apexlang_name=>'beforeNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686434990489376299)
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_name=>'Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'body'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>6
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686435201030376299)
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_name=>'Breadcrumb Bar'
,p_placeholder=>'REGION_POSITION_01'
,p_apexlang_name=>'breadcrumbBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686436136014376299)
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_name=>'Dialogs, Drawers and Popups'
,p_placeholder=>'REGION_POSITION_04'
,p_apexlang_name=>'dialogsDrawersAndPopups'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686436479950376300)
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_name=>'Footer'
,p_placeholder=>'REGION_POSITION_05'
,p_apexlang_name=>'footer'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>6
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686437313927376300)
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_name=>'Full Width Content'
,p_placeholder=>'REGION_POSITION_08'
,p_apexlang_name=>'fullWidthContent'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>6
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686435573067376299)
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_name=>'Left Column'
,p_placeholder=>'REGION_POSITION_02'
,p_apexlang_name=>'leftColumn'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>3
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686435826776376299)
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_name=>'Right Column'
,p_placeholder=>'REGION_POSITION_03'
,p_apexlang_name=>'rightColumn'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>3
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686436724993376300)
,p_page_template_id=>wwv_flow_imp.id(108686433739524376298)
,p_name=>'Top Navigation'
,p_placeholder=>'REGION_POSITION_06'
,p_apexlang_name=>'topNavigation'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/page/left_side_column
begin
wwv_flow_imp_shared.create_template(
 p_id=>wwv_flow_imp.id(108686430094445376296)
,p_theme_id=>42
,p_name=>'Left Side Column'
,p_static_id=>'left-side-column'
,p_internal_name=>'LEFT_SIDE_COLUMN'
,p_is_popup=>false
,p_javascript_code_onload=>'apex.theme42.initializePage.leftSideCol();'
,p_header_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html class="no-js #RTL_CLASS# page-&APP_PAGE_ID. app-&APP_ALIAS." lang="&BROWSER_LANGUAGE." #TEXT_DIRECTION#>',
'<head>',
'  <meta http-equiv="x-ua-compatible" content="IE=edge" />',
'  <meta charset="utf-8">',
'  <title>#TITLE#</title>',
'  #APEX_CSS#',
'  #THEME_CSS#',
'  #TEMPLATE_CSS#',
'  #THEME_STYLE_CSS#',
'  #APPLICATION_CSS#',
'  #PAGE_CSS#',
'  #FAVICONS#',
'  #HEAD#',
'  <meta name="viewport" content="width=device-width, initial-scale=1.0" />',
'</head>',
'<body class="t-PageBody t-PageBody--showLeft t-PageBody--hideActions no-anim t-PageTemplate--leftCol #PAGE_CSS_CLASSES#" #TEXT_DIRECTION# #ONLOAD# id="t_PageBody">',
'<a href="#main" id="t_Body_skipToContent">&APP_TEXT$UI_PAGE_SKIP_TO_CONTENT.</a>',
'#FORM_OPEN#',
'<header class="t-Header" id="t_Header" role="banner">',
'  #REGION_POSITION_07#',
'  <div class="t-Header-branding">',
'    <div class="t-Header-controls">',
'      <button class="t-Button t-Button--icon t-Button--header t-Button--headerTree" aria-label="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL"." title="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL"." id="t_Button_navControl" type="button"><span class="t-Header-'
||'controlsIcon" aria-hidden="true"></span></button>',
'    </div>',
'    <div class="t-Header-logo">',
'      <a href="#HOME_LINK#" class="t-Header-logo-link">#LOGO#</a>',
'      #AFTER_LOGO#',
'    </div>',
'    <div class="t-Header-navBar">',
'      <div class="t-Header-navBar--start">#BEFORE_NAVIGATION_BAR#</div>',
'      <div class="t-Header-navBar--center">#NAVIGATION_BAR#</div>',
'      <div class="t-Header-navBar--end">#AFTER_NAVIGATION_BAR#</div>',
'    </div>',
'  </div>',
'  <div class="t-Header-nav">#TOP_GLOBAL_NAVIGATION_LIST##REGION_POSITION_06#</div>',
'</header>',
''))
,p_box=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body">',
'  #SIDE_GLOBAL_NAVIGATION_LIST#',
'  <div class="t-Body-main">',
'    <div class="t-Body-title" id="t_Body_title">#REGION_POSITION_01#</div>',
'    <div class="t-Body-side" id="t_Body_side">#REGION_POSITION_02#</div>',
'    <div class="t-Body-content" id="t_Body_content">',
'      <main class="t-Body-mainContent" id="main">',
'        #SUCCESS_MESSAGE##NOTIFICATION_MESSAGE##GLOBAL_NOTIFICATION#',
'        <div class="t-Body-fullContent">#REGION_POSITION_08#</div>',
'        <div class="t-Body-contentInner">#BODY#</div>',
'      </main>',
'      <footer class="t-Footer" id="t_Footer" role="contentinfo">',
'        <div class="t-Footer-body">',
'          <div class="t-Footer-content">#REGION_POSITION_05#</div>',
'          <div class="t-Footer-apex">',
'            <div class="t-Footer-version">#APP_VERSION#</div>',
'            <div class="t-Footer-customize">#CUSTOMIZE#</div>',
'            #BUILT_WITH_LOVE_USING_APEX#',
'          </div>',
'        </div>',
'        <div class="t-Footer-top">',
'          <a href="#top" class="t-Footer-topButton" id="t_Footer_topButton" title="&"APP_TEXT$APEX.UI.BACK_TO_TOP"." aria-label="&"APP_TEXT$APEX.UI.BACK_TO_TOP"."><span class="a-Icon icon-up-chevron" aria-hidden="true"></span></a>',
'        </div>',
'      </footer>',
'    </div>',
'  </div>',
'</div>',
'<div class="t-Body-inlineDialogs" id="t_Body_inlineDialogs">#REGION_POSITION_04#</div>'))
,p_footer_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#FORM_CLOSE#',
'#DEVELOPER_TOOLBAR#',
'#APEX_JAVASCRIPT#',
'#GENERATED_CSS#',
'#THEME_JAVASCRIPT#',
'#TEMPLATE_JAVASCRIPT#',
'#APPLICATION_JAVASCRIPT#',
'#PAGE_JAVASCRIPT#  ',
'#GENERATED_JAVASCRIPT#',
'</body>',
'</html>'))
,p_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--success t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Success" role="region" aria-labelledby="page_success_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$APEX.TASK.EVENT.ACTION.SUCCESS"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_success_id" class="u-vh">#SUCCESS_MESSAGE_HEADING#</h2>',
'        </div>',
'         <div class="t-Alert-title" role="alert">#SUCCESS_MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_notification_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--warning t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Notification" role="region" aria-labelledby="page_warning_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$WARNING"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_warning_id" class="u-vh">#ERROR_MESSAGE_HEADING#</h2>',
'        </div>',
'        <div class="t-Alert-body" role="alert">#MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_navigation_bar=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ul class="t-NavigationBar" data-mode="classic">',
'  <li class="t-NavigationBar-item">',
'    <span class="t-Button t-Button--icon t-Button--noUI t-Button--header t-Button--navBar t-Button--headerUser">',
'      <span class="t-Icon a-Icon icon-user"></span>',
'      <span class="t-Button-label">&APP_USER.</span>',
'    </span>',
'  </li>#BAR_BODY#',
'</ul>'))
,p_navbar_entry=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavigationBar-item">',
'  <a class="t-Button t-Button--icon t-Button--header t-Button--navBar" href="#LINK#">',
'    <span class="t-Icon #IMAGE#"></span>',
'    <span class="t-Button-label">#TEXT#</span>',
'  </a>',
'</li>'))
,p_region_table_cattributes=>' summary="" cellpadding="0" border="0" cellspacing="0" width="100%"'
,p_breadcrumb_def_reg_pos=>'REGION_POSITION_01'
,p_theme_class_id=>17
,p_error_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--danger t-Alert--wizard t-Alert--defaultIcons">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-body">',
'        <h1 class="t-Alert-errorTitle">#MESSAGE#</h1>',
'        <p>#ADDITIONAL_INFO#</p>',
'        <div class="t-Alert-inset">#TECHNICAL_INFO#</div>',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      <button class="a-Error-back t-Button t-Button--hot w50p t-Button--large" type="button">#OK#</button>',
'    </div>',
'  </div>',
'</div>'))
,p_grid_type=>'FIXED'
,p_grid_max_columns=>12
,p_grid_always_use_max_columns=>true
,p_grid_has_column_span=>true
,p_grid_always_emit=>true
,p_grid_emit_empty_leading_cols=>true
,p_grid_emit_empty_trail_cols=>false
,p_grid_default_label_col_span=>2
,p_grid_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'#ROWS#',
'</div>'))
,p_grid_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="row #CSS_CLASSES#">',
'#COLUMNS#',
'</div>'))
,p_grid_column_template=>'<div class="col col-#COLUMN_SPAN_NUMBER# #CSS_CLASSES# #FIRST_LAST_COLUMN_ATTRIBUTES#" #ATTRIBUTES#>#CONTENT#</div>'
,p_grid_first_column_attributes=>'col-start'
,p_grid_last_column_attributes=>'col-end'
,p_dialog_browser_frame=>'MODAL'
,p_reference_id=>wwv_imp_util.get_subscription_id(2525196570560608698,2510,'left-side-column',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686433678932376298)
,p_theme_id=>42
,p_name=>'STICKY_HEADER_ON_MOBILE'
,p_static_id=>'sticky-header-on-mobile'
,p_display_name=>'Sticky Header on Mobile'
,p_display_sequence=>100
,p_page_template_id=>wwv_flow_imp.id(108686430094445376296)
,p_css_classes=>'js-pageStickyMobileHeader'
,p_template_types=>'PAGE'
,p_help_text=>'This will position the contents of the Breadcrumb Bar region position so it sticks to the top of the screen for small screens.'
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686430329110376297)
,p_page_template_id=>wwv_flow_imp.id(108686430094445376296)
,p_name=>'After Logo'
,p_placeholder=>'AFTER_LOGO'
,p_apexlang_name=>'afterLogo'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686430613348376297)
,p_page_template_id=>wwv_flow_imp.id(108686430094445376296)
,p_name=>'After Navigation Bar'
,p_placeholder=>'AFTER_NAVIGATION_BAR'
,p_apexlang_name=>'afterNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686433091077376298)
,p_page_template_id=>wwv_flow_imp.id(108686430094445376296)
,p_name=>'Banner'
,p_placeholder=>'REGION_POSITION_07'
,p_apexlang_name=>'banner'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686430984268376297)
,p_page_template_id=>wwv_flow_imp.id(108686430094445376296)
,p_name=>'Before Navigation Bar'
,p_placeholder=>'BEFORE_NAVIGATION_BAR'
,p_apexlang_name=>'beforeNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686431204272376297)
,p_page_template_id=>wwv_flow_imp.id(108686430094445376296)
,p_name=>'Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'body'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>8
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686431530415376297)
,p_page_template_id=>wwv_flow_imp.id(108686430094445376296)
,p_name=>'Breadcrumb Bar'
,p_placeholder=>'REGION_POSITION_01'
,p_apexlang_name=>'breadcrumbBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686432144440376298)
,p_page_template_id=>wwv_flow_imp.id(108686430094445376296)
,p_name=>'Dialogs, Drawers and Popups'
,p_placeholder=>'REGION_POSITION_04'
,p_apexlang_name=>'dialogsDrawersAndPopups'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686432442656376298)
,p_page_template_id=>wwv_flow_imp.id(108686430094445376296)
,p_name=>'Footer'
,p_placeholder=>'REGION_POSITION_05'
,p_apexlang_name=>'footer'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>8
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686433383807376298)
,p_page_template_id=>wwv_flow_imp.id(108686430094445376296)
,p_name=>'Full Width Content'
,p_placeholder=>'REGION_POSITION_08'
,p_apexlang_name=>'fullWidthContent'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>8
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686431876978376297)
,p_page_template_id=>wwv_flow_imp.id(108686430094445376296)
,p_name=>'Left Column'
,p_placeholder=>'REGION_POSITION_02'
,p_apexlang_name=>'leftColumn'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686432704467376298)
,p_page_template_id=>wwv_flow_imp.id(108686430094445376296)
,p_name=>'Top Navigation'
,p_placeholder=>'REGION_POSITION_06'
,p_apexlang_name=>'topNavigation'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/page/login
begin
wwv_flow_imp_shared.create_template(
 p_id=>wwv_flow_imp.id(108686437729404376300)
,p_theme_id=>42
,p_name=>'Login'
,p_static_id=>'login'
,p_internal_name=>'LOGIN'
,p_is_popup=>false
,p_javascript_code_onload=>'apex.theme42.initializePage.appLogin();'
,p_header_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html class="no-js #RTL_CLASS# page-&APP_PAGE_ID. app-&APP_ALIAS." lang="&BROWSER_LANGUAGE." #TEXT_DIRECTION#>',
'<head>',
'  <meta http-equiv="x-ua-compatible" content="IE=edge" />',
'  <meta charset="utf-8">',
'  <title>#TITLE#</title>',
'  #APEX_CSS#',
'  #THEME_CSS#',
'  #TEMPLATE_CSS#',
'  #THEME_STYLE_CSS#',
'  #APPLICATION_CSS#',
'  #PAGE_CSS#',
'  #FAVICONS#',
'  #HEAD#',
'  <meta name="viewport" content="width=device-width, initial-scale=1.0" />',
'</head>',
'<body class="t-PageBody--login t-PageTemplate--login no-anim #PAGE_CSS_CLASSES#" #TEXT_DIRECTION# #ONLOAD#>',
'#FORM_OPEN#',
'<div class="t-Login-bg">',
'  #BACKGROUND_IMAGE#',
'  <div class="t-Login-bgImg"></div>',
'</div>'))
,p_box=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Login-container">',
'  <header class="t-Login-containerHeader">#REGION_POSITION_01#</header>',
'  <main class="t-Login-containerBody" id="main">#SUCCESS_MESSAGE##NOTIFICATION_MESSAGE##GLOBAL_NOTIFICATION##BODY#</main>',
'  <footer class="t-Login-containerFooter">#REGION_POSITION_02#</footer>',
'</div>',
''))
,p_footer_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#FORM_CLOSE#',
'#DEVELOPER_TOOLBAR#',
'#APEX_JAVASCRIPT#',
'#GENERATED_CSS#',
'#THEME_JAVASCRIPT#',
'#TEMPLATE_JAVASCRIPT#',
'#APPLICATION_JAVASCRIPT#',
'#PAGE_JAVASCRIPT#',
'#GENERATED_JAVASCRIPT#',
'</body>',
'</html>'))
,p_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--success t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Success" role="region" aria-labelledby="page_success_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$APEX.TASK.EVENT.ACTION.SUCCESS"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_success_id" class="u-vh">#SUCCESS_MESSAGE_HEADING#</h2>',
'        </div>',
'         <div class="t-Alert-title" role="alert">#SUCCESS_MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_notification_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--warning t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Notification" role="region" aria-labelledby="page_warning_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$WARNING"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_warning_id" class="u-vh">#ERROR_MESSAGE_HEADING#</h2>',
'        </div>',
'        <div class="t-Alert-body" role="alert">#MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_region_table_cattributes=>' summary="" cellpadding="0" border="0" cellspacing="0" width="100%"'
,p_breadcrumb_def_reg_pos=>'REGION_POSITION_01'
,p_theme_class_id=>6
,p_error_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--danger t-Alert--wizard t-Alert--defaultIcons">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-body">',
'        <h1 class="t-Alert-errorTitle">#MESSAGE#</h1>',
'        <p>#ADDITIONAL_INFO#</p>',
'        <div class="t-Alert-inset">#TECHNICAL_INFO#</div>',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      <button class="a-Error-back t-Button t-Button--hot w50p t-Button--large" type="button">#OK#</button>',
'    </div>',
'  </div>',
'</div>'))
,p_grid_type=>'FIXED'
,p_grid_max_columns=>12
,p_grid_always_use_max_columns=>true
,p_grid_has_column_span=>true
,p_grid_always_emit=>true
,p_grid_emit_empty_leading_cols=>true
,p_grid_emit_empty_trail_cols=>false
,p_grid_default_label_col_span=>2
,p_grid_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'#ROWS#',
'</div>'))
,p_grid_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="row #CSS_CLASSES#">',
'#COLUMNS#',
'</div>'))
,p_grid_column_template=>'<div class="col col-#COLUMN_SPAN_NUMBER# #CSS_CLASSES# #FIRST_LAST_COLUMN_ATTRIBUTES#" #ATTRIBUTES#>#CONTENT#</div>'
,p_grid_first_column_attributes=>'col-start'
,p_grid_last_column_attributes=>'col-end'
,p_dialog_browser_frame=>'MODAL'
,p_reference_id=>wwv_imp_util.get_subscription_id(2099711150063350616,2510,'login',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686439466331376301)
,p_theme_id=>42
,p_name=>'PAGE_BACKGROUND_1'
,p_static_id=>'page-background-1'
,p_display_name=>'Background 1'
,p_display_sequence=>10
,p_page_template_id=>wwv_flow_imp.id(108686437729404376300)
,p_css_classes=>'t-LoginPage--bg1'
,p_group_id=>wwv_flow_imp.id(108686439209659376301)
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686439644466376301)
,p_theme_id=>42
,p_name=>'PAGE_BACKGROUND_2'
,p_static_id=>'page-background-2'
,p_display_name=>'Background 2'
,p_display_sequence=>20
,p_page_template_id=>wwv_flow_imp.id(108686437729404376300)
,p_css_classes=>'t-LoginPage--bg2'
,p_group_id=>wwv_flow_imp.id(108686439209659376301)
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686439864711376301)
,p_theme_id=>42
,p_name=>'PAGE_BACKGROUND_3'
,p_static_id=>'page-background-3'
,p_display_name=>'Background 3'
,p_display_sequence=>30
,p_page_template_id=>wwv_flow_imp.id(108686437729404376300)
,p_css_classes=>'t-LoginPage--bg3'
,p_group_id=>wwv_flow_imp.id(108686439209659376301)
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686440290345376301)
,p_theme_id=>42
,p_name=>'PAGE_LAYOUT_SPLIT'
,p_static_id=>'page-layout-split'
,p_display_name=>'Split'
,p_display_sequence=>1
,p_page_template_id=>wwv_flow_imp.id(108686437729404376300)
,p_css_classes=>'t-LoginPage--split'
,p_group_id=>wwv_flow_imp.id(108686440030791376301)
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686438082188376300)
,p_page_template_id=>wwv_flow_imp.id(108686437729404376300)
,p_name=>'Background Image'
,p_placeholder=>'BACKGROUND_IMAGE'
,p_apexlang_name=>'backgroundImage'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686438944276376301)
,p_page_template_id=>wwv_flow_imp.id(108686437729404376300)
,p_name=>'Body Footer'
,p_placeholder=>'REGION_POSITION_02'
,p_apexlang_name=>'bodyFooter'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686438650083376301)
,p_page_template_id=>wwv_flow_imp.id(108686437729404376300)
,p_name=>'Body Header'
,p_placeholder=>'REGION_POSITION_01'
,p_apexlang_name=>'bodyHeader'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686438323562376300)
,p_page_template_id=>wwv_flow_imp.id(108686437729404376300)
,p_name=>'Content Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'contentBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
end;
/
prompt --application/shared_components/user_interface/templates/page/marquee
begin
wwv_flow_imp_shared.create_template(
 p_id=>wwv_flow_imp.id(108686440313772376301)
,p_theme_id=>42
,p_name=>'Marquee'
,p_static_id=>'marquee'
,p_internal_name=>'MASTER_DETAIL'
,p_is_popup=>false
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyTableHeader#MIN#.js?v=#APEX_VERSION#',
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.apexTabs#MIN#.js?v=#APEX_VERSION#'))
,p_javascript_code_onload=>'apex.theme42.initializePage.masterDetail();'
,p_header_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html class="no-js #RTL_CLASS# page-&APP_PAGE_ID. app-&APP_ALIAS." lang="&BROWSER_LANGUAGE." #TEXT_DIRECTION#>',
'<head>',
'  <meta http-equiv="x-ua-compatible" content="IE=edge" />',
'  <meta charset="utf-8">',
'  <title>#TITLE#</title>',
'  #APEX_CSS#',
'  #THEME_CSS#',
'  #TEMPLATE_CSS#',
'  #THEME_STYLE_CSS#',
'  #APPLICATION_CSS#',
'  #PAGE_CSS#',
'  #FAVICONS#',
'  #HEAD#',
'  <meta name="viewport" content="width=device-width, initial-scale=1.0" />',
'</head>',
'<body class="t-PageBody t-PageBody--masterDetail t-PageBody--hideLeft no-anim t-PageTemplate--marquee #PAGE_CSS_CLASSES#" #TEXT_DIRECTION# #ONLOAD# id="t_PageBody">',
'<script #APEX_CSP_NONCE_ATTRIBUTE#>(sessionStorage.getItem("ORA_WWV_apex.toggleCore.right.&APP_ID..&APP_PAGE_ID..preferenceForExpanded") === "true") ? document.getElementById(''t_PageBody'').classList.add(''js-rightExpanded'') : document.getElementById('''
||'t_PageBody'').classList.add(''js-rightCollapsed'')</script>',
'<a href="#main" id="t_Body_skipToContent">&APP_TEXT$UI_PAGE_SKIP_TO_CONTENT.</a>',
'#FORM_OPEN#',
'<header class="t-Header" id="t_Header" role="banner">',
'  #REGION_POSITION_07#',
'  <div class="t-Header-branding">',
'    <div class="t-Header-controls">',
'      <button class="t-Button t-Button--icon t-Button--header t-Button--headerTree" aria-label="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL"." title="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL"." id="t_Button_navControl" type="button"><span class="t-Header-'
||'controlsIcon" aria-hidden="true"></span></button>',
'    </div>',
'    <div class="t-Header-logo">',
'      <a href="#HOME_LINK#" class="t-Header-logo-link">#LOGO#</a>',
'      #AFTER_LOGO#',
'    </div>',
'    <div class="t-Header-navBar">',
'      <div class="t-Header-navBar--start">#BEFORE_NAVIGATION_BAR#</div>',
'      <div class="t-Header-navBar--center">#NAVIGATION_BAR#</div>',
'      <div class="t-Header-navBar--end">#AFTER_NAVIGATION_BAR#</div>',
'    </div>',
'  </div>',
'  <div class="t-Header-nav">#TOP_GLOBAL_NAVIGATION_LIST##REGION_POSITION_06#</div>',
'</header>'))
,p_box=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body">',
'  #SIDE_GLOBAL_NAVIGATION_LIST#',
'  <div class="t-Body-main">',
'    <div class="t-Body-title" id="t_Body_title">#REGION_POSITION_01#</div>',
'    <div class="t-Body-content" id="t_Body_content">',
'      <main id="main" class="t-Body-mainContent">',
'        #SUCCESS_MESSAGE##NOTIFICATION_MESSAGE##GLOBAL_NOTIFICATION#',
'        <div class="t-Body-fullContent">#REGION_POSITION_08#</div>',
'        <div class="t-Body-info" id="t_Body_info">#REGION_POSITION_02#</div>',
'        <div class="t-Body-contentInner" role="main">#BODY#</div>',
'      </main>',
'      <footer class="t-Footer" id="t_Footer" role="contentinfo">',
'        <div class="t-Footer-body">',
'          <div class="t-Footer-content">#REGION_POSITION_05#</div>',
'          <div class="t-Footer-apex">',
'            <div class="t-Footer-version">#APP_VERSION#</div>',
'            <div class="t-Footer-customize">#CUSTOMIZE#</div>',
'            #BUILT_WITH_LOVE_USING_APEX#',
'          </div>',
'        </div>',
'        <div class="t-Footer-top">',
'          <a href="#top" class="t-Footer-topButton" id="t_Footer_topButton" title="&"APP_TEXT$APEX.UI.BACK_TO_TOP"." aria-label="&"APP_TEXT$APEX.UI.BACK_TO_TOP"."><span class="a-Icon icon-up-chevron" aria-hidden="true"></span></a>',
'        </div>',
'      </footer>',
'    </div>',
'  </div>',
'  <div class="t-Body-actions" id="t_Body_actions">',
'    <button class="t-Body-actionsToggle" title="#EXPAND_COLLAPSE_SIDE_COL_LABEL#" id="t_Button_rightControlButton" type="button"><span class="t-Body-actionsControlsIcon" aria-hidden="true"></span></button>',
'    <div class="t-Body-actionsContent" role="complementary">#REGION_POSITION_03#</div>',
'  </div>',
'</div>',
'<div class="t-Body-inlineDialogs" id="t_Body_inlineDialogs">#REGION_POSITION_04#</div>'))
,p_footer_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#FORM_CLOSE#',
'#DEVELOPER_TOOLBAR#',
'#APEX_JAVASCRIPT#',
'#GENERATED_CSS#',
'#THEME_JAVASCRIPT#',
'#TEMPLATE_JAVASCRIPT#',
'#APPLICATION_JAVASCRIPT#',
'#PAGE_JAVASCRIPT#  ',
'#GENERATED_JAVASCRIPT#',
'</body>',
'</html>'))
,p_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--success t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Success" role="region" aria-labelledby="page_success_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$APEX.TASK.EVENT.ACTION.SUCCESS"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_success_id" class="u-vh">#SUCCESS_MESSAGE_HEADING#</h2>',
'        </div>',
'         <div class="t-Alert-title" role="alert">#SUCCESS_MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_notification_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--warning t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Notification" role="region" aria-labelledby="page_warning_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$WARNING"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_warning_id" class="u-vh">#ERROR_MESSAGE_HEADING#</h2>',
'        </div>',
'        <div class="t-Alert-body" role="alert">#MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_navigation_bar=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ul class="t-NavigationBar" data-mode="classic">',
'  <li class="t-NavigationBar-item">',
'    <span class="t-Button t-Button--icon t-Button--noUI t-Button--header t-Button--navBar t-Button--headerUser">',
'      <span class="t-Icon a-Icon icon-user"></span>',
'      <span class="t-Button-label">&APP_USER.</span>',
'    </span>',
'  </li>#BAR_BODY#',
'</ul>'))
,p_navbar_entry=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavigationBar-item">',
'  <a class="t-Button t-Button--icon t-Button--header t-Button--navBar" href="#LINK#">',
'    <span class="t-Icon #IMAGE#"></span>',
'    <span class="t-Button-label">#TEXT#</span>',
'  </a>',
'</li>'))
,p_region_table_cattributes=>' summary="" cellpadding="0" border="0" cellspacing="0" width="100%"'
,p_sidebar_def_reg_pos=>'REGION_POSITION_03'
,p_breadcrumb_def_reg_pos=>'REGION_POSITION_01'
,p_theme_class_id=>17
,p_error_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--danger t-Alert--wizard t-Alert--defaultIcons">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-body">',
'        <h1 class="t-Alert-errorTitle">#MESSAGE#</h1>',
'        <p>#ADDITIONAL_INFO#</p>',
'        <div class="t-Alert-inset">#TECHNICAL_INFO#</div>',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      <button class="a-Error-back t-Button t-Button--hot w50p t-Button--large" type="button">#OK#</button>',
'    </div>',
'  </div>',
'</div>'))
,p_grid_type=>'FIXED'
,p_grid_max_columns=>12
,p_grid_always_use_max_columns=>true
,p_grid_has_column_span=>true
,p_grid_always_emit=>true
,p_grid_emit_empty_leading_cols=>true
,p_grid_emit_empty_trail_cols=>false
,p_grid_default_label_col_span=>2
,p_grid_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'#ROWS#',
'</div>'))
,p_grid_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="row #CSS_CLASSES#">',
'#COLUMNS#',
'</div>'))
,p_grid_column_template=>'<div class="col col-#COLUMN_SPAN_NUMBER# #CSS_CLASSES# #FIRST_LAST_COLUMN_ATTRIBUTES#" #ATTRIBUTES#>#CONTENT#</div>'
,p_grid_first_column_attributes=>'col-start'
,p_grid_last_column_attributes=>'col-end'
,p_dialog_browser_frame=>'MODAL'
,p_reference_id=>wwv_imp_util.get_subscription_id(1996914646461572319,2510,'marquee',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686444272982376303)
,p_theme_id=>42
,p_name=>'STICKY_HEADER_ON_MOBILE'
,p_static_id=>'sticky-header-on-mobile'
,p_display_name=>'Sticky Header on Mobile'
,p_display_sequence=>100
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_css_classes=>'js-pageStickyMobileHeader'
,p_template_types=>'PAGE'
,p_help_text=>'This will position the contents of the Breadcrumb Bar region position so it sticks to the top of the screen for small screens.'
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686440689438376302)
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_name=>'After Logo'
,p_placeholder=>'AFTER_LOGO'
,p_apexlang_name=>'afterLogo'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686440995605376302)
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_name=>'After Navigation Bar'
,p_placeholder=>'AFTER_NAVIGATION_BAR'
,p_apexlang_name=>'afterNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686443625338376303)
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_name=>'Banner'
,p_placeholder=>'REGION_POSITION_07'
,p_apexlang_name=>'banner'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686441242927376302)
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_name=>'Before Navigation Bar'
,p_placeholder=>'BEFORE_NAVIGATION_BAR'
,p_apexlang_name=>'beforeNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686441526561376302)
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_name=>'Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'body'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>8
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686441851814376302)
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_name=>'Breadcrumb Bar'
,p_placeholder=>'REGION_POSITION_01'
,p_apexlang_name=>'breadcrumbBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686442761148376302)
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_name=>'Dialogs, Drawers and Popups'
,p_placeholder=>'REGION_POSITION_04'
,p_apexlang_name=>'dialogsDrawersAndPopups'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686443096079376303)
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_name=>'Footer'
,p_placeholder=>'REGION_POSITION_05'
,p_apexlang_name=>'footer'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>8
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686443986662376303)
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_name=>'Full Width Content'
,p_placeholder=>'REGION_POSITION_08'
,p_apexlang_name=>'fullWidthContent'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>8
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686442139281376302)
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_name=>'Master Detail'
,p_placeholder=>'REGION_POSITION_02'
,p_apexlang_name=>'masterDetail'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>8
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686442469489376302)
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_name=>'Right Side Column'
,p_placeholder=>'REGION_POSITION_03'
,p_apexlang_name=>'rightSideColumn'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686443350906376303)
,p_page_template_id=>wwv_flow_imp.id(108686440313772376301)
,p_name=>'Top Navigation'
,p_placeholder=>'REGION_POSITION_06'
,p_apexlang_name=>'topNavigation'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/page/minimal_no_navigation
begin
wwv_flow_imp_shared.create_template(
 p_id=>wwv_flow_imp.id(108686444365296376303)
,p_theme_id=>42
,p_name=>'Minimal (No Navigation)'
,p_static_id=>'minimal-no-navigation'
,p_internal_name=>'MINIMAL_NO_NAVIGATION'
,p_is_popup=>false
,p_javascript_code_onload=>'apex.theme42.initializePage.noSideCol();'
,p_header_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html class="no-js #RTL_CLASS# page-&APP_PAGE_ID. app-&APP_ALIAS." lang="&BROWSER_LANGUAGE." #TEXT_DIRECTION#>',
'<head>',
'  <meta http-equiv="x-ua-compatible" content="IE=edge" />',
'  <meta charset="utf-8">',
'  <title>#TITLE#</title>',
'  #APEX_CSS#',
'  #THEME_CSS#',
'  #TEMPLATE_CSS#',
'  #THEME_STYLE_CSS#',
'  #APPLICATION_CSS#',
'  #PAGE_CSS#  ',
'  #FAVICONS#',
'  #HEAD#',
'  <meta name="viewport" content="width=device-width, initial-scale=1.0" />',
'</head>',
'<body class="t-PageBody t-PageBody--hideLeft t-PageBody--hideActions no-anim #PAGE_CSS_CLASSES# t-PageBody--noNav t-PageTemplate--minimal" #TEXT_DIRECTION# #ONLOAD# id="t_PageBody">',
'<a href="#main" id="t_Body_skipToContent">&APP_TEXT$UI_PAGE_SKIP_TO_CONTENT.</a>',
'#FORM_OPEN#',
'<header class="t-Header" id="t_Header" role="banner">',
'  #REGION_POSITION_07#',
'  <div class="t-Header-branding">',
'    <div class="t-Header-controls">',
'      <button class="t-Button t-Button--icon t-Button--header t-Button--headerTree" aria-label="#EXPAND_COLLAPSE_NAV_LABEL#" title="#EXPAND_COLLAPSE_NAV_LABEL#" id="t_Button_navControl" type="button"><span class="t-Icon fa fa-bars" aria-hidden="true"'
||'></span></button>',
'    </div>',
'    <div class="t-Header-logo">',
'      <a href="#HOME_LINK#" class="t-Header-logo-link">#LOGO#</a>',
'      #AFTER_LOGO#',
'    </div>',
'    <div class="t-Header-navBar">',
'      <div class="t-Header-navBar--start">#BEFORE_NAVIGATION_BAR#</div>',
'      <div class="t-Header-navBar--center">#NAVIGATION_BAR#</div>',
'      <div class="t-Header-navBar--end">#AFTER_NAVIGATION_BAR#</div>',
'    </div>',
'  </div>',
'</header>',
'    '))
,p_box=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body">',
'  <div class="t-Body-main">',
'    <div class="t-Body-title" id="t_Body_title">#REGION_POSITION_01#</div>',
'    <div class="t-Body-content" id="t_Body_content">',
'      <main id="main" class="t-Body-mainContent">',
'        #SUCCESS_MESSAGE##NOTIFICATION_MESSAGE##GLOBAL_NOTIFICATION#',
'        <div class="t-Body-fullContent">#REGION_POSITION_08#</div>',
'        <div class="t-Body-contentInner">#BODY#</div>',
'      </main>',
'      <footer class="t-Footer" id="t_Footer" role="contentinfo">',
'        <div class="t-Footer-body">',
'          <div class="t-Footer-content">#REGION_POSITION_05#</div>',
'          <div class="t-Footer-apex">',
'            <div class="t-Footer-version">#APP_VERSION#</div>',
'            <div class="t-Footer-customize">#CUSTOMIZE#</div>',
'            #BUILT_WITH_LOVE_USING_APEX#',
'          </div>',
'        </div>',
'        <div class="t-Footer-top">',
'          <a href="#top" class="t-Footer-topButton" id="t_Footer_topButton" title="&"APP_TEXT$APEX.UI.BACK_TO_TOP"." aria-label="&"APP_TEXT$APEX.UI.BACK_TO_TOP"."><span class="a-Icon icon-up-chevron" aria-hidden="true"></span></a>',
'        </div>',
'      </footer>',
'    </div>',
'  </div>',
'</div>',
'<div class="t-Body-inlineDialogs" id="t_Body_inlineDialogs">#REGION_POSITION_04#</div>'))
,p_footer_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#FORM_CLOSE#',
'#DEVELOPER_TOOLBAR#',
'#APEX_JAVASCRIPT#',
'#GENERATED_CSS#',
'#THEME_JAVASCRIPT#',
'#TEMPLATE_JAVASCRIPT#',
'#APPLICATION_JAVASCRIPT#',
'#PAGE_JAVASCRIPT#  ',
'#GENERATED_JAVASCRIPT#',
'</body>',
'</html>',
''))
,p_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--success t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Success" role="region" aria-labelledby="page_success_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$APEX.TASK.EVENT.ACTION.SUCCESS"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_success_id" class="u-vh">#SUCCESS_MESSAGE_HEADING#</h2>',
'        </div>',
'         <div class="t-Alert-title" role="alert">#SUCCESS_MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_notification_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--warning t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Notification" role="region" aria-labelledby="page_warning_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$WARNING"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_warning_id" class="u-vh">#ERROR_MESSAGE_HEADING#</h2>',
'        </div>',
'        <div class="t-Alert-body" role="alert">#MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_navigation_bar=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ul class="t-NavigationBar t-NavigationBar--classic" data-mode="classic">',
'  <li class="t-NavigationBar-item">',
'    <span class="t-Button t-Button--icon t-Button--noUI t-Button--header t-Button--navBar t-Button--headerUser">',
'      <span class="t-Icon a-Icon icon-user"></span>',
'      <span class="t-Button-label">&APP_USER.</span>',
'    </span>',
'  </li>#BAR_BODY#',
'</ul>'))
,p_navbar_entry=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavigationBar-item">',
'  <a class="t-Button t-Button--icon t-Button--header" href="#LINK#">',
'    <span class="t-Icon #IMAGE#"></span>',
'    <span class="t-Button-label">#TEXT#</span>',
'  </a>',
'</li>'))
,p_region_table_cattributes=>' summary="" cellpadding="0" border="0" cellspacing="0" width="100%"'
,p_breadcrumb_def_reg_pos=>'REGION_POSITION_01'
,p_theme_class_id=>4
,p_error_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--danger t-Alert--wizard t-Alert--defaultIcons">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-body">',
'        <h1 class="t-Alert-errorTitle">#MESSAGE#</h1>',
'        <p>#ADDITIONAL_INFO#</p>',
'        <div class="t-Alert-inset">#TECHNICAL_INFO#</div>',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      <button class="a-Error-back t-Button t-Button--hot w50p t-Button--large" type="button">#OK#</button>',
'    </div>',
'  </div>',
'</div>'))
,p_grid_type=>'FIXED'
,p_grid_max_columns=>12
,p_grid_always_use_max_columns=>true
,p_grid_has_column_span=>true
,p_grid_always_emit=>true
,p_grid_emit_empty_leading_cols=>true
,p_grid_emit_empty_trail_cols=>false
,p_grid_default_label_col_span=>2
,p_grid_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'#ROWS#',
'</div>'))
,p_grid_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="row #CSS_CLASSES#">',
'#COLUMNS#',
'</div>'))
,p_grid_column_template=>'<div class="col col-#COLUMN_SPAN_NUMBER# #CSS_CLASSES# #FIRST_LAST_COLUMN_ATTRIBUTES#" #ATTRIBUTES#>#CONTENT#</div>'
,p_grid_first_column_attributes=>'col-start'
,p_grid_last_column_attributes=>'col-end'
,p_dialog_browser_frame=>'MODAL'
,p_reference_id=>wwv_imp_util.get_subscription_id(2977628563533209425,2510,'minimal-no-navigation',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686447649747376305)
,p_theme_id=>42
,p_name=>'STICKY_HEADER_ON_MOBILE'
,p_static_id=>'sticky-header-on-mobile'
,p_display_name=>'Sticky Header on Mobile'
,p_display_sequence=>100
,p_page_template_id=>wwv_flow_imp.id(108686444365296376303)
,p_css_classes=>'js-pageStickyMobileHeader'
,p_template_types=>'PAGE'
,p_help_text=>'This will position the contents of the Breadcrumb Bar region position so it sticks to the top of the screen for small screens.'
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686444626470376303)
,p_page_template_id=>wwv_flow_imp.id(108686444365296376303)
,p_name=>'After Logo'
,p_placeholder=>'AFTER_LOGO'
,p_apexlang_name=>'afterLogo'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686444996503376304)
,p_page_template_id=>wwv_flow_imp.id(108686444365296376303)
,p_name=>'After Navigation Bar'
,p_placeholder=>'AFTER_NAVIGATION_BAR'
,p_apexlang_name=>'afterNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686447033514376305)
,p_page_template_id=>wwv_flow_imp.id(108686444365296376303)
,p_name=>'Banner'
,p_placeholder=>'REGION_POSITION_07'
,p_apexlang_name=>'banner'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686445207791376304)
,p_page_template_id=>wwv_flow_imp.id(108686444365296376303)
,p_name=>'Before Navigation Bar'
,p_placeholder=>'BEFORE_NAVIGATION_BAR'
,p_apexlang_name=>'beforeNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686445566592376304)
,p_page_template_id=>wwv_flow_imp.id(108686444365296376303)
,p_name=>'Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'body'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686445881418376304)
,p_page_template_id=>wwv_flow_imp.id(108686444365296376303)
,p_name=>'Breadcrumb Bar'
,p_placeholder=>'REGION_POSITION_01'
,p_apexlang_name=>'breadcrumbBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686446116331376304)
,p_page_template_id=>wwv_flow_imp.id(108686444365296376303)
,p_name=>'Dialogs, Drawers and Popups'
,p_placeholder=>'REGION_POSITION_04'
,p_apexlang_name=>'dialogsDrawersAndPopups'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686446454681376304)
,p_page_template_id=>wwv_flow_imp.id(108686444365296376303)
,p_name=>'Footer'
,p_placeholder=>'REGION_POSITION_05'
,p_apexlang_name=>'footer'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686447339759376305)
,p_page_template_id=>wwv_flow_imp.id(108686444365296376303)
,p_name=>'Full Width Content'
,p_placeholder=>'REGION_POSITION_08'
,p_apexlang_name=>'fullWidthContent'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686446796071376305)
,p_page_template_id=>wwv_flow_imp.id(108686444365296376303)
,p_name=>'Top Navigation'
,p_placeholder=>'REGION_POSITION_06'
,p_apexlang_name=>'topNavigation'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/page/modal_dialog
begin
wwv_flow_imp_shared.create_template(
 p_id=>wwv_flow_imp.id(108686447713868376305)
,p_theme_id=>42
,p_name=>'Modal Dialog'
,p_static_id=>'modal-dialog'
,p_internal_name=>'MODAL_DIALOG'
,p_is_popup=>true
,p_javascript_code_onload=>'apex.theme42.initializePage.modalDialog();'
,p_header_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html class="no-js #RTL_CLASS# page-&APP_PAGE_ID. app-&APP_ALIAS." lang="&BROWSER_LANGUAGE." #TEXT_DIRECTION#>',
'<head>',
'  <meta http-equiv="x-ua-compatible" content="IE=edge" />',
'  <meta charset="utf-8">',
'  <title>#TITLE#</title>',
'  #APEX_CSS#',
'  #THEME_CSS#',
'  #TEMPLATE_CSS#',
'  #THEME_STYLE_CSS#',
'  #APPLICATION_CSS#',
'  #PAGE_CSS#',
'  #FAVICONS#',
'  #HEAD#',
'  <meta name="viewport" content="width=device-width, initial-scale=1.0" />',
'</head>',
'<body class="t-Dialog-page t-Dialog-page--standard t-PageTemplate--dialog #DIALOG_CSS_CLASSES# #PAGE_CSS_CLASSES#" #TEXT_DIRECTION# #ONLOAD#>',
'#FORM_OPEN#'))
,p_box=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Dialog" role="dialog" aria-label="#TITLE#">',
'  <div class="t-Dialog-header">#REGION_POSITION_01#</div>',
'  <div class="t-Dialog-bodyWrapperOut">',
'    <div class="t-Dialog-bodyWrapperIn">',
'      <div class="t-Dialog-body" role="main">#SUCCESS_MESSAGE##NOTIFICATION_MESSAGE##GLOBAL_NOTIFICATION##BODY#</div>',
'    </div>',
'  </div>',
'  <div class="t-Dialog-footer">#REGION_POSITION_03#</div>',
'</div>'))
,p_footer_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#FORM_CLOSE#',
'#DEVELOPER_TOOLBAR#',
'#APEX_JAVASCRIPT#',
'#GENERATED_CSS#',
'#THEME_JAVASCRIPT#',
'#TEMPLATE_JAVASCRIPT#',
'#APPLICATION_JAVASCRIPT#',
'#PAGE_JAVASCRIPT#  ',
'#GENERATED_JAVASCRIPT#',
'</body>',
'</html>'))
,p_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--success t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Success" role="region" aria-labelledby="page_success_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$APEX.TASK.EVENT.ACTION.SUCCESS"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_success_id" class="u-vh">#SUCCESS_MESSAGE_HEADING#</h2>',
'        </div>',
'         <div class="t-Alert-title" role="alert">#SUCCESS_MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_notification_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--warning t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Notification" role="region" aria-labelledby="page_warning_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$WARNING"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_warning_id" class="u-vh">#ERROR_MESSAGE_HEADING#</h2>',
'        </div>',
'        <div class="t-Alert-body" role="alert">#MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_region_table_cattributes=>' summary="" cellpadding="0" border="0" cellspacing="0" width="100%"'
,p_breadcrumb_def_reg_pos=>'REGION_POSITION_01'
,p_theme_class_id=>3
,p_error_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--danger t-Alert--wizard t-Alert--defaultIcons">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-body">',
'        <h1 class="t-Alert-errorTitle">#MESSAGE#</h1>',
'        <p>#ADDITIONAL_INFO#</p>',
'        <div class="t-Alert-inset">#TECHNICAL_INFO#</div>',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      <button class="a-Error-back t-Button t-Button--hot w50p t-Button--large" type="button">#OK#</button>',
'    </div>',
'  </div>',
'</div>'))
,p_grid_type=>'FIXED'
,p_grid_max_columns=>12
,p_grid_always_use_max_columns=>true
,p_grid_has_column_span=>true
,p_grid_always_emit=>true
,p_grid_emit_empty_leading_cols=>true
,p_grid_emit_empty_trail_cols=>false
,p_grid_default_label_col_span=>2
,p_grid_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'#ROWS#',
'</div>'))
,p_grid_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="row #CSS_CLASSES#">',
'#COLUMNS#',
'</div>'))
,p_grid_column_template=>'<div class="col col-#COLUMN_SPAN_NUMBER# #CSS_CLASSES# #FIRST_LAST_COLUMN_ATTRIBUTES#" #ATTRIBUTES#>#CONTENT#</div>'
,p_grid_first_column_attributes=>'col-start'
,p_grid_last_column_attributes=>'col-end'
,p_dialog_js_init_code=>'apex.theme42.dialog(#PAGE_URL#,{title:#TITLE#,h:#DIALOG_HEIGHT#,w:#DIALOG_WIDTH#,mxw:#DIALOG_MAX_WIDTH#,modal:#IS_MODAL#,dialog:#DIALOG#,dlgCls:''t-Dialog-page--standard ''+#DIALOG_CSS_CLASSES#,#DIALOG_ATTRIBUTES#},#PAGE_CSS_CLASSES#,#TRIGGERING_ELEMEN'
||'T#)'
,p_dialog_js_close_code=>'apex.theme42.dialog.close(#IS_MODAL#,#TARGET#)'
,p_dialog_js_cancel_code=>'apex.theme42.dialog.cancel(#IS_MODAL#)'
,p_dialog_height=>'auto'
,p_dialog_width=>'720'
,p_dialog_max_width=>'960'
,p_dialog_browser_frame=>'MODAL'
,p_reference_id=>wwv_imp_util.get_subscription_id(2098960803539086924,2510,'modal-dialog',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686448923885376306)
,p_theme_id=>42
,p_name=>'REMOVE_BODY_PADDING'
,p_static_id=>'remove-body-padding'
,p_display_name=>'Remove Body Padding'
,p_display_sequence=>20
,p_page_template_id=>wwv_flow_imp.id(108686447713868376305)
,p_css_classes=>'t-Dialog--noPadding'
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686449186320376306)
,p_theme_id=>42
,p_name=>'STRETCH_TO_FIT_WINDOW'
,p_static_id=>'stretch-to-fit-window'
,p_display_name=>'Stretch to Fit Window'
,p_display_sequence=>1
,p_page_template_id=>wwv_flow_imp.id(108686447713868376305)
,p_css_classes=>'ui-dialog--stretch'
,p_template_types=>'PAGE'
,p_help_text=>'Stretch the dialog to fit the browser window.'
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686448024598376305)
,p_page_template_id=>wwv_flow_imp.id(108686447713868376305)
,p_name=>'Content Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'contentBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686448676554376306)
,p_page_template_id=>wwv_flow_imp.id(108686447713868376305)
,p_name=>'Dialog Footer'
,p_placeholder=>'REGION_POSITION_03'
,p_apexlang_name=>'dialogFooter'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686448392719376305)
,p_page_template_id=>wwv_flow_imp.id(108686447713868376305)
,p_name=>'Dialog Header'
,p_placeholder=>'REGION_POSITION_01'
,p_apexlang_name=>'dialogHeader'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/page/right_side_column
begin
wwv_flow_imp_shared.create_template(
 p_id=>wwv_flow_imp.id(108686449229890376306)
,p_theme_id=>42
,p_name=>'Right Side Column'
,p_static_id=>'right-side-column'
,p_internal_name=>'RIGHT_SIDE_COLUMN'
,p_is_popup=>false
,p_javascript_code_onload=>'apex.theme42.initializePage.rightSideCol();'
,p_header_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html class="no-js #RTL_CLASS# page-&APP_PAGE_ID. app-&APP_ALIAS." lang="&BROWSER_LANGUAGE." #TEXT_DIRECTION#>',
'<head>',
'  <meta http-equiv="x-ua-compatible" content="IE=edge" />',
'  <meta charset="utf-8"> ',
'  <title>#TITLE#</title>',
'  #APEX_CSS#',
'  #THEME_CSS#',
'  #TEMPLATE_CSS#',
'  #THEME_STYLE_CSS#',
'  #APPLICATION_CSS#',
'  #PAGE_CSS#',
'  #FAVICONS#',
'  #HEAD#',
'  <meta name="viewport" content="width=device-width, initial-scale=1.0" />',
'</head>',
'<body class="t-PageBody t-PageBody--hideLeft no-anim t-PageTemplate--rightSideCol #PAGE_CSS_CLASSES#" #TEXT_DIRECTION# #ONLOAD# id="t_PageBody">',
'<script #APEX_CSP_NONCE_ATTRIBUTE#>(sessionStorage.getItem("ORA_WWV_apex.toggleCore.right.&APP_ID..&APP_PAGE_ID..preferenceForExpanded") === "true") ? document.getElementById(''t_PageBody'').classList.add(''js-rightExpanded'') : document.getElementById('''
||'t_PageBody'').classList.add(''js-rightCollapsed'')</script>',
'<a href="#main" id="t_Body_skipToContent">&APP_TEXT$UI_PAGE_SKIP_TO_CONTENT.</a>',
'#FORM_OPEN#',
'<header class="t-Header" id="t_Header" role="banner">',
'  #REGION_POSITION_07#',
'  <div class="t-Header-branding">',
'    <div class="t-Header-controls">',
'      <button class="t-Button t-Button--icon t-Button--header t-Button--headerTree" aria-label="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL"." title="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL"." id="t_Button_navControl" type="button"><span class="t-Header-'
||'controlsIcon" aria-hidden="true"></span></button>',
'    </div>',
'    <div class="t-Header-logo">',
'      <a href="#HOME_LINK#" class="t-Header-logo-link">#LOGO#</a>',
'      #AFTER_LOGO#',
'    </div>',
'    <div class="t-Header-navBar">',
'      <div class="t-Header-navBar--start">#BEFORE_NAVIGATION_BAR#</div>',
'      <div class="t-Header-navBar--center">#NAVIGATION_BAR#</div>',
'      <div class="t-Header-navBar--end">#AFTER_NAVIGATION_BAR#</div>',
'    </div>',
'  </div>',
'  <div class="t-Header-nav">#TOP_GLOBAL_NAVIGATION_LIST##REGION_POSITION_06#</div>',
'</header>'))
,p_box=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body">',
'  #SIDE_GLOBAL_NAVIGATION_LIST#',
'  <div class="t-Body-main">',
'    <div class="t-Body-title" id="t_Body_title">#REGION_POSITION_01#</div>',
'    <div class="t-Body-content" id="t_Body_content">',
'      <main id="main" class="t-Body-mainContent">',
'        #SUCCESS_MESSAGE##NOTIFICATION_MESSAGE##GLOBAL_NOTIFICATION#',
'        <div class="t-Body-fullContent">#REGION_POSITION_08#</div>',
'        <div class="t-Body-contentInner">#BODY#</div>',
'      </main>',
'      <footer class="t-Footer" id="t_Footer" role="contentinfo">',
'        <div class="t-Footer-body">',
'          <div class="t-Footer-content">#REGION_POSITION_05#</div>',
'          <div class="t-Footer-apex">',
'            <div class="t-Footer-version">#APP_VERSION#</div>',
'            <div class="t-Footer-customize">#CUSTOMIZE#</div>',
'            #BUILT_WITH_LOVE_USING_APEX#',
'          </div>',
'        </div>',
'        <div class="t-Footer-top">',
'          <a href="#top" class="t-Footer-topButton" id="t_Footer_topButton" title="&"APP_TEXT$APEX.UI.BACK_TO_TOP"." aria-label="&"APP_TEXT$APEX.UI.BACK_TO_TOP"."><span class="a-Icon icon-up-chevron" aria-hidden="true"></span></a>',
'        </div>',
'      </footer>',
'    </div>',
'  </div>',
'  <div class="t-Body-actions" id="t_Body_actions">',
'    <button class="t-Body-actionsToggle" aria-label="#EXPAND_COLLAPSE_SIDE_COL_LABEL#" title="#EXPAND_COLLAPSE_SIDE_COL_LABEL#" id="t_Button_rightControlButton" type="button"><span class="t-Body-actionsControlsIcon" aria-hidden="true"></span></button'
||'>',
'    <div class="t-Body-actionsContent" role="complementary">#REGION_POSITION_03#</div>',
'  </div>',
'</div>',
'<div class="t-Body-inlineDialogs" id="t_Body_inlineDialogs">#REGION_POSITION_04#</div>'))
,p_footer_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#FORM_CLOSE#',
'#DEVELOPER_TOOLBAR#',
'#APEX_JAVASCRIPT#',
'#GENERATED_CSS#',
'#THEME_JAVASCRIPT#',
'#TEMPLATE_JAVASCRIPT#',
'#APPLICATION_JAVASCRIPT#',
'#PAGE_JAVASCRIPT#  ',
'#GENERATED_JAVASCRIPT#',
'</body>',
'</html>'))
,p_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--success t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Success" role="region" aria-labelledby="page_success_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$APEX.TASK.EVENT.ACTION.SUCCESS"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_success_id" class="u-vh">#SUCCESS_MESSAGE_HEADING#</h2>',
'        </div>',
'         <div class="t-Alert-title" role="alert">#SUCCESS_MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_notification_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--warning t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Notification" role="region" aria-labelledby="page_warning_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$WARNING"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_warning_id" class="u-vh">#ERROR_MESSAGE_HEADING#</h2>',
'        </div>',
'        <div class="t-Alert-body" role="alert">#MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_navigation_bar=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ul class="t-NavigationBar" data-mode="classic">',
'  <li class="t-NavigationBar-item">',
'    <span class="t-Button t-Button--icon t-Button--noUI t-Button--header t-Button--navBar t-Button--headerUser">',
'      <span class="t-Icon a-Icon icon-user"></span>',
'      <span class="t-Button-label">&APP_USER.</span>',
'    </span>',
'  </li>#BAR_BODY#',
'</ul>'))
,p_navbar_entry=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavigationBar-item">',
'  <a class="t-Button t-Button--icon t-Button--header t-Button--navBar" href="#LINK#">',
'    <span class="t-Icon #IMAGE#"></span>',
'    <span class="t-Button-label">#TEXT#</span>',
'  </a>',
'</li>'))
,p_region_table_cattributes=>' summary="" cellpadding="0" border="0" cellspacing="0" width="100%"'
,p_sidebar_def_reg_pos=>'REGION_POSITION_03'
,p_breadcrumb_def_reg_pos=>'REGION_POSITION_01'
,p_theme_class_id=>17
,p_error_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--danger t-Alert--wizard t-Alert--defaultIcons">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-body">',
'        <h1 class="t-Alert-errorTitle">#MESSAGE#</h1>',
'        <p>#ADDITIONAL_INFO#</p>',
'        <div class="t-Alert-inset">#TECHNICAL_INFO#</div>',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      <button class="a-Error-back t-Button t-Button--hot w50p t-Button--large" type="button">#OK#</button>',
'    </div>',
'  </div>',
'</div>'))
,p_grid_type=>'FIXED'
,p_grid_max_columns=>12
,p_grid_always_use_max_columns=>true
,p_grid_has_column_span=>true
,p_grid_always_emit=>true
,p_grid_emit_empty_leading_cols=>true
,p_grid_emit_empty_trail_cols=>false
,p_grid_default_label_col_span=>2
,p_grid_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'#ROWS#',
'</div>'))
,p_grid_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="row #CSS_CLASSES#">',
'#COLUMNS#',
'</div>'))
,p_grid_column_template=>'<div class="col col-#COLUMN_SPAN_NUMBER# #CSS_CLASSES# #FIRST_LAST_COLUMN_ATTRIBUTES#" #ATTRIBUTES#>#CONTENT#</div>'
,p_grid_first_column_attributes=>'col-start'
,p_grid_last_column_attributes=>'col-end'
,p_dialog_browser_frame=>'MODAL'
,p_reference_id=>wwv_imp_util.get_subscription_id(2525200116240651575,2510,'right-side-column',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686452810175376308)
,p_theme_id=>42
,p_name=>'STICKY_HEADER_ON_MOBILE'
,p_static_id=>'sticky-header-on-mobile'
,p_display_name=>'Sticky Header on Mobile'
,p_display_sequence=>100
,p_page_template_id=>wwv_flow_imp.id(108686449229890376306)
,p_css_classes=>'js-pageStickyMobileHeader'
,p_template_types=>'PAGE'
,p_help_text=>'This will position the contents of the Breadcrumb Bar region position so it sticks to the top of the screen for small screens.'
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686449566677376306)
,p_page_template_id=>wwv_flow_imp.id(108686449229890376306)
,p_name=>'After Logo'
,p_placeholder=>'AFTER_LOGO'
,p_apexlang_name=>'afterLogo'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686449824200376306)
,p_page_template_id=>wwv_flow_imp.id(108686449229890376306)
,p_name=>'After Navigation Bar'
,p_placeholder=>'AFTER_NAVIGATION_BAR'
,p_apexlang_name=>'afterNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686452205198376308)
,p_page_template_id=>wwv_flow_imp.id(108686449229890376306)
,p_name=>'Banner'
,p_placeholder=>'REGION_POSITION_07'
,p_apexlang_name=>'banner'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686450124971376307)
,p_page_template_id=>wwv_flow_imp.id(108686449229890376306)
,p_name=>'Before Navigation Bar'
,p_placeholder=>'BEFORE_NAVIGATION_BAR'
,p_apexlang_name=>'beforeNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686450491156376307)
,p_page_template_id=>wwv_flow_imp.id(108686449229890376306)
,p_name=>'Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'body'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>8
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686450702476376307)
,p_page_template_id=>wwv_flow_imp.id(108686449229890376306)
,p_name=>'Breadcrumb Bar'
,p_placeholder=>'REGION_POSITION_01'
,p_apexlang_name=>'breadcrumbBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686451392953376307)
,p_page_template_id=>wwv_flow_imp.id(108686449229890376306)
,p_name=>'Dialogs, Drawers and Popups'
,p_placeholder=>'REGION_POSITION_04'
,p_apexlang_name=>'dialogsDrawersAndPopups'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686451669282376307)
,p_page_template_id=>wwv_flow_imp.id(108686449229890376306)
,p_name=>'Footer'
,p_placeholder=>'REGION_POSITION_05'
,p_apexlang_name=>'footer'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>8
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686452527965376308)
,p_page_template_id=>wwv_flow_imp.id(108686449229890376306)
,p_name=>'Full Width Content'
,p_placeholder=>'REGION_POSITION_08'
,p_apexlang_name=>'fullWidthContent'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>8
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686451072900376307)
,p_page_template_id=>wwv_flow_imp.id(108686449229890376306)
,p_name=>'Right Column'
,p_placeholder=>'REGION_POSITION_03'
,p_apexlang_name=>'rightColumn'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686451906603376307)
,p_page_template_id=>wwv_flow_imp.id(108686449229890376306)
,p_name=>'Top Navigation'
,p_placeholder=>'REGION_POSITION_06'
,p_apexlang_name=>'topNavigation'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/page/standard
begin
wwv_flow_imp_shared.create_template(
 p_id=>wwv_flow_imp.id(108686452912030376308)
,p_theme_id=>42
,p_name=>'Standard'
,p_static_id=>'standard'
,p_internal_name=>'STANDARD'
,p_is_popup=>false
,p_javascript_code_onload=>'apex.theme42.initializePage.noSideCol();'
,p_header_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html class="no-js #RTL_CLASS# page-&APP_PAGE_ID. app-&APP_ALIAS." lang="&BROWSER_LANGUAGE." #TEXT_DIRECTION#>',
'<head>',
'  <meta http-equiv="x-ua-compatible" content="IE=edge" />',
'  <meta charset="utf-8">',
'  <title>#TITLE#</title>',
'  #APEX_CSS#',
'  #THEME_CSS#',
'  #TEMPLATE_CSS#',
'  #THEME_STYLE_CSS#',
'  #APPLICATION_CSS#',
'  #PAGE_CSS#',
'  #FAVICONS#',
'  #HEAD#',
'  <meta name="viewport" content="width=device-width, initial-scale=1.0" />',
'</head>',
'<body class="t-PageBody t-PageBody--hideLeft t-PageBody--hideActions no-anim t-PageTemplate--standard #PAGE_CSS_CLASSES#" #TEXT_DIRECTION# #ONLOAD# id="t_PageBody">',
'<a href="#main" id="t_Body_skipToContent">&APP_TEXT$UI_PAGE_SKIP_TO_CONTENT.</a>',
'#FORM_OPEN#',
'<header class="t-Header" id="t_Header" role="banner">',
'  #REGION_POSITION_07#',
'  <div class="t-Header-branding">',
'    <div class="t-Header-controls">',
'      <button class="t-Button t-Button--icon t-Button--header t-Button--headerTree" aria-label="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL"." title="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL"." id="t_Button_navControl" type="button"><span class="t-Header-'
||'controlsIcon" aria-hidden="true"></span></button>',
'    </div>',
'    <div class="t-Header-logo">',
'      <a href="#HOME_LINK#" class="t-Header-logo-link">#LOGO#</a>',
'      #AFTER_LOGO#',
'    </div>',
'    <div class="t-Header-navBar">',
'      <div class="t-Header-navBar--start">#BEFORE_NAVIGATION_BAR#</div>',
'      <div class="t-Header-navBar--center">#NAVIGATION_BAR#</div>',
'      <div class="t-Header-navBar--end">#AFTER_NAVIGATION_BAR#</div>',
'    </div>',
'  </div>',
'  <div class="t-Header-nav">#TOP_GLOBAL_NAVIGATION_LIST##REGION_POSITION_06#</div>',
'</header>',
''))
,p_box=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body">',
'  #SIDE_GLOBAL_NAVIGATION_LIST#',
'  <div class="t-Body-main">',
'    <div class="t-Body-title" id="t_Body_title">#REGION_POSITION_01#</div>',
'    <div class="t-Body-content" id="t_Body_content">',
'      <main id="main" class="t-Body-mainContent">',
'        #SUCCESS_MESSAGE##NOTIFICATION_MESSAGE##GLOBAL_NOTIFICATION#',
'        <div class="t-Body-fullContent">#REGION_POSITION_08#</div>',
'        <div class="t-Body-contentInner">#BODY#</div>',
'      </main>',
'      <footer class="t-Footer" id="t_Footer" role="contentinfo">',
'        <div class="t-Footer-body">',
'          <div class="t-Footer-content">#REGION_POSITION_05#</div>',
'          <div class="t-Footer-apex">',
'            <div class="t-Footer-version">#APP_VERSION#</div>',
'            <div class="t-Footer-customize">#CUSTOMIZE#</div>',
'            #BUILT_WITH_LOVE_USING_APEX#',
'          </div>',
'        </div>',
'        <div class="t-Footer-top">',
'          <a href="#top" class="t-Footer-topButton" id="t_Footer_topButton" title="&"APP_TEXT$APEX.UI.BACK_TO_TOP"." aria-label="&"APP_TEXT$APEX.UI.BACK_TO_TOP"."><span class="a-Icon icon-up-chevron" aria-hidden="true"></span></a>',
'        </div>',
'      </footer>',
'    </div>',
'  </div>',
'</div>',
'<div class="t-Body-inlineDialogs" id="t_Body_inlineDialogs">#REGION_POSITION_04#</div>'))
,p_footer_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#FORM_CLOSE#',
'#DEVELOPER_TOOLBAR#',
'#APEX_JAVASCRIPT#',
'#GENERATED_CSS#',
'#THEME_JAVASCRIPT#',
'#TEMPLATE_JAVASCRIPT#',
'#APPLICATION_JAVASCRIPT#',
'#PAGE_JAVASCRIPT#  ',
'#GENERATED_JAVASCRIPT#',
'</body>',
'</html>',
''))
,p_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--success t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Success" role="region" aria-labelledby="page_success_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$APEX.TASK.EVENT.ACTION.SUCCESS"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_success_id" class="u-vh">#SUCCESS_MESSAGE_HEADING#</h2>',
'        </div>',
'         <div class="t-Alert-title" role="alert">#SUCCESS_MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_notification_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--warning t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Notification" role="region" aria-labelledby="page_warning_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$WARNING"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_warning_id" class="u-vh">#ERROR_MESSAGE_HEADING#</h2>',
'        </div>',
'        <div class="t-Alert-body" role="alert">#MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_navigation_bar=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ul class="t-NavigationBar t-NavigationBar--classic" data-mode="classic">',
'  <li class="t-NavigationBar-item">',
'    <span class="t-Button t-Button--icon t-Button--noUI t-Button--header t-Button--navBar t-Button--headerUser">',
'      <span class="t-Icon a-Icon icon-user"></span>',
'      <span class="t-Button-label">&APP_USER.</span>',
'    </span>',
'  </li>#BAR_BODY#',
'</ul>'))
,p_navbar_entry=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavigationBar-item">',
'  <a class="t-Button t-Button--icon t-Button--header" href="#LINK#">',
'    <span class="t-Icon #IMAGE#"></span>',
'    <span class="t-Button-label">#TEXT#</span>',
'  </a>',
'</li>'))
,p_region_table_cattributes=>' summary="" cellpadding="0" border="0" cellspacing="0" width="100%"'
,p_breadcrumb_def_reg_pos=>'REGION_POSITION_01'
,p_theme_class_id=>1
,p_error_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--danger t-Alert--wizard t-Alert--defaultIcons">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-body">',
'        <h1 class="t-Alert-errorTitle">#MESSAGE#</h1>',
'        <p>#ADDITIONAL_INFO#</p>',
'        <div class="t-Alert-inset">#TECHNICAL_INFO#</div>',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      <button class="a-Error-back t-Button t-Button--hot w50p t-Button--large" type="button">#OK#</button>',
'    </div>',
'  </div>',
'</div>'))
,p_grid_type=>'FIXED'
,p_grid_max_columns=>12
,p_grid_always_use_max_columns=>true
,p_grid_has_column_span=>true
,p_grid_always_emit=>true
,p_grid_emit_empty_leading_cols=>true
,p_grid_emit_empty_trail_cols=>false
,p_grid_default_label_col_span=>2
,p_grid_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'#ROWS#',
'</div>'))
,p_grid_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="row #CSS_CLASSES#">',
'#COLUMNS#',
'</div>'))
,p_grid_column_template=>'<div class="col col-#COLUMN_SPAN_NUMBER# #CSS_CLASSES# #FIRST_LAST_COLUMN_ATTRIBUTES#" #ATTRIBUTES#>#CONTENT#</div>'
,p_grid_first_column_attributes=>'col-start'
,p_grid_last_column_attributes=>'col-end'
,p_dialog_browser_frame=>'MODAL'
,p_reference_id=>wwv_imp_util.get_subscription_id(4070909157481059304,2510,'standard',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686456237194376309)
,p_theme_id=>42
,p_name=>'STICKY_HEADER_ON_MOBILE'
,p_static_id=>'sticky-header-on-mobile'
,p_display_name=>'Sticky Header on Mobile'
,p_display_sequence=>100
,p_page_template_id=>wwv_flow_imp.id(108686452912030376308)
,p_css_classes=>'js-pageStickyMobileHeader'
,p_template_types=>'PAGE'
,p_help_text=>'This will position the contents of the Breadcrumb Bar region position so it sticks to the top of the screen for small screens.'
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686453262192376308)
,p_page_template_id=>wwv_flow_imp.id(108686452912030376308)
,p_name=>'After Logo'
,p_placeholder=>'AFTER_LOGO'
,p_apexlang_name=>'afterLogo'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686453547177376308)
,p_page_template_id=>wwv_flow_imp.id(108686452912030376308)
,p_name=>'After Navigation Bar'
,p_placeholder=>'AFTER_NAVIGATION_BAR'
,p_apexlang_name=>'afterNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686455696925376309)
,p_page_template_id=>wwv_flow_imp.id(108686452912030376308)
,p_name=>'Banner'
,p_placeholder=>'REGION_POSITION_07'
,p_apexlang_name=>'banner'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686453830240376308)
,p_page_template_id=>wwv_flow_imp.id(108686452912030376308)
,p_name=>'Before Navigation Bar'
,p_placeholder=>'BEFORE_NAVIGATION_BAR'
,p_apexlang_name=>'beforeNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686454116981376309)
,p_page_template_id=>wwv_flow_imp.id(108686452912030376308)
,p_name=>'Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'body'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686454449930376309)
,p_page_template_id=>wwv_flow_imp.id(108686452912030376308)
,p_name=>'Breadcrumb Bar'
,p_placeholder=>'REGION_POSITION_01'
,p_apexlang_name=>'breadcrumbBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686454725676376309)
,p_page_template_id=>wwv_flow_imp.id(108686452912030376308)
,p_name=>'Dialogs, Drawers and Popups'
,p_placeholder=>'REGION_POSITION_04'
,p_apexlang_name=>'dialogsDrawersAndPopups'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686455005778376309)
,p_page_template_id=>wwv_flow_imp.id(108686452912030376308)
,p_name=>'Footer'
,p_placeholder=>'REGION_POSITION_05'
,p_apexlang_name=>'footer'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686455981441376309)
,p_page_template_id=>wwv_flow_imp.id(108686452912030376308)
,p_name=>'Full Width Content'
,p_placeholder=>'REGION_POSITION_08'
,p_apexlang_name=>'fullWidthContent'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686455364908376309)
,p_page_template_id=>wwv_flow_imp.id(108686452912030376308)
,p_name=>'Top Navigation'
,p_placeholder=>'REGION_POSITION_06'
,p_apexlang_name=>'topNavigation'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/page/wizard_modal_dialog
begin
wwv_flow_imp_shared.create_template(
 p_id=>wwv_flow_imp.id(108686456385195376309)
,p_theme_id=>42
,p_name=>'Wizard Modal Dialog'
,p_static_id=>'wizard-modal-dialog'
,p_internal_name=>'WIZARD_MODAL_DIALOG'
,p_is_popup=>true
,p_javascript_code_onload=>'apex.theme42.initializePage.wizardModal();'
,p_header_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html class="no-js #RTL_CLASS# page-&APP_PAGE_ID. app-&APP_ALIAS." lang="&BROWSER_LANGUAGE." #TEXT_DIRECTION#>',
'<head>',
'  <meta http-equiv="x-ua-compatible" content="IE=edge" />',
'  <meta charset="utf-8">',
'  <title>#TITLE#</title>',
'  #APEX_CSS#',
'  #THEME_CSS#',
'  #TEMPLATE_CSS#',
'  #THEME_STYLE_CSS#',
'  #APPLICATION_CSS#',
'  #PAGE_CSS#',
'  #FAVICONS#',
'  #HEAD#',
'  <meta name="viewport" content="width=device-width, initial-scale=1.0" />',
'</head>',
'<body class="t-Dialog-page t-Dialog-page--wizard t-PageTemplate--wizard #DIALOG_CSS_CLASSES# #PAGE_CSS_CLASSES#" #TEXT_DIRECTION# #ONLOAD#>',
'#FORM_OPEN#'))
,p_box=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Dialog" role="dialog" aria-label="#TITLE#">',
'  <div class="t-Dialog-header">#REGION_POSITION_01#</div>',
'  <div class="t-Dialog-bodyWrapperOut">',
'    <div class="t-Dialog-bodyWrapperIn">',
'      <div class="t-Dialog-body" role="main">#SUCCESS_MESSAGE##NOTIFICATION_MESSAGE##GLOBAL_NOTIFICATION##BODY#</div>',
'    </div>',
'  </div>',
'  <div class="t-Dialog-footer">#REGION_POSITION_03#</div>',
'</div>'))
,p_footer_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#FORM_CLOSE#',
'#DEVELOPER_TOOLBAR#',
'#APEX_JAVASCRIPT#',
'#GENERATED_CSS#',
'#THEME_JAVASCRIPT#',
'#TEMPLATE_JAVASCRIPT#',
'#APPLICATION_JAVASCRIPT#',
'#PAGE_JAVASCRIPT#  ',
'#GENERATED_JAVASCRIPT#',
'</body>',
'</html>'))
,p_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--success t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Success" role="region" aria-labelledby="page_success_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$APEX.TASK.EVENT.ACTION.SUCCESS"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_success_id" class="u-vh">#SUCCESS_MESSAGE_HEADING#</h2>',
'        </div>',
'         <div class="t-Alert-title" role="alert">#SUCCESS_MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_notification_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--warning t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Notification" role="region" aria-labelledby="page_warning_id">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon" role="img" aria-label=''&"APP_TEXT$WARNING"!HTML.''></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 id="page_warning_id" class="u-vh">#ERROR_MESSAGE_HEADING#</h2>',
'        </div>',
'        <div class="t-Alert-body" role="alert">#MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" aria-label="#CLOSE_NOTIFICATION#" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_region_table_cattributes=>' summary="" cellpadding="0" border="0" cellspacing="0" width="100%"'
,p_theme_class_id=>3
,p_error_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--danger t-Alert--wizard t-Alert--defaultIcons">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-body">',
'        <h1 class="t-Alert-errorTitle">#MESSAGE#</h1>',
'        <p>#ADDITIONAL_INFO#</p>',
'        <div class="t-Alert-inset">#TECHNICAL_INFO#</div>',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      <button class="a-Error-back t-Button t-Button--hot w50p t-Button--large" type="button">#OK#</button>',
'    </div>',
'  </div>',
'</div>'))
,p_grid_type=>'FIXED'
,p_grid_max_columns=>12
,p_grid_always_use_max_columns=>true
,p_grid_has_column_span=>true
,p_grid_always_emit=>true
,p_grid_emit_empty_leading_cols=>true
,p_grid_emit_empty_trail_cols=>false
,p_grid_default_label_col_span=>2
,p_grid_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'#ROWS#',
'</div>'))
,p_grid_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="row #CSS_CLASSES#">',
'#COLUMNS#',
'</div>'))
,p_grid_column_template=>'<div class="col col-#COLUMN_SPAN_NUMBER# #CSS_CLASSES# #FIRST_LAST_COLUMN_ATTRIBUTES#" #ATTRIBUTES#>#CONTENT#</div>'
,p_grid_first_column_attributes=>'col-start'
,p_grid_last_column_attributes=>'col-end'
,p_dialog_js_init_code=>'apex.theme42.dialog(#PAGE_URL#,{title:#TITLE#,h:#DIALOG_HEIGHT#,w:#DIALOG_WIDTH#,mxw:#DIALOG_MAX_WIDTH#,modal:#IS_MODAL#,dialog:#DIALOG#,dlgCls:''t-Dialog-page--wizard ''+#DIALOG_CSS_CLASSES#,#DIALOG_ATTRIBUTES#},#PAGE_CSS_CLASSES#,#TRIGGERING_ELEMENT#'
||')'
,p_dialog_js_close_code=>'apex.theme42.dialog.close(#IS_MODAL#,#TARGET#)'
,p_dialog_js_cancel_code=>'apex.theme42.dialog.cancel(#IS_MODAL#)'
,p_dialog_height=>'auto'
,p_dialog_width=>'720'
,p_dialog_max_width=>'960'
,p_dialog_browser_frame=>'MODAL'
,p_reference_id=>wwv_imp_util.get_subscription_id(2120348229686426515,2510,'wizard-modal-dialog',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686457504288376310)
,p_theme_id=>42
,p_name=>'REMOVE_BODY_PADDING'
,p_static_id=>'remove-body-padding'
,p_display_name=>'Remove Body Padding'
,p_display_sequence=>20
,p_page_template_id=>wwv_flow_imp.id(108686456385195376309)
,p_css_classes=>'t-Dialog--noPadding'
,p_template_types=>'PAGE'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686457740007376310)
,p_theme_id=>42
,p_name=>'STRETCH_TO_FIT_WINDOW'
,p_static_id=>'stretch-to-fit-window'
,p_display_name=>'Stretch to Fit Window'
,p_display_sequence=>10
,p_page_template_id=>wwv_flow_imp.id(108686456385195376309)
,p_css_classes=>'ui-dialog--stretch'
,p_template_types=>'PAGE'
,p_help_text=>'Stretch the dialog to fit the browser window.'
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686456607947376310)
,p_page_template_id=>wwv_flow_imp.id(108686456385195376309)
,p_name=>'Wizard Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'wizardBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686457285506376310)
,p_page_template_id=>wwv_flow_imp.id(108686456385195376309)
,p_name=>'Wizard Buttons'
,p_placeholder=>'REGION_POSITION_03'
,p_apexlang_name=>'wizardButtons'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686456944403376310)
,p_page_template_id=>wwv_flow_imp.id(108686456385195376309)
,p_name=>'Wizard Progress Bar'
,p_placeholder=>'REGION_POSITION_01'
,p_apexlang_name=>'wizardProgressBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/button/icon
begin
wwv_flow_imp_shared.create_button_templates(
 p_id=>wwv_flow_imp.id(108687402663099376385)
,p_template_name=>'Icon'
,p_static_id=>'icon'
,p_internal_name=>'ICON'
,p_template=>'<button class="t-Button t-Button--noLabel  t-Button--icon #BUTTON_CSS_CLASSES#" #BUTTON_ATTRIBUTES# #ONCLICK# type="button" id="#BUTTON_ID#" title="#LABEL!ATTR#" aria-label="#LABEL!ATTR#"><span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true"></s'
||'pan></button>'
,p_hot_template=>'<button class="t-Button t-Button--noLabel t-Button--icon #BUTTON_CSS_CLASSES# t-Button--hot" #BUTTON_ATTRIBUTES# #ONCLICK# type="button" id="#BUTTON_ID#" title="#LABEL!ATTR#" aria-label="#LABEL!ATTR#"><span class="t-Icon #ICON_CSS_CLASSES#" aria-hidd'
||'en="true"></span></button>'
,p_reference_id=>wwv_imp_util.get_subscription_id(2347660919680321258,2530,'icon',8842,null,'universal-theme')
,p_translate_this_template=>'N'
,p_theme_class_id=>5
,p_theme_id=>42
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687403091653376385)
,p_theme_id=>42
,p_name=>'PUSH'
,p_static_id=>'push'
,p_display_name=>'Push'
,p_display_sequence=>20
,p_button_template_id=>wwv_flow_imp.id(108687402663099376385)
,p_css_classes=>'t-Button--hoverIconPush'
,p_group_id=>wwv_flow_imp.id(108687402807761376385)
,p_template_types=>'BUTTON'
,p_help_text=>'The icon will animate to the right or left on button hover or focus.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687403231481376385)
,p_theme_id=>42
,p_name=>'SPIN'
,p_static_id=>'spin'
,p_display_name=>'Spin'
,p_display_sequence=>10
,p_button_template_id=>wwv_flow_imp.id(108687402663099376385)
,p_css_classes=>'t-Button--hoverIconSpin'
,p_group_id=>wwv_flow_imp.id(108687402807761376385)
,p_template_types=>'BUTTON'
,p_help_text=>'The icon will spin on button hover or focus.'
);
end;
/
prompt --application/shared_components/user_interface/templates/button/text
begin
wwv_flow_imp_shared.create_button_templates(
 p_id=>wwv_flow_imp.id(108687403324028376385)
,p_template_name=>'Text'
,p_static_id=>'text'
,p_internal_name=>'TEXT'
,p_template=>'<button class="t-Button #BUTTON_CSS_CLASSES#" type="button" #BUTTON_ATTRIBUTES# #ONCLICK# id="#BUTTON_ID#"><span class="t-Button-label">#LABEL#</span></button>'
,p_hot_template=>'<button class="t-Button t-Button--hot #BUTTON_CSS_CLASSES#" type="button" #BUTTON_ATTRIBUTES# #ONCLICK# id="#BUTTON_ID#"><span class="t-Button-label">#LABEL#</span></button>'
,p_reference_id=>wwv_imp_util.get_subscription_id(4070916158035059322,2530,'text',8842,null,'universal-theme')
,p_translate_this_template=>'N'
,p_theme_class_id=>1
,p_theme_id=>42
);
end;
/
prompt --application/shared_components/user_interface/templates/button/text_with_icon
begin
wwv_flow_imp_shared.create_button_templates(
 p_id=>wwv_flow_imp.id(108687403489826376385)
,p_template_name=>'Text with Icon'
,p_static_id=>'text-with-icon'
,p_internal_name=>'TEXT_WITH_ICON'
,p_template=>'<button class="t-Button t-Button--icon #BUTTON_CSS_CLASSES#" #BUTTON_ATTRIBUTES# #ONCLICK# type="button" id="#BUTTON_ID#"><span class="t-Icon t-Icon--left #ICON_CSS_CLASSES#" aria-hidden="true"></span><span class="t-Button-label">#LABEL#</span><span '
||'class="t-Icon t-Icon--right #ICON_CSS_CLASSES#" aria-hidden="true"></span></button>'
,p_hot_template=>'<button class="t-Button t-Button--icon #BUTTON_CSS_CLASSES# t-Button--hot" #BUTTON_ATTRIBUTES# #ONCLICK# type="button" id="#BUTTON_ID#"><span class="t-Icon t-Icon--left #ICON_CSS_CLASSES#" aria-hidden="true"></span><span class="t-Button-label">#LABEL'
||'#</span><span class="t-Icon t-Icon--right #ICON_CSS_CLASSES#" aria-hidden="true"></span></button>'
,p_reference_id=>wwv_imp_util.get_subscription_id(2081382742158699622,2530,'text-with-icon',8842,null,'universal-theme')
,p_translate_this_template=>'N'
,p_theme_class_id=>4
,p_preset_template_options=>'t-Button--iconLeft'
,p_theme_id=>42
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687403694251376386)
,p_theme_id=>42
,p_name=>'HIDE_ICON_ON_DESKTOP'
,p_static_id=>'hide-icon-on-desktop'
,p_display_name=>'Hide Icon on Desktop'
,p_display_sequence=>20
,p_button_template_id=>wwv_flow_imp.id(108687403489826376385)
,p_css_classes=>'t-Button--desktopHideIcon'
,p_template_types=>'BUTTON'
,p_help_text=>'This template options hides the button icon on large screens.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687403873721376386)
,p_theme_id=>42
,p_name=>'HIDE_LABEL_ON_MOBILE'
,p_static_id=>'hide-label-on-mobile'
,p_display_name=>'Hide Label on Mobile'
,p_display_sequence=>10
,p_button_template_id=>wwv_flow_imp.id(108687403489826376385)
,p_css_classes=>'t-Button--mobileHideLabel'
,p_template_types=>'BUTTON'
,p_help_text=>'This template options hides the button label on small screens.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687404470961376386)
,p_theme_id=>42
,p_name=>'PUSH'
,p_static_id=>'push'
,p_display_name=>'Push'
,p_display_sequence=>20
,p_button_template_id=>wwv_flow_imp.id(108687403489826376385)
,p_css_classes=>'t-Button--hoverIconPush'
,p_group_id=>wwv_flow_imp.id(108687402807761376385)
,p_template_types=>'BUTTON'
,p_help_text=>'The icon will animate to the right or left on button hover or focus.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687404847925376386)
,p_theme_id=>42
,p_name=>'SPIN'
,p_static_id=>'spin'
,p_display_name=>'Spin'
,p_display_sequence=>10
,p_button_template_id=>wwv_flow_imp.id(108687403489826376385)
,p_css_classes=>'t-Button--hoverIconSpin'
,p_group_id=>wwv_flow_imp.id(108687402807761376385)
,p_template_types=>'BUTTON'
,p_help_text=>'The icon will spin on button hover or focus.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687404237201376386)
,p_theme_id=>42
,p_name=>'LEFTICON'
,p_static_id=>'lefticon'
,p_display_name=>'Left'
,p_display_sequence=>10
,p_button_template_id=>wwv_flow_imp.id(108687403489826376385)
,p_css_classes=>'t-Button--iconLeft'
,p_group_id=>wwv_flow_imp.id(108687404030413376386)
,p_template_types=>'BUTTON'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687404601471376386)
,p_theme_id=>42
,p_name=>'RIGHTICON'
,p_static_id=>'righticon'
,p_display_name=>'Right'
,p_display_sequence=>20
,p_button_template_id=>wwv_flow_imp.id(108687403489826376385)
,p_css_classes=>'t-Button--iconRight'
,p_group_id=>wwv_flow_imp.id(108687404030413376386)
,p_template_types=>'BUTTON'
);
end;
/
prompt --application/shared_components/user_interface/templates/region/alert
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686457851246376310)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert #REGION_CSS_CLASSES#" id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-header">',
'        <h2 class="t-Alert-title" id="#REGION_STATIC_ID#_heading" data-apex-heading>#TITLE#</h2>',
'      </div>',
'      <div class="t-Alert-body">#BODY##SUB_REGIONS#</div>',
'    </div>',
'    <div class="t-Alert-buttons">#PREVIOUS##CLOSE##CREATE##NEXT#</div>',
'  </div>',
'</div>'))
,p_page_plug_template_name=>'Alert'
,p_static_id=>'alert'
,p_internal_name=>'ALERT'
,p_plug_table_bgcolor=>'#ffffff'
,p_theme_id=>42
,p_theme_class_id=>21
,p_preset_template_options=>'t-Alert--horizontal:t-Alert--defaultIcons:t-Alert--warning'
,p_plug_heading_bgcolor=>'#ffffff'
,p_plug_font_size=>'-1'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_reference_id=>wwv_imp_util.get_subscription_id(2039236646100190748,2540,'alert',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686459950639376311)
,p_theme_id=>42
,p_name=>'COLOREDBACKGROUND'
,p_static_id=>'coloredbackground'
,p_display_name=>'Highlight Background'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_css_classes=>'t-Alert--colorBG'
,p_template_types=>'REGION'
,p_help_text=>'Set alert background color to that of the alert type (warning, success, etc.)'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686461744569376312)
,p_theme_id=>42
,p_name=>'HORIZONTAL'
,p_static_id=>'horizontal'
,p_display_name=>'Horizontal'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_css_classes=>'t-Alert--horizontal'
,p_group_id=>wwv_flow_imp.id(108686461563155376312)
,p_template_types=>'REGION'
,p_help_text=>'Show horizontal alert with buttons to the right.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686462980968376313)
,p_theme_id=>42
,p_name=>'WIZARD'
,p_static_id=>'wizard'
,p_display_name=>'Wizard'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_css_classes=>'t-Alert--wizard'
,p_group_id=>wwv_flow_imp.id(108686461563155376312)
,p_template_types=>'REGION'
,p_help_text=>'Show the alert in a wizard style region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686461354395376312)
,p_theme_id=>42
,p_name=>'HIDE_ICONS'
,p_static_id=>'hide-icons'
,p_display_name=>'Hide Icons'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_css_classes=>'t-Alert--noIcon'
,p_group_id=>wwv_flow_imp.id(108686461168362376312)
,p_template_types=>'REGION'
,p_help_text=>'Hides alert icons'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686462185033376312)
,p_theme_id=>42
,p_name=>'SHOW_CUSTOM_ICONS'
,p_static_id=>'show-custom-icons'
,p_display_name=>'Show Custom Icons'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_css_classes=>'t-Alert--customIcons'
,p_group_id=>wwv_flow_imp.id(108686461168362376312)
,p_template_types=>'REGION'
,p_help_text=>'Set custom icons by modifying the Alert Region''s Icon CSS Classes property.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686462561460376313)
,p_theme_id=>42
,p_name=>'USEDEFAULTICONS'
,p_static_id=>'usedefaulticons'
,p_display_name=>'Show Default Icons'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_css_classes=>'t-Alert--defaultIcons'
,p_group_id=>wwv_flow_imp.id(108686461168362376312)
,p_template_types=>'REGION'
,p_help_text=>'Uses default icons for alert types.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686460715558376312)
,p_theme_id=>42
,p_name=>'HIDDENHEADER'
,p_static_id=>'hiddenheader'
,p_display_name=>'Hidden but Accessible'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_css_classes=>'t-Alert--accessibleHeading'
,p_group_id=>wwv_flow_imp.id(108686460592891376312)
,p_template_types=>'REGION'
,p_help_text=>'Visually hides the alert title, but assistive technologies can still read it.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686460992572376312)
,p_theme_id=>42
,p_name=>'HIDDENHEADERNOAT'
,p_static_id=>'hiddenheadernoat'
,p_display_name=>'Hidden'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_css_classes=>'t-Alert--removeHeading js-removeLandmark'
,p_group_id=>wwv_flow_imp.id(108686460592891376312)
,p_template_types=>'REGION'
,p_help_text=>'Hides the Alert Title from being displayed.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686460376253376312)
,p_theme_id=>42
,p_name=>'DANGER'
,p_static_id=>'danger'
,p_display_name=>'Danger'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_css_classes=>'t-Alert--danger'
,p_group_id=>wwv_flow_imp.id(108686460114363376311)
,p_template_types=>'REGION'
,p_help_text=>'Show an error or danger alert.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686461938885376312)
,p_theme_id=>42
,p_name=>'INFORMATION'
,p_static_id=>'information'
,p_display_name=>'Information'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_css_classes=>'t-Alert--info'
,p_group_id=>wwv_flow_imp.id(108686460114363376311)
,p_template_types=>'REGION'
,p_help_text=>'Show informational alert.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686462393331376313)
,p_theme_id=>42
,p_name=>'SUCCESS'
,p_static_id=>'success'
,p_display_name=>'Success'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_css_classes=>'t-Alert--success'
,p_group_id=>wwv_flow_imp.id(108686460114363376311)
,p_template_types=>'REGION'
,p_help_text=>'Show success alert.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686462723819376313)
,p_theme_id=>42
,p_name=>'WARNING'
,p_static_id=>'warning'
,p_display_name=>'Warning'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_css_classes=>'t-Alert--warning'
,p_group_id=>wwv_flow_imp.id(108686460114363376311)
,p_template_types=>'REGION'
,p_help_text=>'Show a warning alert.'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686458431171376311)
,p_plug_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_name=>'Close'
,p_placeholder=>'CLOSE'
,p_apexlang_name=>'close'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686458754817376311)
,p_plug_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_name=>'Create'
,p_placeholder=>'CREATE'
,p_apexlang_name=>'create'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686459072430376311)
,p_plug_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686459378827376311)
,p_plug_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686458111041376311)
,p_plug_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686459690656376311)
,p_plug_template_id=>wwv_flow_imp.id(108686457851246376310)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/blank_with_attributes
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686463002021376313)
,p_layout=>'TABLE'
,p_template=>'<div id="#REGION_STATIC_ID#" class="#REGION_CSS_CLASSES#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>#PREVIOUS##BODY##SUB_REGIONS##NEXT#</div>'
,p_page_plug_template_name=>'Blank with Attributes'
,p_static_id=>'blank-with-attributes'
,p_internal_name=>'BLANK_WITH_ATTRIBUTES'
,p_theme_id=>42
,p_theme_class_id=>7
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_reference_id=>wwv_imp_util.get_subscription_id(4499993862448380551,2540,'blank-with-attributes',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686463689249376313)
,p_plug_template_id=>wwv_flow_imp.id(108686463002021376313)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686463981081376313)
,p_plug_template_id=>wwv_flow_imp.id(108686463002021376313)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686463340367376313)
,p_plug_template_id=>wwv_flow_imp.id(108686463002021376313)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686464241009376313)
,p_plug_template_id=>wwv_flow_imp.id(108686463002021376313)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/blank_with_attributes_no_grid
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686464440374376313)
,p_layout=>'TABLE'
,p_template=>'<div id="#REGION_STATIC_ID#" class="#REGION_CSS_CLASSES#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>#PREVIOUS##BODY##SUB_REGIONS##NEXT#</div>'
,p_page_plug_template_name=>'Blank with Attributes (No Grid)'
,p_static_id=>'blank-with-attributes-no-grid'
,p_internal_name=>'BLANK_WITH_ATTRIBUTES_NO_GRID'
,p_theme_id=>42
,p_theme_class_id=>7
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_reference_id=>wwv_imp_util.get_subscription_id(3369790999010910123,2540,'blank-with-attributes-no-grid',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686465000520376314)
,p_plug_template_id=>wwv_flow_imp.id(108686464440374376313)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686465372497376314)
,p_plug_template_id=>wwv_flow_imp.id(108686464440374376313)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686464779287376314)
,p_plug_template_id=>wwv_flow_imp.id(108686464440374376313)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686465617622376314)
,p_plug_template_id=>wwv_flow_imp.id(108686464440374376313)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/buttons_container
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686465806812376314)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-ButtonRegion t-Form--floatLeft #REGION_CSS_CLASSES#" id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
'  <div class="t-ButtonRegion-wrap">',
'    <div class="t-ButtonRegion-col t-ButtonRegion-col--left"><div class="t-ButtonRegion-buttons">#PREVIOUS##CLOSE##DELETE#</div></div>',
'    <div class="t-ButtonRegion-col t-ButtonRegion-col--content">',
'      #BODY#',
'      <div class="t-ButtonRegion-buttons">#CHANGE#</div>',
'      #SUB_REGIONS#',
'    </div>',
'    <div class="t-ButtonRegion-col t-ButtonRegion-col--right"><div class="t-ButtonRegion-buttons">#EDIT##CREATE##NEXT#</div></div>',
'  </div>',
'</div>'))
,p_page_plug_template_name=>'Buttons Container'
,p_static_id=>'buttons-container'
,p_internal_name=>'BUTTONS_CONTAINER'
,p_plug_table_bgcolor=>'#ffffff'
,p_theme_id=>42
,p_theme_class_id=>17
,p_plug_heading_bgcolor=>'#ffffff'
,p_plug_font_size=>'-1'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_reference_id=>wwv_imp_util.get_subscription_id(2124982336649579661,2540,'buttons-container',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686470065797376316)
,p_theme_id=>42
,p_name=>'STICK_TO_BOTTOM'
,p_static_id=>'stick-to-bottom'
,p_display_name=>'Stick to Bottom for Mobile'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_css_classes=>'t-ButtonRegion--stickToBottom'
,p_template_types=>'REGION'
,p_help_text=>'This will position the button container region to the bottom of the screen for small screens.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686469491009376316)
,p_theme_id=>42
,p_name=>'NOPADDING'
,p_static_id=>'nopadding'
,p_display_name=>'No Padding'
,p_display_sequence=>3
,p_region_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_css_classes=>'t-ButtonRegion--noPadding'
,p_group_id=>wwv_flow_imp.id(108686469212808376316)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686469840778376316)
,p_theme_id=>42
,p_name=>'SLIMPADDING'
,p_static_id=>'slimpadding'
,p_display_name=>'Slim Padding'
,p_display_sequence=>5
,p_region_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_css_classes=>'t-ButtonRegion--slimPadding'
,p_group_id=>wwv_flow_imp.id(108686469212808376316)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686469021076376316)
,p_theme_id=>42
,p_name=>'BORDERLESS'
,p_static_id=>'borderless'
,p_display_name=>'Borderless'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_css_classes=>'t-ButtonRegion--noBorder'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686469674651376316)
,p_theme_id=>42
,p_name=>'REMOVEUIDECORATION'
,p_static_id=>'removeuidecoration'
,p_display_name=>'Remove UI Decoration'
,p_display_sequence=>4
,p_region_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_css_classes=>'t-ButtonRegion--noUI'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686466432551376315)
,p_plug_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_name=>'Change'
,p_placeholder=>'CHANGE'
,p_apexlang_name=>'change'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686466731108376315)
,p_plug_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_name=>'Close'
,p_placeholder=>'CLOSE'
,p_apexlang_name=>'close'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686467056014376315)
,p_plug_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_name=>'Create'
,p_placeholder=>'CREATE'
,p_apexlang_name=>'create'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686467375457376315)
,p_plug_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_name=>'Delete'
,p_placeholder=>'DELETE'
,p_apexlang_name=>'delete'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686467689236376315)
,p_plug_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_name=>'Edit'
,p_placeholder=>'EDIT'
,p_apexlang_name=>'edit'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686467922643376315)
,p_plug_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686468275749376315)
,p_plug_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686466187951376314)
,p_plug_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686468515777376316)
,p_plug_template_id=>wwv_flow_imp.id(108686465806812376314)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
end;
/
prompt --application/shared_components/user_interface/templates/region/cards_container
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686470154079376316)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-CardsRegion #REGION_CSS_CLASSES#" id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
'  <div class="t-Region-orderBy">#ORDER_BY_ITEM#</div>',
'  #BODY#',
'  #SUB_REGIONS#',
'</div>'))
,p_page_plug_template_name=>'Cards Container'
,p_static_id=>'cards-container'
,p_internal_name=>'CARDS_CONTAINER'
,p_theme_id=>42
,p_theme_class_id=>21
,p_default_template_options=>'u-colors'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_reference_id=>wwv_imp_util.get_subscription_id(2071277712695139743,2540,'cards-container',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686471318058376317)
,p_theme_id=>42
,p_name=>'APPLY_THEME_COLORS'
,p_static_id=>'apply-theme-colors'
,p_display_name=>'Apply Theme Colors'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686470154079376316)
,p_css_classes=>'u-colors'
,p_template_types=>'REGION'
,p_help_text=>'Applies the colors from the theme''s color palette to the icons or initials within cards.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686471585481376317)
,p_theme_id=>42
,p_name=>'STYLE_A'
,p_static_id=>'style-a'
,p_display_name=>'Style A'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686470154079376316)
,p_css_classes=>'t-CardsRegion--styleA'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686471752492376318)
,p_theme_id=>42
,p_name=>'STYLE_B'
,p_static_id=>'style-b'
,p_display_name=>'Style B'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686470154079376316)
,p_css_classes=>'t-CardsRegion--styleB'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686471969441376318)
,p_theme_id=>42
,p_name=>'STYLE_C'
,p_static_id=>'style-c'
,p_display_name=>'Style C'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686470154079376316)
,p_css_classes=>'t-CardsRegion--styleC'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686470436309376317)
,p_plug_template_id=>wwv_flow_imp.id(108686470154079376316)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686470726150376317)
,p_plug_template_id=>wwv_flow_imp.id(108686470154079376316)
,p_name=>'Sort Order'
,p_placeholder=>'ORDER_BY_ITEM'
,p_apexlang_name=>'sortOrder'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686471030039376317)
,p_plug_template_id=>wwv_flow_imp.id(108686470154079376316)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/carousel_container
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686472090648376318)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Region t-Region--carousel #REGION_CSS_CLASSES#" id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
'  <div class="t-Region-header">',
'    <div class="t-Region-headerItems t-Region-headerItems--title">',
'      <span class="t-Region-headerIcon"><span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true"></span></span>',
'      <h2 class="t-Region-title" id="#REGION_STATIC_ID#_heading" data-apex-heading>#TITLE#</h2>',
'    </div>',
'    <div class="t-Region-headerItems t-Region-headerItems--buttons">#COPY##EDIT#<span class="js-maximizeButtonContainer"></span></div>',
'  </div>',
'  <div role="region" aria-label="#TITLE#" class="t-Region-bodyWrap">',
'    <div class="t-Region-buttons t-Region-buttons--top">',
'      <div class="t-Region-buttons-left">#PREVIOUS#</div>',
'      <div class="t-Region-buttons-right">#NEXT#</div>',
'    </div>',
'    <div class="t-Region-body">',
'      #BODY#',
'      <div class="t-Region-carouselRegions">#SUB_REGIONS#</div>',
'    </div>',
'    <div class="t-Region-buttons t-Region-buttons--bottom">',
'      <div class="t-Region-buttons-left">#CLOSE##HELP#</div>',
'      <div class="t-Region-buttons-right">#DELETE##CHANGE##CREATE#</div>',
'    </div>',
'  </div>',
'</div>'))
,p_sub_plug_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div data-label="#SUB_REGION_TITLE#" id="SR_#SUB_REGION_ID#">',
'  #SUB_REGION#',
'</div>'))
,p_page_plug_template_name=>'Carousel Container'
,p_static_id=>'carousel-container'
,p_internal_name=>'CAROUSEL_CONTAINER'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.apexTabs#MIN#.js?v=#APEX_VERSION#',
'#APEX_FILES#plugins/com.oracle.apex.carousel/1.1/com.oracle.apex.carousel#MIN#.js?v=#APEX_VERSION#'))
,p_plug_table_bgcolor=>'#ffffff'
,p_theme_id=>42
,p_theme_class_id=>5
,p_default_template_options=>'t-Region--showCarouselControls'
,p_preset_template_options=>'t-Region--hiddenOverflow'
,p_plug_heading_bgcolor=>'#ffffff'
,p_plug_font_size=>'-1'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_reference_id=>wwv_imp_util.get_subscription_id(2865840475322558786,2540,'carousel-container',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686479872543376321)
,p_theme_id=>42
,p_name=>'NOBODYPADDING'
,p_static_id=>'nobodypadding'
,p_display_name=>'Remove Body Padding'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--noPadding'
,p_template_types=>'REGION'
,p_help_text=>'Removes padding from region body.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686480251359376322)
,p_theme_id=>42
,p_name=>'REMEMBER_CAROUSEL_SLIDE'
,p_static_id=>'remember-carousel-slide'
,p_display_name=>'Remember Carousel Slide'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'js-useLocalStorage'
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686480617968376322)
,p_theme_id=>42
,p_name=>'SHOW_MAXIMIZE_BUTTON'
,p_static_id=>'show-maximize-button'
,p_display_name=>'Show Maximize Button'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'js-showMaximizeButton'
,p_template_types=>'REGION'
,p_help_text=>'Displays a button in the Region Header to maximize the region. Clicking this button will toggle the maximize state and stretch the region to fill the screen.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686480827766376322)
,p_theme_id=>42
,p_name=>'SHOW_NEXT_AND_PREVIOUS_BUTTONS'
,p_static_id=>'show-next-and-previous-buttons'
,p_display_name=>'Show Next and Previous Buttons'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--showCarouselControls'
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686481021929376322)
,p_theme_id=>42
,p_name=>'SHOW_REGION_ICON'
,p_static_id=>'show-region-icon'
,p_display_name=>'Show Region Icon'
,p_display_sequence=>50
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--showIcon'
,p_template_types=>'REGION'
,p_help_text=>'Displays the region icon in the region header beside the region title'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686477887180376320)
,p_theme_id=>42
,p_name=>'ACCENT_1'
,p_static_id=>'accent-1'
,p_display_name=>'Accent 1'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--accent1'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686478090592376321)
,p_theme_id=>42
,p_name=>'ACCENT_2'
,p_static_id=>'accent-2'
,p_display_name=>'Accent 2'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--accent2'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686478299383376321)
,p_theme_id=>42
,p_name=>'ACCENT_3'
,p_static_id=>'accent-3'
,p_display_name=>'Accent 3'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--accent3'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686478419584376321)
,p_theme_id=>42
,p_name=>'ACCENT_4'
,p_static_id=>'accent-4'
,p_display_name=>'Accent 4'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--accent4'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686478613803376321)
,p_theme_id=>42
,p_name=>'ACCENT_5'
,p_static_id=>'accent-5'
,p_display_name=>'Accent 5'
,p_display_sequence=>50
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--accent5'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686481496735376322)
,p_theme_id=>42
,p_name=>'SLIDE'
,p_static_id=>'slide'
,p_display_name=>'Slide'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--carouselSlide'
,p_group_id=>wwv_flow_imp.id(108686481241404376322)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686481691564376322)
,p_theme_id=>42
,p_name=>'SPIN'
,p_static_id=>'spin'
,p_display_name=>'Spin'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--carouselSpin'
,p_group_id=>wwv_flow_imp.id(108686481241404376322)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686476607735376320)
,p_theme_id=>42
,p_name=>'240PX'
,p_static_id=>'240px'
,p_display_name=>'240px'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'i-h240'
,p_group_id=>wwv_flow_imp.id(108686476406414376320)
,p_template_types=>'REGION'
,p_help_text=>'Sets region body height to 240px.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686476888068376320)
,p_theme_id=>42
,p_name=>'320PX'
,p_static_id=>'320px'
,p_display_name=>'320px'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'i-h320'
,p_group_id=>wwv_flow_imp.id(108686476406414376320)
,p_template_types=>'REGION'
,p_help_text=>'Sets region body height to 320px.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686477075340376320)
,p_theme_id=>42
,p_name=>'480PX'
,p_static_id=>'480px'
,p_display_name=>'480px'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'i-h480'
,p_group_id=>wwv_flow_imp.id(108686476406414376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686477410720376320)
,p_theme_id=>42
,p_name=>'640PX'
,p_static_id=>'640px'
,p_display_name=>'640px'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'i-h640'
,p_group_id=>wwv_flow_imp.id(108686476406414376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686479497353376321)
,p_theme_id=>42
,p_name=>'HIDEOVERFLOW'
,p_static_id=>'hideoverflow'
,p_display_name=>'Hide'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--hiddenOverflow'
,p_group_id=>wwv_flow_imp.id(108686479249038376321)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686480442214376322)
,p_theme_id=>42
,p_name=>'SCROLLBODY'
,p_static_id=>'scrollbody'
,p_display_name=>'Scroll'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--scrollBody'
,p_group_id=>wwv_flow_imp.id(108686479249038376321)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686479071224376321)
,p_theme_id=>42
,p_name=>'HIDDENHEADERNOAT'
,p_static_id=>'hiddenheadernoat'
,p_display_name=>'Hidden'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--removeHeader'
,p_group_id=>wwv_flow_imp.id(108686478893352376321)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686479665301376321)
,p_theme_id=>42
,p_name=>'HIDEREGIONHEADER'
,p_static_id=>'hideregionheader'
,p_display_name=>'Hidden but accessible'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--hideHeader'
,p_group_id=>wwv_flow_imp.id(108686478893352376321)
,p_template_types=>'REGION'
,p_help_text=>'This option will hide the region header.  Note that the region title will still be audible for Screen Readers. Buttons placed in the region header will be hidden and inaccessible.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686480016620376321)
,p_theme_id=>42
,p_name=>'NOBORDER'
,p_static_id=>'noborder'
,p_display_name=>'Remove Borders'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--noBorder'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
,p_help_text=>'Removes borders from the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686481875960376322)
,p_theme_id=>42
,p_name=>'STACKED'
,p_static_id=>'stacked'
,p_display_name=>'Stack Region'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'t-Region--stacked'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
,p_help_text=>'Removes side borders and shadows, and can be useful for accordions and regions that need to be grouped together vertically.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686475832899376319)
,p_theme_id=>42
,p_name=>'10_SECONDS'
,p_static_id=>'10-seconds'
,p_display_name=>'10 Seconds'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'js-cycle10s'
,p_group_id=>wwv_flow_imp.id(108686475699769376319)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686476026332376320)
,p_theme_id=>42
,p_name=>'15_SECONDS'
,p_static_id=>'15-seconds'
,p_display_name=>'15 Seconds'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'js-cycle15s'
,p_group_id=>wwv_flow_imp.id(108686475699769376319)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686476217132376320)
,p_theme_id=>42
,p_name=>'20_SECONDS'
,p_static_id=>'20-seconds'
,p_display_name=>'20 Seconds'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'js-cycle20s'
,p_group_id=>wwv_flow_imp.id(108686475699769376319)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686477231514376320)
,p_theme_id=>42
,p_name=>'5_SECONDS'
,p_static_id=>'5-seconds'
,p_display_name=>'5 Seconds'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_css_classes=>'js-cycle5s'
,p_group_id=>wwv_flow_imp.id(108686475699769376319)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686472690335376318)
,p_plug_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_name=>'Change'
,p_placeholder=>'CHANGE'
,p_apexlang_name=>'change'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686472960941376318)
,p_plug_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_name=>'Close'
,p_placeholder=>'CLOSE'
,p_apexlang_name=>'close'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686473259841376318)
,p_plug_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_name=>'Copy'
,p_placeholder=>'COPY'
,p_apexlang_name=>'copy'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686473525313376318)
,p_plug_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_name=>'Create'
,p_placeholder=>'CREATE'
,p_apexlang_name=>'create'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686473835750376318)
,p_plug_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_name=>'Delete'
,p_placeholder=>'DELETE'
,p_apexlang_name=>'delete'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686474152624376319)
,p_plug_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_name=>'Edit'
,p_placeholder=>'EDIT'
,p_apexlang_name=>'edit'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686474433568376319)
,p_plug_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_name=>'Help'
,p_placeholder=>'HELP'
,p_apexlang_name=>'help'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686474755814376319)
,p_plug_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686475094652376319)
,p_plug_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686472354002376318)
,p_plug_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686475336887376319)
,p_plug_template_id=>wwv_flow_imp.id(108686472090648376318)
,p_name=>'Slides'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'slides'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
end;
/
prompt --application/shared_components/user_interface/templates/region/collapsible
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686481996261376322)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Region t-Region--hideShow #REGION_CSS_CLASSES#" id="#REGION_STATIC_ID#" data-region-id="#REGION_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
' <div class="t-Region-header">',
'  <div class="t-Region-headerItems t-Region-headerItems--controls"><span class="t-Button t-Button--icon t-Button--hideShow"><span class="a-Icon _a-Collapsible-icon" aria-hidden="true"></span></span></div>',
'  <div class="t-Region-headerItems t-Region-headerItems--title">',
'    <h2 id="#REGION_STATIC_ID#_heading" class="t-Region-title" data-apex-heading><button class="t-Region-titleButton" type="button">#TITLE#</button></h2>',
'  </div>',
'  <div class="t-Region-headerItems t-Region-headerItems--buttons">#EDIT#</div>',
' </div>',
' <div class="t-Region-bodyWrap">',
'   <div class="t-Region-buttons t-Region-buttons--top">',
'    <div class="t-Region-buttons-left">#CLOSE#</div>',
'    <div class="t-Region-buttons-right">#CREATE#</div>',
'   </div>',
'   <div class="t-Region-body">',
'     <div class="t-Region-orderBy">#ORDER_BY_ITEM#</div>',
'     #COPY#',
'     #BODY#',
'     #SUB_REGIONS#',
'     #CHANGE#',
'   </div>',
'   <div class="t-Region-buttons t-Region-buttons--bottom">',
'    <div class="t-Region-buttons-left">#PREVIOUS#</div>',
'    <div class="t-Region-buttons-right">#NEXT#</div>',
'   </div>',
' </div>',
'</div>',
'<script #APEX_CSP_NONCE_ATTRIBUTE#>',
'    (() => {',
'        const region = document.getElementById(''#REGION_STATIC_ID#'').classList;',
'        const pref = sessionStorage.getItem(''ORA_WWV_apex.toggleCore.a_Collapsible_#REGION_ID#.&APP_ID..&APP_PAGE_ID..preferenceForExpanded'');',
'        if (region.contains(''js-useLocalStorage'')) { region.toggle(''is-collapsed'', pref === ''false'' || region.contains(''is-collapsed'')); }',
'    })();',
'</script>'))
,p_page_plug_template_name=>'Collapsible'
,p_static_id=>'collapsible'
,p_internal_name=>'COLLAPSIBLE'
,p_plug_table_bgcolor=>'#ffffff'
,p_theme_id=>42
,p_theme_class_id=>1
,p_preset_template_options=>'is-expanded:t-Region--scrollBody'
,p_plug_heading_bgcolor=>'#ffffff'
,p_plug_font_size=>'-1'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_region_title_dom_id=>'#REGION_STATIC_ID#_heading'
,p_reference_id=>wwv_imp_util.get_subscription_id(2662888092628347716,2540,'collapsible',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686490635842376327)
,p_theme_id=>42
,p_name=>'NOBODYPADDING'
,p_static_id=>'nobodypadding'
,p_display_name=>'Remove Body Padding'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--noPadding'
,p_template_types=>'REGION'
,p_help_text=>'Removes padding from region body.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686491047253376327)
,p_theme_id=>42
,p_name=>'REMEMBER_COLLAPSIBLE_STATE'
,p_static_id=>'remember-collapsible-state'
,p_display_name=>'Remember Collapsible State'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'js-useLocalStorage'
,p_template_types=>'REGION'
,p_help_text=>'This option saves the current state of the collapsible region for the duration of the session.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686486041526376324)
,p_theme_id=>42
,p_name=>'ACCENT_1'
,p_static_id=>'accent-1'
,p_display_name=>'Accent 1'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent1'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686486234885376324)
,p_theme_id=>42
,p_name=>'ACCENT_10'
,p_static_id=>'accent-10'
,p_display_name=>'Accent 10'
,p_display_sequence=>100
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent10'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686486463908376325)
,p_theme_id=>42
,p_name=>'ACCENT_11'
,p_static_id=>'accent-11'
,p_display_name=>'Accent 11'
,p_display_sequence=>110
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent11'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686486600310376325)
,p_theme_id=>42
,p_name=>'ACCENT_12'
,p_static_id=>'accent-12'
,p_display_name=>'Accent 12'
,p_display_sequence=>120
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent12'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686486800463376325)
,p_theme_id=>42
,p_name=>'ACCENT_13'
,p_static_id=>'accent-13'
,p_display_name=>'Accent 13'
,p_display_sequence=>130
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent13'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686487097332376325)
,p_theme_id=>42
,p_name=>'ACCENT_14'
,p_static_id=>'accent-14'
,p_display_name=>'Accent 14'
,p_display_sequence=>140
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent14'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686487273383376325)
,p_theme_id=>42
,p_name=>'ACCENT_15'
,p_static_id=>'accent-15'
,p_display_name=>'Accent 15'
,p_display_sequence=>150
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent15'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686487436801376325)
,p_theme_id=>42
,p_name=>'ACCENT_2'
,p_static_id=>'accent-2'
,p_display_name=>'Accent 2'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent2'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686487632826376325)
,p_theme_id=>42
,p_name=>'ACCENT_3'
,p_static_id=>'accent-3'
,p_display_name=>'Accent 3'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent3'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686487844053376325)
,p_theme_id=>42
,p_name=>'ACCENT_4'
,p_static_id=>'accent-4'
,p_display_name=>'Accent 4'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent4'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686488067793376325)
,p_theme_id=>42
,p_name=>'ACCENT_5'
,p_static_id=>'accent-5'
,p_display_name=>'Accent 5'
,p_display_sequence=>50
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent5'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686488269276376325)
,p_theme_id=>42
,p_name=>'ACCENT_6'
,p_static_id=>'accent-6'
,p_display_name=>'Accent 6'
,p_display_sequence=>60
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent6'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686488403361376326)
,p_theme_id=>42
,p_name=>'ACCENT_7'
,p_static_id=>'accent-7'
,p_display_name=>'Accent 7'
,p_display_sequence=>70
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent7'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686488628603376326)
,p_theme_id=>42
,p_name=>'ACCENT_8'
,p_static_id=>'accent-8'
,p_display_name=>'Accent 8'
,p_display_sequence=>80
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent8'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686488819508376326)
,p_theme_id=>42
,p_name=>'ACCENT_9'
,p_static_id=>'accent-9'
,p_display_name=>'Accent 9'
,p_display_sequence=>90
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--accent9'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686485215386376324)
,p_theme_id=>42
,p_name=>'240PX'
,p_static_id=>'240px'
,p_display_name=>'240px'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'i-h240'
,p_group_id=>wwv_flow_imp.id(108686476406414376320)
,p_template_types=>'REGION'
,p_help_text=>'Sets region body height to 240px.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686485452852376324)
,p_theme_id=>42
,p_name=>'320PX'
,p_static_id=>'320px'
,p_display_name=>'320px'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'i-h320'
,p_group_id=>wwv_flow_imp.id(108686476406414376320)
,p_template_types=>'REGION'
,p_help_text=>'Sets region body height to 320px.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686485681032376324)
,p_theme_id=>42
,p_name=>'480PX'
,p_static_id=>'480px'
,p_display_name=>'480px'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'i-h480'
,p_group_id=>wwv_flow_imp.id(108686476406414376320)
,p_template_types=>'REGION'
,p_help_text=>'Sets body height to 480px.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686485890114376324)
,p_theme_id=>42
,p_name=>'640PX'
,p_static_id=>'640px'
,p_display_name=>'640px'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'i-h640'
,p_group_id=>wwv_flow_imp.id(108686476406414376320)
,p_template_types=>'REGION'
,p_help_text=>'Sets body height to 640px.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686490044284376326)
,p_theme_id=>42
,p_name=>'HIDEOVERFLOW'
,p_static_id=>'hideoverflow'
,p_display_name=>'Hide'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--hiddenOverflow'
,p_group_id=>wwv_flow_imp.id(108686479249038376321)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686491475326376327)
,p_theme_id=>42
,p_name=>'SCROLLBODY'
,p_static_id=>'scrollbody'
,p_display_name=>'Scroll - Default'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--scrollBody'
,p_group_id=>wwv_flow_imp.id(108686479249038376321)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686490466305376327)
,p_theme_id=>42
,p_name=>'ICONS_PLUS_OR_MINUS'
,p_static_id=>'icons-plus-or-minus'
,p_display_name=>'Plus or Minus'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--hideShowIconsMath'
,p_group_id=>wwv_flow_imp.id(108686490273919376326)
,p_template_types=>'REGION'
,p_help_text=>'Use the plus and minus icons for the expand and collapse button.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686489676203376326)
,p_theme_id=>42
,p_name=>'CONRTOLS_POSITION_END'
,p_static_id=>'conrtols-position-end'
,p_display_name=>'End'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--controlsPosEnd'
,p_group_id=>wwv_flow_imp.id(108686489433514376326)
,p_template_types=>'REGION'
,p_help_text=>'Position the expand / collapse button to the end of the region header.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686489251008376326)
,p_theme_id=>42
,p_name=>'COLLAPSED'
,p_static_id=>'collapsed'
,p_display_name=>'Collapsed'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'is-collapsed'
,p_group_id=>wwv_flow_imp.id(108686489001962376326)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686489856636376326)
,p_theme_id=>42
,p_name=>'EXPANDED'
,p_static_id=>'expanded'
,p_display_name=>'Expanded'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'is-expanded'
,p_group_id=>wwv_flow_imp.id(108686489001962376326)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686490838203376327)
,p_theme_id=>42
,p_name=>'NOBORDER'
,p_static_id=>'noborder'
,p_display_name=>'Remove Borders'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--noBorder'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
,p_help_text=>'Removes borders from the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686491291716376327)
,p_theme_id=>42
,p_name=>'REMOVE_UI_DECORATION'
,p_static_id=>'remove-ui-decoration'
,p_display_name=>'Remove UI Decoration'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--noUI'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
,p_help_text=>'Removes UI decoration (borders, backgrounds, shadows, etc) from the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686491647055376327)
,p_theme_id=>42
,p_name=>'STACKED'
,p_static_id=>'stacked'
,p_display_name=>'Stack Region'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_css_classes=>'t-Region--stacked'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
,p_help_text=>'Removes side borders and shadows, and can be useful for accordions and regions that need to be grouped together vertically.'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686482511947376323)
,p_plug_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_name=>'Change'
,p_placeholder=>'CHANGE'
,p_apexlang_name=>'change'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686482856209376323)
,p_plug_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_name=>'Close'
,p_placeholder=>'CLOSE'
,p_apexlang_name=>'close'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686483180277376323)
,p_plug_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_name=>'Copy'
,p_placeholder=>'COPY'
,p_apexlang_name=>'copy'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686483478816376323)
,p_plug_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_name=>'Create'
,p_placeholder=>'CREATE'
,p_apexlang_name=>'create'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686483741079376323)
,p_plug_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_name=>'Edit'
,p_placeholder=>'EDIT'
,p_apexlang_name=>'edit'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686484083785376323)
,p_plug_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686484690190376324)
,p_plug_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686482268342376323)
,p_plug_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686484396678376324)
,p_plug_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_name=>'Sort Order'
,p_placeholder=>'ORDER_BY_ITEM'
,p_apexlang_name=>'sortOrder'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686484927206376324)
,p_plug_template_id=>wwv_flow_imp.id(108686481996261376322)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
end;
/
prompt --application/shared_components/user_interface/templates/region/content_block
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686491708916376327)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-ContentBlock #REGION_CSS_CLASSES#" id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
'  <div class="t-ContentBlock-header">',
'    <div class="t-ContentBlock-headerItems t-ContentBlock-headerItems--title">',
'      <span class="t-ContentBlock-headerIcon"><span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true"></span></span>',
'      <h2 class="t-ContentBlock-title" id="#REGION_STATIC_ID#_heading" data-apex-heading>#TITLE#</h2>',
'      #EDIT#',
'    </div>',
'    <div class="t-ContentBlock-headerItems t-ContentBlock-headerItems--buttons">#CHANGE#</div>',
'  </div>',
'  <div class="t-ContentBlock-body">#BODY##SUB_REGIONS#</div>',
'  <div class="t-ContentBlock-buttons">#PREVIOUS##NEXT#</div>',
'</div>',
''))
,p_page_plug_template_name=>'Content Block'
,p_static_id=>'content-block'
,p_internal_name=>'CONTENT_BLOCK'
,p_theme_id=>42
,p_theme_class_id=>21
,p_preset_template_options=>'t-ContentBlock--h1'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_region_title_dom_id=>'#REGION_STATIC_ID#_heading'
,p_reference_id=>wwv_imp_util.get_subscription_id(2320668864738842174,2540,'content-block',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686493833136376328)
,p_theme_id=>42
,p_name=>'ADD_BODY_PADDING'
,p_static_id=>'add-body-padding'
,p_display_name=>'Add Body Padding'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_css_classes=>'t-ContentBlock--padded'
,p_template_types=>'REGION'
,p_help_text=>'Adds padding to the region''s body container.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686496251309376329)
,p_theme_id=>42
,p_name=>'SHOW_REGION_ICON'
,p_static_id=>'show-region-icon'
,p_display_name=>'Show Region Icon'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_css_classes=>'t-ContentBlock--showIcon'
,p_template_types=>'REGION'
,p_help_text=>'Displays the region icon in the region header beside the region title'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686495830665376329)
,p_theme_id=>42
,p_name=>'LIGHT_BACKGROUND'
,p_static_id=>'light-background'
,p_display_name=>'Light Background'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_css_classes=>'t-ContentBlock--lightBG'
,p_group_id=>wwv_flow_imp.id(108686495696753376329)
,p_template_types=>'REGION'
,p_help_text=>'Gives the region body a slightly lighter background.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686496054344376329)
,p_theme_id=>42
,p_name=>'SHADOW_BACKGROUND'
,p_static_id=>'shadow-background'
,p_display_name=>'Shadow Background'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_css_classes=>'t-ContentBlock--shadowBG'
,p_group_id=>wwv_flow_imp.id(108686495696753376329)
,p_template_types=>'REGION'
,p_help_text=>'Gives the region body a slightly darker background.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686495233232376329)
,p_theme_id=>42
,p_name=>'HIDDENHEADERNOAT'
,p_static_id=>'hiddenheadernoat'
,p_display_name=>'Hidden'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_css_classes=>'t-Region--removeHeader js-removeLandmark'
,p_group_id=>wwv_flow_imp.id(108686478893352376321)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686495484136376329)
,p_theme_id=>42
,p_name=>'HIDEREGIONHEADER'
,p_static_id=>'hideregionheader'
,p_display_name=>'Hidden but accessible'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_css_classes=>'t-ContentBlock--hideHeader'
,p_group_id=>wwv_flow_imp.id(108686478893352376321)
,p_template_types=>'REGION'
,p_help_text=>'This option will hide the region header.  Note that the region title will still be audible for Screen Readers. Buttons placed in the region header will be hidden and inaccessible.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686495004859376329)
,p_theme_id=>42
,p_name=>'HEADING_FONT_ALTERNATIVE'
,p_static_id=>'heading-font-alternative'
,p_display_name=>'Alternative'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_css_classes=>'t-ContentBlock--headingFontAlt'
,p_group_id=>wwv_flow_imp.id(108686494893432376328)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686494246874376328)
,p_theme_id=>42
,p_name=>'CONTENT_TITLE_H1'
,p_static_id=>'content-title-h1'
,p_display_name=>'Large'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_css_classes=>'t-ContentBlock--h1'
,p_group_id=>wwv_flow_imp.id(108686494017370376328)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686494406384376328)
,p_theme_id=>42
,p_name=>'CONTENT_TITLE_H2'
,p_static_id=>'content-title-h2'
,p_display_name=>'Medium'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_css_classes=>'t-ContentBlock--h2'
,p_group_id=>wwv_flow_imp.id(108686494017370376328)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686494657808376328)
,p_theme_id=>42
,p_name=>'CONTENT_TITLE_H3'
,p_static_id=>'content-title-h3'
,p_display_name=>'Small'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_css_classes=>'t-ContentBlock--h3'
,p_group_id=>wwv_flow_imp.id(108686494017370376328)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686492344260376327)
,p_plug_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_name=>'Change'
,p_placeholder=>'CHANGE'
,p_apexlang_name=>'change'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686492699848376328)
,p_plug_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_name=>'Edit'
,p_placeholder=>'EDIT'
,p_apexlang_name=>'edit'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686492946470376328)
,p_plug_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686493250035376328)
,p_plug_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686492005787376327)
,p_plug_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686493539575376328)
,p_plug_template_id=>wwv_flow_imp.id(108686491708916376327)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/hero
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686496313342376329)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-HeroRegion #REGION_CSS_CLASSES#" id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
'  <div class="t-HeroRegion-top">',
'    <div class="t-HeroRegion-wrap">',
'      <div class="t-HeroRegion-col t-HeroRegion-col--beforeIcon">#UP#</div>',
'      <div class="t-HeroRegion-col t-HeroRegion-col--left">#REGION_IMAGE#<span class="t-HeroRegion-icon t-Icon #ICON_CSS_CLASSES#"></span></div>',
'      <div class="t-HeroRegion-col t-HeroRegion-col--content">',
'        <h1 id="#REGION_STATIC_ID#_heading" class="t-HeroRegion-title" data-apex-heading>#TITLE#</h1>',
'        #BODY#',
'      </div>',
'      <div class="t-HeroRegion-col t-HeroRegion-col--right"><div class="t-HeroRegion-form">#SUB_REGIONS#</div><div class="t-HeroRegion-buttons">#NEXT#</div></div>',
'    </div>',
'  </div>',
'  <div class="t-HeroRegion-bottom">#SMART_FILTERS#</div>',
'</div>',
''))
,p_page_plug_template_name=>'Hero'
,p_static_id=>'hero'
,p_internal_name=>'HERO'
,p_image_template=>'<img class="t-HeroRegion-icon" src="#REGION_IMAGE_URL#" alt="" />'
,p_theme_id=>42
,p_theme_class_id=>22
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_region_title_dom_id=>'#REGION_STATIC_ID#_heading'
,p_reference_id=>wwv_imp_util.get_subscription_id(2672571031438297268,2540,'hero',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686499507719376331)
,p_theme_id=>42
,p_name=>'REMOVE_BODY_PADDING'
,p_static_id=>'remove-body-padding'
,p_display_name=>'Remove Body Padding'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686496313342376329)
,p_css_classes=>'t-HeroRegion--noPadding'
,p_template_types=>'REGION'
,p_help_text=>'Removes the padding around the hero region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686498305301376330)
,p_theme_id=>42
,p_name=>'DISPLAY_ICON_NO'
,p_static_id=>'display-icon-no'
,p_display_name=>'No'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686496313342376329)
,p_css_classes=>'t-HeroRegion--hideIcon'
,p_group_id=>wwv_flow_imp.id(108686498137880376330)
,p_template_types=>'REGION'
,p_help_text=>'Hide the Hero Region icon.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686498725394376330)
,p_theme_id=>42
,p_name=>'HEADING_FONT_ALTERNATIVE'
,p_static_id=>'heading-font-alternative'
,p_display_name=>'Alternative'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686496313342376329)
,p_css_classes=>'t-HeroRegion--headingFontAlt'
,p_group_id=>wwv_flow_imp.id(108686494893432376328)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686499112820376330)
,p_theme_id=>42
,p_name=>'ICONS_CIRCULAR'
,p_static_id=>'icons-circular'
,p_display_name=>'Circle'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686496313342376329)
,p_css_classes=>'t-HeroRegion--iconsCircle'
,p_group_id=>wwv_flow_imp.id(108686498914660376330)
,p_template_types=>'REGION'
,p_help_text=>'The icons are displayed within a circle.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686499348940376331)
,p_theme_id=>42
,p_name=>'ICONS_SQUARE'
,p_static_id=>'icons-square'
,p_display_name=>'Square'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686496313342376329)
,p_css_classes=>'t-HeroRegion--iconsSquare'
,p_group_id=>wwv_flow_imp.id(108686498914660376330)
,p_template_types=>'REGION'
,p_help_text=>'The icons are displayed within a square.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686498504495376330)
,p_theme_id=>42
,p_name=>'FEATURED'
,p_static_id=>'featured'
,p_display_name=>'Featured'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686496313342376329)
,p_css_classes=>'t-HeroRegion--featured'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686499728590376331)
,p_theme_id=>42
,p_name=>'STACKED_FEATURED'
,p_static_id=>'stacked-featured'
,p_display_name=>'Stacked Featured'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686496313342376329)
,p_css_classes=>'t-HeroRegion--featured t-HeroRegion--centered'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686496927039376329)
,p_plug_template_id=>wwv_flow_imp.id(108686496313342376329)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686496638317376329)
,p_plug_template_id=>wwv_flow_imp.id(108686496313342376329)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686497282431376330)
,p_plug_template_id=>wwv_flow_imp.id(108686496313342376329)
,p_name=>'Search Field and Smart Filters'
,p_placeholder=>'SMART_FILTERS'
,p_apexlang_name=>'searchFieldAndSmartFilters'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686497583134376330)
,p_plug_template_id=>wwv_flow_imp.id(108686496313342376329)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686497832719376330)
,p_plug_template_id=>wwv_flow_imp.id(108686496313342376329)
,p_name=>'Up'
,p_placeholder=>'UP'
,p_apexlang_name=>'up'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/image
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686499852953376331)
,p_layout=>'TABLE'
,p_template=>'<div id="#REGION_STATIC_ID#" class="t-ImageRegion #REGION_CSS_CLASSES#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#><img src="#REGION_IMAGE_URL#" alt="#REGION_IMAGE_ALT_TEXT#" #REGION_IMAGE_ATTRIBUTES# /></div>'
,p_page_plug_template_name=>'Image'
,p_static_id=>'image'
,p_internal_name=>'IMAGE'
,p_theme_id=>42
,p_theme_class_id=>21
,p_preset_template_options=>'t-ImageRegion--auto:t-ImageRegion--cover:t-ImageRegion--square:t-ImageRegion--noFilter'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_reference_id=>wwv_imp_util.get_subscription_id(1673953645642781634,2540,'image',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686502153068376332)
,p_theme_id=>42
,p_name=>'IMAGE_STRETCH'
,p_static_id=>'image-stretch'
,p_display_name=>'Image Stretch'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--stretch'
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686500953624376332)
,p_theme_id=>42
,p_name=>'FILTER_BLUR'
,p_static_id=>'filter-blur'
,p_display_name=>'Blur'
,p_display_sequence=>430
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--blur'
,p_group_id=>wwv_flow_imp.id(108686500774189376331)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686501179948376332)
,p_theme_id=>42
,p_name=>'FILTER_GRAYSCALE'
,p_static_id=>'filter-grayscale'
,p_display_name=>'Grayscale'
,p_display_sequence=>410
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--grayscale'
,p_group_id=>wwv_flow_imp.id(108686500774189376331)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686501375028376332)
,p_theme_id=>42
,p_name=>'FILTER_INVERT'
,p_static_id=>'filter-invert'
,p_display_name=>'Invert'
,p_display_sequence=>440
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--invert'
,p_group_id=>wwv_flow_imp.id(108686500774189376331)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686501526864376332)
,p_theme_id=>42
,p_name=>'FILTER_NONE'
,p_static_id=>'filter-none'
,p_display_name=>'None'
,p_display_sequence=>400
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--noFilter'
,p_group_id=>wwv_flow_imp.id(108686500774189376331)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686501713045376332)
,p_theme_id=>42
,p_name=>'FILTER_SATURATE'
,p_static_id=>'filter-saturate'
,p_display_name=>'Saturate'
,p_display_sequence=>450
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--saturate'
,p_group_id=>wwv_flow_imp.id(108686500774189376331)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686501910586376332)
,p_theme_id=>42
,p_name=>'FILTER_SEPIA'
,p_static_id=>'filter-sepia'
,p_display_name=>'Sepia'
,p_display_sequence=>420
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--sepia'
,p_group_id=>wwv_flow_imp.id(108686500774189376331)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686502782362376332)
,p_theme_id=>42
,p_name=>'RATIO_1_1'
,p_static_id=>'ratio-1-1'
,p_display_name=>'1:1 (Square)'
,p_display_sequence=>110
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--1x1'
,p_group_id=>wwv_flow_imp.id(108686502365084376332)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686502542348376332)
,p_theme_id=>42
,p_name=>'RATIO_16_9'
,p_static_id=>'ratio-16-9'
,p_display_name=>'16:9 (Widescreen)'
,p_display_sequence=>120
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--16x9'
,p_group_id=>wwv_flow_imp.id(108686502365084376332)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686502969146376332)
,p_theme_id=>42
,p_name=>'RATIO_2_1'
,p_static_id=>'ratio-2-1'
,p_display_name=>'2:1 (Univisium)'
,p_display_sequence=>140
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--2x1'
,p_group_id=>wwv_flow_imp.id(108686502365084376332)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686503164735376333)
,p_theme_id=>42
,p_name=>'RATIO_4_3'
,p_static_id=>'ratio-4-3'
,p_display_name=>'4:3 (Standard)'
,p_display_sequence=>130
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--4x3'
,p_group_id=>wwv_flow_imp.id(108686502365084376332)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686503329827376333)
,p_theme_id=>42
,p_name=>'RATIO_AUTO'
,p_static_id=>'ratio-auto'
,p_display_name=>'Auto'
,p_display_sequence=>100
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--auto'
,p_group_id=>wwv_flow_imp.id(108686502365084376332)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686503722858376333)
,p_theme_id=>42
,p_name=>'SCALE_CONTAIN'
,p_static_id=>'scale-contain'
,p_display_name=>'Contain'
,p_display_sequence=>200
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--contain'
,p_group_id=>wwv_flow_imp.id(108686503520490376333)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686503917479376333)
,p_theme_id=>42
,p_name=>'SCALE_COVER'
,p_static_id=>'scale-cover'
,p_display_name=>'Cover'
,p_display_sequence=>210
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--cover'
,p_group_id=>wwv_flow_imp.id(108686503520490376333)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686504140834376333)
,p_theme_id=>42
,p_name=>'SCALE_DOWN'
,p_static_id=>'scale-down'
,p_display_name=>'Scale Down'
,p_display_sequence=>230
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--scale-down'
,p_group_id=>wwv_flow_imp.id(108686503520490376333)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686504310079376333)
,p_theme_id=>42
,p_name=>'SCALE_FILL'
,p_static_id=>'scale-fill'
,p_display_name=>'Fill'
,p_display_sequence=>220
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--fill'
,p_group_id=>wwv_flow_imp.id(108686503520490376333)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686504781611376334)
,p_theme_id=>42
,p_name=>'SHAPE_CIRCLE'
,p_static_id=>'shape-circle'
,p_display_name=>'Circle'
,p_display_sequence=>320
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--circle'
,p_group_id=>wwv_flow_imp.id(108686504544366376333)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686504962378376334)
,p_theme_id=>42
,p_name=>'SHAPE_ROUNDED'
,p_static_id=>'shape-rounded'
,p_display_name=>'Rounded'
,p_display_sequence=>310
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--rounded'
,p_group_id=>wwv_flow_imp.id(108686504544366376333)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686505130677376334)
,p_theme_id=>42
,p_name=>'SHAPE_SQUARE'
,p_static_id=>'shape-square'
,p_display_name=>'Square'
,p_display_sequence=>300
,p_region_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_css_classes=>'t-ImageRegion--square'
,p_group_id=>wwv_flow_imp.id(108686504544366376333)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686500164420376331)
,p_plug_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686500472191376331)
,p_plug_template_id=>wwv_flow_imp.id(108686499852953376331)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/inline_dialog
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686505207991376334)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div id="#REGION_STATIC_ID#_parent">',
'<div id="#REGION_STATIC_ID#" class="t-DialogRegion #REGION_CSS_CLASSES# js-regionDialog" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES# #APEX_CSP_DISPLAY_NONE# title="#TITLE!ATTR#">',
'  <div class="t-DialogRegion-wrap">',
'    <div class="t-DialogRegion-bodyWrapperOut"><div class="t-DialogRegion-bodyWrapperIn"><div class="t-DialogRegion-body">#BODY##SUB_REGIONS#</div></div></div>',
'    <div class="t-DialogRegion-buttons">',
'       <div class="t-ButtonRegion t-ButtonRegion--dialogRegion">',
'         <div class="t-ButtonRegion-wrap">',
'           <div class="t-ButtonRegion-col t-ButtonRegion-col--left"><div class="t-ButtonRegion-buttons">#PREVIOUS##DELETE##CLOSE#</div></div>',
'           <div class="t-ButtonRegion-col t-ButtonRegion-col--right"><div class="t-ButtonRegion-buttons">#EDIT##CREATE##NEXT#</div></div>',
'         </div>',
'       </div>',
'    </div>',
'  </div>',
'</div>',
'</div>'))
,p_page_plug_template_name=>'Inline Dialog'
,p_static_id=>'inline-dialog'
,p_internal_name=>'INLINE_DIALOG'
,p_theme_id=>42
,p_theme_class_id=>24
,p_default_template_options=>'js-modal:js-draggable:js-resizable'
,p_preset_template_options=>'js-dialog-size600x400'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_reference_id=>wwv_imp_util.get_subscription_id(2671226943886536762,2540,'inline-dialog',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686507993706376335)
,p_theme_id=>42
,p_name=>'AUTO_HEIGHT_INLINE_DIALOG'
,p_static_id=>'auto-height-inline-dialog'
,p_display_name=>'Auto Height'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_css_classes=>'js-dialog-autoheight'
,p_template_types=>'REGION'
,p_help_text=>'This option will set the height of the dialog to fit its contents.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686508162605376335)
,p_theme_id=>42
,p_name=>'DRAGGABLE'
,p_static_id=>'draggable'
,p_display_name=>'Draggable'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_css_classes=>'js-draggable'
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686508903387376335)
,p_theme_id=>42
,p_name=>'MODAL'
,p_static_id=>'modal'
,p_display_name=>'Modal'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_css_classes=>'js-modal'
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686509354096376336)
,p_theme_id=>42
,p_name=>'REMOVE_BODY_PADDING'
,p_static_id=>'remove-body-padding'
,p_display_name=>'Remove Body Padding'
,p_display_sequence=>5
,p_region_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_css_classes=>'t-DialogRegion--noPadding'
,p_template_types=>'REGION'
,p_help_text=>'Removes the padding around the region body.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686509524455376336)
,p_theme_id=>42
,p_name=>'RESIZABLE'
,p_static_id=>'resizable'
,p_display_name=>'Resizable'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_css_classes=>'js-resizable'
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686508528087376335)
,p_theme_id=>42
,p_name=>'LARGE_720X480'
,p_static_id=>'large-720x480'
,p_display_name=>'Large (720x480)'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_css_classes=>'js-dialog-size720x480'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686508700759376335)
,p_theme_id=>42
,p_name=>'MEDIUM_600X400'
,p_static_id=>'medium-600x400'
,p_display_name=>'Medium (600x400)'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_css_classes=>'js-dialog-size600x400'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686509199232376335)
,p_theme_id=>42
,p_name=>'NONE'
,p_static_id=>'none'
,p_display_name=>'None'
,p_display_sequence=>5
,p_region_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_css_classes=>'js-dialog-nosize'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686509765097376336)
,p_theme_id=>42
,p_name=>'SMALL_480X320'
,p_static_id=>'small-480x320'
,p_display_name=>'Small (480x320)'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_css_classes=>'js-dialog-size480x320'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686505877593376334)
,p_plug_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_name=>'Close'
,p_placeholder=>'CLOSE'
,p_apexlang_name=>'close'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686506194443376334)
,p_plug_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_name=>'Create'
,p_placeholder=>'CREATE'
,p_apexlang_name=>'create'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686506448091376334)
,p_plug_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_name=>'Delete'
,p_placeholder=>'DELETE'
,p_apexlang_name=>'delete'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686506704646376334)
,p_plug_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_name=>'Edit'
,p_placeholder=>'EDIT'
,p_apexlang_name=>'edit'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686507032238376334)
,p_plug_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686507348414376335)
,p_plug_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686505524554376334)
,p_plug_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686507619082376335)
,p_plug_template_id=>wwv_flow_imp.id(108686505207991376334)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/inline_drawer
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686509856053376336)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div id="#REGION_STATIC_ID#_parent">',
'  <div id="#REGION_STATIC_ID#" class="t-DrawerRegion js-dialog-class-ui-dialog--drawer #REGION_CSS_CLASSES# js-regionDialog" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES# #APEX_CSP_DISPLAY_NONE# title="#TITLE!ATTR#">',
'    <div class="t-DrawerRegion-wrap">',
'      <div class="t-DrawerRegion-bodyWrapperOut">',
'        <div class="t-DrawerRegion-bodyWrapperIn">',
'          <div class="t-DrawerRegion-body">#BODY##SUB_REGIONS#</div>',
'        </div>',
'      </div>',
'      <div class="t-DrawerRegion-buttons">',
'        <div class="t-ButtonRegion t-ButtonRegion--dialogRegion">',
'          <div class="t-ButtonRegion-wrap">',
'            <div class="t-ButtonRegion-col t-ButtonRegion-col--left">',
'              <div class="t-ButtonRegion-buttons">#PREVIOUS##DELETE##CLOSE#</div>',
'            </div>',
'            <div class="t-ButtonRegion-col t-ButtonRegion-col--right">',
'              <div class="t-ButtonRegion-buttons">#EDIT##CREATE##NEXT#</div>',
'            </div>',
'          </div>',
'        </div>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_page_plug_template_name=>'Inline Drawer'
,p_static_id=>'inline-drawer'
,p_internal_name=>'INLINE_DRAWER'
,p_theme_id=>42
,p_theme_class_id=>24
,p_default_template_options=>'js-modal'
,p_preset_template_options=>'js-dialog-class-t-Drawer--pullOutEnd'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_reference_id=>wwv_imp_util.get_subscription_id(1659526333647509386,2540,'inline-drawer',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686513447548376338)
,p_theme_id=>42
,p_name=>'MODAL'
,p_static_id=>'modal'
,p_display_name=>'Modal'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_css_classes=>'js-modal'
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686514472124376338)
,p_theme_id=>42
,p_name=>'REMOVE_BODY_PADDING'
,p_static_id=>'remove-body-padding'
,p_display_name=>'Remove Body Padding'
,p_display_sequence=>5
,p_region_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_css_classes=>'t-DialogRegion--noPadding'
,p_template_types=>'REGION'
,p_help_text=>'Removes the padding around the region body.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686512658978376337)
,p_theme_id=>42
,p_name=>'DRAWER_SIZE_EXTRA_LARGE'
,p_static_id=>'drawer-size-extra-large'
,p_display_name=>'Extra Large'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_css_classes=>'js-dialog-class-t-Drawer--xl'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686512875643376337)
,p_theme_id=>42
,p_name=>'DRAWER_SIZE_LARGE'
,p_static_id=>'drawer-size-large'
,p_display_name=>'Large'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_css_classes=>'js-dialog-class-t-Drawer--lg'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686513021087376337)
,p_theme_id=>42
,p_name=>'DRAWER_SIZE_MEDIUM'
,p_static_id=>'drawer-size-medium'
,p_display_name=>'Medium'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_css_classes=>'js-dialog-class-t-Drawer--md'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686513274154376338)
,p_theme_id=>42
,p_name=>'DRAWER_SIZE_SMALL'
,p_static_id=>'drawer-size-small'
,p_display_name=>'Small'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_css_classes=>'js-dialog-class-t-Drawer--sm'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686513627117376338)
,p_theme_id=>42
,p_name=>'NONE'
,p_static_id=>'none'
,p_display_name=>'None (Auto)'
,p_display_sequence=>5
,p_region_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_css_classes=>'js-dialog-nosize'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686514074172376338)
,p_theme_id=>42
,p_name=>'POSITION_END'
,p_static_id=>'position-end'
,p_display_name=>'End'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_css_classes=>'js-dialog-class-t-Drawer--pullOutEnd'
,p_group_id=>wwv_flow_imp.id(108686513881051376338)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686514226103376338)
,p_theme_id=>42
,p_name=>'POSITION_START'
,p_static_id=>'position-start'
,p_display_name=>'Start'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_css_classes=>'js-dialog-class-t-Drawer--pullOutStart'
,p_group_id=>wwv_flow_imp.id(108686513881051376338)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686510485744376336)
,p_plug_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_name=>'Close'
,p_placeholder=>'CLOSE'
,p_apexlang_name=>'close'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686510863763376336)
,p_plug_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_name=>'Create'
,p_placeholder=>'CREATE'
,p_apexlang_name=>'create'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686511105429376336)
,p_plug_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_name=>'Delete'
,p_placeholder=>'DELETE'
,p_apexlang_name=>'delete'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686511498260376337)
,p_plug_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_name=>'Edit'
,p_placeholder=>'EDIT'
,p_apexlang_name=>'edit'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686511740582376337)
,p_plug_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686512044587376337)
,p_plug_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686510199894376336)
,p_plug_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686512358429376337)
,p_plug_template_id=>wwv_flow_imp.id(108686509856053376336)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/inline_popup
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686514589563376338)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div id="#REGION_STATIC_ID#_parent">',
'<div id="#REGION_STATIC_ID#" class="t-DialogRegion #REGION_CSS_CLASSES# js-regionPopup" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES# #APEX_CSP_DISPLAY_NONE# title="#TITLE!ATTR#">',
'  <div class="t-DialogRegion-wrap">',
'    <div class="t-DialogRegion-bodyWrapperOut"><div class="t-DialogRegion-bodyWrapperIn"><div class="t-DialogRegion-body">#BODY##SUB_REGIONS#</div></div></div>',
'    <div class="t-DialogRegion-buttons">',
'       <div class="t-ButtonRegion t-ButtonRegion--dialogRegion">',
'         <div class="t-ButtonRegion-wrap">',
'           <div class="t-ButtonRegion-col t-ButtonRegion-col--left"><div class="t-ButtonRegion-buttons">#PREVIOUS##DELETE##CLOSE#</div></div>',
'           <div class="t-ButtonRegion-col t-ButtonRegion-col--right"><div class="t-ButtonRegion-buttons">#EDIT##CREATE##NEXT#</div></div>',
'         </div>',
'       </div>',
'    </div>',
'  </div>',
'</div>',
'</div>'))
,p_page_plug_template_name=>'Inline Popup'
,p_static_id=>'inline-popup'
,p_internal_name=>'INLINE_POPUP'
,p_theme_id=>42
,p_theme_class_id=>24
,p_preset_template_options=>'js-dialog-size600x400'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_reference_id=>wwv_imp_util.get_subscription_id(1483922538999385230,2540,'inline-popup',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686517891425376340)
,p_theme_id=>42
,p_name=>'AUTO_HEIGHT_INLINE_DIALOG'
,p_static_id=>'auto-height-inline-dialog'
,p_display_name=>'Auto Height'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'js-dialog-autoheight'
,p_template_types=>'REGION'
,p_help_text=>'This option will set the height of the dialog to fit its contents.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686518431963376340)
,p_theme_id=>42
,p_name=>'DISPLAY_POPUP_CALLOUT'
,p_static_id=>'display-popup-callout'
,p_display_name=>'Display Popup Callout'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'js-popup-callout'
,p_template_types=>'REGION'
,p_help_text=>'Use this option to add display a callout for the popup. Note that callout will only be displayed if the data-parent-element custom attribute is defined.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686519471264376341)
,p_theme_id=>42
,p_name=>'REMOVE_BODY_PADDING'
,p_static_id=>'remove-body-padding'
,p_display_name=>'Remove Body Padding'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'t-DialogRegion--noPadding'
,p_template_types=>'REGION'
,p_help_text=>'Removes the padding around the region body.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686519621719376341)
,p_theme_id=>42
,p_name=>'REMOVE_PAGE_OVERLAY'
,p_static_id=>'remove-page-overlay'
,p_display_name=>'Remove Page Overlay'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'js-popup-noOverlay'
,p_template_types=>'REGION'
,p_help_text=>'This option will display the inline dialog without an overlay on the background.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686517499893376340)
,p_theme_id=>42
,p_name=>'ABOVE'
,p_static_id=>'above'
,p_display_name=>'Above'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'js-popup-pos-above'
,p_group_id=>wwv_flow_imp.id(108686517297401376340)
,p_template_types=>'REGION'
,p_help_text=>'Positions the callout above or typically on top of the parent.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686517627129376340)
,p_theme_id=>42
,p_name=>'AFTER'
,p_static_id=>'after'
,p_display_name=>'After'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'js-popup-pos-after'
,p_group_id=>wwv_flow_imp.id(108686517297401376340)
,p_template_types=>'REGION'
,p_help_text=>'Positions the callout after or typically to the right of the parent.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686518076738376340)
,p_theme_id=>42
,p_name=>'BEFORE'
,p_static_id=>'before'
,p_display_name=>'Before'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'js-popup-pos-before'
,p_group_id=>wwv_flow_imp.id(108686517297401376340)
,p_template_types=>'REGION'
,p_help_text=>'Positions the callout before or typically to the left of the parent.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686518209083376340)
,p_theme_id=>42
,p_name=>'BELOW'
,p_static_id=>'below'
,p_display_name=>'Below'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'js-popup-pos-below'
,p_group_id=>wwv_flow_imp.id(108686517297401376340)
,p_template_types=>'REGION'
,p_help_text=>'Positions the callout below or typically to the bottom of the parent.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686518664282376340)
,p_theme_id=>42
,p_name=>'INSIDE'
,p_static_id=>'inside'
,p_display_name=>'Inside'
,p_display_sequence=>50
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'js-popup-pos-inside'
,p_group_id=>wwv_flow_imp.id(108686517297401376340)
,p_template_types=>'REGION'
,p_help_text=>'Positions the callout inside of the parent. This is useful when the parent is sufficiently large, such as a report or large region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686518873816376340)
,p_theme_id=>42
,p_name=>'LARGE_720X480'
,p_static_id=>'large-720x480'
,p_display_name=>'Large (720x480)'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'js-dialog-size720x480'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686519024951376340)
,p_theme_id=>42
,p_name=>'MEDIUM_600X400'
,p_static_id=>'medium-600x400'
,p_display_name=>'Medium (600x400)'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'js-dialog-size600x400'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686519293632376341)
,p_theme_id=>42
,p_name=>'NONE'
,p_static_id=>'none'
,p_display_name=>'None'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'js-dialog-nosize'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686519815514376341)
,p_theme_id=>42
,p_name=>'SMALL_480X320'
,p_static_id=>'small-480x320'
,p_display_name=>'Small (480x320)'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_css_classes=>'js-dialog-size480x320'
,p_group_id=>wwv_flow_imp.id(108686508366788376335)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686515169286376339)
,p_plug_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_name=>'Close'
,p_placeholder=>'CLOSE'
,p_apexlang_name=>'close'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686515424878376339)
,p_plug_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_name=>'Create'
,p_placeholder=>'CREATE'
,p_apexlang_name=>'create'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686515796413376339)
,p_plug_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_name=>'Delete'
,p_placeholder=>'DELETE'
,p_apexlang_name=>'delete'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686516067285376339)
,p_plug_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_name=>'Edit'
,p_placeholder=>'EDIT'
,p_apexlang_name=>'edit'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686516344269376339)
,p_plug_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686516688231376339)
,p_plug_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686514831192376338)
,p_plug_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686516912145376339)
,p_plug_template_id=>wwv_flow_imp.id(108686514589563376338)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/interactive_report
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686519945795376341)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES# class="t-IRR-region #REGION_CSS_CLASSES#">',
'    <div class="t-Region-orderBy">#ORDER_BY_ITEM#</div>',
'    #PREVIOUS#',
'    #BODY#',
'    #SUB_REGIONS#',
'    #NEXT#',
'</div>',
''))
,p_page_plug_template_name=>'Interactive Report'
,p_static_id=>'interactive-report'
,p_internal_name=>'INTERACTIVE_REPORT'
,p_theme_id=>42
,p_theme_class_id=>9
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_reference_id=>wwv_imp_util.get_subscription_id(2099079838218790610,2540,'interactive-report',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686521734364376342)
,p_theme_id=>42
,p_name=>'REMOVEBORDERS'
,p_static_id=>'removeborders'
,p_display_name=>'Remove Borders'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686519945795376341)
,p_css_classes=>'t-IRR-region--noBorders'
,p_template_types=>'REGION'
,p_help_text=>'Removes borders around the Interactive Report'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686521946033376342)
,p_theme_id=>42
,p_name=>'SHOW_MAXIMIZE_BUTTON'
,p_static_id=>'show-maximize-button'
,p_display_name=>'Show Maximize Button'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686519945795376341)
,p_css_classes=>'js-showMaximizeButton'
,p_template_types=>'REGION'
,p_help_text=>'Displays a button in the Interactive Reports toolbar to maximize the report. Clicking this button will toggle the maximize state and stretch the report to fill the screen.'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686520549159376341)
,p_plug_template_id=>wwv_flow_imp.id(108686519945795376341)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686521101317376341)
,p_plug_template_id=>wwv_flow_imp.id(108686519945795376341)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686520240217376341)
,p_plug_template_id=>wwv_flow_imp.id(108686519945795376341)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686520894055376341)
,p_plug_template_id=>wwv_flow_imp.id(108686519945795376341)
,p_name=>'Sort Order'
,p_placeholder=>'ORDER_BY_ITEM'
,p_apexlang_name=>'sortOrder'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686521449476376342)
,p_plug_template_id=>wwv_flow_imp.id(108686519945795376341)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/item_container
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686522002399376342)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-ItemContainer #REGION_CSS_CLASSES#" id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
'  <div class="t-ItemContainer-start">#BUTTON_START#</div>',
'  <div class="t-ItemContainer-item">#BODY#</div>',
'  <div class="t-ItemContainer-end">#BUTTON_END#</div>',
'</div>'))
,p_page_plug_template_name=>'Item Container'
,p_static_id=>'item-container'
,p_internal_name=>'ITEM_CONTAINER'
,p_theme_id=>42
,p_theme_class_id=>21
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_reference_id=>wwv_imp_util.get_subscription_id(1568547778806319863,2540,'item-container',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686524216844376343)
,p_theme_id=>42
,p_name=>'STACK_MOBILE'
,p_static_id=>'stack-mobile'
,p_display_name=>'Stack on Mobile'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686522002399376342)
,p_css_classes=>'t-ItemContainer--stackMobile'
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686524402235376343)
,p_theme_id=>42
,p_name=>'WRAP_ITEMS'
,p_static_id=>'wrap-items'
,p_display_name=>'Wrap Items'
,p_display_sequence=>2
,p_region_template_id=>wwv_flow_imp.id(108686522002399376342)
,p_css_classes=>'t-ItemContainer--wrap'
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686523428683376343)
,p_theme_id=>42
,p_name=>'ALIGNMENT_CENTER'
,p_static_id=>'alignment-center'
,p_display_name=>'Center'
,p_display_sequence=>11
,p_region_template_id=>wwv_flow_imp.id(108686522002399376342)
,p_css_classes=>'t-ItemContainer--alignCenter'
,p_group_id=>wwv_flow_imp.id(108686523208811376342)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686523673927376343)
,p_theme_id=>42
,p_name=>'ALIGNMENT_END'
,p_static_id=>'alignment-end'
,p_display_name=>'End'
,p_display_sequence=>12
,p_region_template_id=>wwv_flow_imp.id(108686522002399376342)
,p_css_classes=>'t-ItemContainer--alignEnd'
,p_group_id=>wwv_flow_imp.id(108686523208811376342)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686523872473376343)
,p_theme_id=>42
,p_name=>'ALIGNMENT_START'
,p_static_id=>'alignment-start'
,p_display_name=>'Start'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686522002399376342)
,p_css_classes=>'t-ItemContainer--alignStart'
,p_group_id=>wwv_flow_imp.id(108686523208811376342)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686524021117376343)
,p_theme_id=>42
,p_name=>'ALIGNMENT_STRETCH'
,p_static_id=>'alignment-stretch'
,p_display_name=>'Stretch'
,p_display_sequence=>13
,p_region_template_id=>wwv_flow_imp.id(108686522002399376342)
,p_css_classes=>'t-ItemContainer--alignStretch'
,p_group_id=>wwv_flow_imp.id(108686523208811376342)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686522664583376342)
,p_plug_template_id=>wwv_flow_imp.id(108686522002399376342)
,p_name=>'Button End'
,p_placeholder=>'BUTTON_END'
,p_apexlang_name=>'buttonEnd'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686522945858376342)
,p_plug_template_id=>wwv_flow_imp.id(108686522002399376342)
,p_name=>'Button Start'
,p_placeholder=>'BUTTON_START'
,p_apexlang_name=>'buttonStart'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686522356752376342)
,p_plug_template_id=>wwv_flow_imp.id(108686522002399376342)
,p_name=>'Item'
,p_placeholder=>'BODY'
,p_apexlang_name=>'item'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/login
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686524526478376343)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Login-region t-Form--stretchInputs t-Form--labelsAbove #REGION_CSS_CLASSES#" id="#REGION_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
'  <div class="t-Login-header">',
'    #REGION_IMAGE#',
'    <span class="t-Login-logo #ICON_CSS_CLASSES#" aria-hidden="true"></span>',
'    <h2 class="t-Login-title" id="#REGION_STATIC_ID#_heading" data-apex-heading>#TITLE#</h2>',
'  </div>',
'  <div class="t-Login-body">#BODY#</div>',
'  <div class="t-Login-buttons">#NEXT#</div>',
'  <div class="t-Login-links">#EDIT##CREATE#</div>',
'  <div class="t-Login-subRegions">#SUB_REGIONS#</div>',
'</div>'))
,p_page_plug_template_name=>'Login'
,p_static_id=>'login'
,p_internal_name=>'LOGIN'
,p_image_template=>'<img class="t-Login-logo" src="#REGION_IMAGE_URL#" alt="" data-app-icon />'
,p_theme_id=>42
,p_theme_class_id=>23
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_region_title_dom_id=>'#REGION_STATIC_ID#_heading'
,p_reference_id=>wwv_imp_util.get_subscription_id(2672711194551076376,2540,'login',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686526525307376344)
,p_theme_id=>42
,p_name=>'LOGIN_HEADER_ICON'
,p_static_id=>'login-header-icon'
,p_display_name=>'Icon'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686524526478376343)
,p_css_classes=>'t-Login-region--headerIcon'
,p_group_id=>wwv_flow_imp.id(108686526323621376344)
,p_template_types=>'REGION'
,p_help_text=>'Displays only the Region Icon in the Login region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686526776052376344)
,p_theme_id=>42
,p_name=>'LOGIN_HEADER_TITLE'
,p_static_id=>'login-header-title'
,p_display_name=>'Title'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686524526478376343)
,p_css_classes=>'t-Login-region--headerTitle js-removeLandmark'
,p_group_id=>wwv_flow_imp.id(108686526323621376344)
,p_template_types=>'REGION'
,p_help_text=>'Displays only the Region Title in the Login region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686526904232376344)
,p_theme_id=>42
,p_name=>'LOGO_HEADER_HIDDEN'
,p_static_id=>'logo-header-hidden'
,p_display_name=>'Hidden'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686524526478376343)
,p_css_classes=>'t-Login-region--headerHidden js-removeLandmark'
,p_group_id=>wwv_flow_imp.id(108686526323621376344)
,p_template_types=>'REGION'
,p_help_text=>'Hides both the Region Icon and Title from the Login region.'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686525154019376343)
,p_plug_template_id=>wwv_flow_imp.id(108686524526478376343)
,p_name=>'Create'
,p_placeholder=>'CREATE'
,p_apexlang_name=>'create'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686525414066376343)
,p_plug_template_id=>wwv_flow_imp.id(108686524526478376343)
,p_name=>'Edit'
,p_placeholder=>'EDIT'
,p_apexlang_name=>'edit'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686525712089376344)
,p_plug_template_id=>wwv_flow_imp.id(108686524526478376343)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686524813845376343)
,p_plug_template_id=>wwv_flow_imp.id(108686524526478376343)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686526024059376344)
,p_plug_template_id=>wwv_flow_imp.id(108686524526478376343)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/search_results_container
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686527080380376344)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-ResultsRegion #REGION_CSS_CLASSES#" id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
'  <div class="t-ResultsRegion-search">#SEARCH_FIELD#</div>',
'  #BODY#',
'  #SUB_REGIONS#',
'</div>',
''))
,p_page_plug_template_name=>'Search Results Container'
,p_static_id=>'search-results-container'
,p_internal_name=>'SEARCH_RESULTS_CONTAINER'
,p_theme_id=>42
,p_theme_class_id=>11
,p_default_template_options=>'u-colors'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_reference_id=>wwv_imp_util.get_subscription_id(1554292095258992441,2540,'search-results-container',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686528200338376345)
,p_theme_id=>42
,p_name=>'APPLY_THEME_COLORS'
,p_static_id=>'apply-theme-colors'
,p_display_name=>'Apply Theme Colors'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686527080380376344)
,p_css_classes=>'u-colors'
,p_template_types=>'REGION'
,p_help_text=>'Applies the colors from the theme''s color palette to the icons or initials within search results.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686528698254376345)
,p_theme_id=>42
,p_name=>'ICON_SIZE_LARGE'
,p_static_id=>'icon-size-large'
,p_display_name=>'Large'
,p_display_sequence=>3
,p_region_template_id=>wwv_flow_imp.id(108686527080380376344)
,p_css_classes=>'t-ResultsRegion--iconLg'
,p_group_id=>wwv_flow_imp.id(108686528459030376345)
,p_template_types=>'REGION'
,p_help_text=>'Sets the icon size to large (64px).'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686528883989376345)
,p_theme_id=>42
,p_name=>'ICON_SIZE_MEDIUM'
,p_static_id=>'icon-size-medium'
,p_display_name=>'Medium'
,p_display_sequence=>2
,p_region_template_id=>wwv_flow_imp.id(108686527080380376344)
,p_css_classes=>'t-ResultsRegion--iconMd'
,p_group_id=>wwv_flow_imp.id(108686528459030376345)
,p_template_types=>'REGION'
,p_help_text=>'Sets the icon size to medium (32px).'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686529047773376345)
,p_theme_id=>42
,p_name=>'ICON_SIZE_SMALL'
,p_static_id=>'icon-size-small'
,p_display_name=>'Small'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686527080380376344)
,p_css_classes=>'t-ResultsRegion--iconSm'
,p_group_id=>wwv_flow_imp.id(108686528459030376345)
,p_template_types=>'REGION'
,p_help_text=>'Sets the icon size to small (16px).'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686529438995376346)
,p_theme_id=>42
,p_name=>'RESULT_APPEARANCE_BOXED'
,p_static_id=>'result-appearance-boxed'
,p_display_name=>'Boxed'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686527080380376344)
,p_css_classes=>'t-ResultsRegion--boxed'
,p_group_id=>wwv_flow_imp.id(108686529241159376345)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686529656715376346)
,p_theme_id=>42
,p_name=>'RESULT_APPEARANCE_FLAT'
,p_static_id=>'result-appearance-flat'
,p_display_name=>'Flat'
,p_display_sequence=>2
,p_region_template_id=>wwv_flow_imp.id(108686527080380376344)
,p_css_classes=>'t-ResultsRegion--flat'
,p_group_id=>wwv_flow_imp.id(108686529241159376345)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686527674168376345)
,p_plug_template_id=>wwv_flow_imp.id(108686527080380376344)
,p_name=>'Search Field'
,p_placeholder=>'SEARCH_FIELD'
,p_apexlang_name=>'searchField'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686527341537376344)
,p_plug_template_id=>wwv_flow_imp.id(108686527080380376344)
,p_name=>'Search Results'
,p_placeholder=>'BODY'
,p_apexlang_name=>'searchResults'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686527994440376345)
,p_plug_template_id=>wwv_flow_imp.id(108686527080380376344)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/standard
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686529786571376346)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Region #REGION_CSS_CLASSES#" id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
' <div class="t-Region-header">',
'  <div class="t-Region-headerItems t-Region-headerItems--title">',
'    <span class="t-Region-headerIcon"><span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true"></span></span>',
'    <h2 class="t-Region-title" id="#REGION_STATIC_ID#_heading" data-apex-heading>#TITLE#</h2>',
'  </div>',
'  <div class="t-Region-headerItems t-Region-headerItems--buttons">#COPY##EDIT#<span class="js-maximizeButtonContainer"></span></div>',
' </div>',
' <div class="t-Region-bodyWrap">',
'   <div class="t-Region-buttons t-Region-buttons--top">',
'    <div class="t-Region-buttons-left">#PREVIOUS#</div>',
'    <div class="t-Region-buttons-right">#NEXT#</div>',
'   </div>',
'   <div class="t-Region-body">',
'     <div class="t-Region-orderBy">#ORDER_BY_ITEM#</div>',
'     #BODY#',
'     #SUB_REGIONS#',
'   </div>',
'   <div class="t-Region-buttons t-Region-buttons--bottom">',
'    <div class="t-Region-buttons-left">#CLOSE##HELP#</div>',
'    <div class="t-Region-buttons-right">#DELETE##CHANGE##CREATE#</div>',
'   </div>',
' </div>',
'</div>',
''))
,p_page_plug_template_name=>'Standard'
,p_static_id=>'standard'
,p_internal_name=>'STANDARD'
,p_plug_table_bgcolor=>'#ffffff'
,p_theme_id=>42
,p_theme_class_id=>8
,p_preset_template_options=>'t-Region--scrollBody'
,p_plug_heading_bgcolor=>'#ffffff'
,p_plug_font_size=>'-1'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_reference_id=>wwv_imp_util.get_subscription_id(4070912133526059312,2540,'standard',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686538040347376350)
,p_theme_id=>42
,p_name=>'NOBODYPADDING'
,p_static_id=>'nobodypadding'
,p_display_name=>'Remove Body Padding'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--noPadding'
,p_template_types=>'REGION'
,p_help_text=>'Removes padding from region body.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686538882840376350)
,p_theme_id=>42
,p_name=>'SHOW_MAXIMIZE_BUTTON'
,p_static_id=>'show-maximize-button'
,p_display_name=>'Show Maximize Button'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'js-showMaximizeButton'
,p_template_types=>'REGION'
,p_help_text=>'Displays a button in the Region Header to maximize the region. Clicking this button will toggle the maximize state and stretch the region to fill the screen.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686539074111376350)
,p_theme_id=>42
,p_name=>'SHOW_REGION_ICON'
,p_static_id=>'show-region-icon'
,p_display_name=>'Show Region Icon'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--showIcon'
,p_template_types=>'REGION'
,p_help_text=>'Displays the region icon in the region header beside the region title'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686534495607376348)
,p_theme_id=>42
,p_name=>'ACCENT_1'
,p_static_id=>'accent-1'
,p_display_name=>'Accent 1'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent1'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686534683306376348)
,p_theme_id=>42
,p_name=>'ACCENT_10'
,p_static_id=>'accent-10'
,p_display_name=>'Accent 10'
,p_display_sequence=>100
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent10'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686534896889376348)
,p_theme_id=>42
,p_name=>'ACCENT_11'
,p_static_id=>'accent-11'
,p_display_name=>'Accent 11'
,p_display_sequence=>110
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent11'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686535054953376348)
,p_theme_id=>42
,p_name=>'ACCENT_12'
,p_static_id=>'accent-12'
,p_display_name=>'Accent 12'
,p_display_sequence=>120
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent12'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686535211738376348)
,p_theme_id=>42
,p_name=>'ACCENT_13'
,p_static_id=>'accent-13'
,p_display_name=>'Accent 13'
,p_display_sequence=>130
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent13'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686535442697376348)
,p_theme_id=>42
,p_name=>'ACCENT_14'
,p_static_id=>'accent-14'
,p_display_name=>'Accent 14'
,p_display_sequence=>140
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent14'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686535654138376349)
,p_theme_id=>42
,p_name=>'ACCENT_15'
,p_static_id=>'accent-15'
,p_display_name=>'Accent 15'
,p_display_sequence=>150
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent15'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686535870900376349)
,p_theme_id=>42
,p_name=>'ACCENT_2'
,p_static_id=>'accent-2'
,p_display_name=>'Accent 2'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent2'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686536087844376349)
,p_theme_id=>42
,p_name=>'ACCENT_3'
,p_static_id=>'accent-3'
,p_display_name=>'Accent 3'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent3'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686536258458376349)
,p_theme_id=>42
,p_name=>'ACCENT_4'
,p_static_id=>'accent-4'
,p_display_name=>'Accent 4'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent4'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686536415892376349)
,p_theme_id=>42
,p_name=>'ACCENT_5'
,p_static_id=>'accent-5'
,p_display_name=>'Accent 5'
,p_display_sequence=>50
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent5'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686536695990376349)
,p_theme_id=>42
,p_name=>'ACCENT_6'
,p_static_id=>'accent-6'
,p_display_name=>'Accent 6'
,p_display_sequence=>60
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent6'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686536897603376349)
,p_theme_id=>42
,p_name=>'ACCENT_7'
,p_static_id=>'accent-7'
,p_display_name=>'Accent 7'
,p_display_sequence=>70
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent7'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686537006028376349)
,p_theme_id=>42
,p_name=>'ACCENT_8'
,p_static_id=>'accent-8'
,p_display_name=>'Accent 8'
,p_display_sequence=>80
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent8'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686537205980376349)
,p_theme_id=>42
,p_name=>'ACCENT_9'
,p_static_id=>'accent-9'
,p_display_name=>'Accent 9'
,p_display_sequence=>90
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--accent9'
,p_group_id=>wwv_flow_imp.id(108686477647558376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686533637824376348)
,p_theme_id=>42
,p_name=>'240PX'
,p_static_id=>'240px'
,p_display_name=>'240px'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'i-h240'
,p_group_id=>wwv_flow_imp.id(108686476406414376320)
,p_template_types=>'REGION'
,p_help_text=>'Sets region body height to 240px.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686533860491376348)
,p_theme_id=>42
,p_name=>'320PX'
,p_static_id=>'320px'
,p_display_name=>'320px'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'i-h320'
,p_group_id=>wwv_flow_imp.id(108686476406414376320)
,p_template_types=>'REGION'
,p_help_text=>'Sets region body height to 320px.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686534061501376348)
,p_theme_id=>42
,p_name=>'480PX'
,p_static_id=>'480px'
,p_display_name=>'480px'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'i-h480'
,p_group_id=>wwv_flow_imp.id(108686476406414376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686534268577376348)
,p_theme_id=>42
,p_name=>'640PX'
,p_static_id=>'640px'
,p_display_name=>'640px'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'i-h640'
,p_group_id=>wwv_flow_imp.id(108686476406414376320)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686537694331376349)
,p_theme_id=>42
,p_name=>'HIDEOVERFLOW'
,p_static_id=>'hideoverflow'
,p_display_name=>'Hide'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--hiddenOverflow'
,p_group_id=>wwv_flow_imp.id(108686479249038376321)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686538635929376350)
,p_theme_id=>42
,p_name=>'SCROLLBODY'
,p_static_id=>'scrollbody'
,p_display_name=>'Scroll - Default'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--scrollBody'
,p_group_id=>wwv_flow_imp.id(108686479249038376321)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686537470023376349)
,p_theme_id=>42
,p_name=>'HIDDENHEADERNOAT'
,p_static_id=>'hiddenheadernoat'
,p_display_name=>'Hidden'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--removeHeader js-removeLandmark'
,p_group_id=>wwv_flow_imp.id(108686478893352376321)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686537853387376350)
,p_theme_id=>42
,p_name=>'HIDEREGIONHEADER'
,p_static_id=>'hideregionheader'
,p_display_name=>'Hidden but accessible'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--hideHeader'
,p_group_id=>wwv_flow_imp.id(108686478893352376321)
,p_template_types=>'REGION'
,p_help_text=>'This option will hide the region header.  Note that the region title will still be audible for Screen Readers. Buttons placed in the region header will be hidden and inaccessible.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686538245150376350)
,p_theme_id=>42
,p_name=>'NOBORDER'
,p_static_id=>'noborder'
,p_display_name=>'Remove Borders'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--noBorder'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
,p_help_text=>'Removes borders from the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686538488415376350)
,p_theme_id=>42
,p_name=>'REMOVE_UI_DECORATION'
,p_static_id=>'remove-ui-decoration'
,p_display_name=>'Remove UI Decoration'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--noUI'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
,p_help_text=>'Removes UI decoration (borders, backgrounds, shadows, etc) from the region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686539262957376350)
,p_theme_id=>42
,p_name=>'STACKED'
,p_static_id=>'stacked'
,p_display_name=>'Stack Region'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--stacked'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
,p_help_text=>'Removes side borders and shadows, and can be useful for accordions and regions that need to be grouped together vertically.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686539424247376350)
,p_theme_id=>42
,p_name=>'TEXT_CONTENT'
,p_static_id=>'text-content'
,p_display_name=>'Text Content'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_css_classes=>'t-Region--textContent'
,p_group_id=>wwv_flow_imp.id(108686468882088376316)
,p_template_types=>'REGION'
,p_help_text=>'Useful for displaying primarily text-based content, such as FAQs and more.'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686530334058376346)
,p_plug_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_name=>'Change'
,p_placeholder=>'CHANGE'
,p_apexlang_name=>'change'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686530636272376346)
,p_plug_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_name=>'Close'
,p_placeholder=>'CLOSE'
,p_apexlang_name=>'close'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686530989148376347)
,p_plug_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_name=>'Copy'
,p_placeholder=>'COPY'
,p_apexlang_name=>'copy'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686531263367376347)
,p_plug_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_name=>'Create'
,p_placeholder=>'CREATE'
,p_apexlang_name=>'create'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686531531603376347)
,p_plug_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_name=>'Delete'
,p_placeholder=>'DELETE'
,p_apexlang_name=>'delete'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686531879518376347)
,p_plug_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_name=>'Edit'
,p_placeholder=>'EDIT'
,p_apexlang_name=>'edit'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686532161043376347)
,p_plug_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_name=>'Help'
,p_placeholder=>'HELP'
,p_apexlang_name=>'help'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686532498279376347)
,p_plug_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686533016936376347)
,p_plug_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686530092893376346)
,p_plug_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686532762373376347)
,p_plug_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_name=>'Sort Order'
,p_placeholder=>'ORDER_BY_ITEM'
,p_apexlang_name=>'sortOrder'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686533340995376347)
,p_plug_template_id=>wwv_flow_imp.id(108686529786571376346)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
end;
/
prompt --application/shared_components/user_interface/templates/region/tabs_container
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686539581251376350)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-TabsRegion #REGION_CSS_CLASSES# apex-tabs-region" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES# id="#REGION_STATIC_ID#">',
'  #BODY#',
'  <div class="t-TabsRegion-items">#SUB_REGIONS#</div>',
'</div>'))
,p_sub_plug_template=>'<div data-label="#SUB_REGION_TITLE!ATTR#" id="SR_#SUB_REGION_ID#">#SUB_REGION#</div>'
,p_page_plug_template_name=>'Tabs Container'
,p_static_id=>'tabs-container'
,p_internal_name=>'TABS_CONTAINER'
,p_javascript_file_urls=>'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.apexTabs#MIN#.js?v=#APEX_VERSION#'
,p_theme_id=>42
,p_theme_class_id=>5
,p_preset_template_options=>'t-TabsRegion-mod--simple'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_reference_id=>wwv_imp_util.get_subscription_id(3221725015618492759,2540,'tabs-container',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686541202298376351)
,p_theme_id=>42
,p_name=>'REMEMBER_ACTIVE_TAB'
,p_static_id=>'remember-active-tab'
,p_display_name=>'Remember Active Tab'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686539581251376350)
,p_css_classes=>'js-useLocalStorage'
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686540615402376351)
,p_theme_id=>42
,p_name=>'FILL_TAB_LABELS'
,p_static_id=>'fill-tab-labels'
,p_display_name=>'Fill Tab Labels'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686539581251376350)
,p_css_classes=>'t-TabsRegion-mod--fillLabels'
,p_group_id=>wwv_flow_imp.id(108686540494495376351)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686541000611376351)
,p_theme_id=>42
,p_name=>'PILL'
,p_static_id=>'pill'
,p_display_name=>'Pill'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686539581251376350)
,p_css_classes=>'t-TabsRegion-mod--pill'
,p_group_id=>wwv_flow_imp.id(108686540810558376351)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686541482158376351)
,p_theme_id=>42
,p_name=>'SIMPLE'
,p_static_id=>'simple'
,p_display_name=>'Simple'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686539581251376350)
,p_css_classes=>'t-TabsRegion-mod--simple'
,p_group_id=>wwv_flow_imp.id(108686540810558376351)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686542054310376352)
,p_theme_id=>42
,p_name=>'TABS_SMALL'
,p_static_id=>'tabs-small'
,p_display_name=>'Small'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686539581251376350)
,p_css_classes=>'t-TabsRegion-mod--small'
,p_group_id=>wwv_flow_imp.id(108686541603082376351)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686541864254376352)
,p_theme_id=>42
,p_name=>'TABSLARGE'
,p_static_id=>'tabslarge'
,p_display_name=>'Large'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686539581251376350)
,p_css_classes=>'t-TabsRegion-mod--large'
,p_group_id=>wwv_flow_imp.id(108686541603082376351)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686539891551376351)
,p_plug_template_id=>wwv_flow_imp.id(108686539581251376350)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686540117216376351)
,p_plug_template_id=>wwv_flow_imp.id(108686539581251376350)
,p_name=>'Tabs'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'tabs'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/title_bar
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686542162738376352)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<nav id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES# class="t-BreadcrumbRegion #REGION_CSS_CLASSES#">',
'  <div class="t-BreadcrumbRegion-top">',
'    <div class="t-BreadcrumbRegion-buttons t-BreadcrumbRegion-buttons--start">#UP#</div>',
'    <div class="t-BreadcrumbRegion-body">',
'      <div class="t-BreadcrumbRegion-breadcrumb">#BODY#</div>',
'        <div class="t-BreadcrumbRegion-title">',
'        <h1 id="#REGION_STATIC_ID#_heading" class="t-BreadcrumbRegion-titleText" data-apex-heading>#TITLE#</h1>',
'      </div>',
'    </div>',
'    <div class="t-BreadcrumbRegion-buttons t-BreadcrumbRegion-buttons--end">#PREVIOUS##CLOSE##DELETE##HELP##CHANGE##EDIT##COPY##CREATE##NEXT#</div>',
'  </div>',
'  <div class="t-BreadcrumbRegion-bottom">#SMART_FILTERS#</div>',
'</nav>',
''))
,p_page_plug_template_name=>'Title Bar'
,p_static_id=>'title-bar'
,p_internal_name=>'TITLE_BAR'
,p_theme_id=>42
,p_theme_class_id=>6
,p_default_template_options=>'t-BreadcrumbRegion--showBreadcrumb'
,p_preset_template_options=>'t-BreadcrumbRegion--useBreadcrumbTitle'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'navigation'
,p_reference_id=>wwv_imp_util.get_subscription_id(2530016523834132090,2540,'title-bar',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686546777258376354)
,p_theme_id=>42
,p_name=>'HIDE_BREADCRUMB'
,p_static_id=>'hide-breadcrumb'
,p_display_name=>'Show Breadcrumbs'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_css_classes=>'t-BreadcrumbRegion--showBreadcrumb'
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686547109503376354)
,p_theme_id=>42
,p_name=>'USE_COMPACT_STYLE'
,p_static_id=>'use-compact-style'
,p_display_name=>'Use Compact Style'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_css_classes=>'t-BreadcrumbRegion--compactTitle'
,p_template_types=>'REGION'
,p_help_text=>'Uses a compact style for the breadcrumbs.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686546531868376354)
,p_theme_id=>42
,p_name=>'HEADING_FONT_ALTERNATIVE'
,p_static_id=>'heading-font-alternative'
,p_display_name=>'Alternative'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_css_classes=>'t-BreadcrumbRegion--headingFontAlt'
,p_group_id=>wwv_flow_imp.id(108686494893432376328)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686546378009376354)
,p_theme_id=>42
,p_name=>'GET_TITLE_FROM_BREADCRUMB'
,p_static_id=>'get-title-from-breadcrumb'
,p_display_name=>'Use Current Breadcrumb Entry'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_css_classes=>'t-BreadcrumbRegion--useBreadcrumbTitle'
,p_group_id=>wwv_flow_imp.id(108686494017370376328)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686546919741376354)
,p_theme_id=>42
,p_name=>'REGION_HEADER_VISIBLE'
,p_static_id=>'region-header-visible'
,p_display_name=>'Use Region Title'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_css_classes=>'t-BreadcrumbRegion--useRegionTitle'
,p_group_id=>wwv_flow_imp.id(108686494017370376328)
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686542796967376352)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Change'
,p_placeholder=>'CHANGE'
,p_apexlang_name=>'change'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686543050036376352)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Close'
,p_placeholder=>'CLOSE'
,p_apexlang_name=>'close'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686543336510376352)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Copy'
,p_placeholder=>'COPY'
,p_apexlang_name=>'copy'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686543630023376352)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Create'
,p_placeholder=>'CREATE'
,p_apexlang_name=>'create'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686543935100376353)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Delete'
,p_placeholder=>'DELETE'
,p_apexlang_name=>'delete'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686544247070376353)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Edit'
,p_placeholder=>'EDIT'
,p_apexlang_name=>'edit'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686544514080376353)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Help'
,p_placeholder=>'HELP'
,p_apexlang_name=>'help'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686544827141376353)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686545193683376353)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686542465761376352)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686545495745376353)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Search Field and Smart Filters'
,p_placeholder=>'SMART_FILTERS'
,p_apexlang_name=>'searchFieldAndSmartFilters'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686545714173376353)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686546066708376354)
,p_plug_template_id=>wwv_flow_imp.id(108686542162738376352)
,p_name=>'Up'
,p_placeholder=>'UP'
,p_apexlang_name=>'up'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/region/wizard_container
begin
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(108686547284159376354)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Wizard #REGION_CSS_CLASSES#" id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
'  <div class="t-Wizard-header">',
'    <h1 class="t-Wizard-title" id="#REGION_STATIC_ID#_heading" data-apex-heading>#TITLE#</h1>',
'    <div class="u-Table t-Wizard-controls">',
'      <div class="u-Table-fit t-Wizard-buttons">#PREVIOUS##CLOSE#</div>',
'      <div class="u-Table-fill t-Wizard-steps">#BODY#</div>',
'      <div class="u-Table-fit t-Wizard-buttons">#NEXT#</div>',
'    </div>',
'  </div>',
'  <div class="t-Wizard-body">#SUB_REGIONS#</div>',
'</div>'))
,p_page_plug_template_name=>'Wizard Container'
,p_static_id=>'wizard-container'
,p_internal_name=>'WIZARD_CONTAINER'
,p_theme_id=>42
,p_theme_class_id=>8
,p_preset_template_options=>'t-Wizard--hideStepsXSmall'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_region_title_dom_id=>'#REGION_STATIC_ID#_heading'
,p_reference_id=>wwv_imp_util.get_subscription_id(2117602213152591491,2540,'wizard-container',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686549613947376355)
,p_theme_id=>42
,p_name=>'SHOW_TITLE'
,p_static_id=>'show-title'
,p_display_name=>'Show Title'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686547284159376354)
,p_css_classes=>'t-Wizard--showTitle'
,p_template_types=>'REGION'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686549254904376355)
,p_theme_id=>42
,p_name=>'HIDESMALLSCREENS'
,p_static_id=>'hidesmallscreens'
,p_display_name=>'Small Screens (Tablet)'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(108686547284159376354)
,p_css_classes=>'t-Wizard--hideStepsSmall'
,p_group_id=>wwv_flow_imp.id(108686549037722376355)
,p_template_types=>'REGION'
,p_help_text=>'Hides the wizard progress steps for screens that are smaller than 768px wide.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686549412409376355)
,p_theme_id=>42
,p_name=>'HIDEXSMALLSCREENS'
,p_static_id=>'hidexsmallscreens'
,p_display_name=>'X Small Screens (Mobile)'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(108686547284159376354)
,p_css_classes=>'t-Wizard--hideStepsXSmall'
,p_group_id=>wwv_flow_imp.id(108686549037722376355)
,p_template_types=>'REGION'
,p_help_text=>'Hides the wizard progress steps for screens that are smaller than 768px wide.'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686547888516376355)
,p_plug_template_id=>wwv_flow_imp.id(108686547284159376354)
,p_name=>'Close'
,p_placeholder=>'CLOSE'
,p_apexlang_name=>'close'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686548185908376355)
,p_plug_template_id=>wwv_flow_imp.id(108686547284159376354)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686548411767376355)
,p_plug_template_id=>wwv_flow_imp.id(108686547284159376354)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686547508964376354)
,p_plug_template_id=>wwv_flow_imp.id(108686547284159376354)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(108686548721831376355)
,p_plug_template_id=>wwv_flow_imp.id(108686547284159376354)
,p_name=>'Wizard Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'wizardSubRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
end;
/
prompt --application/shared_components/user_interface/templates/list/badge_list
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687375157270376369)
,p_list_template_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-BadgeList-item #A02# is-current" aria-current="page">',
'  <a class="t-BadgeList-wrap u-color #A04#" href="#LINK#" #A03#>',
'    <span class="t-BadgeList-label">#TEXT#</span>',
'    <span class="t-BadgeList-value">#A01#</span>',
'  </a>',
'</li>',
''))
,p_list_template_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-BadgeList-item #A02#">',
'  <a class="t-BadgeList-wrap u-color #A04#" href="#LINK#" #A03#>',
'    <span class="t-BadgeList-label">#TEXT#</span>',
'    <span class="t-BadgeList-value">#A01#</span>',
'  </a>',
'</li>',
''))
,p_list_template_name=>'Badge List'
,p_static_id=>'badge-list'
,p_internal_name=>'BADGE_LIST'
,p_theme_id=>42
,p_theme_class_id=>3
,p_preset_template_options=>'t-BadgeList--large:t-BadgeList--cols t-BadgeList--3cols:t-BadgeList--circular'
,p_list_template_before_rows=>'<ul class="t-BadgeList #COMPONENT_CSS_CLASSES#">'
,p_list_template_after_rows=>'</ul>'
,p_a01_label=>'Value'
,p_a02_label=>'List item CSS Classes'
,p_a03_label=>'Link Attributes'
,p_a04_label=>'Link Classes'
,p_reference_id=>wwv_imp_util.get_subscription_id(2062482847268086664,2550,'badge-list',8842,null,'universal-theme')
,p_list_template_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'A01: Large Number',
'A02: List Item Classes',
'A03: Link Attributes'))
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687376494158376370)
,p_theme_id=>42
,p_name=>'APPLY_THEME_COLORS'
,p_static_id=>'apply-theme-colors'
,p_display_name=>'Apply Theme Colors'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'u-colors'
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687378050621376371)
,p_theme_id=>42
,p_name=>'LARGE'
,p_static_id=>'large'
,p_display_name=>'64px'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--large'
,p_group_id=>wwv_flow_imp.id(108687377810589376371)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687378219378376371)
,p_theme_id=>42
,p_name=>'MEDIUM'
,p_static_id=>'medium'
,p_display_name=>'48px'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--medium'
,p_group_id=>wwv_flow_imp.id(108687377810589376371)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687378427305376371)
,p_theme_id=>42
,p_name=>'SMALL'
,p_static_id=>'small'
,p_display_name=>'32px'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--small'
,p_group_id=>wwv_flow_imp.id(108687377810589376371)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687378816229376371)
,p_theme_id=>42
,p_name=>'XLARGE'
,p_static_id=>'xlarge'
,p_display_name=>'96px'
,p_display_sequence=>40
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--xlarge'
,p_group_id=>wwv_flow_imp.id(108687377810589376371)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687379089311376372)
,p_theme_id=>42
,p_name=>'XXLARGE'
,p_static_id=>'xxlarge'
,p_display_name=>'128px'
,p_display_sequence=>50
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--xxlarge'
,p_group_id=>wwv_flow_imp.id(108687377810589376371)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687375692370376370)
,p_theme_id=>42
,p_name=>'2COLUMNGRID'
,p_static_id=>'2columngrid'
,p_display_name=>'2 Column Grid'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
,p_help_text=>'Arrange badges in a two column grid'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687375815667376370)
,p_theme_id=>42
,p_name=>'3COLUMNGRID'
,p_static_id=>'3columngrid'
,p_display_name=>'3 Column Grid'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--cols t-BadgeList--3cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
,p_help_text=>'Arrange badges in a 3 column grid'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687376056290376370)
,p_theme_id=>42
,p_name=>'4COLUMNGRID'
,p_static_id=>'4columngrid'
,p_display_name=>'4 Column Grid'
,p_display_sequence=>40
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--cols t-BadgeList--4cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
,p_help_text=>'Arrange badges in 4 column grid'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687376215242376370)
,p_theme_id=>42
,p_name=>'5COLUMNGRID'
,p_static_id=>'5columngrid'
,p_display_name=>'5 Column Grid'
,p_display_sequence=>50
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--cols t-BadgeList--5cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
,p_help_text=>'Arrange badges in a 5 column grid'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687377064695376370)
,p_theme_id=>42
,p_name=>'FIXED'
,p_static_id=>'fixed'
,p_display_name=>'Span Horizontally'
,p_display_sequence=>60
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--fixed'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
,p_help_text=>'Span badges horizontally'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687377219195376370)
,p_theme_id=>42
,p_name=>'FLEXIBLEBOX'
,p_static_id=>'flexiblebox'
,p_display_name=>'Flexible Box'
,p_display_sequence=>80
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--flex'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
,p_help_text=>'Use flexbox to arrange items'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687377408927376371)
,p_theme_id=>42
,p_name=>'FLOATITEMS'
,p_static_id=>'floatitems'
,p_display_name=>'Float Items'
,p_display_sequence=>70
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--float'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
,p_help_text=>'Float badges to left'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687378633155376371)
,p_theme_id=>42
,p_name=>'STACKED'
,p_static_id=>'stacked'
,p_display_name=>'Stacked'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--stacked'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
,p_help_text=>'Stack badges on top of each other'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687376854414376370)
,p_theme_id=>42
,p_name=>'CIRCULAR'
,p_static_id=>'circular'
,p_display_name=>'Circular'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--circular'
,p_group_id=>wwv_flow_imp.id(108687376608214376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687377626098376371)
,p_theme_id=>42
,p_name=>'GRID'
,p_static_id=>'grid'
,p_display_name=>'Grid'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687375157270376369)
,p_css_classes=>'t-BadgeList--dash'
,p_group_id=>wwv_flow_imp.id(108687376608214376370)
,p_template_types=>'LIST'
);
end;
/
prompt --application/shared_components/user_interface/templates/list/cards
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687379196218376372)
,p_list_template_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-Cards-item is-active #A04#" aria-current="page">',
'  <div class="t-Card">',
'    <a href="#LINK#" class="t-Card-wrap" #A05#>',
'      <div class="t-Card-icon u-color #A06#"><span class="t-Icon #ICON_CSS_CLASSES#"><span class="t-Card-initials" role="presentation">#A03#</span></span></div>',
'      <div class="t-Card-titleWrap">',
'        <h3 class="t-Card-title">#TEXT#</h3>',
'        <h4 class="t-Card-subtitle">#A07#</h4>',
'      </div>',
'      <div class="t-Card-body">',
'        <div class="t-Card-desc">#A01#</div>',
'        <div class="t-Card-info">#A02#</div>',
'      </div>',
'      <span class="t-Card-colorFill u-color #A06#" aria-hidden="true"></span>',
'    </a>',
'  </div>',
'</li>'))
,p_list_template_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-Cards-item #A04#">',
'  <div class="t-Card">',
'    <a href="#LINK#" class="t-Card-wrap" #A05#>',
'      <div class="t-Card-icon u-color #A06#"><span class="t-Icon #ICON_CSS_CLASSES#"><span class="t-Card-initials" role="presentation">#A03#</span></span></div>',
'      <div class="t-Card-titleWrap">',
'        <h3 class="t-Card-title">#TEXT#</h3>',
'        <h4 class="t-Card-subtitle">#A07#</h4>',
'      </div>',
'      <div class="t-Card-body">',
'        <div class="t-Card-desc">#A01#</div>',
'        <div class="t-Card-info">#A02#</div>',
'      </div>',
'      <span class="t-Card-colorFill u-color #A06#" aria-hidden="true"></span>',
'    </a>',
'  </div>',
'</li>'))
,p_list_template_name=>'Cards'
,p_static_id=>'cards'
,p_internal_name=>'CARDS'
,p_theme_id=>42
,p_theme_class_id=>4
,p_preset_template_options=>'t-Cards--animColorFill:t-Cards--3cols:t-Cards--basic'
,p_list_template_before_rows=>'<ul class="t-Cards #COMPONENT_CSS_CLASSES#">'
,p_list_template_after_rows=>'</ul>'
,p_a01_label=>'Description'
,p_a02_label=>'Secondary Information'
,p_a03_label=>'Initials'
,p_a04_label=>'List Item CSS Classes'
,p_a05_label=>'Link Attributes'
,p_a06_label=>'Card Color Class'
,p_a07_label=>'Subtitle'
,p_reference_id=>wwv_imp_util.get_subscription_id(2885322685880632508,2550,'cards',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687382891067376373)
,p_theme_id=>42
,p_name=>'DISPLAY_SUBTITLE'
,p_static_id=>'display-subtitle'
,p_display_name=>'Display Subtitle'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--displaySubtitle'
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687384648355376374)
,p_theme_id=>42
,p_name=>'USE_THEME_COLORS'
,p_static_id=>'use-theme-colors'
,p_display_name=>'Apply Theme Colors'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'u-colors'
,p_template_types=>'LIST'
,p_help_text=>'Applies the colors from the theme''s color palette to the icons or initials within cards.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687381882170376373)
,p_theme_id=>42
,p_name=>'COLOR_FILL'
,p_static_id=>'color-fill'
,p_display_name=>'Color Fill'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--animColorFill'
,p_group_id=>wwv_flow_imp.id(108687381667403376373)
,p_template_types=>'LIST'
,p_help_text=>'Fills the card background with the color of the icon or default link style.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687384211871376374)
,p_theme_id=>42
,p_name=>'RAISE_CARD'
,p_static_id=>'raise-card'
,p_display_name=>'Raise Card'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--animRaiseCard'
,p_group_id=>wwv_flow_imp.id(108687381667403376373)
,p_template_types=>'LIST'
,p_help_text=>'Raises the card so it pops up.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687379805823376372)
,p_theme_id=>42
,p_name=>'2_LINES'
,p_static_id=>'2-lines'
,p_display_name=>'2 Lines'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--desc-2ln'
,p_group_id=>wwv_flow_imp.id(108687379622918376372)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687380216902376372)
,p_theme_id=>42
,p_name=>'3_LINES'
,p_static_id=>'3-lines'
,p_display_name=>'3 Lines'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--desc-3ln'
,p_group_id=>wwv_flow_imp.id(108687379622918376372)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687380604536376372)
,p_theme_id=>42
,p_name=>'4_LINES'
,p_static_id=>'4-lines'
,p_display_name=>'4 Lines'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--desc-4ln'
,p_group_id=>wwv_flow_imp.id(108687379622918376372)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687383415899376374)
,p_theme_id=>42
,p_name=>'HIDDEN_BODY_TEXT'
,p_static_id=>'hidden-body-text'
,p_display_name=>'Hidden'
,p_display_sequence=>50
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--hideBody'
,p_group_id=>wwv_flow_imp.id(108687379622918376372)
,p_template_types=>'LIST'
,p_help_text=>'This option hides the card body which contains description and subtext.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687383890474376374)
,p_theme_id=>42
,p_name=>'ICONS_ROUNDED'
,p_static_id=>'icons-rounded'
,p_display_name=>'Rounded Corners'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--iconsRounded'
,p_group_id=>wwv_flow_imp.id(108687383685385376374)
,p_template_types=>'LIST'
,p_help_text=>'The icons are displayed within a square with rounded corners.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687384061727376374)
,p_theme_id=>42
,p_name=>'ICONS_SQUARE'
,p_static_id=>'icons-square'
,p_display_name=>'Square'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--iconsSquare'
,p_group_id=>wwv_flow_imp.id(108687383685385376374)
,p_template_types=>'LIST'
,p_help_text=>'The icons are displayed within a square shape.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687382410036376373)
,p_theme_id=>42
,p_name=>'DISPLAY_ICONS'
,p_static_id=>'display-icons'
,p_display_name=>'Display Icons'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--displayIcons'
,p_group_id=>wwv_flow_imp.id(108687382230535376373)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687382628832376373)
,p_theme_id=>42
,p_name=>'DISPLAY_INITIALS'
,p_static_id=>'display-initials'
,p_display_name=>'Display Initials'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--displayInitials'
,p_group_id=>wwv_flow_imp.id(108687382230535376373)
,p_template_types=>'LIST'
,p_help_text=>'Initials come from List Attribute 3'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687379462364376372)
,p_theme_id=>42
,p_name=>'2_COLUMNS'
,p_static_id=>'2-columns'
,p_display_name=>'2 Columns'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687380018377376372)
,p_theme_id=>42
,p_name=>'3_COLUMNS'
,p_static_id=>'3-columns'
,p_display_name=>'3 Columns'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--3cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687380481924376372)
,p_theme_id=>42
,p_name=>'4_COLUMNS'
,p_static_id=>'4-columns'
,p_display_name=>'4 Columns'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--4cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687380892049376373)
,p_theme_id=>42
,p_name=>'5_COLUMNS'
,p_static_id=>'5-columns'
,p_display_name=>'5 Columns'
,p_display_sequence=>50
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--5cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687381465143376373)
,p_theme_id=>42
,p_name=>'CARDS_STACKED'
,p_static_id=>'cards-stacked'
,p_display_name=>'Stacked'
,p_display_sequence=>5
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--stacked'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
,p_help_text=>'Stacks the cards on top of each other.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687383286388376374)
,p_theme_id=>42
,p_name=>'FLOAT'
,p_static_id=>'float'
,p_display_name=>'Float'
,p_display_sequence=>60
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--float'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687384443859376374)
,p_theme_id=>42
,p_name=>'SPAN_HORIZONTALLY'
,p_static_id=>'span-horizontally'
,p_display_name=>'Span Horizontally'
,p_display_sequence=>70
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--spanHorizontally'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687381071874376373)
,p_theme_id=>42
,p_name=>'BASIC'
,p_static_id=>'basic'
,p_display_name=>'Basic'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--basic'
,p_group_id=>wwv_flow_imp.id(108687376608214376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687381220738376373)
,p_theme_id=>42
,p_name=>'BLOCK'
,p_static_id=>'block'
,p_display_name=>'Block'
,p_display_sequence=>40
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--featured t-Cards--block force-fa-lg'
,p_group_id=>wwv_flow_imp.id(108687376608214376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687382062985376373)
,p_theme_id=>42
,p_name=>'COMPACT'
,p_static_id=>'compact'
,p_display_name=>'Compact'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--compact'
,p_group_id=>wwv_flow_imp.id(108687376608214376370)
,p_template_types=>'LIST'
,p_help_text=>'Use this option when you want to show smaller cards.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687383086199376374)
,p_theme_id=>42
,p_name=>'FEATURED'
,p_static_id=>'featured'
,p_display_name=>'Featured'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687379196218376372)
,p_css_classes=>'t-Cards--featured force-fa-lg'
,p_group_id=>wwv_flow_imp.id(108687376608214376370)
,p_template_types=>'LIST'
);
end;
/
prompt --application/shared_components/user_interface/templates/list/links_list
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687384719158376374)
,p_list_template_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-LinksList-item is-current #A03#" aria-current="page">',
'  <a href="#LINK#" class="t-LinksList-link" #A02#>',
'    <span class="t-LinksList-icon" aria-hidden="true"><span class="t-Icon #ICON_CSS_CLASSES#"></span></span>',
'    <span class="t-LinksList-label">#TEXT#</span>',
'    <span class="t-LinksList-badge">#A01#</span>',
'  </a>',
'</li>',
''))
,p_list_template_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-LinksList-item #A03#">',
'  <a href="#LINK#" class="t-LinksList-link" #A02#>',
'    <span class="t-LinksList-icon" aria-hidden="true"><span class="t-Icon #ICON_CSS_CLASSES#"></span></span>',
'    <span class="t-LinksList-label">#TEXT#</span>',
'    <span class="t-LinksList-badge">#A01#</span>',
'  </a>',
'</li>'))
,p_list_template_name=>'Links List'
,p_static_id=>'links-list'
,p_internal_name=>'LINKS_LIST'
,p_theme_id=>42
,p_theme_class_id=>18
,p_list_template_before_rows=>'<ul class="t-LinksList #COMPONENT_CSS_CLASSES#" id="#LIST_ID#">'
,p_list_template_after_rows=>'</ul>'
,p_before_sub_list=>'<ul class="t-LinksList-list">'
,p_after_sub_list=>'</ul>'
,p_sub_list_item_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-LinksList-item is-current #A03#" aria-current="page">',
'  <a href="#LINK#" class="t-LinksList-link" #A02#>',
'    <span class="t-LinksList-icon" aria-hidden="true"><span class="t-Icon #ICON_CSS_CLASSES#"></span></span>',
'    <span class="t-LinksList-label">#TEXT#</span>',
'    <span class="t-LinksList-badge">#A01#</span>',
'  </a>',
'</li>',
''))
,p_sub_list_item_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-LinksList-item #A03#">',
'  <a href="#LINK#" class="t-LinksList-link" #A02#>',
'    <span class="t-LinksList-icon" aria-hidden="true"><span class="t-Icon #ICON_CSS_CLASSES#"></span></span>',
'    <span class="t-LinksList-label">#TEXT#</span>',
'    <span class="t-LinksList-badge">#A01#</span>',
'  </a>',
'</li>',
''))
,p_item_templ_curr_w_child=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-LinksList-item is-current #A03#" aria-current="page">',
'  <a href="#LINK#" class="t-LinksList-link" #A02#>',
'    <span class="t-LinksList-icon" aria-hidden="true"><span class="t-Icon #ICON_CSS_CLASSES#"></span></span>',
'    <span class="t-LinksList-label">#TEXT#</span>',
'    <span class="t-LinksList-badge">#A01#</span>',
'  </a>',
'  #SUB_LISTS#',
'</li>'))
,p_item_templ_noncurr_w_child=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-LinksList-item #A03#">',
'  <a href="#LINK#" class="t-LinksList-link" #A02#>',
'    <span class="t-LinksList-icon" aria-hidden="true"><span class="t-Icon #ICON_CSS_CLASSES#"></span></span>',
'    <span class="t-LinksList-label">#TEXT#</span>',
'    <span class="t-LinksList-badge">#A01#</span>',
'  </a>',
'</li>'))
,p_a01_label=>'Badge Value'
,p_a02_label=>'Link Attributes'
,p_a03_label=>'List Item CSS Classes'
,p_reference_id=>wwv_imp_util.get_subscription_id(4070914341144059318,2550,'links-list',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687385209242376375)
,p_theme_id=>42
,p_name=>'DISABLETEXTWRAPPING'
,p_static_id=>'disabletextwrapping'
,p_display_name=>'Disable Text Wrapping'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687384719158376374)
,p_css_classes=>'t-LinksList--nowrap'
,p_template_types=>'LIST'
,p_help_text=>'Do not allow link text to wrap to new lines. Truncate with ellipsis.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687385481160376375)
,p_theme_id=>42
,p_name=>'SHOWBADGES'
,p_static_id=>'showbadges'
,p_display_name=>'Show Badges'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687384719158376374)
,p_css_classes=>'t-LinksList--showBadge'
,p_template_types=>'LIST'
,p_help_text=>'Show badge to right of link (requires Attribute 1 to be populated)'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687385619534376375)
,p_theme_id=>42
,p_name=>'SHOWGOTOARROW'
,p_static_id=>'showgotoarrow'
,p_display_name=>'Show Right Arrow'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687384719158376374)
,p_css_classes=>'t-LinksList--showArrow'
,p_template_types=>'LIST'
,p_help_text=>'Show arrow to the right of link'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687386094379376375)
,p_theme_id=>42
,p_name=>'SHOWICONS'
,p_static_id=>'showicons'
,p_display_name=>'For All Items'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687384719158376374)
,p_css_classes=>'t-LinksList--showIcons'
,p_group_id=>wwv_flow_imp.id(108687385859412376375)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687386237166376375)
,p_theme_id=>42
,p_name=>'SHOWTOPICONS'
,p_static_id=>'showtopicons'
,p_display_name=>'For Top Level Items Only'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687384719158376374)
,p_css_classes=>'t-LinksList--showTopIcons'
,p_group_id=>wwv_flow_imp.id(108687385859412376375)
,p_template_types=>'LIST'
,p_help_text=>'This will show icons for top level items of the list only. It will not show icons for sub lists.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687385033089376375)
,p_theme_id=>42
,p_name=>'ACTIONS'
,p_static_id=>'actions'
,p_display_name=>'Actions'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687384719158376374)
,p_css_classes=>'t-LinksList--actions'
,p_group_id=>wwv_flow_imp.id(108687376608214376370)
,p_template_types=>'LIST'
,p_help_text=>'Render as actions to be placed on the right side column.'
);
end;
/
prompt --application/shared_components/user_interface/templates/list/media_list
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687386314630376375)
,p_list_template_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-MediaList-item is-active #A04#">',
'  <a href="#LINK#" class="t-MediaList-itemWrap #A05#" #A03#>',
'    <div class="t-MediaList-iconWrap" aria-hidden="true">',
'      <span class="t-MediaList-icon u-color #A06#"><span class="t-Icon #ICON_CSS_CLASSES#" #IMAGE_ATTR#></span></span>',
'    </div>',
'    <div class="t-MediaList-body">',
'      <h3 class="t-MediaList-title" aria-current="page">#TEXT#</h3>',
'      <p class="t-MediaList-desc">#A01#</p>',
'    </div>',
'    <div class="t-MediaList-badgeWrap">',
'      <span class="t-MediaList-badge">#A02#</span>',
'    </div>',
'  </a>',
'</li>'))
,p_list_template_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-MediaList-item  #A04#">',
'  <a href="#LINK#" class="t-MediaList-itemWrap #A05#" #A03#>',
'    <div class="t-MediaList-iconWrap" aria-hidden="true">',
'      <span class="t-MediaList-icon u-color #A06#"><span class="t-Icon #ICON_CSS_CLASSES#" #IMAGE_ATTR#></span></span>',
'    </div>',
'    <div class="t-MediaList-body">',
'      <h3 class="t-MediaList-title">#TEXT#</h3>',
'      <p class="t-MediaList-desc">#A01#</p>',
'    </div>',
'    <div class="t-MediaList-badgeWrap">',
'      <span class="t-MediaList-badge">#A02#</span>',
'    </div>',
'  </a>',
'</li>'))
,p_list_template_name=>'Media List'
,p_static_id=>'media-list'
,p_internal_name=>'MEDIA_LIST'
,p_theme_id=>42
,p_theme_class_id=>5
,p_default_template_options=>'t-MediaList--showIcons:t-MediaList--showDesc'
,p_list_template_before_rows=>'<ul class="t-MediaList #COMPONENT_CSS_CLASSES#">'
,p_list_template_after_rows=>'</ul>'
,p_a01_label=>'Description'
,p_a02_label=>'Badge Value'
,p_a03_label=>'Link Attributes'
,p_a04_label=>'List Item CSS Classes'
,p_a05_label=>'Link Class'
,p_a06_label=>'Icon Color Class'
,p_reference_id=>wwv_imp_util.get_subscription_id(2066548068783481421,2550,'media-list',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687387482162376376)
,p_theme_id=>42
,p_name=>'APPLY_THEME_COLORS'
,p_static_id=>'apply-theme-colors'
,p_display_name=>'Apply Theme Colors'
,p_display_sequence=>40
,p_list_template_id=>wwv_flow_imp.id(108687386314630376375)
,p_css_classes=>'u-colors'
,p_template_types=>'LIST'
,p_help_text=>'Applies colors from the Theme''s color palette to icons in the list.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687388459051376376)
,p_theme_id=>42
,p_name=>'SHOW_BADGES'
,p_static_id=>'show-badges'
,p_display_name=>'Show Badges'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687386314630376375)
,p_css_classes=>'t-MediaList--showBadges'
,p_template_types=>'LIST'
,p_help_text=>'Show a badge (Attribute 2) to the right of the list item.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687388694407376377)
,p_theme_id=>42
,p_name=>'SHOW_DESCRIPTION'
,p_static_id=>'show-description'
,p_display_name=>'Show Description'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687386314630376375)
,p_css_classes=>'t-MediaList--showDesc'
,p_template_types=>'LIST'
,p_help_text=>'Shows the description (Attribute 1) for each list item.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687388820661376377)
,p_theme_id=>42
,p_name=>'SHOW_ICONS'
,p_static_id=>'show-icons'
,p_display_name=>'Show Icons'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687386314630376375)
,p_css_classes=>'t-MediaList--showIcons'
,p_template_types=>'LIST'
,p_help_text=>'Display an icon next to the list item.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687387677878376376)
,p_theme_id=>42
,p_name=>'ICONS_ROUNDED'
,p_static_id=>'icons-rounded'
,p_display_name=>'Rounded Corners'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687386314630376375)
,p_css_classes=>'t-MediaList--iconsRounded'
,p_group_id=>wwv_flow_imp.id(108687383685385376374)
,p_template_types=>'LIST'
,p_help_text=>'The icons are displayed within a square with rounded corners.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687387878400376376)
,p_theme_id=>42
,p_name=>'ICONS_SQUARE'
,p_static_id=>'icons-square'
,p_display_name=>'Square'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687386314630376375)
,p_css_classes=>'t-MediaList--iconsSquare'
,p_group_id=>wwv_flow_imp.id(108687383685385376374)
,p_template_types=>'LIST'
,p_help_text=>'The icons are displayed within a square shape.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687386699486376376)
,p_theme_id=>42
,p_name=>'2COLUMNGRID'
,p_static_id=>'2columngrid'
,p_display_name=>'2 Column Grid'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687386314630376375)
,p_css_classes=>'t-MediaList--cols t-MediaList--2cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687386895971376376)
,p_theme_id=>42
,p_name=>'3COLUMNGRID'
,p_static_id=>'3columngrid'
,p_display_name=>'3 Column Grid'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687386314630376375)
,p_css_classes=>'t-MediaList--cols t-MediaList--3cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687387042838376376)
,p_theme_id=>42
,p_name=>'4COLUMNGRID'
,p_static_id=>'4columngrid'
,p_display_name=>'4 Column Grid'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687386314630376375)
,p_css_classes=>'t-MediaList--cols t-MediaList--4cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687387242795376376)
,p_theme_id=>42
,p_name=>'5COLUMNGRID'
,p_static_id=>'5columngrid'
,p_display_name=>'5 Column Grid'
,p_display_sequence=>40
,p_list_template_id=>wwv_flow_imp.id(108687386314630376375)
,p_css_classes=>'t-MediaList--cols t-MediaList--5cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687389031248376377)
,p_theme_id=>42
,p_name=>'SPANHORIZONTAL'
,p_static_id=>'spanhorizontal'
,p_display_name=>'Span Horizontal'
,p_display_sequence=>50
,p_list_template_id=>wwv_flow_imp.id(108687386314630376375)
,p_css_classes=>'t-MediaList--horizontal'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
,p_help_text=>'Show all list items in one horizontal row.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687388250895376376)
,p_theme_id=>42
,p_name=>'LIST_SIZE_LARGE'
,p_static_id=>'list-size-large'
,p_display_name=>'Large'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687386314630376375)
,p_css_classes=>'t-MediaList--large force-fa-lg'
,p_group_id=>wwv_flow_imp.id(108687388011363376376)
,p_template_types=>'LIST'
,p_help_text=>'Increases the size of the text and icons in the list.'
);
end;
/
prompt --application/shared_components/user_interface/templates/list/menu_bar
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687389198361376377)
,p_list_template_current=>'<li data-current="true" data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_list_template_noncurrent=>'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_list_template_name=>'Menu Bar'
,p_static_id=>'menu-bar'
,p_internal_name=>'MENU_BAR'
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'var e = apex.jQuery("##PARENT_STATIC_ID#_menubar", apex.gPageContext$);',
'if (e.hasClass("js-addActions")) {',
'  apex.actions.addFromMarkup( e );',
'}',
'e.menu({',
'  behaveLikeTabs: e.hasClass("js-tabLike"),',
'  menubarShowSubMenuIcon: e.hasClass("js-showSubMenuIcons") || null,',
'  iconType: ''fa'',',
'  menubar: true,',
'  menubarOverflow: true,',
'  callout: e.hasClass("js-menu-callout")',
'});'))
,p_theme_id=>42
,p_theme_class_id=>20
,p_default_template_options=>'js-showSubMenuIcons'
,p_list_template_before_rows=>'<div class="t-MenuBar #COMPONENT_CSS_CLASSES#" id="#PARENT_STATIC_ID#_menubar"><ul>'
,p_list_template_after_rows=>'</ul></div>'
,p_before_sub_list=>'<ul>'
,p_after_sub_list=>'</ul></li>'
,p_sub_list_item_current=>'<li data-current="true" data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_sub_list_item_noncurrent=>'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_item_templ_curr_w_child=>'<li data-current="true" data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_item_templ_noncurr_w_child=>'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_sub_templ_curr_w_child=>'<li data-current="true" data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_sub_templ_noncurr_w_child=>'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_a01_label=>'Menu Item ID / Action Name'
,p_a02_label=>'Disabled (True/False)'
,p_a03_label=>'Hidden (True/False)'
,p_a04_label=>'Title Attribute (Used By Actions Only)'
,p_a05_label=>'Shortcut'
,p_a06_label=>'Link Target'
,p_reference_id=>wwv_imp_util.get_subscription_id(2008709236185638887,2550,'menu-bar',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687389447004376377)
,p_theme_id=>42
,p_name=>'ADD_ACTIONS'
,p_static_id=>'add-actions'
,p_display_name=>'Add Actions'
,p_display_sequence=>40
,p_list_template_id=>wwv_flow_imp.id(108687389198361376377)
,p_css_classes=>'js-addActions'
,p_template_types=>'LIST'
,p_help_text=>'Use this option to add shortcuts for menu items. Note that actions.js must be included on your page to support this functionality.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687389605487376377)
,p_theme_id=>42
,p_name=>'BEHAVE_LIKE_TABS'
,p_static_id=>'behave-like-tabs'
,p_display_name=>'Behave Like Tabs'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687389198361376377)
,p_css_classes=>'js-tabLike'
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687389817436376377)
,p_theme_id=>42
,p_name=>'DISPLAY_MENU_CALLOUT'
,p_static_id=>'display-menu-callout'
,p_display_name=>'Display Menu Callout'
,p_display_sequence=>50
,p_list_template_id=>wwv_flow_imp.id(108687389198361376377)
,p_css_classes=>'js-menu-callout'
,p_template_types=>'LIST'
,p_help_text=>'Use this option to add display a callout for the menu.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687390053423376377)
,p_theme_id=>42
,p_name=>'SHOW_SUB_MENU_ICONS'
,p_static_id=>'show-sub-menu-icons'
,p_display_name=>'Show Sub Menu Icons'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687389198361376377)
,p_css_classes=>'js-showSubMenuIcons'
,p_template_types=>'LIST'
);
end;
/
prompt --application/shared_components/user_interface/templates/list/menu_popup
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687390179606376377)
,p_list_template_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>',
''))
,p_list_template_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>',
''))
,p_list_template_name=>'Menu Popup'
,p_static_id=>'menu-popup'
,p_internal_name=>'MENU_POPUP'
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'var e = apex.jQuery("##PARENT_STATIC_ID#_menu", apex.gPageContext$);',
'if (e.hasClass("js-addActions")) {',
'  apex.actions.addFromMarkup( e );',
'}',
'e.menu({ iconType: ''fa'', callout: e.hasClass("js-menu-callout")});'))
,p_theme_id=>42
,p_theme_class_id=>20
,p_list_template_before_rows=>'<div id="#PARENT_STATIC_ID#_menu" class="#COMPONENT_CSS_CLASSES#" #APEX_CSP_DISPLAY_NONE#><ul>'
,p_list_template_after_rows=>'</ul></div>'
,p_before_sub_list=>'<ul>'
,p_after_sub_list=>'</ul></li>'
,p_sub_list_item_current=>'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_sub_list_item_noncurrent=>'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_item_templ_curr_w_child=>'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_item_templ_noncurr_w_child=>'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_sub_templ_curr_w_child=>'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_sub_templ_noncurr_w_child=>'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_a01_label=>'Menu Item ID / Action Name'
,p_a02_label=>'Disabled (True/False)'
,p_a03_label=>'Hidden (True/False)'
,p_a04_label=>'Title Attribute (Used By Actions Only)'
,p_a05_label=>'Shortcut'
,p_a06_label=>'Link Target'
,p_reference_id=>wwv_imp_util.get_subscription_id(3492264004432431646,2550,'menu-popup',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687390478615376378)
,p_theme_id=>42
,p_name=>'ADD_ACTIONS'
,p_static_id=>'add-actions'
,p_display_name=>'Add Actions'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687390179606376377)
,p_css_classes=>'js-addActions'
,p_template_types=>'LIST'
,p_help_text=>'Enables you to define a keyboard shortcut to activate the menu item.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687390650258376378)
,p_theme_id=>42
,p_name=>'DISPLAY_MENU_CALLOUT'
,p_static_id=>'display-menu-callout'
,p_display_name=>'Display Menu Callout'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687390179606376377)
,p_css_classes=>'js-menu-callout'
,p_template_types=>'LIST'
,p_help_text=>'Use this option to add display a callout for the menu. Note that callout will only be displayed if the data-parent-element custom attribute is defined.'
);
end;
/
prompt --application/shared_components/user_interface/templates/list/navigation_bar
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687390766716376378)
,p_list_template_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavigationBar-item is-active #A02#" aria-current="page">',
'  <a class="t-Button t-Button--icon t-Button--header t-Button--navBar" href="#LINK#" title="#A04#" target="#A06#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true" #IMAGE_ATTR#></span><span class="t-Button-label">#TEXT_ESC_SC#</span><span class="t-Button-badge">#A01#</span>',
'  </a>',
'</li>'))
,p_list_template_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavigationBar-item #A02#">',
'  <a class="t-Button t-Button--icon t-Button--header t-Button--navBar" href="#LINK#" title="#A04#" target="#A06#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true" #IMAGE_ATTR#></span><span class="t-Button-label">#TEXT_ESC_SC#</span><span class="t-Button-badge">#A01#</span>',
'  </a>',
'</li>'))
,p_list_template_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_internal_name=>'NAVIGATION_BAR'
,p_theme_id=>42
,p_theme_class_id=>20
,p_list_template_before_rows=>'<ul class="t-NavigationBar #COMPONENT_CSS_CLASSES#" id="#LIST_ID#">'
,p_list_template_after_rows=>'</ul>'
,p_before_sub_list=>'<div class="t-NavigationBar-menu" #APEX_CSP_DISPLAY_NONE# id="menu_#PARENT_LIST_ITEM_ID#"><ul>'
,p_after_sub_list=>'</ul></div></li>'
,p_sub_list_item_current=>'<li class="#A02#" data-current="true" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_sub_list_item_noncurrent=>'<li class="#A02#" data-current="false" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_item_templ_curr_w_child=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavigationBar-item is-active #A02#" aria-current="page">',
'  <button class="t-Button t-Button--icon t-Button t-Button--header t-Button--navBar" type="button" id="#LIST_ITEM_ID#" data-menu="menu_#LIST_ITEM_ID#" title="#A04#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true" #IMAGE_ATTR#></span><span class="t-Button-label">#TEXT_ESC_SC#</span><span class="t-Button-badge">#A01#</span><span class="a-Icon icon-down-arrow" aria-hidden="true"></span>',
'  </button>'))
,p_item_templ_noncurr_w_child=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavigationBar-item #A02#">',
'  <button class="t-Button t-Button--icon t-Button t-Button--header t-Button--navBar" type="button" id="#LIST_ITEM_ID#" data-menu="menu_#LIST_ITEM_ID#" title="#A04#">',
'      <span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true" #IMAGE_ATTR#></span><span class="t-Button-label">#TEXT_ESC_SC#</span><span class="t-Button-badge">#A01#</span><span class="a-Icon icon-down-arrow" aria-hidden="true"></span>',
'  </button>'))
,p_sub_templ_curr_w_child=>'<li class="#A02#" data-current="true" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_sub_templ_noncurr_w_child=>'<li class="#A02#" data-current="false" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_a01_label=>'Badge Value'
,p_a02_label=>'List  Item CSS Classes'
,p_a04_label=>'Title Attribute'
,p_a06_label=>'Link Target'
,p_reference_id=>wwv_imp_util.get_subscription_id(2846096252961119197,2550,'navigation-bar',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687391023125376378)
,p_theme_id=>42
,p_name=>'DISPLAY_MENU_CALLOUT'
,p_static_id=>'display-menu-callout'
,p_display_name=>'Display Menu Callout'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687390766716376378)
,p_css_classes=>'js-menu-callout'
,p_template_types=>'LIST'
,p_help_text=>'Use this option to add display a callout for the menu.'
);
end;
/
prompt --application/shared_components/user_interface/templates/list/side_navigation_menu
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687391151053376378)
,p_list_template_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li data-current="true" data-id="#A01#" data-disabled="#A02#" data-icon="#ICON_CSS_CLASSES#" data-shortcut="#A05#">',
'  <a href="#LINK#" title="#A04#" #APEX_CSP_DISPLAY_NONE# target="#A06#">#TEXT_ESC_SC#</a>',
'  <div class="a-TreeView-node a-TreeView-node--topLevel" aria-hidden="true">',
'    <div role="none" class="a-TreeView-row"></div>',
'    <div role="none" class="a-TreeView-content">',
'      <span class="fa fa-file-o #ICON_CSS_CLASSES#"></span>',
'      <span class="a-TreeView-label">#TEXT_ESC_SC#</span>',
'    </div>',
'  </div>',
'</li>',
''))
,p_list_template_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li data-current="false" data-id="#A01#" data-disabled="#A02#" data-icon="#ICON_CSS_CLASSES#" data-shortcut="#A05#">',
'  <a href="#LINK#" title="#A04#" #APEX_CSP_DISPLAY_NONE# target="#A06#">#TEXT_ESC_SC#</a>',
'  <div class="a-TreeView-node a-TreeView-node--topLevel" aria-hidden="true">',
'    <div role="none" class="a-TreeView-row"></div>',
'    <div role="none" class="a-TreeView-content">',
'      <span class="fa fa-file-o #ICON_CSS_CLASSES#"></span>',
'      <span class="a-TreeView-label">#TEXT_ESC_SC#</span>',
'    </div>',
'  </div>',
'</li>'))
,p_list_template_name=>'Side Navigation Menu'
,p_static_id=>'side-navigation-menu'
,p_internal_name=>'SIDE_NAVIGATION_MENU'
,p_javascript_file_urls=>'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.treeView#MIN#.js?v=#APEX_VERSION#'
,p_javascript_code_onload=>'apex.jQuery(''body'').addClass(''t-PageBody--leftNav'');'
,p_theme_id=>42
,p_theme_class_id=>19
,p_default_template_options=>'js-defaultCollapsed'
,p_preset_template_options=>'t-TreeNav--styleA:js-navCollapsed--hidden'
,p_list_template_before_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-nav" id="t_Body_nav" role="navigation" aria-label="&"APP_TEXT$APEX.TEMPLATE.APPLICATION".">',
'  <div class="a-TreeView t-TreeNav #COMPONENT_CSS_CLASSES#" id="t_TreeNav" data-id="#PARENT_STATIC_ID#_tree" aria-label="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL".">',
'    <ul>',
''))
,p_list_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    </ul>',
'  </div>',
'</div>',
'<script #APEX_CSP_NONCE_ATTRIBUTE#>',
'(() => {',
'  const pref = "ORA_WWV_apex.toggleCore.nav.&APP_ID..preferenceForExpanded",',
'        nav  = document.getElementById(''t_TreeNav'').classList,',
'        body = document.getElementById(''t_PageBody'');',
'  if ( !sessionStorage.getItem( pref ) ) { sessionStorage.setItem( pref, !nav.contains(''js-defaultCollapsed'') ); }',
'  if ( nav.contains(''js-navCollapsed--default'') ) {',
'      body?.classList.add(''js-navCollapsed--icons'');',
'      if ( sessionStorage.getItem( pref ) === "false" ) { body?.classList.add(''js-navCollapsed''); }',
'  }',
'  if ( sessionStorage.getItem( pref ) === "true" && window.matchMedia("(min-width: " + getComputedStyle(document.documentElement).getPropertyValue("--js-mq-lg") + ")").matches) { body?.classList.add(''js-navExpanded''); }',
'  for (const label of document.querySelectorAll(".a-TreeView .a-TreeView-label")) {',
'      label.textContent = label.textContent.replaceAll(/\[(.*?)\]/ig, '''');',
'  }',
'})();',
'</script>'))
,p_before_sub_list=>'<ul #APEX_CSP_DISPLAY_NONE#>'
,p_after_sub_list=>'</ul></li>'
,p_sub_list_item_current=>'<li data-current="true" data-id="#A01#" data-disabled="#A02#" data-icon="#ICON_CSS_CLASSES#" data-shortcut="#A05#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_sub_list_item_noncurrent=>'<li data-id="#A01#" data-disabled="#A02#" data-icon="#ICON_CSS_CLASSES#" data-shortcut="#A05#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_item_templ_curr_w_child=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li data-current="true" data-id="#A01#" data-disabled="#A02#" data-icon="#ICON_CSS_CLASSES#" data-shortcut="#A05#">',
'  <a href="#LINK#" title="#A04#" #APEX_CSP_DISPLAY_NONE# target="#A06#">#TEXT_ESC_SC#</a>',
'  <div class="a-TreeView-node a-TreeView-node--topLevel" aria-hidden="true">',
'    <div role="none" class="a-TreeView-row"></div>',
'    <div role="none" class="a-TreeView-content">',
'      <span class="fa fa-file-o #ICON_CSS_CLASSES#"></span>',
'      <span class="a-TreeView-label">#TEXT_ESC_SC#</span>',
'    </div>',
'  </div>',
''))
,p_item_templ_noncurr_w_child=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li data-current="false" data-id="#A01#" data-disabled="#A02#" data-icon="#ICON_CSS_CLASSES#" data-shortcut="#A05#">',
'  <a href="#LINK#" title="#A04#" #APEX_CSP_DISPLAY_NONE# target="#A06#">#TEXT_ESC_SC#</a>',
'  <div class="a-TreeView-node a-TreeView-node--topLevel" aria-hidden="true">',
'    <div role="none" class="a-TreeView-row"></div>',
'    <div role="none" class="a-TreeView-content">',
'      <span class="fa fa-file-o #ICON_CSS_CLASSES#"></span>',
'      <span class="a-TreeView-label">#TEXT_ESC_SC#</span>',
'    </div>',
'  </div>',
''))
,p_sub_templ_curr_w_child=>'<li data-current="true" data-id="#A01#" data-disabled="#A02#" data-icon="#ICON_CSS_CLASSES#" data-shortcut="#A05#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_sub_templ_noncurr_w_child=>'<li data-id="#A01#" data-disabled="#A02#" data-icon="#ICON_CSS_CLASSES#" data-shortcut="#A05#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_a01_label=>'ID Attribute'
,p_a02_label=>'Disabled (True/False)'
,p_a04_label=>'Title Attribute (Used By Actions Only)'
,p_a05_label=>'Shortcut Key'
,p_a06_label=>'Link Target'
,p_reference_id=>wwv_imp_util.get_subscription_id(2466292414354694776,2550,'side-navigation-menu',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687391451498376378)
,p_theme_id=>42
,p_name=>'ADD_ACTIONS'
,p_static_id=>'add-actions'
,p_display_name=>'Add Actions'
,p_display_sequence=>1
,p_list_template_id=>wwv_flow_imp.id(108687391151053376378)
,p_css_classes=>'js-addActions'
,p_template_types=>'LIST'
,p_help_text=>'Use this option to add shortcuts for menu items. Note that actions.js must be included on your page to support this functionality.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687391640392376379)
,p_theme_id=>42
,p_name=>'COLLAPSED_DEFAULT'
,p_static_id=>'collapsed-default'
,p_display_name=>'Collapsed by Default'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687391151053376378)
,p_css_classes=>'js-defaultCollapsed'
,p_template_types=>'LIST'
,p_help_text=>'This option will load the side navigation menu in a collapsed state by default.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687392050773376379)
,p_theme_id=>42
,p_name=>'COLLAPSE_STYLE_HIDDEN'
,p_static_id=>'collapse-style-hidden'
,p_display_name=>'Hidden'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687391151053376378)
,p_css_classes=>'js-navCollapsed--hidden'
,p_group_id=>wwv_flow_imp.id(108687391873995376379)
,p_template_types=>'LIST'
,p_help_text=>'Completely hide the navigation menu when it is collapsed.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687392283290376379)
,p_theme_id=>42
,p_name=>'ICON_DEFAULT'
,p_static_id=>'icon-default'
,p_display_name=>'Icon'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687391151053376378)
,p_css_classes=>'js-navCollapsed--default'
,p_group_id=>wwv_flow_imp.id(108687391873995376379)
,p_template_types=>'LIST'
,p_help_text=>'Display icons when the navigation menu is collapsed for large screens.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687392455704376379)
,p_theme_id=>42
,p_name=>'STYLE_A'
,p_static_id=>'style-a'
,p_display_name=>'Style A'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687391151053376378)
,p_css_classes=>'t-TreeNav--styleA'
,p_group_id=>wwv_flow_imp.id(108687376608214376370)
,p_template_types=>'LIST'
,p_help_text=>'Style Variation A'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687392617054376379)
,p_theme_id=>42
,p_name=>'STYLE_B'
,p_static_id=>'style-b'
,p_display_name=>'Style B'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687391151053376378)
,p_css_classes=>'t-TreeNav--styleB'
,p_group_id=>wwv_flow_imp.id(108687376608214376370)
,p_template_types=>'LIST'
,p_help_text=>'Style Variation B'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687392876905376379)
,p_theme_id=>42
,p_name=>'STYLE_C'
,p_static_id=>'style-c'
,p_display_name=>'Classic'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687391151053376378)
,p_css_classes=>'t-TreeNav--classic'
,p_group_id=>wwv_flow_imp.id(108687376608214376370)
,p_template_types=>'LIST'
,p_help_text=>'Classic Style'
);
end;
/
prompt --application/shared_components/user_interface/templates/list/tabs
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687392906974376379)
,p_list_template_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-Tabs-item is-active #A03#" aria-current="page" id="#A01#">',
'  <a href="#LINK#" class="t-Tabs-link #A04#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true"></span>',
'    <span class="t-Tabs-label">#TEXT#</span>',
'  </a>',
'</li>'))
,p_list_template_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-Tabs-item #A03#" id="#A01#">',
'  <a href="#LINK#" class="t-Tabs-link #A04#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true"></span>',
'    <span class="t-Tabs-label">#TEXT#</span>',
'  </a>',
'</li>'))
,p_list_template_name=>'Tabs'
,p_static_id=>'tabs'
,p_internal_name=>'TABS'
,p_javascript_file_urls=>'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.apexTabs#MIN#.js?v=#APEX_VERSION#'
,p_theme_id=>42
,p_theme_class_id=>7
,p_preset_template_options=>'t-Tabs--simple'
,p_list_template_before_rows=>'<ul class="t-Tabs #COMPONENT_CSS_CLASSES#">'
,p_list_template_after_rows=>'</ul>'
,p_a01_label=>'List Item ID'
,p_a03_label=>'List Item Class'
,p_a04_label=>'Link Class'
,p_reference_id=>wwv_imp_util.get_subscription_id(3288206686691809997,2550,'tabs',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687393231032376379)
,p_theme_id=>42
,p_name=>'ABOVE_LABEL'
,p_static_id=>'above-label'
,p_display_name=>'Above Label'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687392906974376379)
,p_css_classes=>'t-Tabs--iconsAbove'
,p_group_id=>wwv_flow_imp.id(108687382230535376373)
,p_template_types=>'LIST'
,p_help_text=>'Places icons above tab label.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687393673694376380)
,p_theme_id=>42
,p_name=>'INLINE_WITH_LABEL'
,p_static_id=>'inline-with-label'
,p_display_name=>'Inline with Label'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687392906974376379)
,p_css_classes=>'t-Tabs--inlineIcons'
,p_group_id=>wwv_flow_imp.id(108687382230535376373)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687393444408376379)
,p_theme_id=>42
,p_name=>'FILL_LABELS'
,p_static_id=>'fill-labels'
,p_display_name=>'Fill Labels'
,p_display_sequence=>1
,p_list_template_id=>wwv_flow_imp.id(108687392906974376379)
,p_css_classes=>'t-Tabs--fillLabels'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
,p_help_text=>'Stretch tabs to fill to the width of the tabs container.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687393862209376380)
,p_theme_id=>42
,p_name=>'LARGE'
,p_static_id=>'large'
,p_display_name=>'Large'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687392906974376379)
,p_css_classes=>'t-Tabs--large'
,p_group_id=>wwv_flow_imp.id(108687388011363376376)
,p_template_types=>'LIST'
,p_help_text=>'Increases font size and white space around tab items.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687394417434376380)
,p_theme_id=>42
,p_name=>'SMALL'
,p_static_id=>'small'
,p_display_name=>'Small'
,p_display_sequence=>5
,p_list_template_id=>wwv_flow_imp.id(108687392906974376379)
,p_css_classes=>'t-Tabs--small'
,p_group_id=>wwv_flow_imp.id(108687388011363376376)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687394072391376380)
,p_theme_id=>42
,p_name=>'PILL'
,p_static_id=>'pill'
,p_display_name=>'Pill'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687392906974376379)
,p_css_classes=>'t-Tabs--pill'
,p_group_id=>wwv_flow_imp.id(108687376608214376370)
,p_template_types=>'LIST'
,p_help_text=>'Displays tabs in a pill container.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687394293659376380)
,p_theme_id=>42
,p_name=>'SIMPLE'
,p_static_id=>'simple'
,p_display_name=>'Simple'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687392906974376379)
,p_css_classes=>'t-Tabs--simple'
,p_group_id=>wwv_flow_imp.id(108687376608214376370)
,p_template_types=>'LIST'
,p_help_text=>'A very simplistic tab UI.'
);
end;
/
prompt --application/shared_components/user_interface/templates/list/top_navigation_mega_menu
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687394529116376380)
,p_list_template_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-MegaMenu-item t-MegaMenu-item--top t-MegaMenu-item--noSub is-active #A04#" data-current="true" data-id="#A01#" data-shortcut="#A05#">',
'  <span class="a-Menu-item t-MegaMenu-itemBody #A08#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#"></span>',
'    <a class="a-Menu-label t-MegaMenu-labelWrap" href="#LINK#" target="#A06#">',
'      <span class="t-MegaMenu-label">#TEXT_ESC_SC#</span>',
'      <span class="t-MegaMenu-desc">#A03#</span>',
'    </a>',
'    <span class="t-MegaMenu-badge #A07#">#A02#</span>',
'  </span>',
'</li>'))
,p_list_template_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-MegaMenu-item t-MegaMenu-item--top t-MegaMenu-item--noSub #A04#" data-current="false" data-id="#A01#" data-shortcut="#A05#">',
'  <span class="a-Menu-item t-MegaMenu-itemBody #A08#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#"></span>',
'    <a class="a-Menu-label t-MegaMenu-labelWrap" href="#LINK#" target="#A06#">',
'      <span class="t-MegaMenu-label">#TEXT_ESC_SC#</span>',
'      <span class="t-MegaMenu-desc">#A03#</span>',
'    </a>',
'    <span class="t-MegaMenu-badge #A07#">#A02#</span>',
'  </span>',
'</li>'))
,p_list_template_name=>'Top Navigation Mega Menu'
,p_static_id=>'top-navigation-mega-menu'
,p_internal_name=>'TOP_NAVIGATION_MEGA_MENU'
,p_theme_id=>42
,p_theme_class_id=>20
,p_list_template_before_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-MegaMenu #COMPONENT_CSS_CLASSES#" id="t_MenuNav" #APEX_CSP_DISPLAY_NONE#>',
'  <div class="a-Menu-content t-MegaMenu-container">',
'    <div class="t-MegaMenu-body">',
'    <ul class="t-MegaMenu-list t-MegaMenu-list--top">'))
,p_list_template_after_rows=>' </ul></div></div></div>'
,p_before_sub_list=>'<ul class="t-MegaMenu-list t-MegaMenu-list--sub">'
,p_after_sub_list=>'</ul></li>'
,p_sub_list_item_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-MegaMenu-item is-active #A04#" data-current="true" data-id="#A01#" data-shortcut="#A05#">',
'  <span class="a-Menu-item t-MegaMenu-itemBody #A08#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#"></span>',
'    <a class="a-Menu-label t-MegaMenu-labelWrap" href="#LINK#" target="#A06#">',
'      <span class="t-MegaMenu-label">#TEXT_ESC_SC#</span>',
'      <span class="t-MegaMenu-desc">#A03#</span>',
'    </a>',
'    <span class="t-MegaMenu-badge #A07#">#A02#</span>',
'  </span>',
'</li>'))
,p_sub_list_item_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-MegaMenu-item #A04#" data-current="false" data-id="#A01#" data-shortcut="#A05#">',
'  <span class="a-Menu-item t-MegaMenu-itemBody #A08#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#"></span>',
'    <a class="a-Menu-label t-MegaMenu-labelWrap" href="#LINK#" target="#A06#">',
'      <span class="t-MegaMenu-label">#TEXT_ESC_SC#</span>',
'      <span class="t-MegaMenu-desc">#A03#</span>',
'    </a>',
'    <span class="t-MegaMenu-badge #A07#">#A02#</span>',
'  </span>',
'</li>'))
,p_item_templ_curr_w_child=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-MegaMenu-item t-MegaMenu-item--top t-MegaMenu-item--hasSub is-active #A04#" data-current="true" data-id="#A01#" data-shortcut="#A05#">',
'  <span class="a-Menu-item t-MegaMenu-itemBody #A08#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#"></span>',
'    <a class="a-Menu-label t-MegaMenu-labelWrap" href="#LINK#" target="#A06#">',
'      <span class="t-MegaMenu-label">#TEXT_ESC_SC#</span>',
'      <span class="t-MegaMenu-desc">#A03#</span>',
'    </a>',
'    <span class="t-MegaMenu-badge #A07#">#A02#</span>',
'  </span>'))
,p_item_templ_noncurr_w_child=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-MegaMenu-item t-MegaMenu-item--top t-MegaMenu-item--hasSub #A04#" data-current="false" data-id="#A01#" data-shortcut="#A05#">',
'  <span class="a-Menu-item t-MegaMenu-itemBody #A08#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#"></span>',
'    <a class="a-Menu-label t-MegaMenu-labelWrap" href="#LINK#" target="#A06#">',
'      <span class="t-MegaMenu-label">#TEXT_ESC_SC#</span>',
'      <span class="t-MegaMenu-desc">#A03#</span>',
'    </a>',
'    <span class="t-MegaMenu-badge #A07#">#A02#</span>',
'  </span>',
'</li>'))
,p_sub_templ_curr_w_child=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-MegaMenu-item is-active #A04#" data-current="true" data-id="#A01#" data-shortcut="#A05#">',
'  <span class="a-Menu-item t-MegaMenu-itemBody #A08#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#"></span>',
'    <a class="a-Menu-label t-MegaMenu-labelWrap" href="#LINK#" target="#A06#">',
'      <span class="t-MegaMenu-label">#TEXT_ESC_SC#</span>',
'      <span class="t-MegaMenu-desc">#A03#</span>',
'    </a>',
'    <span class="t-MegaMenu-badge #A07#">#A02#</span>',
'  </span>'))
,p_sub_templ_noncurr_w_child=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-MegaMenu-item #A04#" data-current="false" data-id="#A01#" data-shortcut="#A05#">',
'  <span class="a-Menu-item t-MegaMenu-itemBody #A08#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#"></span>',
'    <a class="a-Menu-label t-MegaMenu-labelWrap" href="#LINK#" target="#A06#">',
'      <span class="t-MegaMenu-label">#TEXT_ESC_SC#</span>',
'      <span class="t-MegaMenu-desc">#A03#</span>',
'    </a>',
'    <span class="t-MegaMenu-badge #A07#">#A02#</span>',
'  </span>'))
,p_a01_label=>'ID Attribute'
,p_a02_label=>'Badge Value'
,p_a03_label=>'Description'
,p_a04_label=>'List Item Class'
,p_a05_label=>'Shortcut Key'
,p_a06_label=>'Link Target'
,p_a07_label=>'Badge Class'
,p_a08_label=>'Menu Item Class'
,p_reference_id=>wwv_imp_util.get_subscription_id(1665447133514362075,2550,'top-navigation-mega-menu',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687395691897376381)
,p_theme_id=>42
,p_name=>'ADD_ACTIONS'
,p_static_id=>'add-actions'
,p_display_name=>'Add Actions'
,p_display_sequence=>1
,p_list_template_id=>wwv_flow_imp.id(108687394529116376380)
,p_css_classes=>'js-addActions'
,p_template_types=>'LIST'
,p_help_text=>'Use this option to add shortcuts for menu items. Note that actions.js must be included on your page to support this functionality.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687396006058376381)
,p_theme_id=>42
,p_name=>'DISPLAY_MENU_CALLOUT'
,p_static_id=>'display-menu-callout'
,p_display_name=>'Display Menu Callout'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687394529116376380)
,p_css_classes=>'js-menu-callout'
,p_template_types=>'LIST'
,p_help_text=>'Displays a callout arrow that points to where the menu was activated from.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687396204343376381)
,p_theme_id=>42
,p_name=>'FULL_WIDTH'
,p_static_id=>'full-width'
,p_display_name=>'Full Width'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687394529116376380)
,p_css_classes=>'t-MegaMenu--fullWidth'
,p_template_types=>'LIST'
,p_help_text=>'Stretches the menu to fill the width of the screen.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687394820507376380)
,p_theme_id=>42
,p_name=>'2_COLUMNS'
,p_static_id=>'2-columns'
,p_display_name=>'2 Columns'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687394529116376380)
,p_css_classes=>'t-MegaMenu--layout2Cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687395035129376380)
,p_theme_id=>42
,p_name=>'3_COLUMNS'
,p_static_id=>'3-columns'
,p_display_name=>'3 Columns'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687394529116376380)
,p_css_classes=>'t-MegaMenu--layout3Cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687395250049376380)
,p_theme_id=>42
,p_name=>'4_COLUMNS'
,p_static_id=>'4-columns'
,p_display_name=>'4 Columns'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687394529116376380)
,p_css_classes=>'t-MegaMenu--layout4Cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687395472210376381)
,p_theme_id=>42
,p_name=>'5_COLUMNS'
,p_static_id=>'5-columns'
,p_display_name=>'5 Columns'
,p_display_sequence=>40
,p_list_template_id=>wwv_flow_imp.id(108687394529116376380)
,p_css_classes=>'t-MegaMenu--layout5Cols'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687395814676376381)
,p_theme_id=>42
,p_name=>'CUSTOM'
,p_static_id=>'custom'
,p_display_name=>'Custom'
,p_display_sequence=>60
,p_list_template_id=>wwv_flow_imp.id(108687394529116376380)
,p_css_classes=>'t-MegaMenu--layoutCustom'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687396434796376381)
,p_theme_id=>42
,p_name=>'STACKED'
,p_static_id=>'stacked'
,p_display_name=>'Stacked'
,p_display_sequence=>60
,p_list_template_id=>wwv_flow_imp.id(108687394529116376380)
,p_css_classes=>'t-MegaMenu--layoutStacked'
,p_group_id=>wwv_flow_imp.id(108687375403562376370)
,p_template_types=>'LIST'
);
end;
/
prompt --application/shared_components/user_interface/templates/list/top_navigation_menu
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687396536116376381)
,p_list_template_current=>'<li class="a-MenuBar-item a-Menu--current" data-current="true" data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a class="a-MenuBar-label" href="#LINK#" title="#A04#" target="#A06#">#TEXT_ES'
||'C_SC#</a></li>'
,p_list_template_noncurrent=>'<li class="a-MenuBar-item" data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a class="a-MenuBar-label" href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_list_template_name=>'Top Navigation Menu'
,p_static_id=>'top-navigation-menu'
,p_internal_name=>'TOP_NAVIGATION_MENU'
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'var e = apex.jQuery("#t_MenuNav", apex.gPageContext$);',
'if (e.hasClass("js-addActions")) {',
'  apex.actions.addFromMarkup( e );',
'}',
'e.menu({',
'  behaveLikeTabs: e.hasClass("js-tabLike"),',
'  menubarShowSubMenuIcon: e.hasClass("js-showSubMenuIcons") || null,',
'  menubar: true,',
'  menubarOverflow: true,',
'  callout: e.hasClass("js-menu-callout")',
'});',
''))
,p_theme_id=>42
,p_theme_class_id=>20
,p_default_template_options=>'js-tabLike'
,p_list_template_before_rows=>'<div class="t-Header-nav-list #COMPONENT_CSS_CLASSES#" id="t_MenuNav"><ul>'
,p_list_template_after_rows=>'</ul></div>'
,p_before_sub_list=>'<ul #APEX_CSP_DISPLAY_NONE#>'
,p_after_sub_list=>'</ul></li>'
,p_sub_list_item_current=>'<li data-current="true" data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_sub_list_item_noncurrent=>'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a></li>'
,p_item_templ_curr_w_child=>'<li class="a-MenuBar-item a-Menu--current" data-current="true" data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a class="a-MenuBar-label" href="#LINK#" title="#A04#" target="#A06#">#TEXT_ES'
||'C_SC#</a>'
,p_item_templ_noncurr_w_child=>'<li class="a-MenuBar-item" data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a class="a-MenuBar-label" href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_sub_templ_curr_w_child=>'<li data-current="true" data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_sub_templ_noncurr_w_child=>'<li data-id="#A01#" data-disabled="#A02#" data-hide="#A03#" data-shortcut="#A05#" data-icon="#ICON_CSS_CLASSES#"><a href="#LINK#" title="#A04#" target="#A06#">#TEXT_ESC_SC#</a>'
,p_a01_label=>'Menu Item ID / Action Name'
,p_a02_label=>'Disabled (True/False)'
,p_a03_label=>'Hidden (True/False)'
,p_a04_label=>'Title Attribute (Used By Actions Only)'
,p_a05_label=>'Shortcut Key'
,p_a06_label=>'Link Target'
,p_reference_id=>wwv_imp_util.get_subscription_id(2525307901300239072,2550,'top-navigation-menu',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687396853362376381)
,p_theme_id=>42
,p_name=>'ADD_ACTIONS'
,p_static_id=>'add-actions'
,p_display_name=>'Add Actions'
,p_display_sequence=>1
,p_list_template_id=>wwv_flow_imp.id(108687396536116376381)
,p_css_classes=>'js-addActions'
,p_template_types=>'LIST'
,p_help_text=>'Use this option to add shortcuts for menu items. Note that actions.js must be included on your page to support this functionality.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687397040184376381)
,p_theme_id=>42
,p_name=>'BEHAVE_LIKE_TABS'
,p_static_id=>'behave-like-tabs'
,p_display_name=>'Behave Like Tabs'
,p_display_sequence=>1
,p_list_template_id=>wwv_flow_imp.id(108687396536116376381)
,p_css_classes=>'js-tabLike'
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687397295866376381)
,p_theme_id=>42
,p_name=>'DISPLAY_MENU_CALLOUT'
,p_static_id=>'display-menu-callout'
,p_display_name=>'Display Menu Callout'
,p_display_sequence=>50
,p_list_template_id=>wwv_flow_imp.id(108687396536116376381)
,p_css_classes=>'js-menu-callout'
,p_template_types=>'LIST'
,p_help_text=>'Use this option to add display a callout for the menu.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687397468903376382)
,p_theme_id=>42
,p_name=>'SHOW_SUB_MENU_ICONS'
,p_static_id=>'show-sub-menu-icons'
,p_display_name=>'Show Sub Menu Icons'
,p_display_sequence=>1
,p_list_template_id=>wwv_flow_imp.id(108687396536116376381)
,p_css_classes=>'js-showSubMenuIcons'
,p_template_types=>'LIST'
);
end;
/
prompt --application/shared_components/user_interface/templates/list/top_navigation_tabs
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687397586486376382)
,p_list_template_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavTabs-item #A03# is-active" aria-current="page" id="#A01#">',
'  <a href="#LINK#" class="t-NavTabs-link #A04# " title="#TEXT_ESC_SC#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true"></span>',
'    <span class="t-NavTabs-label">#TEXT_ESC_SC#</span>',
'    <span class="t-NavTabs-badge #A05#">#A02#</span>',
'  </a>',
'</li>'))
,p_list_template_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavTabs-item #A03#" id="#A01#">',
'  <a href="#LINK#" class="t-NavTabs-link #A04# " title="#TEXT_ESC_SC#">',
'    <span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true"></span>',
'    <span class="t-NavTabs-label">#TEXT_ESC_SC#</span>',
'    <span class="t-NavTabs-badge #A05#">#A02#</span>',
'  </a>',
'</li>'))
,p_list_template_name=>'Top Navigation Tabs'
,p_static_id=>'top-navigation-tabs'
,p_internal_name=>'TOP_NAVIGATION_TABS'
,p_theme_id=>42
,p_theme_class_id=>7
,p_preset_template_options=>'t-NavTabs--inlineLabels-lg:t-NavTabs--displayLabels-sm'
,p_list_template_before_rows=>'<ul class="t-NavTabs #COMPONENT_CSS_CLASSES#" id="#PARENT_STATIC_ID#_navtabs">'
,p_list_template_after_rows=>'</ul>'
,p_a01_label=>'List Item ID'
,p_a02_label=>'Badge Value'
,p_a03_label=>'List Item Class'
,p_a04_label=>'Link Class'
,p_a05_label=>'Badge Class'
,p_reference_id=>wwv_imp_util.get_subscription_id(1453011561172885578,2550,'top-navigation-tabs',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687398694354376382)
,p_theme_id=>42
,p_name=>'LABEL_ABOVE_LG'
,p_static_id=>'label-above-lg'
,p_display_name=>'Display labels above'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687397586486376382)
,p_css_classes=>'t-NavTabs--stacked'
,p_group_id=>wwv_flow_imp.id(108687398498465376382)
,p_template_types=>'LIST'
,p_help_text=>'Display the label stacked above the icon and badge'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687398831465376382)
,p_theme_id=>42
,p_name=>'LABEL_INLINE_LG'
,p_static_id=>'label-inline-lg'
,p_display_name=>'Display labels inline'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687397586486376382)
,p_css_classes=>'t-NavTabs--inlineLabels-lg'
,p_group_id=>wwv_flow_imp.id(108687398498465376382)
,p_template_types=>'LIST'
,p_help_text=>'Display the label inline with the icon and badge'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687399043671376382)
,p_theme_id=>42
,p_name=>'NO_LABEL_LG'
,p_static_id=>'no-label-lg'
,p_display_name=>'Do not display labels'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687397586486376382)
,p_css_classes=>'t-NavTabs--hiddenLabels-lg'
,p_group_id=>wwv_flow_imp.id(108687398498465376382)
,p_template_types=>'LIST'
,p_help_text=>'Hides the label for the list item'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687398036677376382)
,p_theme_id=>42
,p_name=>'DISPLAY_LABELS_SM'
,p_static_id=>'display-labels-sm'
,p_display_name=>'Display labels'
,p_display_sequence=>40
,p_list_template_id=>wwv_flow_imp.id(108687397586486376382)
,p_css_classes=>'t-NavTabs--displayLabels-sm'
,p_group_id=>wwv_flow_imp.id(108687397819622376382)
,p_template_types=>'LIST'
,p_help_text=>'Displays the label for the list items below the icon'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687398252438376382)
,p_theme_id=>42
,p_name=>'HIDE_LABELS_SM'
,p_static_id=>'hide-labels-sm'
,p_display_name=>'Do not display labels'
,p_display_sequence=>50
,p_list_template_id=>wwv_flow_imp.id(108687397586486376382)
,p_css_classes=>'t-NavTabs--hiddenLabels-sm'
,p_group_id=>wwv_flow_imp.id(108687397819622376382)
,p_template_types=>'LIST'
);
end;
/
prompt --application/shared_components/user_interface/templates/list/wizard_progress
begin
wwv_flow_imp_shared.create_list_template(
 p_id=>wwv_flow_imp.id(108687399149198376382)
,p_list_template_current=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-WizardSteps-step is-active" aria-current="step" id="#LIST_ITEM_ID#">',
'  <div class="t-WizardSteps-wrap" data-link="#LINK#">',
'    <span class="t-WizardSteps-marker" aria-hidden="true"></span>',
'    <span class="t-WizardSteps-label">#TEXT# <span aria-hidden="true" class="t-WizardSteps-labelState"></span></span>',
'  </div>',
'</li>'))
,p_list_template_noncurrent=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-WizardSteps-step" id="#LIST_ITEM_ID#">',
'  <div class="t-WizardSteps-wrap" data-link="#LINK#">',
'    <span class="t-WizardSteps-marker" aria-hidden="true"></span>',
'    <span class="t-WizardSteps-label">#TEXT# <span aria-hidden="true" class="t-WizardSteps-labelState"></span></span>',
'  </div>',
'</li>'))
,p_list_template_name=>'Wizard Progress'
,p_static_id=>'wizard-progress'
,p_internal_name=>'WIZARD_PROGRESS'
,p_javascript_code_onload=>'apex.theme.initWizardProgressBar();'
,p_theme_id=>42
,p_theme_class_id=>17
,p_preset_template_options=>'t-WizardSteps--displayLabels'
,p_list_template_before_rows=>'<ul aria-label="#CURRENT_PROGRESS#" class="t-WizardSteps #COMPONENT_CSS_CLASSES#" id="#LIST_ID#">'
,p_list_template_after_rows=>'</ul>'
,p_reference_id=>wwv_imp_util.get_subscription_id(2008702338707394488,2550,'wizard-progress',8842,null,'universal-theme')
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687400289481376383)
,p_theme_id=>42
,p_name=>'VERTICAL_LIST'
,p_static_id=>'vertical-list'
,p_display_name=>'Vertical Orientation'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687399149198376382)
,p_css_classes=>'t-WizardSteps--vertical'
,p_template_types=>'LIST'
,p_help_text=>'Displays the wizard progress list in a vertical orientation and is suitable for displaying within a side column of a page.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687400424480376383)
,p_theme_id=>42
,p_name=>'WIZARD_PROGRESS_LINKS'
,p_static_id=>'wizard-progress-links'
,p_display_name=>'Make Wizard Steps Clickable'
,p_display_sequence=>40
,p_list_template_id=>wwv_flow_imp.id(108687399149198376382)
,p_css_classes=>'js-wizardProgressLinks'
,p_template_types=>'LIST'
,p_help_text=>'This option will make the wizard steps clickable links.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687399672303376383)
,p_theme_id=>42
,p_name=>'ALLSTEPS'
,p_static_id=>'allsteps'
,p_display_name=>'All Steps'
,p_display_sequence=>10
,p_list_template_id=>wwv_flow_imp.id(108687399149198376382)
,p_css_classes=>'t-WizardSteps--displayLabels'
,p_group_id=>wwv_flow_imp.id(108687399447628376383)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687399810455376383)
,p_theme_id=>42
,p_name=>'CURRENTSTEPONLY'
,p_static_id=>'currentsteponly'
,p_display_name=>'Current Step Only'
,p_display_sequence=>20
,p_list_template_id=>wwv_flow_imp.id(108687399149198376382)
,p_css_classes=>'t-WizardSteps--displayCurrentLabelOnly'
,p_group_id=>wwv_flow_imp.id(108687399447628376383)
,p_template_types=>'LIST'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687400099701376383)
,p_theme_id=>42
,p_name=>'HIDELABELS'
,p_static_id=>'hidelabels'
,p_display_name=>'Hide Labels'
,p_display_sequence=>30
,p_list_template_id=>wwv_flow_imp.id(108687399149198376382)
,p_css_classes=>'t-WizardSteps--hideLabels'
,p_group_id=>wwv_flow_imp.id(108687399447628376383)
,p_template_types=>'LIST'
);
end;
/
prompt --application/shared_components/user_interface/templates/report/alerts
begin
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(108686549775330376355)
,p_row_template_name=>'Alerts'
,p_static_id=>'alerts'
,p_internal_name=>'ALERTS'
,p_row_template1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--horizontal t-Alert--colorBG t-Alert--defaultIcons t-Alert--#ALERT_TYPE#" role="alert">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon" aria-hidden="true"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-header">',
'        <h2 class="t-Alert-title">#ALERT_TITLE#</h2>',
'      </div>',
'      <div class="t-Alert-body">',
'        #ALERT_DESC#',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      #ALERT_ACTION#',
'    </div>',
'  </div>',
'</div>'))
,p_row_template_before_rows=>'<div class="t-Alerts #COMPONENT_CSS_CLASSES#" #REPORT_ATTRIBUTES# id="#REGION_STATIC_ID#_alerts" data-region-id="#REGION_STATIC_ID#">'
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</div>',
'<table class="t-Report-pagination" role="presentation">#PAGINATION#</table>'))
,p_row_template_type=>'NAMED_COLUMNS'
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>14
,p_reference_id=>wwv_imp_util.get_subscription_id(2881456138952347027,2580,'alerts',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
end;
/
prompt --application/shared_components/user_interface/templates/report/badge_list
begin
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(108686549914227376356)
,p_row_template_name=>'Badge List'
,p_static_id=>'badge-list'
,p_internal_name=>'BADGE_LIST'
,p_row_template1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-BadgeList-item">',
'  <span class="t-BadgeList-wrap u-color">',
'    <span class="t-BadgeList-label">#COLUMN_HEADER#</span>',
'    <span class="t-BadgeList-value">#COLUMN_VALUE#</span>',
'  </span>',
'</li>'))
,p_row_template_before_rows=>'<ul class="t-BadgeList #COMPONENT_CSS_CLASSES#" data-region-id="#REGION_STATIC_ID#">'
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</ul>',
'<table class="t-Report-pagination" role="presentation">#PAGINATION#</table>'))
,p_row_template_type=>'GENERIC_COLUMNS'
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>6
,p_preset_template_options=>'t-BadgeList--large:t-BadgeList--fixed:t-BadgeList--circular'
,p_reference_id=>wwv_imp_util.get_subscription_id(2103197159775914759,2580,'badge-list',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686552488625376357)
,p_theme_id=>42
,p_name=>'APPLY_THEME_COLORS'
,p_static_id=>'apply-theme-colors'
,p_display_name=>'Apply Theme Colors'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'u-colors'
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686550486945376356)
,p_theme_id=>42
,p_name=>'128PX'
,p_static_id=>'128px'
,p_display_name=>'128px'
,p_display_sequence=>50
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--xxlarge'
,p_group_id=>wwv_flow_imp.id(108686550266439376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686551086283376356)
,p_theme_id=>42
,p_name=>'32PX'
,p_static_id=>'32px'
,p_display_name=>'32px'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--small'
,p_group_id=>wwv_flow_imp.id(108686550266439376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686551454540376356)
,p_theme_id=>42
,p_name=>'48PX'
,p_static_id=>'48px'
,p_display_name=>'48px'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--medium'
,p_group_id=>wwv_flow_imp.id(108686550266439376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686552062341376357)
,p_theme_id=>42
,p_name=>'64PX'
,p_static_id=>'64px'
,p_display_name=>'64px'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--large'
,p_group_id=>wwv_flow_imp.id(108686550266439376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686552249198376357)
,p_theme_id=>42
,p_name=>'96PX'
,p_static_id=>'96px'
,p_display_name=>'96px'
,p_display_sequence=>40
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--xlarge'
,p_group_id=>wwv_flow_imp.id(108686550266439376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686550893509376356)
,p_theme_id=>42
,p_name=>'2COLUMNGRID'
,p_static_id=>'2columngrid'
,p_display_name=>'2 Column Grid'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--cols'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
,p_help_text=>'Arrange badges in a two column grid'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686551280661376356)
,p_theme_id=>42
,p_name=>'3COLUMNGRID'
,p_static_id=>'3columngrid'
,p_display_name=>'3 Column Grid'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--cols t-BadgeList--3cols'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
,p_help_text=>'Arrange badges in a 3 column grid'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686551638036376356)
,p_theme_id=>42
,p_name=>'4COLUMNGRID'
,p_static_id=>'4columngrid'
,p_display_name=>'4 Column Grid'
,p_display_sequence=>40
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--cols t-BadgeList--4cols'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686551893586376357)
,p_theme_id=>42
,p_name=>'5COLUMNGRID'
,p_static_id=>'5columngrid'
,p_display_name=>'5 Column Grid'
,p_display_sequence=>50
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--cols t-BadgeList--5cols'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686553045986376357)
,p_theme_id=>42
,p_name=>'FIXED'
,p_static_id=>'fixed'
,p_display_name=>'Span Horizontally'
,p_display_sequence=>60
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--fixed'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686553205733376357)
,p_theme_id=>42
,p_name=>'FLEXIBLEBOX'
,p_static_id=>'flexiblebox'
,p_display_name=>'Flexible Box'
,p_display_sequence=>80
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--flex'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686553480271376357)
,p_theme_id=>42
,p_name=>'FLOATITEMS'
,p_static_id=>'floatitems'
,p_display_name=>'Float Items'
,p_display_sequence=>70
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--float'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686553823647376357)
,p_theme_id=>42
,p_name=>'STACKED'
,p_static_id=>'stacked'
,p_display_name=>'Stacked'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--stacked'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686552810013376357)
,p_theme_id=>42
,p_name=>'CIRCULAR'
,p_static_id=>'circular'
,p_display_name=>'Circular'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--circular'
,p_group_id=>wwv_flow_imp.id(108686552626692376357)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686553632797376357)
,p_theme_id=>42
,p_name=>'GRID'
,p_static_id=>'grid'
,p_display_name=>'Grid'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(108686549914227376356)
,p_css_classes=>'t-BadgeList--dash'
,p_group_id=>wwv_flow_imp.id(108686552626692376357)
,p_template_types=>'REPORT'
);
end;
/
prompt --application/shared_components/user_interface/templates/report/cards
begin
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(108686553923383376358)
,p_row_template_name=>'Cards'
,p_static_id=>'cards'
,p_internal_name=>'CARDS'
,p_row_template1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-Cards-item #CARD_MODIFIERS#">',
'  <div class="t-Card">',
'    <a href="#CARD_LINK#" class="t-Card-wrap">',
'      <div class="t-Card-icon u-color #CARD_COLOR#"><span class="t-Icon fa #CARD_ICON#"><span class="t-Card-initials" role="presentation">#CARD_INITIALS#</span></span></div>',
'      <div class="t-Card-titleWrap"><h3 class="t-Card-title">#CARD_TITLE#</h3><h4 class="t-Card-subtitle">#CARD_SUBTITLE#</h4></div>',
'      <div class="t-Card-body">',
'        <div class="t-Card-desc">#CARD_TEXT#</div>',
'        <div class="t-Card-info">#CARD_SUBTEXT#</div>',
'      </div>',
'      <span class="t-Card-colorFill u-color #CARD_COLOR#"></span>',
'    </a>',
'  </div>',
'</li>'))
,p_row_template_condition1=>':CARD_LINK is not null'
,p_row_template2=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-Cards-item #CARD_MODIFIERS#">',
'  <div class="t-Card">',
'    <div class="t-Card-wrap">',
'      <div class="t-Card-icon u-color #CARD_COLOR#"><span class="t-Icon fa #CARD_ICON#"><span class="t-Card-initials" role="presentation">#CARD_INITIALS#</span></span></div>',
'      <div class="t-Card-titleWrap"><h3 class="t-Card-title">#CARD_TITLE#</h3><h4 class="t-Card-subtitle">#CARD_SUBTITLE#</h4></div>',
'      <div class="t-Card-body">',
'        <div class="t-Card-desc">#CARD_TEXT#</div>',
'        <div class="t-Card-info">#CARD_SUBTEXT#</div>',
'      </div>',
'      <span class="t-Card-colorFill u-color #CARD_COLOR#"></span>',
'    </div>',
'  </div>',
'</li>'))
,p_row_template_before_rows=>'<ul class="t-Cards #COMPONENT_CSS_CLASSES#" #REPORT_ATTRIBUTES# id="#REGION_STATIC_ID#_cards" data-region-id="#REGION_STATIC_ID#">'
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</ul>',
'<table class="t-Report-pagination" role="presentation">#PAGINATION#</table>'))
,p_row_template_type=>'NAMED_COLUMNS'
,p_row_template_display_cond1=>'NOT_CONDITIONAL'
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>7
,p_preset_template_options=>'t-Cards--animColorFill:t-Cards--3cols:t-Cards--basic'
,p_reference_id=>wwv_imp_util.get_subscription_id(2973535649510699732,2580,'cards',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686557608808376360)
,p_theme_id=>42
,p_name=>'DISPLAY_SUBTITLE'
,p_static_id=>'display-subtitle'
,p_display_name=>'Display Subtitle'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--displaySubtitle'
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686559238501376360)
,p_theme_id=>42
,p_name=>'USE_THEME_COLORS'
,p_static_id=>'use-theme-colors'
,p_display_name=>'Apply Theme Colors'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'u-colors'
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686556690418376359)
,p_theme_id=>42
,p_name=>'CARD_RAISE_CARD'
,p_static_id=>'card-raise-card'
,p_display_name=>'Raise Card'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--animRaiseCard'
,p_group_id=>wwv_flow_imp.id(108686556265361376359)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686556458118376359)
,p_theme_id=>42
,p_name=>'CARDS_COLOR_FILL'
,p_static_id=>'cards-color-fill'
,p_display_name=>'Color Fill'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--animColorFill'
,p_group_id=>wwv_flow_imp.id(108686556265361376359)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686554616512376358)
,p_theme_id=>42
,p_name=>'2_LINES'
,p_static_id=>'2-lines'
,p_display_name=>'2 Lines'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--desc-2ln'
,p_group_id=>wwv_flow_imp.id(108686554467961376358)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686555089278376358)
,p_theme_id=>42
,p_name=>'3_LINES'
,p_static_id=>'3-lines'
,p_display_name=>'3 Lines'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--desc-3ln'
,p_group_id=>wwv_flow_imp.id(108686554467961376358)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686555438617376358)
,p_theme_id=>42
,p_name=>'4_LINES'
,p_static_id=>'4-lines'
,p_display_name=>'4 Lines'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--desc-4ln'
,p_group_id=>wwv_flow_imp.id(108686554467961376358)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686558265576376360)
,p_theme_id=>42
,p_name=>'HIDDEN_BODY_TEXT'
,p_static_id=>'hidden-body-text'
,p_display_name=>'Hidden'
,p_display_sequence=>50
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--hideBody'
,p_group_id=>wwv_flow_imp.id(108686554467961376358)
,p_template_types=>'REPORT'
,p_help_text=>'This option hides the card body which contains description and subtext.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686558602943376360)
,p_theme_id=>42
,p_name=>'ICONS_ROUNDED'
,p_static_id=>'icons-rounded'
,p_display_name=>'Rounded Corners'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--iconsRounded'
,p_group_id=>wwv_flow_imp.id(108686558445993376360)
,p_template_types=>'REPORT'
,p_help_text=>'The icons are displayed within a square with rounded corners.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686558886366376360)
,p_theme_id=>42
,p_name=>'ICONS_SQUARE'
,p_static_id=>'icons-square'
,p_display_name=>'Square'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--iconsSquare'
,p_group_id=>wwv_flow_imp.id(108686558445993376360)
,p_template_types=>'REPORT'
,p_help_text=>'The icons are displayed within a square shape.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686557204638376359)
,p_theme_id=>42
,p_name=>'DISPLAY_ICONS'
,p_static_id=>'display-icons'
,p_display_name=>'Display Icons'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--displayIcons'
,p_group_id=>wwv_flow_imp.id(108686557043854376359)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686557452620376359)
,p_theme_id=>42
,p_name=>'DISPLAY_INITIALS'
,p_static_id=>'display-initials'
,p_display_name=>'Display Initials'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--displayInitials'
,p_group_id=>wwv_flow_imp.id(108686557043854376359)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686554298412376358)
,p_theme_id=>42
,p_name=>'2_COLUMNS'
,p_static_id=>'2-columns'
,p_display_name=>'2 Columns'
,p_display_sequence=>15
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--cols'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686554813773376358)
,p_theme_id=>42
,p_name=>'3_COLUMNS'
,p_static_id=>'3-columns'
,p_display_name=>'3 Columns'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--3cols'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686555220340376358)
,p_theme_id=>42
,p_name=>'4_COLUMNS'
,p_static_id=>'4-columns'
,p_display_name=>'4 Columns'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--4cols'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686555639499376358)
,p_theme_id=>42
,p_name=>'5_COLUMNS'
,p_static_id=>'5-columns'
,p_display_name=>'5 Columns'
,p_display_sequence=>50
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--5cols'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686558005310376360)
,p_theme_id=>42
,p_name=>'FLOAT'
,p_static_id=>'float'
,p_display_name=>'Float'
,p_display_sequence=>60
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--float'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686559078210376360)
,p_theme_id=>42
,p_name=>'SPAN_HORIZONTALLY'
,p_static_id=>'span-horizontally'
,p_display_name=>'Span Horizontally'
,p_display_sequence=>70
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--spanHorizontally'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686555865576376358)
,p_theme_id=>42
,p_name=>'BASIC'
,p_static_id=>'basic'
,p_display_name=>'Basic'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--basic'
,p_group_id=>wwv_flow_imp.id(108686552626692376357)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686556089724376359)
,p_theme_id=>42
,p_name=>'BLOCK'
,p_static_id=>'block'
,p_display_name=>'Block'
,p_display_sequence=>40
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--featured t-Cards--block force-fa-lg'
,p_group_id=>wwv_flow_imp.id(108686552626692376357)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686556839063376359)
,p_theme_id=>42
,p_name=>'COMPACT'
,p_static_id=>'compact'
,p_display_name=>'Compact'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--compact'
,p_group_id=>wwv_flow_imp.id(108686552626692376357)
,p_template_types=>'REPORT'
,p_help_text=>'Use this option when you want to show smaller cards.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108686557841480376360)
,p_theme_id=>42
,p_name=>'FEATURED'
,p_static_id=>'featured'
,p_display_name=>'Featured'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(108686553923383376358)
,p_css_classes=>'t-Cards--featured force-fa-lg'
,p_group_id=>wwv_flow_imp.id(108686552626692376357)
,p_template_types=>'REPORT'
);
end;
/
prompt --application/shared_components/user_interface/templates/report/comments
begin
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(108686559396373376360)
,p_row_template_name=>'Comments'
,p_static_id=>'comments'
,p_internal_name=>'COMMENTS'
,p_row_template1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-Comments-item #COMMENT_MODIFIERS#">',
'  <div class="t-Comments-icon">',
'    <div class="t-Comments-userIcon #ICON_MODIFIER#" aria-hidden="true">#USER_ICON#</div>',
'  </div>',
'  <div class="t-Comments-body">',
'    <div class="t-Comments-info">',
'      #USER_NAME# <span class="t-Comments-date">#COMMENT_DATE#</span> <span class="t-Comments-actions">#ACTIONS#</span>',
'    </div>',
'    <div class="t-Comments-comment">',
'      #COMMENT_TEXT##ATTRIBUTE_1##ATTRIBUTE_2##ATTRIBUTE_3##ATTRIBUTE_4#',
'    </div>',
'  </div>',
'</li>'))
,p_row_template_before_rows=>'<ul class="t-Comments #COMPONENT_CSS_CLASSES#" #REPORT_ATTRIBUTES# id="#REGION_STATIC_ID#_report" data-region-id="#REGION_STATIC_ID#">'
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</ul>',
'<table class="t-Report-pagination" role="presentation">#PAGINATION#</table>'))
,p_row_template_type=>'NAMED_COLUMNS'
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>',
''))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>7
,p_preset_template_options=>'t-Comments--chat'
,p_reference_id=>wwv_imp_util.get_subscription_id(2611722012730764232,2580,'comments',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687359858589376361)
,p_theme_id=>42
,p_name=>'BASIC'
,p_static_id=>'basic'
,p_display_name=>'Basic'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108686559396373376360)
,p_css_classes=>'t-Comments--basic'
,p_group_id=>wwv_flow_imp.id(108687359636777376361)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687360432650376361)
,p_theme_id=>42
,p_name=>'SPEECH_BUBBLES'
,p_static_id=>'speech-bubbles'
,p_display_name=>'Speech Bubbles'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108686559396373376360)
,p_css_classes=>'t-Comments--chat'
,p_group_id=>wwv_flow_imp.id(108687359636777376361)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687360091437376361)
,p_theme_id=>42
,p_name=>'ICONS_ROUNDED'
,p_static_id=>'icons-rounded'
,p_display_name=>'Rounded Corners'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108686559396373376360)
,p_css_classes=>'t-Comments--iconsRounded'
,p_group_id=>wwv_flow_imp.id(108686558445993376360)
,p_template_types=>'REPORT'
,p_help_text=>'The icons are displayed within a square with rounded corners.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687360225805376361)
,p_theme_id=>42
,p_name=>'ICONS_SQUARE'
,p_static_id=>'icons-square'
,p_display_name=>'Square'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108686559396373376360)
,p_css_classes=>'t-Comments--iconsSquare'
,p_group_id=>wwv_flow_imp.id(108686558445993376360)
,p_template_types=>'REPORT'
,p_help_text=>'The icons are displayed within a square shape.'
);
end;
/
prompt --application/shared_components/user_interface/templates/report/content_row
begin
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(108687360569788376361)
,p_row_template_name=>'Content Row'
,p_static_id=>'content-row'
,p_internal_name=>'CONTENT_ROW'
,p_row_template1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-ContentRow-item #ITEM_CLASSES#">',
'  <div class="t-ContentRow-wrap">',
'    <div class="t-ContentRow-selection">#SELECTION#</div>',
'    <div class="t-ContentRow-iconWrap">',
'      <span class="t-ContentRow-icon #ICON_CLASS#">#ICON_HTML#</span>',
'    </div>',
'    <div class="t-ContentRow-body">',
'      <div class="t-ContentRow-content">',
'        <h3 class="t-ContentRow-title">#TITLE#</h3>',
'        <div class="t-ContentRow-description">#DESCRIPTION#</div>',
'      </div>',
'      <div class="t-ContentRow-misc">#MISC#</div>',
'      <div class="t-ContentRow-actions">#ACTIONS#</div>',
'    </div>',
'  </div>',
'</li>'))
,p_row_template_before_rows=>'<ul class="t-ContentRow #COMPONENT_CSS_CLASSES#" #REPORT_ATTRIBUTES# id="#REGION_STATIC_ID#_report" data-region-id="#REGION_STATIC_ID#">'
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</ul>',
'<table class="t-Report-pagination" role="presentation">#PAGINATION#</table>'))
,p_row_template_type=>'NAMED_COLUMNS'
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>4
,p_reference_id=>wwv_imp_util.get_subscription_id(1797843454948280151,2580,'content-row',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687361001533376362)
,p_theme_id=>42
,p_name=>'ACTIONS_HIDDEN'
,p_static_id=>'actions-hidden'
,p_display_name=>'Hidden'
,p_display_sequence=>60
,p_report_template_id=>wwv_flow_imp.id(108687360569788376361)
,p_css_classes=>'t-ContentRow--hideActions'
,p_group_id=>wwv_flow_imp.id(108687360854559376361)
,p_template_types=>'REPORT'
,p_help_text=>'Hides the Actions column from being rendered on the screen.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687361807609376362)
,p_theme_id=>42
,p_name=>'DESCRIPTION_HIDDEN'
,p_static_id=>'description-hidden'
,p_display_name=>'Hidden'
,p_display_sequence=>40
,p_report_template_id=>wwv_flow_imp.id(108687360569788376361)
,p_css_classes=>'t-ContentRow--hideDescription'
,p_group_id=>wwv_flow_imp.id(108687361684121376362)
,p_template_types=>'REPORT'
,p_help_text=>'Hides the Description from being rendered on the screen.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687363690021376363)
,p_theme_id=>42
,p_name=>'TITLE_HIDDEN'
,p_static_id=>'title-hidden'
,p_display_name=>'Hidden'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(108687360569788376361)
,p_css_classes=>'t-ContentRow--hideTitle'
,p_group_id=>wwv_flow_imp.id(108687363422732376363)
,p_template_types=>'REPORT'
,p_help_text=>'Hides the Title from being rendered on the screen.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687362264052376362)
,p_theme_id=>42
,p_name=>'ICON_HIDDEN'
,p_static_id=>'icon-hidden'
,p_display_name=>'Hidden'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687360569788376361)
,p_css_classes=>'t-ContentRow--hideIcon'
,p_group_id=>wwv_flow_imp.id(108687362084368376362)
,p_template_types=>'REPORT'
,p_help_text=>'Hides the Icon from being rendered on the screen.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687362603649376362)
,p_theme_id=>42
,p_name=>'MISC_HIDDEN'
,p_static_id=>'misc-hidden'
,p_display_name=>'Hidden'
,p_display_sequence=>50
,p_report_template_id=>wwv_flow_imp.id(108687360569788376361)
,p_css_classes=>'t-ContentRow--hideMisc'
,p_group_id=>wwv_flow_imp.id(108687362447746376362)
,p_template_types=>'REPORT'
,p_help_text=>'Hides the Misc column from being rendered on the screen.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687363074619376363)
,p_theme_id=>42
,p_name=>'SELECTION_HIDDEN'
,p_static_id=>'selection-hidden'
,p_display_name=>'Hidden'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108687360569788376361)
,p_css_classes=>'t-ContentRow--hideSelection'
,p_group_id=>wwv_flow_imp.id(108687362874890376362)
,p_template_types=>'REPORT'
,p_help_text=>'Hides the Selection column from being rendered on the screen.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687361438797376362)
,p_theme_id=>42
,p_name=>'ALIGNMENT_TOP'
,p_static_id=>'alignment-top'
,p_display_name=>'Top'
,p_display_sequence=>100
,p_report_template_id=>wwv_flow_imp.id(108687360569788376361)
,p_css_classes=>'t-ContentRow--alignTop'
,p_group_id=>wwv_flow_imp.id(108687361251928376362)
,p_template_types=>'REPORT'
,p_help_text=>'Aligns the content to the top of the row. This is useful when you expect that yours rows will vary in height (e.g. some rows will have longer descriptions than others).'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687363200379376363)
,p_theme_id=>42
,p_name=>'STYLE_COMPACT'
,p_static_id=>'style-compact'
,p_display_name=>'Compact'
,p_display_sequence=>1
,p_report_template_id=>wwv_flow_imp.id(108687360569788376361)
,p_css_classes=>'t-ContentRow--styleCompact'
,p_group_id=>wwv_flow_imp.id(108686552626692376357)
,p_template_types=>'REPORT'
,p_help_text=>'This option reduces the padding and font sizes to present a compact display of the same information.'
);
end;
/
prompt --application/shared_components/user_interface/templates/report/contextual_info
begin
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(108687363742328376363)
,p_row_template_name=>'Contextual Info'
,p_static_id=>'contextual-info'
,p_internal_name=>'CONTEXTUAL_INFO'
,p_row_template1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-ContextualInfo-item">',
'  <span class="t-ContextualInfo-label">#COLUMN_HEADER#</span>',
'  <span class="t-ContextualInfo-value">#COLUMN_VALUE#</span>',
'</div>'))
,p_row_template_before_rows=>' <div class="t-ContextualInfo #COMPONENT_CSS_CLASSES#" id="report_#REGION_STATIC_ID#" #REPORT_ATTRIBUTES# data-region-id="#REGION_STATIC_ID#">'
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</div>',
'<table class="t-Report-pagination" role="presentation">#PAGINATION#</table>'))
,p_row_template_type=>'GENERIC_COLUMNS'
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>6
,p_reference_id=>wwv_imp_util.get_subscription_id(2114325881116323585,2580,'contextual-info',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687364817079376363)
,p_theme_id=>42
,p_name=>'HIDE_EMPTY_VALUES'
,p_static_id=>'hide-empty-values'
,p_display_name=>'Hide Empty Values'
,p_display_sequence=>1
,p_report_template_id=>wwv_flow_imp.id(108687363742328376363)
,p_css_classes=>'t-ContextualInfo--hideNulls'
,p_template_types=>'REPORT'
,p_help_text=>'This option will hide the null rows. Note: This only works in browsers that supports :has() pseudo-class.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687364225353376363)
,p_theme_id=>42
,p_name=>'DISPLAY_ITEMS_STACKED'
,p_static_id=>'display-items-stacked'
,p_display_name=>'Stacked'
,p_display_sequence=>1
,p_report_template_id=>wwv_flow_imp.id(108687363742328376363)
,p_css_classes=>'t-ContextualInfo-item--stacked'
,p_group_id=>wwv_flow_imp.id(108687364097654376363)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687364696961376363)
,p_theme_id=>42
,p_name=>'DISPLAY_LABELS_STACKED'
,p_static_id=>'display-labels-stacked'
,p_display_name=>'Stacked'
,p_display_sequence=>1
,p_report_template_id=>wwv_flow_imp.id(108687363742328376363)
,p_css_classes=>'t-ContextualInfo-label--stacked'
,p_group_id=>wwv_flow_imp.id(108687364468027376363)
,p_template_types=>'REPORT'
);
end;
/
prompt --application/shared_components/user_interface/templates/report/media_list
begin
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(108687364961437376364)
,p_row_template_name=>'Media List'
,p_static_id=>'media-list'
,p_internal_name=>'MEDIA_LIST'
,p_row_template1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-MediaList-item #LIST_CLASS#">',
'  <a href="#LINK#" class="t-MediaList-itemWrap #LINK_CLASS#" #LINK_ATTR#>',
'    <div class="t-MediaList-iconWrap" aria-hidden="true">',
'      <span class="t-MediaList-icon u-color #ICON_COLOR_CLASS#"><span class="t-Icon #ICON_CLASS#"></span></span>',
'    </div>',
'    <div class="t-MediaList-body">',
'      <h3 class="t-MediaList-title">#LIST_TITLE#</h3>',
'      <p class="t-MediaList-desc">#LIST_TEXT#</p>',
'    </div>',
'    <div class="t-MediaList-badgeWrap">',
'      <span class="t-MediaList-badge">#LIST_BADGE#</span>',
'    </div>',
'  </a>',
'</li>',
''))
,p_row_template_condition1=>':LINK is not null'
,p_row_template2=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-MediaList-item #LIST_CLASS#">',
'  <div class="t-MediaList-itemWrap #LINK_CLASS#" #LINK_ATTR#>',
'    <div class="t-MediaList-iconWrap" aria-hidden="true">',
'      <span class="t-MediaList-icon u-color #ICON_COLOR_CLASS#"><span class="t-Icon #ICON_CLASS#"></span></span>',
'    </div>',
'    <div class="t-MediaList-body">',
'      <h3 class="t-MediaList-title">#LIST_TITLE#</h3>',
'      <p class="t-MediaList-desc">#LIST_TEXT#</p>',
'    </div>',
'    <div class="t-MediaList-badgeWrap">',
'      <span class="t-MediaList-badge">#LIST_BADGE#</span>',
'    </div>',
'  </div>',
'</li>',
''))
,p_row_template_before_rows=>'<ul class="t-MediaList #COMPONENT_CSS_CLASSES#" #REPORT_ATTRIBUTES# id="#REGION_STATIC_ID#_report" data-region-id="#REGION_STATIC_ID#">'
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</ul>',
'<table class="t-Report-pagination" role="presentation">#PAGINATION#</table>'))
,p_row_template_type=>'NAMED_COLUMNS'
,p_row_template_display_cond1=>'NOT_CONDITIONAL'
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow"></span>',
'</a>'))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>1
,p_default_template_options=>'t-MediaList--showIcons:t-MediaList--showDesc'
,p_preset_template_options=>'t-MediaList--stack'
,p_reference_id=>wwv_imp_util.get_subscription_id(2092157460408299055,2580,'media-list',8842,null,'universal-theme')
,p_translate_this_template=>'N'
,p_row_template_comment=>' (SELECT link_text, link_target, detail1, detail2, last_modified)'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687366092853376364)
,p_theme_id=>42
,p_name=>'APPLY_THEME_COLORS'
,p_static_id=>'apply-theme-colors'
,p_display_name=>'Apply Theme Colors'
,p_display_sequence=>40
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'u-colors'
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687367098987376365)
,p_theme_id=>42
,p_name=>'SHOW_BADGES'
,p_static_id=>'show-badges'
,p_display_name=>'Show Badges'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'t-MediaList--showBadges'
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687367205926376365)
,p_theme_id=>42
,p_name=>'SHOW_DESCRIPTION'
,p_static_id=>'show-description'
,p_display_name=>'Show Description'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'t-MediaList--showDesc'
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687367485011376365)
,p_theme_id=>42
,p_name=>'SHOW_ICONS'
,p_static_id=>'show-icons'
,p_display_name=>'Show Icons'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'t-MediaList--showIcons'
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687366299534376364)
,p_theme_id=>42
,p_name=>'ICONS_ROUNDED'
,p_static_id=>'icons-rounded'
,p_display_name=>'Rounded Corners'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'t-MediaList--iconsRounded'
,p_group_id=>wwv_flow_imp.id(108686558445993376360)
,p_template_types=>'REPORT'
,p_help_text=>'The icons are displayed within a square with rounded corners.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687366434883376364)
,p_theme_id=>42
,p_name=>'ICONS_SQUARE'
,p_static_id=>'icons-square'
,p_display_name=>'Square'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'t-MediaList--iconsSquare'
,p_group_id=>wwv_flow_imp.id(108686558445993376360)
,p_template_types=>'REPORT'
,p_help_text=>'The icons are displayed within a square shape.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687365259378376364)
,p_theme_id=>42
,p_name=>'2_COLUMN_GRID'
,p_static_id=>'2-column-grid'
,p_display_name=>'2 Column Grid'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'t-MediaList--cols t-MediaList--2cols'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687365409481376364)
,p_theme_id=>42
,p_name=>'3_COLUMN_GRID'
,p_static_id=>'3-column-grid'
,p_display_name=>'3 Column Grid'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'t-MediaList--cols t-MediaList--3cols'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687365691822376364)
,p_theme_id=>42
,p_name=>'4_COLUMN_GRID'
,p_static_id=>'4-column-grid'
,p_display_name=>'4 Column Grid'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'t-MediaList--cols t-MediaList--4cols'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687365896164376364)
,p_theme_id=>42
,p_name=>'5_COLUMN_GRID'
,p_static_id=>'5-column-grid'
,p_display_name=>'5 Column Grid'
,p_display_sequence=>40
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'t-MediaList--cols t-MediaList--5cols'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687367698052376365)
,p_theme_id=>42
,p_name=>'SPAN_HORIZONTAL'
,p_static_id=>'span-horizontal'
,p_display_name=>'Span Horizontal'
,p_display_sequence=>50
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'t-MediaList--horizontal'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687367818176376365)
,p_theme_id=>42
,p_name=>'STACK'
,p_static_id=>'stack'
,p_display_name=>'Stack'
,p_display_sequence=>5
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'t-MediaList--stack'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687366827690376365)
,p_theme_id=>42
,p_name=>'LARGE'
,p_static_id=>'large'
,p_display_name=>'Large'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687364961437376364)
,p_css_classes=>'t-MediaList--large force-fa-lg'
,p_group_id=>wwv_flow_imp.id(108687366612552376365)
,p_template_types=>'REPORT'
,p_help_text=>'Increases the size of the text and icons in the list.'
);
end;
/
prompt --application/shared_components/user_interface/templates/report/search_results
begin
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(108687367927658376365)
,p_row_template_name=>'Search Results'
,p_static_id=>'search-results'
,p_internal_name=>'SEARCH_RESULTS'
,p_row_template1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  <li class="t-SearchResults-item">',
'    <h3 class="t-SearchResults-title"><a href="#SEARCH_LINK#">#SEARCH_TITLE#</a></h3>',
'    <div class="t-SearchResults-info">',
'      <p class="t-SearchResults-desc">#SEARCH_DESC#</p>',
'      <span class="t-SearchResults-misc">#LABEL_01#: #VALUE_01#</span>',
'    </div>',
'  </li>'))
,p_row_template_condition1=>':LABEL_02 is null'
,p_row_template2=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  <li class="t-SearchResults-item">',
'    <h3 class="t-SearchResults-title"><a href="#SEARCH_LINK#">#SEARCH_TITLE#</a></h3>',
'    <div class="t-SearchResults-info">',
'      <p class="t-SearchResults-desc">#SEARCH_DESC#</p>',
'      <span class="t-SearchResults-misc">#LABEL_01#: #VALUE_01#</span>',
'      <span class="t-SearchResults-misc">#LABEL_02#: #VALUE_02#</span>',
'    </div>',
'  </li>'))
,p_row_template_condition2=>':LABEL_03 is null'
,p_row_template3=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  <li class="t-SearchResults-item">',
'    <h3 class="t-SearchResults-title"><a href="#SEARCH_LINK#">#SEARCH_TITLE#</a></h3>',
'    <div class="t-SearchResults-info">',
'      <p class="t-SearchResults-desc">#SEARCH_DESC#</p>',
'      <span class="t-SearchResults-misc">#LABEL_01#: #VALUE_01#</span>',
'      <span class="t-SearchResults-misc">#LABEL_02#: #VALUE_02#</span>',
'      <span class="t-SearchResults-misc">#LABEL_03#: #VALUE_03#</span>',
'    </div>',
'  </li>'))
,p_row_template_condition3=>':LABEL_04 is null'
,p_row_template4=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  <li class="t-SearchResults-item">',
'    <h3 class="t-SearchResults-title"><a href="#SEARCH_LINK#">#SEARCH_TITLE#</a></h3>',
'    <div class="t-SearchResults-info">',
'      <p class="t-SearchResults-desc">#SEARCH_DESC#</p>',
'      <span class="t-SearchResults-misc">#LABEL_01#: #VALUE_01#</span>',
'      <span class="t-SearchResults-misc">#LABEL_02#: #VALUE_02#</span>',
'      <span class="t-SearchResults-misc">#LABEL_03#: #VALUE_03#</span>',
'      <span class="t-SearchResults-misc">#LABEL_04#: #VALUE_04#</span>',
'    </div>',
'  </li>'))
,p_row_template_before_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-SearchResults #COMPONENT_CSS_CLASSES#" #REPORT_ATTRIBUTES# id="#REGION_STATIC_ID#_report" data-region-id="#REGION_STATIC_ID#">',
'<ul class="t-SearchResults-list">'))
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</ul>',
'<table class="t-Report-pagination" role="presentation">#PAGINATION#</table>',
'</div>'))
,p_row_template_type=>'NAMED_COLUMNS'
,p_row_template_display_cond1=>'NOT_CONDITIONAL'
,p_row_template_display_cond2=>'NOT_CONDITIONAL'
,p_row_template_display_cond3=>'NOT_CONDITIONAL'
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>1
,p_reference_id=>wwv_imp_util.get_subscription_id(4070913431524059316,2580,'search-results',8842,null,'universal-theme')
,p_translate_this_template=>'N'
,p_row_template_comment=>' (SELECT link_text, link_target, detail1, detail2, last_modified)'
);
end;
/
prompt --application/shared_components/user_interface/templates/report/standard
begin
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(108687368183618376365)
,p_row_template_name=>'Standard'
,p_static_id=>'standard'
,p_internal_name=>'STANDARD'
,p_row_template1=>'<td class="t-Report-cell" #ALIGNMENT# #ACCESSIBLE_HEADERS#>#COLUMN_VALUE#</td>'
,p_row_template_before_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Report #COMPONENT_CSS_CLASSES#" id="report_#REGION_STATIC_ID#" #REPORT_ATTRIBUTES# data-region-id="#REGION_STATIC_ID#">',
'  <div class="t-Report-wrap">',
'    <table class="t-Report-pagination" role="presentation">#TOP_PAGINATION#</table>',
'    <div class="t-Report-tableWrap">',
'    <table class="t-Report-report" id="report_table_#REGION_STATIC_ID#" aria-label="#REGION_TITLE#">'))
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'      </tbody>',
'    </table>',
'    </div>',
'    <div class="t-Report-links">#EXTERNAL_LINK##CSV_LINK#</div>',
'    <table class="t-Report-pagination t-Report-pagination--bottom" role="presentation">#PAGINATION#</table>',
'  </div>',
'</div>'))
,p_row_template_before_first=>'<tr>'
,p_row_template_after_last=>'</tr>'
,p_row_template_type=>'GENERIC_COLUMNS'
,p_before_column_heading=>'<thead>'
,p_column_heading_template=>'<th class="t-Report-colHead" #ARIA_SORT# #ALIGNMENT# id="#COLUMN_HEADER_NAME#" #COLUMN_WIDTH#>#COLUMN_HEADER#</th>'
,p_after_column_heading=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</thead>',
'<tbody>'))
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>4
,p_preset_template_options=>'t-Report--altRowsDefault:t-Report--rowHighlight'
,p_reference_id=>wwv_imp_util.get_subscription_id(2537207537838287671,2580,'standard',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687370439443376366)
,p_theme_id=>42
,p_name=>'STRETCHREPORT'
,p_static_id=>'stretchreport'
,p_display_name=>'Stretch Report'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108687368183618376365)
,p_css_classes=>'t-Report--stretch'
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687368610806376366)
,p_theme_id=>42
,p_name=>'ALTROWCOLORSDISABLE'
,p_static_id=>'altrowcolorsdisable'
,p_display_name=>'Disable'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687368183618376365)
,p_css_classes=>'t-Report--staticRowColors'
,p_group_id=>wwv_flow_imp.id(108687368409355376366)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687368808898376366)
,p_theme_id=>42
,p_name=>'ALTROWCOLORSENABLE'
,p_static_id=>'altrowcolorsenable'
,p_display_name=>'Enable'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108687368183618376365)
,p_css_classes=>'t-Report--altRowsDefault'
,p_group_id=>wwv_flow_imp.id(108687368409355376366)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687369641745376366)
,p_theme_id=>42
,p_name=>'HORIZONTALBORDERS'
,p_static_id=>'horizontalborders'
,p_display_name=>'Horizontal Only'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687368183618376365)
,p_css_classes=>'t-Report--horizontalBorders'
,p_group_id=>wwv_flow_imp.id(108687369432159376366)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687369842743376366)
,p_theme_id=>42
,p_name=>'REMOVEALLBORDERS'
,p_static_id=>'removeallborders'
,p_display_name=>'No Borders'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(108687368183618376365)
,p_css_classes=>'t-Report--noBorders'
,p_group_id=>wwv_flow_imp.id(108687369432159376366)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687370027290376366)
,p_theme_id=>42
,p_name=>'REMOVEOUTERBORDERS'
,p_static_id=>'removeouterborders'
,p_display_name=>'No Outer Borders'
,p_display_sequence=>40
,p_report_template_id=>wwv_flow_imp.id(108687368183618376365)
,p_css_classes=>'t-Report--inline'
,p_group_id=>wwv_flow_imp.id(108687369432159376366)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687370658220376367)
,p_theme_id=>42
,p_name=>'VERTICALBORDERS'
,p_static_id=>'verticalborders'
,p_display_name=>'Vertical Only'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687368183618376365)
,p_css_classes=>'t-Report--verticalBorders'
,p_group_id=>wwv_flow_imp.id(108687369432159376366)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687369251010376366)
,p_theme_id=>42
,p_name=>'ENABLE'
,p_static_id=>'enable'
,p_display_name=>'Enable'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108687368183618376365)
,p_css_classes=>'t-Report--rowHighlight'
,p_group_id=>wwv_flow_imp.id(108687369082246376366)
,p_template_types=>'REPORT'
,p_help_text=>'Enable row highlighting on mouse over'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687370255444376366)
,p_theme_id=>42
,p_name=>'ROWHIGHLIGHTDISABLE'
,p_static_id=>'rowhighlightdisable'
,p_display_name=>'Disable'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687368183618376365)
,p_css_classes=>'t-Report--rowHighlightOff'
,p_group_id=>wwv_flow_imp.id(108687369082246376366)
,p_template_types=>'REPORT'
,p_help_text=>'Disable row highlighting on mouse over'
);
end;
/
prompt --application/shared_components/user_interface/templates/report/timeline
begin
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(108687370737293376367)
,p_row_template_name=>'Timeline'
,p_static_id=>'timeline'
,p_internal_name=>'TIMELINE'
,p_row_template1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-Timeline-item #EVENT_MODIFIERS#" #EVENT_ATTRIBUTES#>',
'  <div class="t-Timeline-wrap">',
'    <div class="t-Timeline-user">',
'      <div class="t-Timeline-avatar #USER_COLOR#" role="presentation">',
'        #USER_AVATAR#',
'      </div>',
'      <div class="t-Timeline-userinfo">',
'        <span class="t-Timeline-username">#USER_NAME#</span>',
'        <span class="t-Timeline-date">#EVENT_DATE#</span>',
'      </div>',
'    </div>',
'    <div class="t-Timeline-content">',
'      <div class="t-Timeline-typeWrap">',
'        <div class="t-Timeline-type #EVENT_STATUS#">',
'          <span class="t-Icon #EVENT_ICON#"></span>',
'          <span class="t-Timeline-typename">#EVENT_TYPE#</span>',
'        </div>',
'      </div>',
'      <div class="t-Timeline-body">',
'        <h3 class="t-Timeline-title">#EVENT_TITLE#</h3>',
'        <p class="t-Timeline-desc">#EVENT_DESC#</p>',
'      </div>',
'    </div>',
'  </div>',
'</li>'))
,p_row_template_condition1=>':EVENT_LINK is null'
,p_row_template2=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-Timeline-item #EVENT_MODIFIERS#" #EVENT_ATTRIBUTES#>',
'  <a href="#EVENT_LINK#" class="t-Timeline-wrap">',
'    <div class="t-Timeline-user">',
'      <div class="t-Timeline-avatar #USER_COLOR#" role="presentation">',
'        #USER_AVATAR#',
'      </div>',
'      <div class="t-Timeline-userinfo">',
'        <span class="t-Timeline-username">#USER_NAME#</span>',
'        <span class="t-Timeline-date">#EVENT_DATE#</span>',
'      </div>',
'    </div>',
'    <div class="t-Timeline-content">',
'      <div class="t-Timeline-typeWrap">',
'        <div class="t-Timeline-type #EVENT_STATUS#">',
'          <span class="t-Icon #EVENT_ICON#"></span>',
'          <span class="t-Timeline-typename">#EVENT_TYPE#</span>',
'        </div>',
'      </div>',
'      <div class="t-Timeline-body">',
'        <h3 class="t-Timeline-title">#EVENT_TITLE#</h3>',
'        <p class="t-Timeline-desc">#EVENT_DESC#</p>',
'      </div>',
'    </div>',
'  </a>',
'</li>'))
,p_row_template_before_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ul class="t-Timeline #COMPONENT_CSS_CLASSES#" #REPORT_ATTRIBUTES# id="#REGION_STATIC_ID#_timeline" data-region-id="#REGION_STATIC_ID#">',
''))
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</ul>',
'<table class="t-Report-pagination" role="presentation">#PAGINATION#</table>'))
,p_row_template_type=>'NAMED_COLUMNS'
,p_row_template_display_cond1=>'NOT_CONDITIONAL'
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>7
,p_reference_id=>wwv_imp_util.get_subscription_id(1513373588340069864,2580,'timeline',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687371099085376367)
,p_theme_id=>42
,p_name=>'COMPACT'
,p_static_id=>'compact'
,p_display_name=>'Compact'
,p_display_sequence=>1
,p_report_template_id=>wwv_flow_imp.id(108687370737293376367)
,p_css_classes=>'t-Timeline--compact'
,p_group_id=>wwv_flow_imp.id(108686552626692376357)
,p_template_types=>'REPORT'
,p_help_text=>'Displays a compact version of timeline with smaller text and fewer columns.'
);
end;
/
prompt --application/shared_components/user_interface/templates/report/value_attribute_pairs_column
begin
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(108687371125648376367)
,p_row_template_name=>'Value Attribute Pairs - Column'
,p_static_id=>'value-attribute-pairs-column'
,p_internal_name=>'VALUE_ATTRIBUTE_PAIRS_COLUMN'
,p_row_template1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<dt class="t-AVPList-label">#COLUMN_HEADER#</dt>',
'<dd class="t-AVPList-value">#COLUMN_VALUE#</dd>'))
,p_row_template_before_rows=>'<dl class="t-AVPList #COMPONENT_CSS_CLASSES#" #REPORT_ATTRIBUTES# data-region-id="#REGION_STATIC_ID#">'
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</dl>',
'<table class="t-Report-pagination" role="presentation">#PAGINATION#</table>'))
,p_row_template_type=>'GENERIC_COLUMNS'
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow"></span>',
'</a>'))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>6
,p_preset_template_options=>'t-AVPList--leftAligned'
,p_reference_id=>wwv_imp_util.get_subscription_id(2099068636272681754,2580,'value-attribute-pairs-column',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687372233960376368)
,p_theme_id=>42
,p_name=>'HIDE_EMPTY_VALUES'
,p_static_id=>'hide-empty-values'
,p_display_name=>'Hide Empty Values'
,p_display_sequence=>70
,p_report_template_id=>wwv_flow_imp.id(108687371125648376367)
,p_css_classes=>'t-AVPList--hideNulls'
,p_template_types=>'REPORT'
,p_help_text=>'This option will hide the null rows. Note: This only works in browsers that supports :has() pseudo-class.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687371680709376367)
,p_theme_id=>42
,p_name=>'FIXED_LARGE'
,p_static_id=>'fixed-large'
,p_display_name=>'Fixed - Large'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(108687371125648376367)
,p_css_classes=>'t-AVPList--fixedLabelLarge'
,p_group_id=>wwv_flow_imp.id(108687371446943376367)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687371836857376367)
,p_theme_id=>42
,p_name=>'FIXED_MEDIUM'
,p_static_id=>'fixed-medium'
,p_display_name=>'Fixed - Medium'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687371125648376367)
,p_css_classes=>'t-AVPList--fixedLabelMedium'
,p_group_id=>wwv_flow_imp.id(108687371446943376367)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687372028876376367)
,p_theme_id=>42
,p_name=>'FIXED_SMALL'
,p_static_id=>'fixed-small'
,p_display_name=>'Fixed - Small'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108687371125648376367)
,p_css_classes=>'t-AVPList--fixedLabelSmall'
,p_group_id=>wwv_flow_imp.id(108687371446943376367)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687372804785376368)
,p_theme_id=>42
,p_name=>'VARIABLE_LARGE'
,p_static_id=>'variable-large'
,p_display_name=>'Variable - Large'
,p_display_sequence=>60
,p_report_template_id=>wwv_flow_imp.id(108687371125648376367)
,p_css_classes=>'t-AVPList--variableLabelLarge'
,p_group_id=>wwv_flow_imp.id(108687371446943376367)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687373053977376368)
,p_theme_id=>42
,p_name=>'VARIABLE_MEDIUM'
,p_static_id=>'variable-medium'
,p_display_name=>'Variable - Medium'
,p_display_sequence=>50
,p_report_template_id=>wwv_flow_imp.id(108687371125648376367)
,p_css_classes=>'t-AVPList--variableLabelMedium'
,p_group_id=>wwv_flow_imp.id(108687371446943376367)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687373257698376368)
,p_theme_id=>42
,p_name=>'VARIABLE_SMALL'
,p_static_id=>'variable-small'
,p_display_name=>'Variable - Small'
,p_display_sequence=>40
,p_report_template_id=>wwv_flow_imp.id(108687371125648376367)
,p_css_classes=>'t-AVPList--variableLabelSmall'
,p_group_id=>wwv_flow_imp.id(108687371446943376367)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687372433195376368)
,p_theme_id=>42
,p_name=>'LEFT_ALIGNED_DETAILS'
,p_static_id=>'left-aligned-details'
,p_display_name=>'Left Aligned Details'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108687371125648376367)
,p_css_classes=>'t-AVPList--leftAligned'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687372688433376368)
,p_theme_id=>42
,p_name=>'RIGHT_ALIGNED_DETAILS'
,p_static_id=>'right-aligned-details'
,p_display_name=>'Right Aligned Details'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687371125648376367)
,p_css_classes=>'t-AVPList--rightAligned'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
end;
/
prompt --application/shared_components/user_interface/templates/report/value_attribute_pairs_row
begin
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(108687373369712376368)
,p_row_template_name=>'Value Attribute Pairs - Row'
,p_static_id=>'value-attribute-pairs-row'
,p_internal_name=>'VALUE_ATTRIBUTE_PAIRS_ROW'
,p_row_template1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<dt class="t-AVPList-label">',
'  #1#',
'</dt>',
'<dd class="t-AVPList-value">',
'  #2#',
'</dd>'))
,p_row_template_before_rows=>'<dl class="t-AVPList #COMPONENT_CSS_CLASSES#" #REPORT_ATTRIBUTES# id="report_#REGION_STATIC_ID#" data-region-id="#REGION_STATIC_ID#">'
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</dl>',
'<table class="t-Report-pagination" role="presentation">#PAGINATION#</table>'))
,p_row_template_type=>'NAMED_COLUMNS'
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>7
,p_preset_template_options=>'t-AVPList--leftAligned'
,p_reference_id=>wwv_imp_util.get_subscription_id(2099068321678681753,2580,'value-attribute-pairs-row',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687373646105376368)
,p_theme_id=>42
,p_name=>'FIXED_LARGE'
,p_static_id=>'fixed-large'
,p_display_name=>'Fixed - Large'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(108687373369712376368)
,p_css_classes=>'t-AVPList--fixedLabelLarge'
,p_group_id=>wwv_flow_imp.id(108687371446943376367)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687373837111376368)
,p_theme_id=>42
,p_name=>'FIXED_MEDIUM'
,p_static_id=>'fixed-medium'
,p_display_name=>'Fixed - Medium'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687373369712376368)
,p_css_classes=>'t-AVPList--fixedLabelMedium'
,p_group_id=>wwv_flow_imp.id(108687371446943376367)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687374034579376369)
,p_theme_id=>42
,p_name=>'FIXED_SMALL'
,p_static_id=>'fixed-small'
,p_display_name=>'Fixed - Small'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108687373369712376368)
,p_css_classes=>'t-AVPList--fixedLabelSmall'
,p_group_id=>wwv_flow_imp.id(108687371446943376367)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687374691852376369)
,p_theme_id=>42
,p_name=>'VARIABLE_LARGE'
,p_static_id=>'variable-large'
,p_display_name=>'Variable - Large'
,p_display_sequence=>60
,p_report_template_id=>wwv_flow_imp.id(108687373369712376368)
,p_css_classes=>'t-AVPList--variableLabelLarge'
,p_group_id=>wwv_flow_imp.id(108687371446943376367)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687374887318376369)
,p_theme_id=>42
,p_name=>'VARIABLE_MEDIUM'
,p_static_id=>'variable-medium'
,p_display_name=>'Variable - Medium'
,p_display_sequence=>50
,p_report_template_id=>wwv_flow_imp.id(108687373369712376368)
,p_css_classes=>'t-AVPList--variableLabelMedium'
,p_group_id=>wwv_flow_imp.id(108687371446943376367)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687375054564376369)
,p_theme_id=>42
,p_name=>'VARIABLE_SMALL'
,p_static_id=>'variable-small'
,p_display_name=>'Variable - Small'
,p_display_sequence=>40
,p_report_template_id=>wwv_flow_imp.id(108687373369712376368)
,p_css_classes=>'t-AVPList--variableLabelSmall'
,p_group_id=>wwv_flow_imp.id(108687371446943376367)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687374206440376369)
,p_theme_id=>42
,p_name=>'LEFT_ALIGNED_DETAILS'
,p_static_id=>'left-aligned-details'
,p_display_name=>'Left Aligned Details'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(108687373369712376368)
,p_css_classes=>'t-AVPList--leftAligned'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687374402690376369)
,p_theme_id=>42
,p_name=>'RIGHT_ALIGNED_DETAILS'
,p_static_id=>'right-aligned-details'
,p_display_name=>'Right Aligned Details'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(108687373369712376368)
,p_css_classes=>'t-AVPList--rightAligned'
,p_group_id=>wwv_flow_imp.id(108686550654085376356)
,p_template_types=>'REPORT'
);
end;
/
prompt --application/shared_components/user_interface/templates/label/hidden
begin
wwv_flow_imp_shared.create_field_template(
 p_id=>wwv_flow_imp.id(108687400557888376383)
,p_template_name=>'Hidden'
,p_static_id=>'hidden'
,p_internal_name=>'HIDDEN'
,p_template_body1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Form-labelContainer t-Form-labelContainer--hiddenLabel col col-#LABEL_COLUMN_SPAN_NUMBER#">',
'<label for="#CURRENT_ITEM_NAME#" id="#LABEL_ID#" class="t-Form-label u-VisuallyHidden">'))
,p_template_body2=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</label>',
'</div>'))
,p_before_item=>'<div class="t-Form-fieldContainer t-Form-fieldContainer--hiddenLabel rel-col #ITEM_CSS_CLASSES#" id="#CURRENT_ITEM_CONTAINER_ID#">'
,p_after_item=>'</div>'
,p_item_pre_text=>'<span class="t-Form-itemText t-Form-itemText--pre">#CURRENT_ITEM_PRE_TEXT#</span>'
,p_item_post_text=>'<span class="t-Form-itemText t-Form-itemText--post">#CURRENT_ITEM_POST_TEXT#</span>'
,p_before_element=>'<div class="t-Form-inputContainer col col-#ITEM_COLUMN_SPAN_NUMBER#"><div class="t-Form-itemWrapper">#ITEM_PRE_TEXT#'
,p_after_element=>'#ITEM_POST_TEXT##HELP_TEMPLATE#</div>#INLINE_HELP_TEMPLATE##ERROR_TEMPLATE#</div>'
,p_help_link=>'<button class="t-Form-helpButton js-itemHelp" data-itemhelp="#CURRENT_ITEM_ID#" title="#CURRENT_ITEM_HELP_LABEL#" aria-label="#CURRENT_ITEM_HELP_LABEL#" tabindex="-1" type="button"><span class="a-Icon icon-help" aria-hidden="true"></span></button>'
,p_inline_help_text=>'<span class="t-Form-inlineHelp">#CURRENT_ITEM_INLINE_HELP_TEXT#</span>'
,p_error_template=>'<span class="t-Form-error">#ERROR_MESSAGE#</span>'
,p_theme_id=>42
,p_theme_class_id=>13
,p_reference_id=>wwv_imp_util.get_subscription_id(2039339104148359505,2520,'hidden',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
end;
/
prompt --application/shared_components/user_interface/templates/label/optional
begin
wwv_flow_imp_shared.create_field_template(
 p_id=>wwv_flow_imp.id(108687400670519376383)
,p_template_name=>'Optional'
,p_static_id=>'optional'
,p_internal_name=>'OPTIONAL'
,p_template_body1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Form-labelContainer col col-#LABEL_COLUMN_SPAN_NUMBER#">',
'<label for="#CURRENT_ITEM_NAME#" id="#LABEL_ID#" class="t-Form-label">'))
,p_template_body2=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</label>',
'</div>',
''))
,p_before_item=>'<div class="t-Form-fieldContainer rel-col #ITEM_CSS_CLASSES#" id="#CURRENT_ITEM_CONTAINER_ID#">'
,p_after_item=>'</div>'
,p_item_pre_text=>'<span class="t-Form-itemText t-Form-itemText--pre">#CURRENT_ITEM_PRE_TEXT#</span>'
,p_item_post_text=>'<span class="t-Form-itemText t-Form-itemText--post">#CURRENT_ITEM_POST_TEXT#</span>'
,p_before_element=>'<div class="t-Form-inputContainer col col-#ITEM_COLUMN_SPAN_NUMBER#"><div class="t-Form-itemWrapper">#ITEM_PRE_TEXT#'
,p_after_element=>'#ITEM_POST_TEXT##HELP_TEMPLATE#</div>#INLINE_HELP_TEMPLATE##ERROR_TEMPLATE#</div>'
,p_help_link=>'<button class="t-Form-helpButton js-itemHelp" data-itemhelp="#CURRENT_ITEM_ID#" title="#CURRENT_ITEM_HELP_LABEL#" aria-label="#CURRENT_ITEM_HELP_LABEL#" tabindex="-1" type="button"><span class="a-Icon icon-help" aria-hidden="true"></span></button>'
,p_inline_help_text=>'<span class="t-Form-inlineHelp">#CURRENT_ITEM_INLINE_HELP_TEXT#</span>'
,p_error_template=>'<span class="t-Form-error">#ERROR_MESSAGE#</span>'
,p_theme_id=>42
,p_theme_class_id=>3
,p_reference_id=>wwv_imp_util.get_subscription_id(2317154212072806530,2520,'optional',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
end;
/
prompt --application/shared_components/user_interface/templates/label/optional_above
begin
wwv_flow_imp_shared.create_field_template(
 p_id=>wwv_flow_imp.id(108687400744877376384)
,p_template_name=>'Optional - Above'
,p_static_id=>'optional-above'
,p_internal_name=>'OPTIONAL_ABOVE'
,p_template_body1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Form-labelContainer">',
'<label for="#CURRENT_ITEM_NAME#" id="#LABEL_ID#" class="t-Form-label">'))
,p_template_body2=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</label> #HELP_TEMPLATE#',
'</div>'))
,p_before_item=>'<div class="t-Form-fieldContainer t-Form-fieldContainer--stacked #ITEM_CSS_CLASSES#" id="#CURRENT_ITEM_CONTAINER_ID#">'
,p_after_item=>'</div>'
,p_item_pre_text=>'<span class="t-Form-itemText t-Form-itemText--pre">#CURRENT_ITEM_PRE_TEXT#</span>'
,p_item_post_text=>'<span class="t-Form-itemText t-Form-itemText--post">#CURRENT_ITEM_POST_TEXT#</span>'
,p_before_element=>'<div class="t-Form-inputContainer"><div class="t-Form-itemWrapper">#ITEM_PRE_TEXT#'
,p_after_element=>'#ITEM_POST_TEXT#</div>#INLINE_HELP_TEMPLATE##ERROR_TEMPLATE#</div>'
,p_help_link=>'<button class="t-Form-helpButton js-itemHelp" data-itemhelp="#CURRENT_ITEM_ID#" title="#CURRENT_ITEM_HELP_LABEL#" aria-label="#CURRENT_ITEM_HELP_LABEL#" tabindex="-1" type="button"><span class="a-Icon icon-help" aria-hidden="true"></span></button>'
,p_inline_help_text=>'<span class="t-Form-inlineHelp">#CURRENT_ITEM_INLINE_HELP_TEXT#</span>'
,p_error_template=>'<span class="t-Form-error">#ERROR_MESSAGE#</span>'
,p_theme_id=>42
,p_theme_class_id=>3
,p_reference_id=>wwv_imp_util.get_subscription_id(3030114864004968404,2520,'optional-above',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
end;
/
prompt --application/shared_components/user_interface/templates/label/optional_floating
begin
wwv_flow_imp_shared.create_field_template(
 p_id=>wwv_flow_imp.id(108687400821823376384)
,p_template_name=>'Optional - Floating'
,p_static_id=>'optional-floating'
,p_internal_name=>'OPTIONAL_FLOATING'
,p_template_body1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Form-labelContainer">',
'<label for="#CURRENT_ITEM_NAME#" id="#LABEL_ID#" class="t-Form-label">'))
,p_template_body2=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</label>',
'</div>'))
,p_before_item=>'<div class="t-Form-fieldContainer t-Form-fieldContainer--floatingLabel #ITEM_CSS_CLASSES#" id="#CURRENT_ITEM_CONTAINER_ID#">'
,p_after_item=>'</div>'
,p_item_pre_text=>'<span class="t-Form-itemText t-Form-itemText--pre">#CURRENT_ITEM_PRE_TEXT#</span>'
,p_item_post_text=>'<span class="t-Form-itemText t-Form-itemText--post">#CURRENT_ITEM_POST_TEXT#</span>'
,p_before_element=>'<div class="t-Form-inputContainer"><div class="t-Form-itemWrapper">#ITEM_PRE_TEXT#'
,p_after_element=>'#ITEM_POST_TEXT##HELP_TEMPLATE#</div>#INLINE_HELP_TEMPLATE##ERROR_TEMPLATE#</div>'
,p_help_link=>'<button class="t-Form-helpButton js-itemHelp" data-itemhelp="#CURRENT_ITEM_ID#" title="#CURRENT_ITEM_HELP_LABEL#" aria-label="#CURRENT_ITEM_HELP_LABEL#" tabindex="-1" type="button"><span class="a-Icon icon-help" aria-hidden="true"></span></button>'
,p_inline_help_text=>'<span class="t-Form-inlineHelp">#CURRENT_ITEM_INLINE_HELP_TEXT#</span>'
,p_error_template=>'<span class="t-Form-error">#ERROR_MESSAGE#</span>'
,p_theme_id=>42
,p_theme_class_id=>3
,p_reference_id=>wwv_imp_util.get_subscription_id(1607675164727151865,2520,'optional-floating',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
end;
/
prompt --application/shared_components/user_interface/templates/label/required
begin
wwv_flow_imp_shared.create_field_template(
 p_id=>wwv_flow_imp.id(108687400936690376384)
,p_template_name=>'Required'
,p_static_id=>'required'
,p_internal_name=>'REQUIRED'
,p_template_body1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Form-labelContainer col col-#LABEL_COLUMN_SPAN_NUMBER#">',
'  <label for="#CURRENT_ITEM_NAME#" id="#LABEL_ID#" class="t-Form-label">'))
,p_template_body2=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  </label>',
'</div>'))
,p_before_item=>'<div class="t-Form-fieldContainer is-required rel-col #ITEM_CSS_CLASSES#" id="#CURRENT_ITEM_CONTAINER_ID#">'
,p_after_item=>'</div>'
,p_item_pre_text=>'<span class="t-Form-itemText t-Form-itemText--pre">#CURRENT_ITEM_PRE_TEXT#</span>'
,p_item_post_text=>'<span class="t-Form-itemText t-Form-itemText--post">#CURRENT_ITEM_POST_TEXT#</span>'
,p_before_element=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Form-inputContainer col col-#ITEM_COLUMN_SPAN_NUMBER#">',
'  <div class="t-Form-itemWrapper">#ITEM_PRE_TEXT#'))
,p_after_element=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#ITEM_POST_TEXT##HELP_TEMPLATE#',
'  </div>',
'  <div class="t-Form-itemAssistance">',
'    #ERROR_TEMPLATE#',
'    <div class="t-Form-itemRequired" aria-hidden="true">#REQUIRED#</div>',
'  </div>',
'  #INLINE_HELP_TEMPLATE#',
'</div>'))
,p_help_link=>'<button class="t-Form-helpButton js-itemHelp" data-itemhelp="#CURRENT_ITEM_ID#" title="#CURRENT_ITEM_HELP_LABEL#" aria-label="#CURRENT_ITEM_HELP_LABEL#" tabindex="-1" type="button"><span class="a-Icon icon-help" aria-hidden="true"></span></button>'
,p_inline_help_text=>'<div class="t-Form-inlineHelp">#CURRENT_ITEM_INLINE_HELP_TEXT#</div>'
,p_error_template=>'<div class="t-Form-error">#ERROR_MESSAGE#</div>'
,p_theme_id=>42
,p_theme_class_id=>4
,p_reference_id=>wwv_imp_util.get_subscription_id(2525313812251712801,2520,'required',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687401351162376384)
,p_theme_id=>42
,p_name=>'INDICATOR_ASTERISK'
,p_static_id=>'indicator-asterisk'
,p_display_name=>'Asterisk'
,p_display_sequence=>10
,p_field_template_id=>wwv_flow_imp.id(108687400936690376384)
,p_css_classes=>'t-Form-fieldContainer--indicatorAsterisk'
,p_group_id=>wwv_flow_imp.id(108687401152200376384)
,p_template_types=>'FIELD'
,p_help_text=>'Displays an asterisk * on required items.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687401588288376384)
,p_theme_id=>42
,p_name=>'INDICATOR_LABEL'
,p_static_id=>'indicator-label'
,p_display_name=>'Inline Label'
,p_display_sequence=>20
,p_field_template_id=>wwv_flow_imp.id(108687400936690376384)
,p_css_classes=>'t-Form-fieldContainer--indicatorLabel'
,p_group_id=>wwv_flow_imp.id(108687401152200376384)
,p_template_types=>'FIELD'
,p_help_text=>'Displays "Required" inline.'
);
end;
/
prompt --application/shared_components/user_interface/templates/label/required_above
begin
wwv_flow_imp_shared.create_field_template(
 p_id=>wwv_flow_imp.id(108687401602162376384)
,p_template_name=>'Required - Above'
,p_static_id=>'required-above'
,p_internal_name=>'REQUIRED_ABOVE'
,p_template_body1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Form-labelContainer">',
'  <label for="#CURRENT_ITEM_NAME#" id="#LABEL_ID#" class="t-Form-label">'))
,p_template_body2=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  </label> #HELP_TEMPLATE#',
'</div>'))
,p_before_item=>'<div class="t-Form-fieldContainer t-Form-fieldContainer--stacked is-required #ITEM_CSS_CLASSES#" id="#CURRENT_ITEM_CONTAINER_ID#">'
,p_after_item=>'</div>'
,p_item_pre_text=>'<span class="t-Form-itemText t-Form-itemText--pre">#CURRENT_ITEM_PRE_TEXT#</span>'
,p_item_post_text=>'<span class="t-Form-itemText t-Form-itemText--post">#CURRENT_ITEM_POST_TEXT#</span>'
,p_before_element=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Form-inputContainer">',
'  <div class="t-Form-itemWrapper">#ITEM_PRE_TEXT#'))
,p_after_element=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#ITEM_POST_TEXT#</div>',
'  <div class="t-Form-itemAssistance">',
'    #ERROR_TEMPLATE#',
'    <div class="t-Form-itemRequired" aria-hidden="true">#REQUIRED#</div>',
'  </div>',
'  #INLINE_HELP_TEMPLATE#',
'</div>',
''))
,p_help_link=>'<button class="t-Form-helpButton js-itemHelp" data-itemhelp="#CURRENT_ITEM_ID#" title="#CURRENT_ITEM_HELP_LABEL#" aria-label="#CURRENT_ITEM_HELP_LABEL#" tabindex="-1" type="button"><span class="a-Icon icon-help" aria-hidden="true"></span></button>'
,p_inline_help_text=>'<div class="t-Form-inlineHelp">#CURRENT_ITEM_INLINE_HELP_TEXT#</div>'
,p_error_template=>'<div class="t-Form-error">#ERROR_MESSAGE#</div>'
,p_theme_id=>42
,p_theme_class_id=>4
,p_reference_id=>wwv_imp_util.get_subscription_id(3030115129444970113,2520,'required-above',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687401808254376384)
,p_theme_id=>42
,p_name=>'INDICATOR_ASTERISK'
,p_static_id=>'indicator-asterisk'
,p_display_name=>'Asterisk'
,p_display_sequence=>10
,p_field_template_id=>wwv_flow_imp.id(108687401602162376384)
,p_css_classes=>'t-Form-fieldContainer--indicatorAsterisk'
,p_group_id=>wwv_flow_imp.id(108687401152200376384)
,p_template_types=>'FIELD'
,p_help_text=>'Displays an asterisk * on required items.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687402051530376384)
,p_theme_id=>42
,p_name=>'INDICATOR_LABEL'
,p_static_id=>'indicator-label'
,p_display_name=>'Inline Label'
,p_display_sequence=>20
,p_field_template_id=>wwv_flow_imp.id(108687401602162376384)
,p_css_classes=>'t-Form-fieldContainer--indicatorLabel'
,p_group_id=>wwv_flow_imp.id(108687401152200376384)
,p_template_types=>'FIELD'
,p_help_text=>'Displays "Required" inline.'
);
end;
/
prompt --application/shared_components/user_interface/templates/label/required_floating
begin
wwv_flow_imp_shared.create_field_template(
 p_id=>wwv_flow_imp.id(108687402181696376385)
,p_template_name=>'Required - Floating'
,p_static_id=>'required-floating'
,p_internal_name=>'REQUIRED_FLOATING'
,p_template_body1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Form-labelContainer">',
'  <label for="#CURRENT_ITEM_NAME#" id="#LABEL_ID#" class="t-Form-label">'))
,p_template_body2=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  </label>',
'</div>'))
,p_before_item=>'<div class="t-Form-fieldContainer t-Form-fieldContainer--floatingLabel is-required #ITEM_CSS_CLASSES#" id="#CURRENT_ITEM_CONTAINER_ID#">'
,p_after_item=>'</div>'
,p_item_pre_text=>'<span class="t-Form-itemText t-Form-itemText--pre">#CURRENT_ITEM_PRE_TEXT#</span>'
,p_item_post_text=>'<span class="t-Form-itemText t-Form-itemText--post">#CURRENT_ITEM_POST_TEXT#</span>'
,p_before_element=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Form-inputContainer">',
'  <div class="t-Form-itemRequired-marker" aria-hidden="true"></div>',
'  <div class="t-Form-itemWrapper">#ITEM_PRE_TEXT#'))
,p_after_element=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#ITEM_POST_TEXT##HELP_TEMPLATE#',
'  </div>',
'  <div class="t-Form-itemAssistance">',
'    #ERROR_TEMPLATE#',
'    <div class="t-Form-itemRequired" aria-hidden="true">#REQUIRED#</div>',
'  </div>',
'  #INLINE_HELP_TEMPLATE#',
'</div>'))
,p_help_link=>'<button class="t-Form-helpButton js-itemHelp" data-itemhelp="#CURRENT_ITEM_ID#" title="#CURRENT_ITEM_HELP_LABEL#" aria-label="#CURRENT_ITEM_HELP_LABEL#" tabindex="-1" type="button"><span class="a-Icon icon-help" aria-hidden="true"></span></button>'
,p_inline_help_text=>'<div class="t-Form-inlineHelp">#CURRENT_ITEM_INLINE_HELP_TEXT#</div>'
,p_error_template=>'<div class="t-Form-error">#ERROR_MESSAGE#</div>'
,p_theme_id=>42
,p_theme_class_id=>4
,p_reference_id=>wwv_imp_util.get_subscription_id(1607675344320152883,2520,'required-floating',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687402331464376385)
,p_theme_id=>42
,p_name=>'INDICATOR_ASTERISK'
,p_static_id=>'indicator-asterisk'
,p_display_name=>'Asterisk'
,p_display_sequence=>10
,p_field_template_id=>wwv_flow_imp.id(108687402181696376385)
,p_css_classes=>'t-Form-fieldContainer--indicatorAsterisk'
,p_group_id=>wwv_flow_imp.id(108687401152200376384)
,p_template_types=>'FIELD'
,p_help_text=>'Displays an asterisk * on required items.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(108687402546494376385)
,p_theme_id=>42
,p_name=>'INDICATOR_LABEL'
,p_static_id=>'indicator-label'
,p_display_name=>'Inline Label'
,p_display_sequence=>20
,p_field_template_id=>wwv_flow_imp.id(108687402181696376385)
,p_css_classes=>'t-Form-fieldContainer--indicatorLabel'
,p_group_id=>wwv_flow_imp.id(108687401152200376384)
,p_template_types=>'FIELD'
,p_help_text=>'Displays "Required" inline.'
);
end;
/
prompt --application/shared_components/user_interface/templates/breadcrumb/breadcrumb
begin
wwv_flow_imp_shared.create_menu_template(
 p_id=>wwv_flow_imp.id(108687404966936376386)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_internal_name=>'BREADCRUMB'
,p_before_first=>'<ul class="t-Breadcrumb #COMPONENT_CSS_CLASSES#">'
,p_current_page_option=>'<li class="t-Breadcrumb-item is-active" aria-current="page"><h1 class="t-Breadcrumb-label">#NAME#</h1></li>'
,p_non_current_page_option=>'<li class="t-Breadcrumb-item"><a href="#LINK#" class="t-Breadcrumb-label">#NAME#</a></li>'
,p_after_last=>'</ul>'
,p_max_levels=>6
,p_start_with_node=>'PARENT_TO_LEAF'
,p_theme_id=>42
,p_theme_class_id=>1
,p_reference_id=>wwv_imp_util.get_subscription_id(4070916542570059325,2560,'breadcrumb',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
end;
/
prompt --application/shared_components/user_interface/templates/popuplov/search_dialog
begin
wwv_flow_imp_shared.create_popup_lov_template(
 p_id=>wwv_flow_imp.id(108687405109679376387)
,p_page_name=>'winlov'
,p_page_title=>'Search Dialog'
,p_static_id=>'search-dialog'
,p_page_html_head=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html lang="&BROWSER_LANGUAGE.">',
'<head>',
'<title>#TITLE#</title>',
'#APEX_CSS#',
'#THEME_CSS#',
'#THEME_STYLE_CSS#',
'#FAVICONS#',
'#APEX_JAVASCRIPT#',
'#THEME_JAVASCRIPT#',
'<meta name="viewport" content="width=device-width,initial-scale=1.0" />',
'</head>'))
,p_page_body_attr=>'class="t-Page t-Page--popupLOV"'
,p_before_field_text=>'<div class="t-PopupLOV-actions t-Form--large">'
,p_filter_width=>'20'
,p_filter_max_width=>'100'
,p_filter_text_attr=>'class="apex-item-text" autofocus'
,p_find_button_text=>'Search'
,p_find_button_attr=>'class="t-Button t-Button--hot t-Button--padLeft"'
,p_close_button_text=>'Close'
,p_close_button_attr=>'class="t-Button u-pullRight"'
,p_next_button_text=>'Next &gt;'
,p_next_button_attr=>'class="t-Button t-PopupLOV-button"'
,p_prev_button_text=>'&lt; Previous'
,p_prev_button_attr=>'class="t-Button t-PopupLOV-button"'
,p_after_field_text=>'</div>'
,p_scrollbars=>'1'
,p_resizable=>'1'
,p_width=>'380'
,p_result_row_x_of_y=>'<div class="t-PopupLOV-pagination">Row(s) #FIRST_ROW# - #LAST_ROW#</div>'
,p_result_rows_per_pg=>100
,p_before_result_set=>'<div class="t-PopupLOV-links">'
,p_theme_id=>42
,p_theme_class_id=>1
,p_reference_id=>wwv_imp_util.get_subscription_id(2885398517835871876,2590,'search-dialog',8842,null,'universal-theme')
,p_translate_this_template=>'N'
,p_after_result_set=>'</div>'
);
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(108686425766547376293)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'15598548157329'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(108686426098079376293)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'15598548157330'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_step_title=>'Global Page'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'D'
,p_page_component_map=>'14'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Demo-App'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(108686452912030376308)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(108687528094811376552)
,p_plug_name=>'Demo-App'
,p_static_id=>'demo-app'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>wwv_flow_imp.id(108686496313342376329)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML',
  'show_line_breaks', 'Y')).to_clob
);
end;
/
prompt --application/pages/page_00007
begin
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
end;
/
prompt --application/pages/page_00010
begin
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
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Wok order report'
,p_alias=>'WOK-ORDER-REPORT'
,p_step_title=>'Wok order report'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(108686452912030376308)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(108787764504771987750)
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
 p_id=>wwv_flow_imp.id(108787765229757987752)
,p_plug_name=>'Wok order report'
,p_static_id=>'wok-order-report'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'N'
,p_plug_template=>wwv_flow_imp.id(108686519945795376341)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'DOY_WORKORDER_TB'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_headings_type=>'COLON_DELMITED_LIST'
,p_prn_page_header=>'Wok order report'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(108787765312055987752)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>108787765312055987752
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108787767597563987793)
,p_db_column_name=>'PRODUCT_NAME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Product Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108787767962347987793)
,p_db_column_name=>'QUANTITY'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Quantity'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108787766702424987792)
,p_db_column_name=>'WO_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Wo ID'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108787767191901987793)
,p_db_column_name=>'WO_NUMBER'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Wo Number'
,p_column_link=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.:10:P10_WORK_ORDER_ID:#WO_ID#'
,p_column_linktext=>'#WO_NUMBER#'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(108787449931032683555)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1087874500'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'WO_ID:WO_NUMBER:PRODUCT_NAME:QUANTITY'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(92514860714360281545)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(108787765229757987752)
,p_button_name=>'Create'
,p_static_id=>'create'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.:10:P10_WORK_ORDER_ID:'
);
end;
/
prompt --application/pages/page_00013
begin
wwv_flow_imp_page.create_page(
 p_id=>13
,p_name=>'VENDOR DETAILS REPORT'
,p_alias=>'VENDOR-DETAILS-REPORT'
,p_step_title=>'VENDOR DETAILS REPORT'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(108686452912030376308)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(108838193155963561200)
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
 p_id=>wwv_flow_imp.id(108838193802536561202)
,p_plug_name=>'VENDOR DETAILS REPORT'
,p_static_id=>'vendor-details-report'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'N'
,p_plug_template=>wwv_flow_imp.id(108686519945795376341)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'DOY_VENDOR_TB'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_headings_type=>'COLON_DELMITED_LIST'
,p_prn_page_header=>'VENDOR DETAILS REPORT'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(108838193956898561202)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>108838193956898561202
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108838194600175561262)
,p_db_column_name=>'VENDOR_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Vendor ID'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108838195430428561263)
,p_db_column_name=>'VENDOR_LOCATION'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Vendor Location'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108838195856548561263)
,p_db_column_name=>'VENDOR_MOB_NUMBER'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Vendor Mob Number'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108838195083320561262)
,p_db_column_name=>'VENDOR_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Vendor Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(108838455637442867458)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1088384557'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'VENDOR_ID:VENDOR_NAME:VENDOR_LOCATION:VENDOR_MOB_NUMBER'
);
end;
/
prompt --application/pages/page_00015
begin
wwv_flow_imp_page.create_page(
 p_id=>15
,p_name=>'VENDOR DETAILS REPORT'
,p_alias=>'VENDOR-DETAILS-REPORT1'
,p_step_title=>'VENDOR DETAILS REPORT'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(108686452912030376308)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(108841342736563927162)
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
 p_id=>wwv_flow_imp.id(108841343497127927163)
,p_plug_name=>'VENDOR DETAILS REPORT'
,p_static_id=>'vendor-details-report'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'N'
,p_plug_template=>wwv_flow_imp.id(108686519945795376341)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'DOY_VENDOR_TB'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_headings_type=>'COLON_DELMITED_LIST'
,p_prn_page_header=>'VENDOR DETAILS REPORT'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(108841343536346927163)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>108841343536346927163
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108841344245528927217)
,p_db_column_name=>'VENDOR_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Vendor ID'
,p_column_link=>'f?p=&APP_ID.:17:&SESSION.::&DEBUG.::P17_VENDOR_ID:#VENDOR_ID#'
,p_column_linktext=>'#VENDOR_ID#'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108841345023639927218)
,p_db_column_name=>'VENDOR_LOCATION'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Vendor Location'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108841345473248927218)
,p_db_column_name=>'VENDOR_MOB_NUMBER'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Vendor Mob Number'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108841344647309927218)
,p_db_column_name=>'VENDOR_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Vendor Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(108841560852764928601)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1088415609'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'VENDOR_ID:VENDOR_NAME:VENDOR_LOCATION:VENDOR_MOB_NUMBER'
);
end;
/
prompt --application/pages/page_00017
begin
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
end;
/
prompt --application/pages/page_00020
begin
wwv_flow_imp_page.create_page(
 p_id=>20
,p_name=>'Vendor Details Report'
,p_alias=>'VENDOR-DETAILS-REPORT2'
,p_step_title=>'Vendor Details Report'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(108686452912030376308)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(108847945688871767194)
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
 p_id=>wwv_flow_imp.id(108847946318731767195)
,p_plug_name=>'Vendor Details Report'
,p_static_id=>'vendor-details-report'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'N'
,p_plug_template=>wwv_flow_imp.id(108686519945795376341)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'DOY_VENDOR_TB'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_headings_type=>'COLON_DELMITED_LIST'
,p_prn_page_header=>'Vendor Details Report'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(108847946452934767195)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>108847946452934767195
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108847947229591767235)
,p_db_column_name=>'VENDOR_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Vendor ID'
,p_column_link=>'f?p=&APP_ID.:22:&SESSION.::&DEBUG.:22:P22_VENDOR_ID:#VENDOR_ID#'
,p_column_linktext=>'#VENDOR_ID#'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108847948033101767236)
,p_db_column_name=>'VENDOR_LOCATION'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Vendor Location'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108847948478935767236)
,p_db_column_name=>'VENDOR_MOB_NUMBER'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Vendor Mob Number'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(108847947645144767236)
,p_db_column_name=>'VENDOR_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Vendor Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(108847616419909073815)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1088476165'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'VENDOR_ID:VENDOR_NAME:VENDOR_LOCATION:VENDOR_MOB_NUMBER'
);
end;
/
prompt --application/pages/page_00022
begin
wwv_flow_imp_page.create_page(
 p_id=>22
,p_name=>'Vendor form'
,p_alias=>'VENDOR-FORM'
,p_step_title=>'Vendor form'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(108686452912030376308)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(108848031624182776042)
,p_plug_name=>'Vendor form'
,p_static_id=>'vendor-form'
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
 p_id=>wwv_flow_imp.id(108848034859748776045)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(108848031624182776042)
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
 p_id=>wwv_flow_imp.id(108848036241129776045)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(108848031624182776042)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P22_VENDOR_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(108848035467534776045)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(108848031624182776042)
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
,p_button_condition=>'P22_VENDOR_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(108848035834635776045)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(108848031624182776042)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P22_VENDOR_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(108848036537168776046)
,p_branch_name=>'Go To Page 20'
,p_branch_action=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(108848032038466776042)
,p_name=>'P22_VENDOR_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(108848031624182776042)
,p_item_source_plug_id=>wwv_flow_imp.id(108848031624182776042)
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
 p_id=>wwv_flow_imp.id(108848032815028776043)
,p_name=>'P22_VENDOR_LOCATION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(108848031624182776042)
,p_item_source_plug_id=>wwv_flow_imp.id(108848031624182776042)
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
 p_id=>wwv_flow_imp.id(108848033247703776043)
,p_name=>'P22_VENDOR_MOB_NUMBER'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(108848031624182776042)
,p_item_source_plug_id=>wwv_flow_imp.id(108848031624182776042)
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
 p_id=>wwv_flow_imp.id(108848032415318776043)
,p_name=>'P22_VENDOR_NAME'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(108848031624182776042)
,p_item_source_plug_id=>wwv_flow_imp.id(108848031624182776042)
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
 p_id=>wwv_flow_imp.id(108848037034201776046)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(108848031624182776042)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Vendor form'
,p_static_id=>'initialize-form-vendor-form'
,p_internal_uid=>108848037034201776046
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(108848037469466776047)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(108848031624182776042)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Vendor form'
,p_static_id=>'process-form-vendor-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'dml_plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'BEGIN',
    'DOY_CUST_DEMO_PKG.DOY_VENDOR_DETAILS(',
    'LV_VENDOR_ID =>:P22_VENDOR_ID,',
    'LV_VENDOR_NAME =>:P22_VENDOR_NAME,',
    'LV_VENDOR_LOCATION =>:P22_VENDOR_LOCATION,',
    'LV_VENDOR_MOB_NUM =>:P22_VENDOR_MOB_NUMBER,',
    'LV_VENDOR_DML_FLG =>''U''',
    ');',
    'EXCEPTION',
    'WHEN OTHERS THEN',
    'RAISE_APPLICATION_ERROR(-20006,DBMS_UTILITY.FORMAT_ERROR_BACKTRACE||''-''||SQLERRM);',
    '',
    'END;')),
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'target_type', 'PLSQL_CODE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(108848035834635776045)
,p_internal_uid=>108848037469466776047
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Demo-App - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(108686437729404376300)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(108687521072040376545)
,p_plug_name=>'Demo-App'
,p_static_id=>'demo-app'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'N'
,p_plug_template=>wwv_flow_imp.id(108686524526478376343)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_headings_type=>'COLON_DELMITED_LIST'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(108687522755560376547)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(108687521072040376545)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(108687403324028376385)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(108687521995467376547)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(108687521072040376545)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>wwv_flow_imp.id(108687400557888376383)
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(108687522379042376547)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(108687521072040376545)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>wwv_flow_imp.id(108687400557888376383)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(108687521519270376546)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(108687521072040376545)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>wwv_flow_imp.id(108687400557888376383)
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'send_on_page_submit', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(108687526848813376550)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>108687526848813376550
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(108687526494180376550)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>108687526494180376550
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(108687523000420376548)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>108687523000420376548
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(108687524025676376548)
,p_page_process_id=>wwv_flow_imp.id(108687523000420376548)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(108687524599814376549)
,p_page_process_id=>wwv_flow_imp.id(108687523000420376548)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(108687523591072376548)
,p_page_process_id=>wwv_flow_imp.id(108687523000420376548)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(108687524937561376549)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>108687524937561376549
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(108687525903724376550)
,p_page_process_id=>wwv_flow_imp.id(108687524937561376549)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(108687525418113376549)
,p_page_process_id=>wwv_flow_imp.id(108687524937561376549)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
);
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
