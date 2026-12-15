\set ON_ERROR_STOP on
--
-- PostgreSQL database dump
--


-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

--
-- Name: e_t_asset_group e_t_asset_group_e_name_key; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_asset_group
    ADD CONSTRAINT e_t_asset_group_e_name_key UNIQUE (e_name);


--
-- Name: e_t_asset_group e_t_asset_group_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_asset_group
    ADD CONSTRAINT e_t_asset_group_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_asset_group_rel e_t_asset_group_rel_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_asset_group_rel
    ADD CONSTRAINT e_t_asset_group_rel_pkey PRIMARY KEY (e_asset_fid, e_asset_group_fid);


--
-- Name: e_t_asset e_t_asset_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_asset
    ADD CONSTRAINT e_t_asset_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_asset_tag_battery e_t_asset_tag_battery_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_asset_tag_battery
    ADD CONSTRAINT e_t_asset_tag_battery_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_building e_t_building_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_building
    ADD CONSTRAINT e_t_building_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_event_history e_t_event_history_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_event_history
    ADD CONSTRAINT e_t_event_history_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_event_rule_param e_t_event_rule_param_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_event_rule_param
    ADD CONSTRAINT e_t_event_rule_param_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_event_rule e_t_event_rule_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_event_rule
    ADD CONSTRAINT e_t_event_rule_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_file e_t_file_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_file
    ADD CONSTRAINT e_t_file_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_keyvalue e_t_keyvalue_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_keyvalue
    ADD CONSTRAINT e_t_keyvalue_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_location_beacon e_t_location_beacon_e_identifier_key; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_location_beacon
    ADD CONSTRAINT e_t_location_beacon_e_identifier_key UNIQUE (e_identifier);


--
-- Name: e_t_location_beacon e_t_location_beacon_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_location_beacon
    ADD CONSTRAINT e_t_location_beacon_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_mailbox e_t_mailbox_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_mailbox
    ADD CONSTRAINT e_t_mailbox_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_map e_t_map_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_map
    ADD CONSTRAINT e_t_map_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_master_node e_t_master_node_e_unique_key; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_master_node
    ADD CONSTRAINT e_t_master_node_e_unique_key UNIQUE (e_unique);


--
-- Name: e_t_master_node e_t_master_node_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_master_node
    ADD CONSTRAINT e_t_master_node_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_model_info e_t_model_info_e_model_id_e_model_version_key; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_model_info
    ADD CONSTRAINT e_t_model_info_e_model_id_e_model_version_key UNIQUE (e_model_id, e_model_version);


--
-- Name: e_t_model_info e_t_model_info_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_model_info
    ADD CONSTRAINT e_t_model_info_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_model e_t_model_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_model
    ADD CONSTRAINT e_t_model_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_notification_category e_t_notification_category_e_name_key; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_notification_category
    ADD CONSTRAINT e_t_notification_category_e_name_key UNIQUE (e_name);


--
-- Name: e_t_notification_category e_t_notification_category_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_notification_category
    ADD CONSTRAINT e_t_notification_category_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_notification_recipient e_t_notification_recipient_e_name_key; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_notification_recipient
    ADD CONSTRAINT e_t_notification_recipient_e_name_key UNIQUE (e_name);


--
-- Name: e_t_notification_recipient e_t_notification_recipient_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_notification_recipient
    ADD CONSTRAINT e_t_notification_recipient_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_process_state_history e_t_process_state_history_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_process_state_history
    ADD CONSTRAINT e_t_process_state_history_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_process_state_val e_t_process_state_val_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_process_state_val
    ADD CONSTRAINT e_t_process_state_val_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_role e_t_role_e_id_key; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_role
    ADD CONSTRAINT e_t_role_e_id_key UNIQUE (e_id);


--
-- Name: e_t_role e_t_role_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_role
    ADD CONSTRAINT e_t_role_pkey PRIMARY KEY (e_name);


--
-- Name: e_t_sensor_data e_t_sensor_data_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_sensor_data
    ADD CONSTRAINT e_t_sensor_data_pkey PRIMARY KEY (e_sensor_history_fid, e_type, e_value);


--
-- Name: e_t_sensor_history e_t_sensor_history_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_sensor_history
    ADD CONSTRAINT e_t_sensor_history_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tableau e_t_tableau_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tableau
    ADD CONSTRAINT e_t_tableau_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_attribute e_t_tag_attribute_e_key_e_tag_fid_key; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_attribute
    ADD CONSTRAINT e_t_tag_attribute_e_key_e_tag_fid_key UNIQUE (e_key, e_tag_fid);


--
-- Name: e_t_tag_attribute e_t_tag_attribute_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_attribute
    ADD CONSTRAINT e_t_tag_attribute_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_battery e_t_tag_battery_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_battery
    ADD CONSTRAINT e_t_tag_battery_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_cmd_history e_t_tag_cmd_history_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_cmd_history
    ADD CONSTRAINT e_t_tag_cmd_history_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_cmd_queue e_t_tag_cmd_queue_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_cmd_queue
    ADD CONSTRAINT e_t_tag_cmd_queue_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_cmd_set e_t_tag_cmd_set_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_cmd_set
    ADD CONSTRAINT e_t_tag_cmd_set_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_command e_t_tag_command_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_command
    ADD CONSTRAINT e_t_tag_command_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_config_dump e_t_tag_config_dump_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_config_dump
    ADD CONSTRAINT e_t_tag_config_dump_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_configuration e_t_tag_configuration_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_configuration
    ADD CONSTRAINT e_t_tag_configuration_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_edp_data e_t_tag_edp_data_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_edp_data
    ADD CONSTRAINT e_t_tag_edp_data_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_edp_msg e_t_tag_edp_msg_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_edp_msg
    ADD CONSTRAINT e_t_tag_edp_msg_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_group e_t_tag_group_e_name_key; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_group
    ADD CONSTRAINT e_t_tag_group_e_name_key UNIQUE (e_name);


--
-- Name: e_t_tag_group e_t_tag_group_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_group
    ADD CONSTRAINT e_t_tag_group_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_group_rel e_t_tag_group_rel_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_group_rel
    ADD CONSTRAINT e_t_tag_group_rel_pkey PRIMARY KEY (e_tag_fid, e_tag_group_fid);


--
-- Name: e_t_tag_menu_item e_t_tag_menu_item_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_menu_item
    ADD CONSTRAINT e_t_tag_menu_item_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_menu e_t_tag_menu_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_menu
    ADD CONSTRAINT e_t_tag_menu_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_msg_history e_t_tag_msg_history_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_msg_history
    ADD CONSTRAINT e_t_tag_msg_history_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_network_settings e_t_tag_network_settings_e_unique_key; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_network_settings
    ADD CONSTRAINT e_t_tag_network_settings_e_unique_key UNIQUE (e_unique);


--
-- Name: e_t_tag_network_settings e_t_tag_network_settings_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_network_settings
    ADD CONSTRAINT e_t_tag_network_settings_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag e_t_tag_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag
    ADD CONSTRAINT e_t_tag_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_position e_t_tag_position_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_position
    ADD CONSTRAINT e_t_tag_position_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_process_state e_t_tag_process_state_e_process_name_e_tag_fid_key; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_process_state
    ADD CONSTRAINT e_t_tag_process_state_e_process_name_e_tag_fid_key UNIQUE (e_process_name, e_tag_fid);


