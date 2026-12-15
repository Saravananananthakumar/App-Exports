prompt --application/pages/page_00001
begin
--   Manifest
--     PAGE: 00001
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>24127997345443852773
,p_default_application_id=>53567
,p_default_id_offset=>0
,p_default_owner=>'WKSP_SARAVANA'
);
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Git Automation'
,p_reload_on_submit=>'A'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'13'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24384851644672493451)
,p_plug_name=>'Git Automation'
,p_static_id=>'git-automation'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24384870216711496802)
,p_button_sequence=>10
,p_button_name=>'New'
,p_static_id=>'new'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'New'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(24384870613020496806)
,p_branch_action=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24384870121040496801)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'New'
,p_static_id=>'new'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  c_api    CONSTANT VARCHAR2(200) := ''https://api.github.com/repos/Saravananananthakumar/App-Exports'';',
'  c_branch CONSTANT VARCHAR2(100) := ''main'';',
'',
'  l_token      VARCHAR2(400);',
'  l_app_id     NUMBER := :APP_ID;',
'  l_files      apex_t_export_files;',
'  l_values     apex_json.t_values;',
'  l_resp       CLOB;',
'  l_head_sha   VARCHAR2(64);',
'  l_base_tree  VARCHAR2(64);',
'  l_tree_sha   VARCHAR2(64);',
'  l_commit_sha VARCHAR2(64);',
'  TYPE t_shas IS TABLE OF VARCHAR2(64) INDEX BY PLS_INTEGER;',
'  l_blob_shas  t_shas;',
'',
'  FUNCTION gh(p_method VARCHAR2, p_path VARCHAR2, p_body CLOB DEFAULT NULL) RETURN CLOB IS',
'    l CLOB;',
'  BEGIN',
'    apex_web_service.set_request_headers(',
'      p_name_01 => ''Authorization'',        p_value_01 => ''Bearer '' || l_token,',
'      p_name_02 => ''Accept'',               p_value_02 => ''application/vnd.github+json'',',
'      p_name_03 => ''User-Agent'',           p_value_03 => ''apex-export'',',
'      p_name_04 => ''Content-Type'',         p_value_04 => ''application/json'',',
'      p_name_05 => ''X-GitHub-Api-Version'', p_value_05 => ''2022-11-28'',',
'      p_reset   => TRUE);',
'',
'    l := apex_web_service.make_rest_request(',
'           p_url         => c_api || p_path,',
'           p_http_method => p_method,',
'           p_body        => p_body);',
'',
'    IF apex_web_service.g_status_code NOT BETWEEN 200 AND 299 THEN',
'      raise_application_error(-20001, p_method || '' '' || p_path || '' -> HTTP ''',
'        || apex_web_service.g_status_code || '': '' || dbms_lob.substr(l, 1000, 1));',
'    END IF;',
'    RETURN l;',
'  END gh;',
'',
'  FUNCTION sha_of(p_json CLOB, p_path VARCHAR2) RETURN VARCHAR2 IS',
'  BEGIN',
'    apex_json.parse(l_values, p_json);',
'    RETURN apex_json.get_varchar2(p_path => p_path, p_values => l_values);',
'  END sha_of;',
'',
'  FUNCTION json_out RETURN CLOB IS',
'    l CLOB;',
'  BEGIN',
'    l := apex_json.get_clob_output;',
'    apex_json.free_output;',
'    RETURN l;',
'  END json_out;',
'',
'BEGIN',
'  -- 0. Read the token from the table (never part of the app export)',
'  SELECT value INTO l_token FROM app_secrets WHERE name = ''GITHUB_TOKEN'';',
'',
'  -- 1. Export the application as split files',
'  l_files := apex_export.get_application(',
'               p_application_id => l_app_id,',
'               p_split          => TRUE);',
'',
'  -- 2. Latest commit on the branch (create a first commit if the repo is empty)',
'  BEGIN',
'    l_head_sha := sha_of(gh(''GET'', ''/git/ref/heads/'' || c_branch), ''object.sha'');',
'  EXCEPTION',
'    WHEN OTHERS THEN',
'      IF SQLERRM LIKE ''%HTTP 409%'' THEN',
'        apex_json.initialize_clob_output;',
'        apex_json.open_object;',
'        apex_json.write(''message'', ''Initial commit'');',
'        apex_json.write(''content'', ''IyBBcHAtRXhwb3J0cwo='');  -- "# App-Exports"',
'        apex_json.close_object;',
'        l_resp := gh(''PUT'', ''/contents/README.md'', json_out);',
'        l_head_sha := sha_of(gh(''GET'', ''/git/ref/heads/'' || c_branch), ''object.sha'');',
'      ELSE',
'        RAISE;',
'      END IF;',
'  END;',
'  l_base_tree := sha_of(gh(''GET'', ''/git/commits/'' || l_head_sha), ''tree.sha'');',
'',
'  -- 3. Upload each file as a blob',
'  FOR i IN 1 .. l_files.COUNT LOOP',
'    apex_json.initialize_clob_output;',
'    apex_json.open_object;',
'    apex_json.write(''content'',  l_files(i).contents);',
'    apex_json.write(''encoding'', ''utf-8'');',
'    apex_json.close_object;',
'    l_blob_shas(i) := sha_of(gh(''POST'', ''/git/blobs'', json_out), ''sha'');',
'  END LOOP;',
'',
'  -- 4. Build a new tree on top of the current one',
'  apex_json.initialize_clob_output;',
'  apex_json.open_object;',
'  apex_json.write(''base_tree'', l_base_tree);',
'  apex_json.open_array(''tree'');',
'  FOR i IN 1 .. l_files.COUNT LOOP',
'    apex_json.open_object;',
'    apex_json.write(''path'', l_files(i).name);',
'    apex_json.write(''mode'', ''100644'');',
'    apex_json.write(''type'', ''blob'');',
'    apex_json.write(''sha'',  l_blob_shas(i));',
'    apex_json.close_object;',
'  END LOOP;',
'  apex_json.close_array;',
'  apex_json.close_object;',
'  l_tree_sha := sha_of(gh(''POST'', ''/git/trees'', json_out), ''sha'');',
'',
'  -- 5. Create the commit',
'  apex_json.initialize_clob_output;',
'  apex_json.open_object;',
'  apex_json.write(''message'', ''APEX export f'' || l_app_id || '' by '' || :APP_USER',
'                             || '' at '' || TO_CHAR(SYSTIMESTAMP, ''YYYY-MM-DD HH24:MI:SS TZH:TZM''));',
'  apex_json.write(''tree'', l_tree_sha);',
'  apex_json.open_array(''parents'');',
'  apex_json.write(l_head_sha);',
'  apex_json.close_array;',
'  apex_json.close_object;',
'  l_commit_sha := sha_of(gh(''POST'', ''/git/commits'', json_out), ''sha'');',
'',
'  -- 6. Move the branch to the new commit',
'  apex_json.initialize_clob_output;',
'  apex_json.open_object;',
'  apex_json.write(''sha'',   l_commit_sha);',
'  apex_json.write(''force'', FALSE);',
'  apex_json.close_object;',
'  l_resp := gh(''PATCH'', ''/git/refs/heads/'' || c_branch, json_out);',
'',
'  apex_application.g_print_success_message :=',
'    ''Pushed f'' || l_app_id || '' ('' || l_files.COUNT || '' files) to GitHub, commit ''',
'    || SUBSTR(l_commit_sha, 1, 7);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_type=>'NEVER'
,p_internal_uid=>24384870121040496801
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24384870476657496804)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'New'
,p_static_id=>'new_1'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  c_api    CONSTANT VARCHAR2(200) := ''https://api.github.com/repos/Saravananananthakumar/App-Exports'';',
'  c_branch CONSTANT VARCHAR2(100) := ''main'';',
'',
'  l_token      VARCHAR2(400);',
'  l_app_id     NUMBER := :APP_ID;',
'  l_files      apex_t_export_files;',
'  l_values     apex_json.t_values;',
'  l_resp       CLOB;',
'  l_head_sha   VARCHAR2(64);',
'  l_base_tree  VARCHAR2(64);',
'  l_tree_sha   VARCHAR2(64);',
'  l_commit_sha VARCHAR2(64);',
'  TYPE t_shas IS TABLE OF VARCHAR2(64) INDEX BY PLS_INTEGER;',
'  l_blob_shas  t_shas;',
'',
'  FUNCTION gh(p_method VARCHAR2, p_path VARCHAR2, p_body CLOB DEFAULT NULL) RETURN CLOB IS',
'    l CLOB;',
'  BEGIN',
'    apex_web_service.set_request_headers(',
'      p_name_01 => ''Authorization'',        p_value_01 => ''Bearer '' || l_token,',
'      p_name_02 => ''Accept'',               p_value_02 => ''application/vnd.github+json'',',
'      p_name_03 => ''User-Agent'',           p_value_03 => ''apex-export'',',
'      p_name_04 => ''Content-Type'',         p_value_04 => ''application/json'',',
'      p_name_05 => ''X-GitHub-Api-Version'', p_value_05 => ''2022-11-28'',',
'      p_reset   => TRUE);',
'',
'    l := apex_web_service.make_rest_request(',
'           p_url         => c_api || p_path,',
'           p_http_method => p_method,',
'           p_body        => p_body);',
'',
'    IF apex_web_service.g_status_code NOT BETWEEN 200 AND 299 THEN',
'      raise_application_error(-20001, p_method || '' '' || p_path || '' -> HTTP ''',
'        || apex_web_service.g_status_code || '': '' || dbms_lob.substr(l, 1000, 1));',
'    END IF;',
'    RETURN l;',
'  END gh;',
'',
'  FUNCTION sha_of(p_json CLOB, p_path VARCHAR2) RETURN VARCHAR2 IS',
'  BEGIN',
'    apex_json.parse(l_values, p_json);',
'    RETURN apex_json.get_varchar2(p_path => p_path, p_values => l_values);',
'  END sha_of;',
'',
'  FUNCTION json_out RETURN CLOB IS',
'    l CLOB;',
'  BEGIN',
'    l := apex_json.get_clob_output;',
'    apex_json.free_output;',
'    RETURN l;',
'  END json_out;',
'',
'BEGIN',
'  -- 0. Read the token from the table (never part of the app export)',
'  SELECT value INTO l_token FROM app_secrets WHERE name = ''GITHUB_TOKEN'';',
'',
'  -- 1. Export the application as split files',
'  l_files := apex_export.get_application(',
'               p_application_id => l_app_id,',
'               p_split          => TRUE);',
'',
'  -- 2. Latest commit on the branch (create a first commit if the repo is empty)',
'  BEGIN',
'    l_head_sha := sha_of(gh(''GET'', ''/git/ref/heads/'' || c_branch), ''object.sha'');',
'  EXCEPTION',
'    WHEN OTHERS THEN',
'      IF SQLERRM LIKE ''%HTTP 409%'' THEN',
'        apex_json.initialize_clob_output;',
'        apex_json.open_object;',
'        apex_json.write(''message'', ''Initial commit'');',
'        apex_json.write(''content'', ''IyBBcHAtRXhwb3J0cwo='');  -- "# App-Exports"',
'        apex_json.close_object;',
'        l_resp := gh(''PUT'', ''/contents/README.md'', json_out);',
'        l_head_sha := sha_of(gh(''GET'', ''/git/ref/heads/'' || c_branch), ''object.sha'');',
'      ELSE',
'        RAISE;',
'      END IF;',
'  END;',
'  l_base_tree := sha_of(gh(''GET'', ''/git/commits/'' || l_head_sha), ''tree.sha'');',
'',
'  -- 3. Upload each file as a blob',
'  FOR i IN 1 .. l_files.COUNT LOOP',
'    apex_json.initialize_clob_output;',
'    apex_json.open_object;',
'    apex_json.write(''content'',  l_files(i).contents);',
'    apex_json.write(''encoding'', ''utf-8'');',
'    apex_json.close_object;',
'    l_blob_shas(i) := sha_of(gh(''POST'', ''/git/blobs'', json_out), ''sha'');',
'  END LOOP;',
'',
'  -- 4. Build a new tree on top of the current one',
'  apex_json.initialize_clob_output;',
'  apex_json.open_object;',
'  apex_json.write(''base_tree'', l_base_tree);',
'  apex_json.open_array(''tree'');',
'  FOR i IN 1 .. l_files.COUNT LOOP',
'    apex_json.open_object;',
'    apex_json.write(''path'', l_files(i).name);',
'    apex_json.write(''mode'', ''100644'');',
'    apex_json.write(''type'', ''blob'');',
'    apex_json.write(''sha'',  l_blob_shas(i));',
'    apex_json.close_object;',
'  END LOOP;',
'  apex_json.close_array;',
'  apex_json.close_object;',
'  l_tree_sha := sha_of(gh(''POST'', ''/git/trees'', json_out), ''sha'');',
'',
'  -- 5. Create the commit',
'  apex_json.initialize_clob_output;',
'  apex_json.open_object;',
'  apex_json.write(''message'', ''APEX export f'' || l_app_id || '' by '' || :APP_USER',
'                             || '' at '' || TO_CHAR(SYSTIMESTAMP, ''YYYY-MM-DD HH24:MI:SS TZH:TZM''));',
'  apex_json.write(''tree'', l_tree_sha);',
'  apex_json.open_array(''parents'');',
'  apex_json.write(l_head_sha);',
'  apex_json.close_array;',
'  apex_json.close_object;',
'  l_commit_sha := sha_of(gh(''POST'', ''/git/commits'', json_out), ''sha'');',
'',
'  -- 6. Move the branch to the new commit',
'  apex_json.initialize_clob_output;',
'  apex_json.open_object;',
'  apex_json.write(''sha'',   l_commit_sha);',
'  apex_json.write(''force'', FALSE);',
'  apex_json.close_object;',
'  l_resp := gh(''PATCH'', ''/git/refs/heads/'' || c_branch, json_out);',
'',
'  apex_application.g_print_success_message :=',
'    ''Pushed f'' || l_app_id || '' ('' || l_files.COUNT || '' files) to GitHub, commit ''',
'    || SUBSTR(l_commit_sha, 1, 7);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_type=>'NEVER'
,p_internal_uid=>24384870476657496804
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24384870553083496805)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'New'
,p_static_id=>'new_1_1'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  c_api    CONSTANT VARCHAR2(200) := ''https://api.github.com/repos/Saravananananthakumar/App-Exports'';',
'  c_branch CONSTANT VARCHAR2(100) := ''main'';',
'',
'  l_token      VARCHAR2(400);',
'  l_app_id     NUMBER := :APP_ID;',
'  l_files      apex_t_export_files;',
'  l_full       apex_t_export_files;',
'  l_values     apex_json.t_values;',
'  l_resp       CLOB;',
'  l_head_sha   VARCHAR2(64);',
'  l_base_tree  VARCHAR2(64);',
'  l_tree_sha   VARCHAR2(64);',
'  l_commit_sha VARCHAR2(64);',
'  TYPE t_shas IS TABLE OF VARCHAR2(64) INDEX BY PLS_INTEGER;',
'  l_blob_shas  t_shas;',
'',
'  -- Calls the GitHub API and raises an error on any non-2xx response',
'  FUNCTION gh(p_method VARCHAR2, p_path VARCHAR2, p_body CLOB DEFAULT NULL) RETURN CLOB IS',
'    l CLOB;',
'  BEGIN',
'    apex_web_service.set_request_headers(',
'      p_name_01 => ''Authorization'',        p_value_01 => ''Bearer '' || l_token,',
'      p_name_02 => ''Accept'',               p_value_02 => ''application/vnd.github+json'',',
'      p_name_03 => ''User-Agent'',           p_value_03 => ''apex-export'',',
'      p_name_04 => ''Content-Type'',         p_value_04 => ''application/json'',',
'      p_name_05 => ''X-GitHub-Api-Version'', p_value_05 => ''2022-11-28'',',
'      p_reset   => TRUE);',
'',
'    l := apex_web_service.make_rest_request(',
'           p_url         => c_api || p_path,',
'           p_http_method => p_method,',
'           p_body        => p_body);',
'',
'    IF apex_web_service.g_status_code NOT BETWEEN 200 AND 299 THEN',
'      raise_application_error(-20001, p_method || '' '' || p_path || '' -> HTTP ''',
'        || apex_web_service.g_status_code || '': '' || dbms_lob.substr(l, 1000, 1));',
'    END IF;',
'    RETURN l;',
'  END gh;',
'',
'  -- Reads one value from a JSON response',
'  FUNCTION sha_of(p_json CLOB, p_path VARCHAR2) RETURN VARCHAR2 IS',
'  BEGIN',
'    apex_json.parse(l_values, p_json);',
'    RETURN apex_json.get_varchar2(p_path => p_path, p_values => l_values);',
'  END sha_of;',
'',
'  -- Returns the JSON built so far and frees the buffer',
'  FUNCTION json_out RETURN CLOB IS',
'    l CLOB;',
'  BEGIN',
'    l := apex_json.get_clob_output;',
'    apex_json.free_output;',
'    RETURN l;',
'  END json_out;',
'',
'BEGIN',
'  -- 0. Read the token from the table (never part of the app export)',
'  SELECT value INTO l_token FROM app_secrets WHERE name = ''GITHUB_TOKEN'';',
'',
'  -- 1. Export the application',
'  --    a) split files -> f<app_id>/...   (one file per component, good for diffs)',
'  l_files := apex_export.get_application(',
'               p_application_id => l_app_id,',
'               p_split          => TRUE);',
'',
'  --    b) one full file -> f<app_id>.sql (import this in App Builder)',
'  l_full := apex_export.get_application(',
'              p_application_id => l_app_id,',
'              p_split          => FALSE);',
'  FOR i IN 1 .. l_full.COUNT LOOP',
'    l_files.EXTEND;',
'    l_files(l_files.COUNT) := l_full(i);',
'  END LOOP;',
'',
'  -- 2. Latest commit on the branch (create a first commit if the repo is empty)',
'  BEGIN',
'    l_head_sha := sha_of(gh(''GET'', ''/git/ref/heads/'' || c_branch), ''object.sha'');',
'  EXCEPTION',
'    WHEN OTHERS THEN',
'      IF SQLERRM LIKE ''%HTTP 409%'' THEN',
'        apex_json.initialize_clob_output;',
'        apex_json.open_object;',
'        apex_json.write(''message'', ''Initial commit'');',
'        apex_json.write(''content'', ''IyBBcHAtRXhwb3J0cwo='');  -- "# App-Exports"',
'        apex_json.close_object;',
'        l_resp := gh(''PUT'', ''/contents/README.md'', json_out);',
'        l_head_sha := sha_of(gh(''GET'', ''/git/ref/heads/'' || c_branch), ''object.sha'');',
'      ELSE',
'        RAISE;',
'      END IF;',
'  END;',
'  l_base_tree := sha_of(gh(''GET'', ''/git/commits/'' || l_head_sha), ''tree.sha'');',
'',
'  -- 3. Upload each file as a blob',
'  FOR i IN 1 .. l_files.COUNT LOOP',
'    apex_json.initialize_clob_output;',
'    apex_json.open_object;',
'    apex_json.write(''content'',  l_files(i).contents);',
'    apex_json.write(''encoding'', ''utf-8'');',
'    apex_json.close_object;',
'    l_blob_shas(i) := sha_of(gh(''POST'', ''/git/blobs'', json_out), ''sha'');',
'  END LOOP;',
'',
'  -- 4. Build a new tree on top of the current one',
'  apex_json.initialize_clob_output;',
'  apex_json.open_object;',
'  apex_json.write(''base_tree'', l_base_tree);',
'  apex_json.open_array(''tree'');',
'  FOR i IN 1 .. l_files.COUNT LOOP',
'    apex_json.open_object;',
'    apex_json.write(''path'', l_files(i).name);',
'    apex_json.write(''mode'', ''100644'');',
'    apex_json.write(''type'', ''blob'');',
'    apex_json.write(''sha'',  l_blob_shas(i));',
'    apex_json.close_object;',
'  END LOOP;',
'  apex_json.close_array;',
'  apex_json.close_object;',
'  l_tree_sha := sha_of(gh(''POST'', ''/git/trees'', json_out), ''sha'');',
'',
'  -- 5. Create the commit',
'  apex_json.initialize_clob_output;',
'  apex_json.open_object;',
'  apex_json.write(''message'', ''APEX export f'' || l_app_id || '' by '' || :APP_USER',
'                             || '' at '' || TO_CHAR(SYSTIMESTAMP, ''YYYY-MM-DD HH24:MI:SS TZH:TZM''));',
'  apex_json.write(''tree'', l_tree_sha);',
'  apex_json.open_array(''parents'');',
'  apex_json.write(l_head_sha);',
'  apex_json.close_array;',
'  apex_json.close_object;',
'  l_commit_sha := sha_of(gh(''POST'', ''/git/commits'', json_out), ''sha'');',
'',
'  -- 6. Move the branch to the new commit',
'  apex_json.initialize_clob_output;',
'  apex_json.open_object;',
'  apex_json.write(''sha'',   l_commit_sha);',
'  apex_json.write(''force'', FALSE);',
'  apex_json.close_object;',
'  l_resp := gh(''PATCH'', ''/git/refs/heads/'' || c_branch, json_out);',
'',
'  apex_application.g_print_success_message :=',
'    ''Pushed f'' || l_app_id || '' ('' || l_files.COUNT || '' files) to GitHub, commit ''',
'    || SUBSTR(l_commit_sha, 1, 7);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(24384870216711496802)
,p_internal_uid=>24384870553083496805
);
wwv_flow_imp.component_end;
end;
/
