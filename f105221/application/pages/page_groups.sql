prompt --application/pages/page_groups
begin
--   Manifest
--     PAGE GROUPS: 105221
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>24127997345443852773
,p_default_application_id=>105221
,p_default_id_offset=>24429899246164863201
,p_default_owner=>'WKSP_SARAVANA'
);
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(48814743071219356594)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
wwv_flow_imp.component_end;
end;
/