--
-- Name: e_t_tag_process_state e_t_tag_process_state_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_process_state
    ADD CONSTRAINT e_t_tag_process_state_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_route e_t_tag_route_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_route
    ADD CONSTRAINT e_t_tag_route_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_tag_status e_t_tag_status_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_status
    ADD CONSTRAINT e_t_tag_status_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_user e_t_user_e_name_key; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_user
    ADD CONSTRAINT e_t_user_e_name_key UNIQUE (e_name);


--
-- Name: e_t_user e_t_user_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_user
    ADD CONSTRAINT e_t_user_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_zone e_t_zone_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_zone
    ADD CONSTRAINT e_t_zone_pkey PRIMARY KEY (e_id);


--
-- Name: e_t_zone_point e_t_zone_point_pkey; Type: CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_zone_point
    ADD CONSTRAINT e_t_zone_point_pkey PRIMARY KEY (e_id);


--
-- Name: asset_group_checkpoint_telemetry asset_group_checkpoint_telemetry_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_checkpoint_telemetry
    ADD CONSTRAINT asset_group_checkpoint_telemetry_pk PRIMARY KEY (asset_group_checkpoint_id, asset_id, type);


--
-- Name: asset_group_checkpoints asset_group_checkpoints_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_checkpoints
    ADD CONSTRAINT asset_group_checkpoints_pk PRIMARY KEY (id);


--
-- Name: asset_group_notes asset_group_notes_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_notes
    ADD CONSTRAINT asset_group_notes_pk PRIMARY KEY (id);


--
-- Name: asset_groups_to_assets asset_groups_assets_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_groups_to_assets
    ADD CONSTRAINT asset_groups_assets_pk PRIMARY KEY (asset_type_id, asset_id);


--
-- Name: asset_groups_to_users asset_groups_users_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_groups_to_users
    ADD CONSTRAINT asset_groups_users_pk PRIMARY KEY (asset_type_id, user_id);


--
-- Name: asset_locations asset_location_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_locations
    ADD CONSTRAINT asset_location_pk PRIMARY KEY (asset_id, entered_zone_at);


--
-- Name: asset_room_caregivers asset_room_caregivers_pkey; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_room_caregivers
    ADD CONSTRAINT asset_room_caregivers_pkey PRIMARY KEY (id);


--
-- Name: asset_room_caregivers asset_room_caregivers_room_asset_id_key; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_room_caregivers
    ADD CONSTRAINT asset_room_caregivers_room_asset_id_key UNIQUE (room_asset_id);


--
-- Name: asset_room_statuses asset_room_statuses_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_room_statuses
    ADD CONSTRAINT asset_room_statuses_pk PRIMARY KEY (id);


--
-- Name: asset_status_sets asset_status_sets_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_status_sets
    ADD CONSTRAINT asset_status_sets_pk PRIMARY KEY (id);


--
-- Name: asset_status_sets_to_asset_statuses asset_status_sets_to_asset_statuses_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_status_sets_to_asset_statuses
    ADD CONSTRAINT asset_status_sets_to_asset_statuses_pk PRIMARY KEY (asset_status_set_id, asset_status_id);


--
-- Name: asset_status_sets_to_asset_types asset_status_sets_to_asset_types_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_status_sets_to_asset_types
    ADD CONSTRAINT asset_status_sets_to_asset_types_pk PRIMARY KEY (asset_status_set_id, asset_type_id);


--
-- Name: asset_status_times asset_status_times_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_status_times
    ADD CONSTRAINT asset_status_times_pk PRIMARY KEY (id);


--
-- Name: asset_statuses asset_statuses_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_statuses
    ADD CONSTRAINT asset_statuses_pk PRIMARY KEY (id);


--
-- Name: asset_statuses asset_statuses_special_key; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_statuses
    ADD CONSTRAINT asset_statuses_special_key UNIQUE (special);


--
-- Name: asset_status_sets_to_asset_types asset_type_id_unique; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_status_sets_to_asset_types
    ADD CONSTRAINT asset_type_id_unique UNIQUE (asset_type_id);


--
-- Name: asset_type_title_properties asset_type_title_properties_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_type_title_properties
    ADD CONSTRAINT asset_type_title_properties_pk PRIMARY KEY (asset_type_id, purpose);


--
-- Name: assets assets_engine_asset_id_key; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.assets
    ADD CONSTRAINT assets_engine_asset_id_key UNIQUE (engine_asset_id);


--
-- Name: assets assets_external_id_key; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.assets
    ADD CONSTRAINT assets_external_id_key UNIQUE (external_id);


--
-- Name: assets assets_mac_key; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.assets
    ADD CONSTRAINT assets_mac_key UNIQUE (mac);


--
-- Name: assets assets_tag_id_key; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.assets
    ADD CONSTRAINT assets_tag_id_key UNIQUE (tag_id);


--
-- Name: assets_to_asset_statuses assets_to_asset_statuses_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.assets_to_asset_statuses
    ADD CONSTRAINT assets_to_asset_statuses_pk PRIMARY KEY (asset_id, status_set_id, status_id, created);


--
-- Name: asset_group_checkpoint_times checkpoint_times_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_checkpoint_times
    ADD CONSTRAINT checkpoint_times_pk PRIMARY KEY (id);


--
-- Name: e_t_tableau e_t_tableau_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.e_t_tableau
    ADD CONSTRAINT e_t_tableau_pk PRIMARY KEY (e_check);


--
-- Name: event_actions event_actions_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_actions
    ADD CONSTRAINT event_actions_pk PRIMARY KEY (id);


--
-- Name: event_tag_messages event_tag_messages_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_tag_messages
    ADD CONSTRAINT event_tag_messages_pk PRIMARY KEY (event_id, asset_id);


--
-- Name: event_telemetry event_telemetry_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_telemetry
    ADD CONSTRAINT event_telemetry_pk PRIMARY KEY (event_id, type);


--
-- Name: events_to_event_types events_to_event_types_unique; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.events_to_event_types
    ADD CONSTRAINT events_to_event_types_unique UNIQUE (event_id, event_type_id);


--
-- Name: events events_unique_timestamp_constraint; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.events
    ADD CONSTRAINT events_unique_timestamp_constraint UNIQUE ("timestamp", asset_id, engine_asset_id, event_rule_id, event_rule_version);


--
-- Name: assets id_asset_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.assets
    ADD CONSTRAINT id_asset_pk PRIMARY KEY (id);


--
-- Name: asset_properties id_asset_properties_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_properties
    ADD CONSTRAINT id_asset_properties_pk PRIMARY KEY (id);


--
-- Name: asset_specs id_asset_specs_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_specs
    ADD CONSTRAINT id_asset_specs_pk PRIMARY KEY (id);


--
-- Name: asset_types id_asset_types_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_types
    ADD CONSTRAINT id_asset_types_pk PRIMARY KEY (id);


--
-- Name: event_log id_event_log_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_log
    ADD CONSTRAINT id_event_log_pk PRIMARY KEY (id);


