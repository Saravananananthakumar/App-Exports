prompt --application/shared_components/user_interface/themes
begin
--   Manifest
--     THEME: 42
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>24127997345443852773
,p_default_application_id=>227180
,p_default_id_offset=>0
,p_default_owner=>'WKSP_SARAVANA'
);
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
wwv_flow_imp.component_end;
end;
/