--
-- Name: event_rule_trigger_locations id_event_rule_trigger_locations_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_rule_trigger_locations
    ADD CONSTRAINT id_event_rule_trigger_locations_pk PRIMARY KEY (id);


--
-- Name: event_rule_trigger_targets id_event_rule_trigger_targets_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_rule_trigger_targets
    ADD CONSTRAINT id_event_rule_trigger_targets_pk PRIMARY KEY (id);


--
-- Name: event_rule_triggers id_event_rule_triggers_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_rule_triggers
    ADD CONSTRAINT id_event_rule_triggers_pk PRIMARY KEY (id);


--
-- Name: event_rules id_event_rules_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_rules
    ADD CONSTRAINT id_event_rules_pk PRIMARY KEY (id);


--
-- Name: event_types id_event_types_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_types
    ADD CONSTRAINT id_event_types_pk PRIMARY KEY (id);


--
-- Name: events id_events_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.events
    ADD CONSTRAINT id_events_pk PRIMARY KEY (id);


--
-- Name: model_change_log id_model_change_log_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.model_change_log
    ADD CONSTRAINT id_model_change_log_pk PRIMARY KEY (id);


--
-- Name: property_groups id_property_groups_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.property_groups
    ADD CONSTRAINT id_property_groups_pk PRIMARY KEY (id);


--
-- Name: properties id_property_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.properties
    ADD CONSTRAINT id_property_pk PRIMARY KEY (id);


--
-- Name: sensor_limits id_sensor_limits_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.sensor_limits
    ADD CONSTRAINT id_sensor_limits_pk PRIMARY KEY (id);


--
-- Name: user_groups id_user_groups_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.user_groups
    ADD CONSTRAINT id_user_groups_pk PRIMARY KEY (id);


--
-- Name: saved_searches id_vision_saved_search_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.saved_searches
    ADD CONSTRAINT id_vision_saved_search_pk PRIMARY KEY (id);


--
-- Name: users id_vision_user_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.users
    ADD CONSTRAINT id_vision_user_pk PRIMARY KEY (id);


--
-- Name: zone_groups id_zone_group_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.zone_groups
    ADD CONSTRAINT id_zone_group_pk PRIMARY KEY (id);


--
-- Name: models models_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.models
    ADD CONSTRAINT models_pk PRIMARY KEY (id);


--
-- Name: par_counts par_counts_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.par_counts
    ADD CONSTRAINT par_counts_pk PRIMARY KEY (id);


--
-- Name: par_counts_to_events par_counts_to_events_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.par_counts_to_events
    ADD CONSTRAINT par_counts_to_events_pk PRIMARY KEY (par_count_id, event_id);


--
-- Name: patient_notes patient_notes_pkey; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.patient_notes
    ADD CONSTRAINT patient_notes_pkey PRIMARY KEY (id);


--
-- Name: property_groups_to_asset_types property_groups_to_asset_types_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.property_groups_to_asset_types
    ADD CONSTRAINT property_groups_to_asset_types_pk PRIMARY KEY (property_group_id);


--
-- Name: event_rules rule_to_version; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_rules
    ADD CONSTRAINT rule_to_version UNIQUE (rule, version);


--
-- Name: schema_migration_log schema_migration_log_pkey; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.schema_migration_log
    ADD CONSTRAINT schema_migration_log_pkey PRIMARY KEY (version);


--
-- Name: tableau_file_versions tableau_file_versions_pkey; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.tableau_file_versions
    ADD CONSTRAINT tableau_file_versions_pkey PRIMARY KEY (type, name);


--
-- Name: user_groups_to_asset_property_values user_groups_to_asset_property_values_to_asset_types_unique; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.user_groups_to_asset_property_values
    ADD CONSTRAINT user_groups_to_asset_property_values_to_asset_types_unique UNIQUE (user_group_id, property_id, value, asset_type_id);


--
-- Name: user_groups_to_asset_types user_groups_to_asset_types_unique; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.user_groups_to_asset_types
    ADD CONSTRAINT user_groups_to_asset_types_unique UNIQUE (user_group_id, asset_type_id);


--
-- Name: users users_asset_id_key; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.users
    ADD CONSTRAINT users_asset_id_key UNIQUE (asset_id);


--
-- Name: users users_name_key; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.users
    ADD CONSTRAINT users_name_key UNIQUE (name);


--
-- Name: zone_group_types zone_group_type_name_unique; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.zone_group_types
    ADD CONSTRAINT zone_group_type_name_unique UNIQUE (name);


--
-- Name: zone_group_types zone_group_types_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.zone_group_types
    ADD CONSTRAINT zone_group_types_pk PRIMARY KEY (id);


--
-- Name: zones zones_model_id_zone_id_unique; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.zones
    ADD CONSTRAINT zones_model_id_zone_id_unique UNIQUE (model_id, zone_id);


--
-- Name: zones zones_pk; Type: CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.zones
    ADD CONSTRAINT zones_pk PRIMARY KEY (id);


--
-- Name: e_asset_id_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_asset_id_idx ON arc.e_t_tag_route USING btree (e_asset_id);


--
-- Name: e_asset_id_timestamp_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_asset_id_timestamp_idx ON arc.e_t_tag_route USING btree (e_asset_id, e_timestamp);


--
-- Name: e_atag_batt_asset_id_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_atag_batt_asset_id_idx ON arc.e_t_asset_tag_battery USING btree (e_asset_id);


--
-- Name: e_atag_batt_tag_id_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_atag_batt_tag_id_idx ON arc.e_t_asset_tag_battery USING btree (e_tag_id);


--
-- Name: e_atag_batt_timestamp_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_atag_batt_timestamp_idx ON arc.e_t_asset_tag_battery USING btree (e_timestamp);


--
-- Name: e_cmdhist_ts_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_cmdhist_ts_idx ON arc.e_t_tag_cmd_history USING btree (e_timestamp);


--
-- Name: e_evhist_on_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_evhist_on_idx ON arc.e_t_event_history USING btree (e_on);


--
-- Name: e_i_building_model_id; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_building_model_id ON arc.e_t_building USING btree (e_model_info_id);


--
-- Name: e_i_cmd_queue_tag; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_cmd_queue_tag ON arc.e_t_tag_cmd_queue USING btree (e_tag_id);


--
-- Name: e_i_e_tag_config_dump_tag_fid; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_e_tag_config_dump_tag_fid ON arc.e_t_tag_config_dump USING btree (e_tag_fid);


--
-- Name: e_i_event_history_rule_fid; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_event_history_rule_fid ON arc.e_t_event_history USING btree (e_rule_fid);


--
-- Name: e_i_map_model_id; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_map_model_id ON arc.e_t_map USING btree (e_model_info_id);


--
-- Name: e_i_process_state_history_a_id; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_process_state_history_a_id ON arc.e_t_process_state_history USING btree (e_asset_id);


--
-- Name: e_i_process_state_history_d_id; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_process_state_history_d_id ON arc.e_t_process_state_history USING btree (e_device_id);


--
-- Name: e_i_sensor_data_sens_hist_fid; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_sensor_data_sens_hist_fid ON arc.e_t_sensor_data USING btree (e_sensor_history_fid);


--
-- Name: e_i_sensor_history_asset_id; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_sensor_history_asset_id ON arc.e_t_sensor_history USING btree (e_asset_id);


--
-- Name: e_i_sensor_history_dev_ts; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_sensor_history_dev_ts ON arc.e_t_sensor_history USING btree (e_device_id, e_on);


--
-- Name: e_i_tag_attribute_tag_fid; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_tag_attribute_tag_fid ON arc.e_t_tag_attribute USING btree (e_tag_fid);


--
-- Name: e_i_tag_command_mailbox_fid; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_tag_command_mailbox_fid ON arc.e_t_tag_command USING btree (e_mailbox_fid);


--
-- Name: e_i_tag_edp_data_msg_id; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_tag_edp_data_msg_id ON arc.e_t_tag_edp_data USING btree (e_msg_id);


--
-- Name: e_i_tag_edp_msg_mac; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_tag_edp_msg_mac ON arc.e_t_tag_edp_msg USING btree (e_mac);


--
-- Name: e_i_tag_mac; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_tag_mac ON arc.e_t_tag USING btree (e_mac);


--
-- Name: e_i_tag_menu_item_tag_menu_fid; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_tag_menu_item_tag_menu_fid ON arc.e_t_tag_menu_item USING btree (e_tag_menu_fid);


--
-- Name: e_i_tag_process_state_tag_fid; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_tag_process_state_tag_fid ON arc.e_t_tag_process_state USING btree (e_tag_fid);


--
-- Name: e_i_tag_status_config_mb_fid; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_tag_status_config_mb_fid ON arc.e_t_tag_status USING btree (e_config_mailbox_fid);


--
-- Name: e_i_tag_status_menu_fid; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_tag_status_menu_fid ON arc.e_t_tag_status USING btree (e_menu_fid);


--
-- Name: e_i_zone_model_id; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_i_zone_model_id ON arc.e_t_zone USING btree (e_model_info_id);


--
-- Name: e_msghist_ts_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_msghist_ts_idx ON arc.e_t_tag_msg_history USING btree (e_timestamp);


--
-- Name: e_prsthist_on_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_prsthist_on_idx ON arc.e_t_process_state_history USING btree (e_on);


--
-- Name: e_prsthist_val_hfid_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_prsthist_val_hfid_idx ON arc.e_t_process_state_val USING btree (e_process_state_history_fid);


--
-- Name: e_senshist_on_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_senshist_on_idx ON arc.e_t_sensor_history USING btree (e_on);


--
-- Name: e_tag_batt_asset_id_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_tag_batt_asset_id_idx ON arc.e_t_tag_battery USING btree (e_asset_id);


--
-- Name: e_tag_batt_tag_id_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_tag_batt_tag_id_idx ON arc.e_t_tag_battery USING btree (e_tag_id);


--
-- Name: e_tag_batt_timestamp_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_tag_batt_timestamp_idx ON arc.e_t_tag_battery USING btree (e_timestamp);


--
-- Name: e_tag_id_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_tag_id_idx ON arc.e_t_tag_route USING btree (e_tag_id);


--
-- Name: e_timestamp_idx; Type: INDEX; Schema: arc; Owner: -
--

CREATE INDEX e_timestamp_idx ON arc.e_t_tag_route USING btree (e_timestamp);


--
-- Name: e_ui_asset_tag_fid; Type: INDEX; Schema: arc; Owner: -
--

CREATE UNIQUE INDEX e_ui_asset_tag_fid ON arc.e_t_asset USING btree (e_tag_fid);


--
-- Name: aq_asset_state_hist_asset_key_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX aq_asset_state_hist_asset_key_idx ON vision.aq_asset_state_hist USING btree (asset_key);


--
-- Name: aq_asset_state_hist_asset_state_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX aq_asset_state_hist_asset_state_idx ON vision.aq_asset_state_hist USING btree (asset_state);


--
-- Name: aq_asset_state_hist_end_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX aq_asset_state_hist_end_idx ON vision.aq_asset_state_hist USING btree (end_date);


--
-- Name: aq_asset_state_hist_ing_yn_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX aq_asset_state_hist_ing_yn_idx ON vision.aq_asset_state_hist USING btree (ing_yn);


--
-- Name: aq_asset_state_hist_start_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX aq_asset_state_hist_start_idx ON vision.aq_asset_state_hist USING btree (start_date);


--
-- Name: aq_asset_state_hist_sub_team_key_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX aq_asset_state_hist_sub_team_key_idx ON vision.aq_asset_state_hist USING btree (sub_team_key);


--
-- Name: aq_asset_state_hist_team_key_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX aq_asset_state_hist_team_key_idx ON vision.aq_asset_state_hist USING btree (team_key);


--
-- Name: asset_group_checkpoint_telemetry_asset_id_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX asset_group_checkpoint_telemetry_asset_id_idx ON vision.asset_group_checkpoint_telemetry USING btree (asset_id);


--
-- Name: asset_locations_id; Type: INDEX; Schema: vision; Owner: -
--

CREATE UNIQUE INDEX asset_locations_id ON vision.asset_locations USING btree (id);


--
-- Name: asset_locations_map_changed_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX asset_locations_map_changed_idx ON vision.asset_locations USING btree (map_changed) WHERE (map_changed = true);


--
-- Name: asset_properties_asset_id_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX asset_properties_asset_id_idx ON vision.asset_properties USING btree (asset_id);


--
-- Name: asset_room_caregivers_person_asset_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX asset_room_caregivers_person_asset_idx ON vision.asset_room_caregivers USING btree (person_asset_id);


--
-- Name: asset_room_caregivers_room_asset_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX asset_room_caregivers_room_asset_idx ON vision.asset_room_caregivers USING btree (room_asset_id);


--
-- Name: asset_room_statuses_asset_created_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX asset_room_statuses_asset_created_idx ON vision.asset_room_statuses USING btree (room_asset_id, created);


--
-- Name: asset_room_statuses_person_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX asset_room_statuses_person_idx ON vision.asset_room_statuses USING btree (person_asset_id);


--
-- Name: assets_asset_type_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX assets_asset_type_idx ON vision.assets USING btree (asset_type_id);


--
-- Name: assets_engine_asset_id_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX assets_engine_asset_id_idx ON vision.assets USING btree (engine_asset_id);


--
-- Name: assets_to_asset_statuses_active_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE UNIQUE INDEX assets_to_asset_statuses_active_idx ON vision.assets_to_asset_statuses USING btree (active, asset_id) WHERE (active = true);


--
-- Name: assets_to_asset_statuses_id; Type: INDEX; Schema: vision; Owner: -
--

CREATE UNIQUE INDEX assets_to_asset_statuses_id ON vision.assets_to_asset_statuses USING btree (id);


--
-- Name: assets_to_asset_statuses_id_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX assets_to_asset_statuses_id_idx ON vision.asset_status_times USING btree (assets_to_asset_statuses_id);


--
-- Name: event_actions_event_id_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX event_actions_event_id_idx ON vision.event_actions USING btree (event_id);


--
-- Name: event_tag_message_asset_id_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX event_tag_message_asset_id_idx ON vision.event_tag_messages USING btree (asset_id);


--
-- Name: event_timestamp_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX event_timestamp_idx ON vision.events USING btree ("timestamp");


--
-- Name: idx_asset_key_in_asset_prop; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_asset_key_in_asset_prop ON vision.aq_asset_prop USING btree (asset_key);


--
-- Name: idx_asset_key_in_sub_asset; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_asset_key_in_sub_asset ON vision.aq_asset USING btree (asset_key);


--
-- Name: idx_asset_location_asset_key; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_asset_location_asset_key ON vision.aq_asset_location_hist USING btree (asset_key);


--
-- Name: idx_asset_location_hist_pos_key; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_asset_location_hist_pos_key ON vision.aq_asset_location_hist USING btree (asset_key, in_yn);


--
-- Name: idx_asset_location_in_yn; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_asset_location_in_yn ON vision.aq_asset_location_hist USING btree (in_yn);


--
-- Name: idx_asset_state_hist_pos_key; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_asset_state_hist_pos_key ON vision.aq_asset_state_hist USING btree (asset_key, ing_yn);


--
-- Name: idx_asset_type_key_in_asset_type; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_asset_type_key_in_asset_type ON vision.aq_asset_type USING btree (asset_type_key);


--
-- Name: idx_asset_type_key_in_asset_type_prop; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_asset_type_key_in_asset_type_prop ON vision.aq_asset_type_prop USING btree (asset_type_key);


--
-- Name: idx_asset_type_key_in_sub_asset; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_asset_type_key_in_sub_asset ON vision.aq_asset USING btree (asset_type_key);


--
-- Name: idx_battery_in_sub_asset; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_battery_in_sub_asset ON vision.aq_sub_asset USING btree (battery);


--
-- Name: idx_building_key_in_building; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_building_key_in_building ON vision.aq_building USING btree (building_key);


--
-- Name: idx_building_key_in_map; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_building_key_in_map ON vision.aq_map USING btree (building_key);


--
-- Name: idx_company_key_in_company; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_company_key_in_company ON vision.aq_company USING btree (company_key);


--
-- Name: idx_entered_time; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_entered_time ON vision.asset_locations USING btree (entered_zone_at);


--
-- Name: idx_map_key_in_map; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_map_key_in_map ON vision.aq_map USING btree (map_key);


--
-- Name: idx_map_key_in_zone; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_map_key_in_zone ON vision.aq_zone USING btree (map_key);


--
-- Name: idx_pos_map_key_in_sub_asset; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_pos_map_key_in_sub_asset ON vision.aq_sub_asset USING btree (pos_map_key);


--
-- Name: idx_pos_zone_key_in_sub_asset; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_pos_zone_key_in_sub_asset ON vision.aq_sub_asset USING btree (pos_zone_key);


--
-- Name: idx_prop_key_in_asset_prop; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_prop_key_in_asset_prop ON vision.aq_asset_prop USING btree (prop_key);


--
-- Name: idx_prop_key_in_asset_type_prop; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_prop_key_in_asset_type_prop ON vision.aq_asset_type_prop USING btree (prop_key);


--
-- Name: idx_status_in_sub_asset; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_status_in_sub_asset ON vision.aq_sub_asset USING btree (status);


--
-- Name: idx_sync_state_in_asset; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_sync_state_in_asset ON vision.aq_asset USING btree (sync_state);


--
-- Name: idx_sync_state_in_sub_asset; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_sync_state_in_sub_asset ON vision.aq_sub_asset USING btree (sync_state);


--
-- Name: idx_tag_key_in_sub_asset; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_tag_key_in_sub_asset ON vision.aq_sub_asset USING btree (tag_key);


--
-- Name: idx_tag_key_in_tag; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_tag_key_in_tag ON vision.aq_wifi_tag USING btree (tag_key);


--
-- Name: idx_tag_kind_in_sub_asset; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_tag_kind_in_sub_asset ON vision.aq_sub_asset USING btree (tag_kind);


--
-- Name: idx_team_key_in_asset; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_team_key_in_asset ON vision.aq_asset USING btree (team_key);


--
-- Name: idx_zone_key_in_zone; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX idx_zone_key_in_zone ON vision.aq_zone USING btree (zone_key);


--
-- Name: max_one_active_model; Type: INDEX; Schema: vision; Owner: -
--

CREATE UNIQUE INDEX max_one_active_model ON vision.models USING btree (active) WHERE active;


--
-- Name: par_counts_asset_type_area_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX par_counts_asset_type_area_idx ON vision.par_counts USING btree (asset_type_id, area_type, area_id);


--
-- Name: par_counts_timestamp_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX par_counts_timestamp_idx ON vision.par_counts USING btree ("timestamp");


--
-- Name: saved_searches_default_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE UNIQUE INDEX saved_searches_default_idx ON vision.saved_searches USING btree (is_default, user_id, context) WHERE (is_default = true);


--
-- Name: sensor_limits_asset_id_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX sensor_limits_asset_id_idx ON vision.sensor_limits USING btree (asset_id);


--
-- Name: unique_asset_mgmt; Type: INDEX; Schema: vision; Owner: -
--

CREATE UNIQUE INDEX unique_asset_mgmt ON vision.aq_asset USING btree (mgmt_code);


--
-- Name: unique_asset_temperature; Type: INDEX; Schema: vision; Owner: -
--

CREATE UNIQUE INDEX unique_asset_temperature ON vision.aq_asset_temperature_hist USING btree (sub_asset_key, cre_date);


--
-- Name: unique_building_key; Type: INDEX; Schema: vision; Owner: -
--

CREATE UNIQUE INDEX unique_building_key ON vision.aq_building USING btree (building_key);


--
-- Name: unique_map_key; Type: INDEX; Schema: vision; Owner: -
--

CREATE UNIQUE INDEX unique_map_key ON vision.aq_map USING btree (map_key);


--
-- Name: unique_sub_asset; Type: INDEX; Schema: vision; Owner: -
--

CREATE UNIQUE INDEX unique_sub_asset ON vision.aq_sub_asset USING btree (tag_key, tag_kind);


--
-- Name: unique_zone_key; Type: INDEX; Schema: vision; Owner: -
--

CREATE UNIQUE INDEX unique_zone_key ON vision.aq_zone USING btree (zone_key);


--
-- Name: user_signature_unique; Type: INDEX; Schema: vision; Owner: -
--

CREATE UNIQUE INDEX user_signature_unique ON vision.users USING btree (lower((signature)::text));


--
-- Name: zones_to_zone_groups_zone_id_idx; Type: INDEX; Schema: vision; Owner: -
--

CREATE INDEX zones_to_zone_groups_zone_id_idx ON vision.zones_to_zone_groups USING btree (zone_id);


--
-- Name: e_t_user fk35dac6105581249b; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_user
    ADD CONSTRAINT fk35dac6105581249b FOREIGN KEY (e_role_name) REFERENCES arc.e_t_role(e_name);


--
-- Name: e_t_zone fk35dcfdf1e4eed468; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_zone
    ADD CONSTRAINT fk35dcfdf1e4eed468 FOREIGN KEY (e_model_info_id) REFERENCES arc.e_t_model_info(e_id);


--
-- Name: e_t_tag_menu_item fk36d42ac925ca3b2e; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_menu_item
    ADD CONSTRAINT fk36d42ac925ca3b2e FOREIGN KEY (e_tag_menu_fid) REFERENCES arc.e_t_tag_menu(e_id);


--
-- Name: e_t_tag_group_rel fk37c5ab6f95d5c9d2; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_group_rel
    ADD CONSTRAINT fk37c5ab6f95d5c9d2 FOREIGN KEY (e_tag_group_fid) REFERENCES arc.e_t_tag_group(e_id);


--
-- Name: e_t_tag_group_rel fk37c5ab6f9d933371; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_group_rel
    ADD CONSTRAINT fk37c5ab6f9d933371 FOREIGN KEY (e_tag_fid) REFERENCES arc.e_t_tag(e_id);


--
-- Name: e_t_sensor_data fk47d132a6cf238e; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_sensor_data
    ADD CONSTRAINT fk47d132a6cf238e FOREIGN KEY (e_sensor_history_fid) REFERENCES arc.e_t_sensor_history(e_id);


--
-- Name: e_t_tag_edp_msg fk6f41fc09f35460e9; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_edp_msg
    ADD CONSTRAINT fk6f41fc09f35460e9 FOREIGN KEY (e_asset_id) REFERENCES arc.e_t_asset(e_id) ON DELETE CASCADE;


--
-- Name: e_t_tag_edp_data fk78f92c02c99f7e12; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_edp_data
    ADD CONSTRAINT fk78f92c02c99f7e12 FOREIGN KEY (e_msg_id) REFERENCES arc.e_t_tag_edp_msg(e_id) ON DELETE CASCADE;


--
-- Name: e_t_asset fk8464592b9d933371; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_asset
    ADD CONSTRAINT fk8464592b9d933371 FOREIGN KEY (e_tag_fid) REFERENCES arc.e_t_tag(e_id);


--
-- Name: e_t_tag_attribute fk90de43529d933371; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_attribute
    ADD CONSTRAINT fk90de43529d933371 FOREIGN KEY (e_tag_fid) REFERENCES arc.e_t_tag(e_id);


--
-- Name: e_t_tag_process_state fk96d4d0579d933371; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_process_state
    ADD CONSTRAINT fk96d4d0579d933371 FOREIGN KEY (e_tag_fid) REFERENCES arc.e_t_tag(e_id);


--
-- Name: e_t_building fk_e_building_model_id; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_building
    ADD CONSTRAINT fk_e_building_model_id FOREIGN KEY (e_model_info_id) REFERENCES arc.e_t_model_info(e_id);


--
-- Name: e_t_map fk_e_map_building_id; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_map
    ADD CONSTRAINT fk_e_map_building_id FOREIGN KEY (e_building_id) REFERENCES arc.e_t_building(e_id);


--
-- Name: e_t_zone_point fk_e_point_zone_fid; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_zone_point
    ADD CONSTRAINT fk_e_point_zone_fid FOREIGN KEY (e_zone_id) REFERENCES arc.e_t_zone(e_id);


--
-- Name: e_t_tag_command fk_e_tag_command_mailbox_fid; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_command
    ADD CONSTRAINT fk_e_tag_command_mailbox_fid FOREIGN KEY (e_mailbox_fid) REFERENCES arc.e_t_mailbox(e_id);


--
-- Name: e_t_zone fk_e_zone_map_fid; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_zone
    ADD CONSTRAINT fk_e_zone_map_fid FOREIGN KEY (e_map_id) REFERENCES arc.e_t_map(e_id);


--
-- Name: e_t_process_state_val fk_ps_history_fid; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_process_state_val
    ADD CONSTRAINT fk_ps_history_fid FOREIGN KEY (e_process_state_history_fid) REFERENCES arc.e_t_process_state_history(e_id);


--
-- Name: e_t_event_rule_param fkb96bf31469b50828; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_event_rule_param
    ADD CONSTRAINT fkb96bf31469b50828 FOREIGN KEY (e_event_rule_fid) REFERENCES arc.e_t_event_rule(e_id);


--
-- Name: e_t_event_history fkc449530ab22dd7a3; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_event_history
    ADD CONSTRAINT fkc449530ab22dd7a3 FOREIGN KEY (e_rule_fid) REFERENCES arc.e_t_event_rule(e_id);


--
-- Name: e_t_asset_group_rel fkd0fb3c85571a5c5d; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_asset_group_rel
    ADD CONSTRAINT fkd0fb3c85571a5c5d FOREIGN KEY (e_asset_fid) REFERENCES arc.e_t_asset(e_id);


--
-- Name: e_t_asset_group_rel fkd0fb3c85edd1c3d2; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_asset_group_rel
    ADD CONSTRAINT fkd0fb3c85edd1c3d2 FOREIGN KEY (e_asset_group_fid) REFERENCES arc.e_t_asset_group(e_id);


--
-- Name: e_t_map fke8f66a57e4eed468; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_map
    ADD CONSTRAINT fke8f66a57e4eed468 FOREIGN KEY (e_model_info_id) REFERENCES arc.e_t_model_info(e_id);


--
-- Name: e_t_tag fke8f68495307aa8fc; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag
    ADD CONSTRAINT fke8f68495307aa8fc FOREIGN KEY (e_id) REFERENCES arc.e_t_tag_configuration(e_id);


--
-- Name: e_t_tag fke8f6849584c22b76; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag
    ADD CONSTRAINT fke8f6849584c22b76 FOREIGN KEY (e_id) REFERENCES arc.e_t_tag_status(e_id);


--
-- Name: e_t_tag fke8f6849589481ced; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag
    ADD CONSTRAINT fke8f6849589481ced FOREIGN KEY (e_id) REFERENCES arc.e_t_tag_position(e_id);


--
-- Name: e_t_tag_status fkfb4cdadc81dc2c9c; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_status
    ADD CONSTRAINT fkfb4cdadc81dc2c9c FOREIGN KEY (e_config_mailbox_fid) REFERENCES arc.e_t_mailbox(e_id);


--
-- Name: e_t_tag_status fkfb4cdadcb6f0b929; Type: FK CONSTRAINT; Schema: arc; Owner: -
--

ALTER TABLE ONLY arc.e_t_tag_status
    ADD CONSTRAINT fkfb4cdadcb6f0b929 FOREIGN KEY (e_menu_fid) REFERENCES arc.e_t_tag_menu(e_id);


--
-- Name: asset_group_checkpoint_telemetry asset_group_checkpoint_telemetry_to_checkpoints_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_checkpoint_telemetry
    ADD CONSTRAINT asset_group_checkpoint_telemetry_to_checkpoints_fk FOREIGN KEY (asset_group_checkpoint_id) REFERENCES vision.asset_group_checkpoints(id) ON DELETE CASCADE;


--
-- Name: asset_group_notes asset_group_notes_asset_type_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_notes
    ADD CONSTRAINT asset_group_notes_asset_type_fk FOREIGN KEY (asset_type_id) REFERENCES vision.asset_types(id) ON DELETE CASCADE;


--
-- Name: asset_group_notes asset_group_notes_user_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_notes
    ADD CONSTRAINT asset_group_notes_user_fk FOREIGN KEY (user_id) REFERENCES vision.users(id) ON DELETE SET NULL;


--
-- Name: asset_groups_to_assets asset_groups_assets_asset_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_groups_to_assets
    ADD CONSTRAINT asset_groups_assets_asset_fk FOREIGN KEY (asset_id) REFERENCES vision.assets(id) ON DELETE CASCADE;


--
-- Name: asset_groups_to_users asset_groups_users_user_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_groups_to_users
    ADD CONSTRAINT asset_groups_users_user_fk FOREIGN KEY (user_id) REFERENCES vision.users(id) ON DELETE CASCADE;


--
-- Name: asset_locations asset_location_to_assets_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_locations
    ADD CONSTRAINT asset_location_to_assets_fk FOREIGN KEY (asset_id) REFERENCES vision.assets(id) ON DELETE CASCADE;


--
-- Name: asset_properties asset_properties_asset_id_fkey; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_properties
    ADD CONSTRAINT asset_properties_asset_id_fkey FOREIGN KEY (asset_id) REFERENCES vision.assets(id) ON DELETE CASCADE;


--
-- Name: asset_properties asset_properties_property_id_fkey; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_properties
    ADD CONSTRAINT asset_properties_property_id_fkey FOREIGN KEY (property_id) REFERENCES vision.properties(id) ON DELETE CASCADE;


--
-- Name: asset_room_statuses asset_room_statuses_to_assets_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_room_statuses
    ADD CONSTRAINT asset_room_statuses_to_assets_fk FOREIGN KEY (room_asset_id) REFERENCES vision.assets(id) ON DELETE CASCADE;


--
-- Name: asset_room_statuses asset_room_statuses_to_assets_person_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_room_statuses
    ADD CONSTRAINT asset_room_statuses_to_assets_person_fk FOREIGN KEY (person_asset_id) REFERENCES vision.assets(id);


--
-- Name: asset_status_sets_to_asset_statuses asset_status_sets_to_asset_statuses_to_asset_status_sets_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_status_sets_to_asset_statuses
    ADD CONSTRAINT asset_status_sets_to_asset_statuses_to_asset_status_sets_fk FOREIGN KEY (asset_status_set_id) REFERENCES vision.asset_status_sets(id) ON DELETE CASCADE;


--
-- Name: asset_status_sets_to_asset_statuses asset_status_sets_to_asset_statuses_to_asset_statuses_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_status_sets_to_asset_statuses
    ADD CONSTRAINT asset_status_sets_to_asset_statuses_to_asset_statuses_fk FOREIGN KEY (asset_status_id) REFERENCES vision.asset_statuses(id) ON DELETE CASCADE;


--
-- Name: asset_status_sets_to_asset_types asset_status_sets_to_asset_types_to_asset_status_sets_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_status_sets_to_asset_types
    ADD CONSTRAINT asset_status_sets_to_asset_types_to_asset_status_sets_fk FOREIGN KEY (asset_status_set_id) REFERENCES vision.asset_status_sets(id) ON DELETE CASCADE;


--
-- Name: asset_status_sets_to_asset_types asset_status_sets_to_asset_types_to_asset_types_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_status_sets_to_asset_types
    ADD CONSTRAINT asset_status_sets_to_asset_types_to_asset_types_fk FOREIGN KEY (asset_type_id) REFERENCES vision.asset_types(id) ON DELETE CASCADE;


--
-- Name: asset_status_times asset_status_times_to_assets_to_asset_statuses_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_status_times
    ADD CONSTRAINT asset_status_times_to_assets_to_asset_statuses_fk FOREIGN KEY (assets_to_asset_statuses_id) REFERENCES vision.assets_to_asset_statuses(id) ON DELETE CASCADE;


--
-- Name: asset_type_title_properties asset_type_title_properties_to_asset_types_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_type_title_properties
    ADD CONSTRAINT asset_type_title_properties_to_asset_types_fk FOREIGN KEY (asset_type_id) REFERENCES vision.asset_types(id) ON DELETE CASCADE;


--
-- Name: asset_type_title_properties asset_type_title_properties_to_properties_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_type_title_properties
    ADD CONSTRAINT asset_type_title_properties_to_properties_fk FOREIGN KEY (property_id) REFERENCES vision.properties(id) ON DELETE CASCADE;


--
-- Name: assets assets_asset_type_id_fkey; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.assets
    ADD CONSTRAINT assets_asset_type_id_fkey FOREIGN KEY (asset_type_id) REFERENCES vision.asset_types(id) ON DELETE CASCADE;


--
-- Name: assets_to_asset_statuses assets_to_asset_statuses_to_asset_status_sets_to_asset_statuses; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.assets_to_asset_statuses
    ADD CONSTRAINT assets_to_asset_statuses_to_asset_status_sets_to_asset_statuses FOREIGN KEY (status_set_id, status_id) REFERENCES vision.asset_status_sets_to_asset_statuses(asset_status_set_id, asset_status_id) ON DELETE CASCADE;


--
-- Name: assets_to_asset_statuses assets_to_asset_statuses_to_assets_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.assets_to_asset_statuses
    ADD CONSTRAINT assets_to_asset_statuses_to_assets_fk FOREIGN KEY (asset_id) REFERENCES vision.assets(id) ON DELETE CASCADE;


--
-- Name: asset_group_checkpoint_times checkpoint_times_to_asset_groups_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_checkpoint_times
    ADD CONSTRAINT checkpoint_times_to_asset_groups_fk FOREIGN KEY (asset_type_id) REFERENCES vision.asset_types(id) ON DELETE CASCADE;


--
-- Name: asset_group_checkpoints checkpoints_to_checkpoint_times_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_checkpoints
    ADD CONSTRAINT checkpoints_to_checkpoint_times_fk FOREIGN KEY (checkpoint_times_id) REFERENCES vision.asset_group_checkpoint_times(id) ON DELETE CASCADE;


--
-- Name: asset_group_checkpoints checkpoints_to_users_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_checkpoints
    ADD CONSTRAINT checkpoints_to_users_fk FOREIGN KEY (user_id) REFERENCES vision.users(id) ON DELETE RESTRICT;


--
-- Name: event_actions event_actions_to_events_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_actions
    ADD CONSTRAINT event_actions_to_events_fk FOREIGN KEY (event_id) REFERENCES vision.events(id) ON DELETE CASCADE;


--
-- Name: event_actions event_actions_to_users_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_actions
    ADD CONSTRAINT event_actions_to_users_fk FOREIGN KEY (user_id) REFERENCES vision.users(id) ON DELETE RESTRICT;


--
-- Name: event_rule_triggers event_rule_triggers_status_id_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_rule_triggers
    ADD CONSTRAINT event_rule_triggers_status_id_fk FOREIGN KEY (status_id) REFERENCES vision.asset_statuses(id) ON DELETE SET NULL;


--
-- Name: event_rule_schedules event_rules_to_event_rule_schedules_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_rule_schedules
    ADD CONSTRAINT event_rules_to_event_rule_schedules_fk FOREIGN KEY (event_rule_id) REFERENCES vision.event_rules(id) ON DELETE CASCADE;


--
-- Name: event_tag_messages event_tag_messages_to_events_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_tag_messages
    ADD CONSTRAINT event_tag_messages_to_events_fk FOREIGN KEY (event_id) REFERENCES vision.events(id) ON DELETE CASCADE;


--
-- Name: event_telemetry event_telemetry_to_events_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_telemetry
    ADD CONSTRAINT event_telemetry_to_events_fk FOREIGN KEY (event_id) REFERENCES vision.events(id) ON DELETE CASCADE;


--
-- Name: events events_to_asset_types_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.events
    ADD CONSTRAINT events_to_asset_types_fk FOREIGN KEY (asset_type_id) REFERENCES vision.asset_types(id) ON DELETE CASCADE;


--
-- Name: events_to_event_types events_to_event_types_to_event_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.events_to_event_types
    ADD CONSTRAINT events_to_event_types_to_event_fk FOREIGN KEY (event_id) REFERENCES vision.events(id) ON DELETE CASCADE;


--
-- Name: events_to_event_types events_to_event_types_to_event_type_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.events_to_event_types
    ADD CONSTRAINT events_to_event_types_to_event_type_fk FOREIGN KEY (event_type_id) REFERENCES vision.event_types(id);


--
-- Name: event_rule_triggers id_event_rule_trigger_to_event_rule_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_rule_triggers
    ADD CONSTRAINT id_event_rule_trigger_to_event_rule_fk FOREIGN KEY (event_rule_id) REFERENCES vision.event_rules(id) ON DELETE CASCADE;


--
-- Name: properties id_property_to_property_group_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.properties
    ADD CONSTRAINT id_property_to_property_group_fk FOREIGN KEY (property_group_id) REFERENCES vision.property_groups(id) ON DELETE CASCADE;


--
-- Name: event_rule_trigger_locations id_trigger_locations_to_trigger_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_rule_trigger_locations
    ADD CONSTRAINT id_trigger_locations_to_trigger_fk FOREIGN KEY (event_rule_trigger_id) REFERENCES vision.event_rule_triggers(id) ON DELETE CASCADE;


--
-- Name: event_rule_trigger_targets id_trigger_targets_to_trigger_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_rule_trigger_targets
    ADD CONSTRAINT id_trigger_targets_to_trigger_fk FOREIGN KEY (event_rule_trigger_id) REFERENCES vision.event_rule_triggers(id) ON DELETE CASCADE;


--
-- Name: saved_searches id_vision_saved_search_user_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.saved_searches
    ADD CONSTRAINT id_vision_saved_search_user_fk FOREIGN KEY (user_id) REFERENCES vision.users(id) ON DELETE CASCADE;


--
-- Name: zone_groups id_zone_group_to_zone_group_type_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.zone_groups
    ADD CONSTRAINT id_zone_group_to_zone_group_type_fk FOREIGN KEY (zone_group_type_id) REFERENCES vision.zone_group_types(id) ON DELETE CASCADE;


--
-- Name: zones_to_zone_groups id_zones_to_zone_groups_to_zone_groups_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.zones_to_zone_groups
    ADD CONSTRAINT id_zones_to_zone_groups_to_zone_groups_fk FOREIGN KEY (zone_group_id) REFERENCES vision.zone_groups(id) ON DELETE CASCADE;


--
-- Name: model_change_log model_id_to_models_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.model_change_log
    ADD CONSTRAINT model_id_to_models_fk FOREIGN KEY (model_id) REFERENCES vision.models(id) ON DELETE CASCADE;


--
-- Name: par_counts par_counts_to_asset_types_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.par_counts
    ADD CONSTRAINT par_counts_to_asset_types_fk FOREIGN KEY (asset_type_id) REFERENCES vision.asset_types(id) ON DELETE CASCADE;


--
-- Name: par_counts_to_events par_counts_to_events_to_par_counts_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.par_counts_to_events
    ADD CONSTRAINT par_counts_to_events_to_par_counts_fk FOREIGN KEY (par_count_id) REFERENCES vision.par_counts(id) ON DELETE CASCADE;


--
-- Name: property_groups_to_asset_types property_groups_to_asset_types_to_asset_types_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.property_groups_to_asset_types
    ADD CONSTRAINT property_groups_to_asset_types_to_asset_types_fk FOREIGN KEY (asset_type_id) REFERENCES vision.asset_types(id) ON DELETE CASCADE;


--
-- Name: property_groups_to_asset_types property_groups_to_asset_types_to_property_groups_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.property_groups_to_asset_types
    ADD CONSTRAINT property_groups_to_asset_types_to_property_groups_fk FOREIGN KEY (property_group_id) REFERENCES vision.property_groups(id) ON DELETE CASCADE;


--
-- Name: sensor_limits sensor_limits_asset_id_fkey; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.sensor_limits
    ADD CONSTRAINT sensor_limits_asset_id_fkey FOREIGN KEY (asset_id) REFERENCES vision.assets(id) ON DELETE CASCADE;


--
-- Name: user_groups_to_asset_property_values user_groups_to_asset_property_values_to_asset_types_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.user_groups_to_asset_property_values
    ADD CONSTRAINT user_groups_to_asset_property_values_to_asset_types_fk FOREIGN KEY (asset_type_id) REFERENCES vision.asset_types(id) ON DELETE CASCADE;


--
-- Name: user_groups_to_asset_property_values user_groups_to_asset_property_values_to_properties_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.user_groups_to_asset_property_values
    ADD CONSTRAINT user_groups_to_asset_property_values_to_properties_fk FOREIGN KEY (property_id) REFERENCES vision.properties(id) ON DELETE CASCADE;


--
-- Name: user_groups_to_asset_property_values user_groups_to_asset_property_values_to_user_groups_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.user_groups_to_asset_property_values
    ADD CONSTRAINT user_groups_to_asset_property_values_to_user_groups_fk FOREIGN KEY (user_group_id) REFERENCES vision.user_groups(id) ON DELETE CASCADE;


--
-- Name: user_groups_to_asset_types user_groups_to_asset_types_to_asset_types_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.user_groups_to_asset_types
    ADD CONSTRAINT user_groups_to_asset_types_to_asset_types_fk FOREIGN KEY (asset_type_id) REFERENCES vision.asset_types(id) ON DELETE CASCADE;


--
-- Name: user_groups_to_asset_types user_groups_to_asset_types_to_user_groups_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.user_groups_to_asset_types
    ADD CONSTRAINT user_groups_to_asset_types_to_user_groups_fk FOREIGN KEY (user_group_id) REFERENCES vision.user_groups(id) ON DELETE CASCADE;


--
-- Name: users users_to_assets_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.users
    ADD CONSTRAINT users_to_assets_fk FOREIGN KEY (asset_id) REFERENCES vision.assets(id) ON DELETE SET NULL;


--
-- Name: zones zones_to_models_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.zones
    ADD CONSTRAINT zones_to_models_fk FOREIGN KEY (model_id) REFERENCES vision.models(id) ON DELETE CASCADE;


--
-- Name: zones_to_zone_groups zones_to_zone_groups_to_zones_fk; Type: FK CONSTRAINT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.zones_to_zone_groups
    ADD CONSTRAINT zones_to_zone_groups_to_zones_fk FOREIGN KEY (zone_id) REFERENCES vision.zones(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--


