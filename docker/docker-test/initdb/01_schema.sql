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

--
-- Name: arc; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA arc;


--
-- Name: vision; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA vision;

CREATE EXTENSION IF NOT EXISTS "pgcrypto" WITH SCHEMA vision;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: e_t_asset; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_asset (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_asset_name character varying(100),
    e_tag_fid bigint
);


--
-- Name: e_t_asset_group; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_asset_group (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_description character varying(200),
    e_name character varying(40) NOT NULL
);


--
-- Name: e_t_asset_group_rel; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_asset_group_rel (
    e_asset_fid bigint NOT NULL,
    e_asset_group_fid bigint NOT NULL
);


--
-- Name: e_t_asset_tag_battery; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_asset_tag_battery (
    e_id bigint NOT NULL,
    e_asset_id bigint,
    e_battery_changed boolean,
    e_battery_level smallint NOT NULL,
    e_charging boolean NOT NULL,
    e_tag_id bigint NOT NULL,
    e_timestamp timestamp without time zone NOT NULL
);


--
-- Name: e_t_building; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_building (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_esx_id bigint NOT NULL,
    e_name character varying(120) NOT NULL,
    e_sorting_field smallint NOT NULL,
    e_model_info_id bigint NOT NULL
);


--
-- Name: e_t_event_history; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_event_history (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_active_model_id bigint,
    e_alarm integer,
    e_assetgroup_id bigint,
    e_asset_id bigint,
    e_batterylevel integer,
    e_beacon_identifier character varying(255),
    e_charging character varying(5),
    e_deleted_rule_id bigint,
    e_device_id bigint,
    e_device_name character varying(100),
    e_device_type integer,
    e_event_quality integer,
    e_humidity real,
    e_hardware_version character varying(30),
    e_menuitem integer,
    e_message_id integer,
    e_msg_type character varying(30) NOT NULL,
    e_old_map_id bigint,
    e_old_map_name character varying(100),
    e_old_zone_id bigint,
    e_old_zone_name character varying(100),
    e_pos_map_id integer,
    e_pos_map_name character varying(100),
    e_pos_model_id bigint,
    e_pos_quality integer,
    e_pos_scanreason integer,
    e_pos_on timestamp without time zone NOT NULL,
    e_pos_x integer,
    e_pos_y integer,
    e_pos_zone_id integer,
    e_pos_zone_name character varying(100),
    e_pos_filter character varying(4),
    e_safety_switch character varying(5),
    e_serial_number character varying(30),
    e_success character varying(5),
    e_software_version character varying(30),
    e_taggroup_action character varying(10),
    e_taggroup_id bigint,
    e_temperature real,
    e_temperature2 real,
    e_on timestamp without time zone NOT NULL,
    e_wlan_firmware character varying(30),
    e_rule_fid bigint NOT NULL
);


--
-- Name: e_t_event_rule; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_event_rule (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_description character varying(200),
    e_label character varying(10),
    e_name character varying(40) NOT NULL,
    e_class character varying(10) NOT NULL,
    e_status character varying(10) NOT NULL
);


--
-- Name: e_t_event_rule_param; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_event_rule_param (
    e_id bigint NOT NULL,
    e_key character varying(50) NOT NULL,
    e_value bigint NOT NULL,
    e_event_rule_fid bigint
);


--
-- Name: e_t_file; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_file (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_data oid,
    e_description character varying(50),
    e_name character varying(40) NOT NULL,
    e_size integer NOT NULL,
    e_type character varying(20) NOT NULL
);


--
-- Name: e_t_keyvalue; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_keyvalue (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_key character varying(100) NOT NULL,
    e_value character varying(300) NOT NULL
);


--
-- Name: e_t_location_beacon; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_location_beacon (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_battery_level integer,
    e_identifier character varying(255) NOT NULL,
    e_in_model_id bigint,
    e_in_model_version integer,
    e_last_updated_on timestamp without time zone,
    e_map_id integer,
    e_map_name character varying(255),
    e_model_id bigint,
    e_x integer,
    e_y integer,
    e_zone_id integer,
    e_zone_name character varying(255)
);


--
-- Name: e_t_mailbox; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_mailbox (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_description character varying(1024),
    e_name character varying(40),
    e_power_profile_avg_move_dur integer,
    e_power_profile_movement_freq integer,
    e_is_predefined boolean,
    e_tag_type character varying(5),
    e_type character varying(20) NOT NULL,
    e_version integer NOT NULL
);


--
-- Name: e_t_map; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_map (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_esx_id bigint NOT NULL,
    e_name character varying(120) NOT NULL,
    e_sorting_field smallint NOT NULL,
    e_model_info_id bigint NOT NULL,
    e_building_id bigint NOT NULL
);


--
-- Name: e_t_master_node; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_master_node (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_granted_on timestamp without time zone NOT NULL,
    e_ip_address character varying(100) NOT NULL,
    e_node_uuid character varying(100) NOT NULL,
    e_unique integer NOT NULL
);


--
-- Name: e_t_model; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_model (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_data oid,
    e_description character varying(200),
    e_name character varying(40) NOT NULL,
    e_size integer NOT NULL,
    e_type character varying(20) NOT NULL,
    e_version integer NOT NULL
);


--
-- Name: e_t_model_info; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_model_info (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_model_id bigint NOT NULL,
    e_model_version integer NOT NULL,
    e_name character varying(40) NOT NULL
);


--
-- Name: e_t_notification_category; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_notification_category (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_description character varying(200),
    e_name character varying(40) NOT NULL,
    e_enabled boolean NOT NULL
);


--
-- Name: e_t_notification_recipient; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_notification_recipient (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_description character varying(200),
    e_name character varying(40) NOT NULL,
    emailaddress character varying(255)
);


--
-- Name: e_t_process_state_history; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_process_state_history (
    e_id bigint NOT NULL,
    e_asset_id bigint,
    e_device_id bigint NOT NULL,
    e_reason character varying(80) NOT NULL,
    e_on timestamp without time zone NOT NULL
);


--
-- Name: e_t_process_state_val; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_process_state_val (
    e_id bigint NOT NULL,
    e_process_name character varying(40) NOT NULL,
    e_process_state character varying(40) NOT NULL,
    e_process_state_time timestamp without time zone NOT NULL,
    e_process_state_history_fid bigint
);


--
-- Name: e_t_role; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_role (
    e_name character varying(40) NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_description character varying(200),
    e_id bigint NOT NULL,
    e_modified_on timestamp without time zone NOT NULL
);


--
-- Name: e_t_sensor_data; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_sensor_data (
    e_sensor_history_fid bigint NOT NULL,
    e_type integer NOT NULL,
    e_value character varying(40) NOT NULL
);


--
-- Name: e_t_sensor_history; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_sensor_history (
    e_id bigint NOT NULL,
    e_alarm integer,
    e_asset_id bigint,
    e_battery_level integer,
    e_device_id bigint NOT NULL,
    e_index integer,
    e_log_record boolean,
    e_reason integer NOT NULL,
    e_on timestamp without time zone NOT NULL
);


--
-- Name: e_t_tableau; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tableau (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_check character varying(40) NOT NULL
);


--
-- Name: e_t_tag; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag (
    e_id bigint NOT NULL,
    e_capabilities integer,
    e_cmdset_version integer,
    e_created_on timestamp without time zone NOT NULL,
    e_custom character varying(50),
    e_hardware_version character varying(30),
    e_mac character varying(20),
    e_modified_on timestamp without time zone NOT NULL,
    e_name character varying(100),
    e_profile character varying(20),
    e_serial_number character varying(30),
    e_software_version character varying(30),
    e_typeid integer NOT NULL,
    e_wlan_firmware character varying(30)
);


--
-- Name: e_t_tag_attribute; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_attribute (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_key character varying(100) NOT NULL,
    e_value character varying(300) NOT NULL,
    e_tag_fid bigint
);


--
-- Name: e_t_tag_battery; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_battery (
    e_id bigint NOT NULL,
    e_asset_id bigint,
    e_battery_changed boolean,
    e_battery_level smallint NOT NULL,
    e_charging boolean NOT NULL,
    e_tag_id bigint NOT NULL,
    e_timestamp timestamp without time zone NOT NULL
);


--
-- Name: e_t_tag_cmd_history; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_cmd_history (
    e_id bigint NOT NULL,
    e_ack_nak_on timestamp without time zone,
    e_args character varying(255),
    e_asset_id bigint,
    e_cmd_set_id bigint NOT NULL,
    e_command character varying(255) NOT NULL,
    e_cmd_added_by character varying(255) NOT NULL,
    e_delivery_status smallint,
    e_expired_on timestamp without time zone,
    e_ext_id bigint,
    e_sorting_num smallint NOT NULL,
    e_source character varying(255),
    e_tag_id bigint NOT NULL,
    e_timestamp timestamp without time zone NOT NULL,
    e_config_id bigint,
    e_menu_id bigint
);


--
-- Name: e_t_tag_cmd_queue; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_cmd_queue (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_args character varying(255),
    e_cmd_set_id bigint NOT NULL,
    e_command character varying(255) NOT NULL,
    e_cmd_len_in_bytes smallint NOT NULL,
    e_command_type smallint NOT NULL,
    e_config_id bigint,
    e_created_by character varying(255) NOT NULL,
    e_expires_on timestamp without time zone,
    e_ext_id bigint,
    e_menu_id bigint,
    e_priority smallint NOT NULL,
    e_sent_on timestamp without time zone,
    e_sequence smallint,
    e_sorting_num smallint NOT NULL,
    e_source character varying(255),
    e_tag_id bigint NOT NULL
);


--
-- Name: e_t_tag_cmd_set; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_cmd_set (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL
);


--
-- Name: e_t_tag_command; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_command (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_command character varying(400) NOT NULL,
    e_mailbox_version integer,
    e_sequence integer NOT NULL,
    e_sorting_field integer,
    e_mailbox_fid bigint
);


--
-- Name: e_t_tag_config_dump; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_config_dump (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_tag_fid bigint NOT NULL,
    e_value character varying(200)
);


--
-- Name: e_t_tag_configuration; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_configuration (
    e_id bigint NOT NULL,
    e_certificate_number character varying(30),
    e_humidity_calibration numeric(19,2),
    e_route_generation_state integer,
    e_temp_calibration numeric(19,2),
    e_temp_calibration2 numeric(19,2)
);


--
-- Name: e_t_tag_edp_data; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_edp_data (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_block_data oid,
    e_block_length integer,
    e_block_type integer,
    e_msg_id bigint NOT NULL
);


--
-- Name: e_t_tag_edp_msg; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_edp_msg (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_additional_info integer,
    e_data_length integer,
    e_mac character varying(255),
    e_msg_type integer,
    e_protocol_version integer,
    e_sequence integer,
    e_asset_id bigint
);


--
-- Name: e_t_tag_group; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_group (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_description character varying(200),
    e_name character varying(40) NOT NULL
);


--
-- Name: e_t_tag_group_rel; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_group_rel (
    e_tag_fid bigint NOT NULL,
    e_tag_group_fid bigint NOT NULL
);


--
-- Name: e_t_tag_menu; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_menu (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_description character varying(200),
    e_name character varying(40) NOT NULL
);


--
-- Name: e_t_tag_menu_item; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_menu_item (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_label character varying(25) NOT NULL,
    e_tag_menu_fid bigint,
    e_item_index integer
);


--
-- Name: e_t_tag_msg_history; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_msg_history (
    e_id bigint NOT NULL,
    e_ack_nak_on timestamp without time zone,
    e_args character varying(255),
    e_asset_id bigint,
    e_cmd_set_id bigint NOT NULL,
    e_command character varying(255) NOT NULL,
    e_cmd_added_by character varying(255) NOT NULL,
    e_delivery_status smallint,
    e_expired_on timestamp without time zone,
    e_ext_id bigint,
    e_sorting_num smallint NOT NULL,
    e_source character varying(255),
    e_tag_id bigint NOT NULL,
    e_timestamp timestamp without time zone NOT NULL,
    e_msg character varying(255)
);


--
-- Name: e_t_tag_network_settings; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_network_settings (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_ssid character varying(100),
    e_channels character varying(255),
    e_elp_port integer,
    e_emp_port integer,
    e_encryption character varying(20),
    e_password character varying(100),
    e_power integer,
    e_rssi_threshold integer,
    e_rtls_address character varying(100),
    e_unique character varying(10) NOT NULL
);


--
-- Name: e_t_tag_position; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_position (
    e_id bigint NOT NULL,
    e_battery_level integer,
    e_battery_on timestamp without time zone,
    e_counter bigint,
    e_button_map_id integer,
    e_button_map_name character varying(100),
    e_button_model_id bigint,
    e_button_quality integer,
    e_button_scanreason integer,
    e_button_on timestamp without time zone NOT NULL,
    e_button_x integer,
    e_button_y integer,
    e_button_zone_id integer,
    e_button_zone_name character varying(100),
    e_latest_failed_map_id integer,
    e_latest_failed_map_name character varying(100),
    e_latest_failed_model_id bigint,
    e_latest_failed_quality integer,
    e_latest_failed_scanreason integer,
    e_latest_failed_on timestamp without time zone NOT NULL,
    e_latest_failed_x integer,
    e_latest_failed_y integer,
    e_latest_failed_zone_id integer,
    e_latest_failed_zone_name character varying(100),
    e_latest_good_map_id integer,
    e_latest_good_map_name character varying(100),
    e_latest_good_model_id bigint,
    e_latest_good_quality integer,
    e_latest_good_scanreason integer,
    e_latest_good_on timestamp without time zone NOT NULL,
    e_latest_good_x integer,
    e_latest_good_y integer,
    e_latest_good_zone_id integer,
    e_latest_good_zone_name character varying(100),
    e_latest_on timestamp without time zone NOT NULL,
    e_menu_item integer,
    e_message_id integer
);


--
-- Name: e_t_tag_process_state; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_process_state (
    e_id bigint NOT NULL,
    e_process_name character varying(40) NOT NULL,
    e_process_state character varying(40) NOT NULL,
    e_process_state_time timestamp without time zone NOT NULL,
    e_reason character varying(80),
    e_on timestamp without time zone NOT NULL,
    e_tag_fid bigint
);


--
-- Name: e_t_tag_route; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_route (
    e_id bigint NOT NULL,
    e_additional_info smallint,
    e_asset_id bigint,
    e_jump boolean NOT NULL,
    e_map_id integer,
    e_model_id bigint,
    e_model_version integer,
    e_scanreason smallint,
    e_tag_id bigint NOT NULL,
    e_time_to_scan integer,
    e_timestamp timestamp without time zone NOT NULL,
    e_x integer,
    e_y integer,
    e_zone_id bigint
);


--
-- Name: e_t_tag_status; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_tag_status (
    e_id bigint NOT NULL,
    e_active_config_id bigint,
    e_ap_mac character varying(20),
    e_calibration_mode integer,
    e_calibration_scan_mode integer,
    e_confirm_count integer NOT NULL,
    e_error_command character varying(200),
    e_error_result character varying(50),
    e_hello_count integer NOT NULL,
    e_ip character varying(32),
    e_last_confirm_on timestamp without time zone NOT NULL,
    e_last_dump_on timestamp without time zone NOT NULL,
    e_last_hello_on timestamp without time zone NOT NULL,
    e_result_code integer,
    e_config_mailbox_fid bigint,
    e_menu_fid bigint
);


--
-- Name: e_t_user; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_user (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_description character varying(200),
    e_name character varying(40) NOT NULL,
    e_hash_type character varying(3),
    e_organization character varying(50),
    e_password character varying(32) NOT NULL,
    e_password_unicode character varying(32),
    e_role_name character varying(40) NOT NULL
);


--
-- Name: e_t_zone; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_zone (
    e_id bigint NOT NULL,
    e_created_on timestamp without time zone NOT NULL,
    e_modified_on timestamp without time zone NOT NULL,
    e_esx_id bigint NOT NULL,
    e_name character varying(120) NOT NULL,
    e_sorting_field smallint NOT NULL,
    e_model_info_id bigint NOT NULL,
    e_map_id bigint NOT NULL
);


--
-- Name: e_t_zone_point; Type: TABLE; Schema: arc; Owner: -
--

CREATE TABLE arc.e_t_zone_point (
    e_id bigint NOT NULL,
    e_sorting_field smallint NOT NULL,
    e_x double precision NOT NULL,
    e_y double precision NOT NULL,
    e_zone_id bigint NOT NULL
);


--
-- Name: hibernate_sequence; Type: SEQUENCE; Schema: arc; Owner: -
--

CREATE SEQUENCE arc.hibernate_sequence
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_alarm_hist; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_alarm_hist (
    alarm_key integer NOT NULL,
    alarm_code character varying(5),
    alarm_body character varying(1024),
    recv_team_key integer,
    target_kind character varying(16),
    target_key integer,
    cre_date timestamp without time zone,
    read_yn boolean DEFAULT false,
    read_date timestamp without time zone,
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_alarm_hist_alarm_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_alarm_hist_alarm_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_alarm_hist_alarm_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_alarm_hist_alarm_key_seq OWNED BY vision.aq_alarm_hist.alarm_key;


--
-- Name: aq_alarm_msg; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_alarm_msg (
    alarm_code character varying(5),
    alarm_name character varying(32),
    message character varying(1024)
);


--
-- Name: aq_asset; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_asset (
    asset_key integer NOT NULL,
    asset_type_key integer,
    asset_code character varying(45),
    asset_desc character varying(800),
    asset_state character varying(5) DEFAULT 'N'::character varying,
    mgmt_asset_type_key integer,
    mgmt_code character varying(45),
    manufacturer character varying(45),
    model character varying(45),
    state_mode character varying(5) DEFAULT 'A'::character varying,
    borrow_mode character varying(5) DEFAULT 'H'::character varying,
    last_clean_date timestamp without time zone,
    last_check_date timestamp without time zone,
    last_repair_date timestamp without time zone,
    reg_date timestamp without time zone,
    unreg_date timestamp without time zone,
    team_key integer,
    company_key integer,
    sync_state character varying(5) DEFAULT 'N'::character varying,
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_asset_asset_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_asset_asset_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_asset_asset_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_asset_asset_key_seq OWNED BY vision.aq_asset.asset_key;


--
-- Name: aq_asset_daily_check; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_asset_daily_check (
    check_key integer NOT NULL,
    check_date timestamp without time zone,
    check_user_no character varying(45),
    team_key integer,
    out_cnt integer DEFAULT 0,
    out_assets text,
    memo character varying(800),
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_asset_daily_check_check_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_asset_daily_check_check_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_asset_daily_check_check_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_asset_daily_check_check_key_seq OWNED BY vision.aq_asset_daily_check.check_key;


--
-- Name: aq_asset_legacy; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_asset_legacy (
    asset_key integer,
    target_kind character varying(5),
    target_key integer
);


--
-- Name: aq_asset_location_hist; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_asset_location_hist (
    hist_key integer NOT NULL,
    asset_key integer,
    building_key integer,
    map_key integer,
    zone_key integer,
    team_group_key integer,
    team_key integer,
    in_yn boolean DEFAULT false,
    in_date timestamp without time zone,
    out_date timestamp without time zone
);


--
-- Name: aq_asset_location_hist_hist_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_asset_location_hist_hist_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_asset_location_hist_hist_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_asset_location_hist_hist_key_seq OWNED BY vision.aq_asset_location_hist.hist_key;


--
-- Name: aq_asset_memo; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_asset_memo (
    memo_key integer NOT NULL,
    memo character varying(800),
    asset_key integer,
    cre_date timestamp without time zone,
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_asset_memo_memo_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_asset_memo_memo_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_asset_memo_memo_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_asset_memo_memo_key_seq OWNED BY vision.aq_asset_memo.memo_key;


--
-- Name: aq_asset_msg; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_asset_msg (
    msg_key integer NOT NULL,
    msg_body character varying(64),
    asset_key integer,
    tag_key bigint,
    tag_kind character varying(5),
    cre_user_key integer,
    cre_date timestamp without time zone,
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_asset_msg_msg_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_asset_msg_msg_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_asset_msg_msg_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_asset_msg_msg_key_seq OWNED BY vision.aq_asset_msg.msg_key;


--
-- Name: aq_asset_prop; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_asset_prop (
    asset_key integer,
    prop_key integer,
    prop_val character varying(128)
);


--
-- Name: aq_asset_state_hist; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_asset_state_hist (
    hist_key integer NOT NULL,
    asset_key integer,
    asset_state character varying(5),
    start_date timestamp without time zone,
    end_date timestamp without time zone,
    ing_yn boolean DEFAULT false,
    team_key integer,
    sub_team_key integer
);


--
-- Name: aq_asset_state_hist_hist_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_asset_state_hist_hist_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_asset_state_hist_hist_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_asset_state_hist_hist_key_seq OWNED BY vision.aq_asset_state_hist.hist_key;


--
-- Name: aq_asset_temperature_hist; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_asset_temperature_hist (
    hist_key integer NOT NULL,
    asset_key integer,
    sub_asset_key integer,
    temperature double precision DEFAULT (0)::double precision,
    humidity double precision DEFAULT (0)::double precision,
    battery double precision,
    cre_date timestamp without time zone
);


--
-- Name: aq_asset_temperature_hist_hist_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_asset_temperature_hist_hist_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_asset_temperature_hist_hist_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_asset_temperature_hist_hist_key_seq OWNED BY vision.aq_asset_temperature_hist.hist_key;


--
-- Name: aq_asset_type; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_asset_type (
    asset_type_key integer NOT NULL,
    asset_type_name character varying(45),
    asset_type_icon character varying(128),
    asset_type_sub_icon character varying(128),
    hide_yn boolean DEFAULT false,
    delete_yn boolean DEFAULT false,
    priority integer DEFAULT 0
);


--
-- Name: aq_asset_type_asset_type_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_asset_type_asset_type_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_asset_type_asset_type_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_asset_type_asset_type_key_seq OWNED BY vision.aq_asset_type.asset_type_key;


--
-- Name: aq_asset_type_prop; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_asset_type_prop (
    prop_key integer NOT NULL,
    prop_name character varying(45),
    asset_type_key integer
);


--
-- Name: aq_asset_type_prop_prop_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_asset_type_prop_prop_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_asset_type_prop_prop_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_asset_type_prop_prop_key_seq OWNED BY vision.aq_asset_type_prop.prop_key;


--
-- Name: aq_borrow_asset; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_borrow_asset (
    req_key integer,
    asset_key integer,
    state character varying(5),
    state_date timestamp without time zone,
    ret_user_no character varying(45),
    ret_date timestamp without time zone,
    memo character varying(800)
);


--
-- Name: aq_building; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_building (
    building_key integer,
    building_name character varying(45),
    underground_level integer DEFAULT 0,
    aboveground_level integer DEFAULT 1,
    priority integer DEFAULT 0,
    model_key bigint,
    company_key integer,
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_company; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_company (
    company_key integer NOT NULL,
    company_name character varying(64),
    company_domain character varying(64),
    company_logo character varying(64),
    use_tracking_func character varying(5) DEFAULT '-'::character varying,
    use_sensing_func character varying(5) DEFAULT '-'::character varying,
    loc_diff_time bigint DEFAULT 15000000
);


--
-- Name: aq_company_company_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_company_company_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_company_company_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_company_company_key_seq OWNED BY vision.aq_company.company_key;


--
-- Name: aq_config; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_config (
    arc_ip character varying(20),
    arc_id character varying(16),
    arc_pw character varying(32),
    vision_ip character varying(20),
    vision_id character varying(16),
    vision_pw character varying(32),
    vision_asset_type integer,
    context_path character varying(64),
    active_model_key bigint DEFAULT 0,
    loc_diff_time bigint DEFAULT 15000000,
    borrow_limit_time bigint DEFAULT 600000,
    use_darwin_yn boolean DEFAULT true,
    auto_cancel_limit_time bigint DEFAULT 600000,
    auto_return_limit_time bigint DEFAULT 3600000,
    ble_diff_time bigint DEFAULT 30000,
    darwin_ip character varying(20),
    darwin_port integer
);


--
-- Name: aq_event_action; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_event_action (
    event_key integer,
    asset_key integer,
    cre_user_key integer,
    cre_date timestamp without time zone,
    type character varying(10),
    comment character varying(128),
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_event_type; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_event_type (
    event_type_key integer NOT NULL,
    event_type_name character varying(45),
    event_rule character varying(45),
    priority integer DEFAULT 0,
    noti_sms_yn boolean DEFAULT true,
    noti_popup_yn boolean DEFAULT true,
    noti_win_popup_yn boolean DEFAULT true,
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_event_type_event_type_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_event_type_event_type_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_event_type_event_type_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_event_type_event_type_key_seq OWNED BY vision.aq_event_type.event_type_key;


--
-- Name: aq_events; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_events (
    event_key integer NOT NULL,
    event_type_key integer,
    event_rule character varying(45),
    event_state character varying(10),
    pos_building_key integer,
    pos_map_key integer,
    pos_zone_key integer,
    pos_x integer,
    pos_y integer,
    asset_key integer,
    tag_key bigint,
    tag_kind character varying(5),
    cre_date timestamp without time zone,
    recv_data character varying(512),
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_events_event_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_events_event_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_events_event_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_events_event_key_seq OWNED BY vision.aq_events.event_key;


--
-- Name: aq_legacy_api; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_legacy_api (
    req_key integer NOT NULL,
    req_param text,
    req_date timestamp without time zone,
    res_yn boolean,
    res_data text,
    res_date timestamp without time zone,
    req_type character varying(16)
);


--
-- Name: aq_legacy_api_req_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_legacy_api_req_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_legacy_api_req_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_legacy_api_req_key_seq OWNED BY vision.aq_legacy_api.req_key;


--
-- Name: aq_legacy_org; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_legacy_org (
    org_key integer NOT NULL,
    org_code character varying(32),
    login_yn boolean DEFAULT false
);


--
-- Name: aq_legacy_org_org_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_legacy_org_org_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_legacy_org_org_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_legacy_org_org_key_seq OWNED BY vision.aq_legacy_org.org_key;


--
-- Name: aq_legacy_sync; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_legacy_sync (
    sync_key integer NOT NULL,
    sync_type character varying(5),
    sync_date timestamp without time zone
);


--
-- Name: aq_legacy_sync_sync_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_legacy_sync_sync_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_legacy_sync_sync_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_legacy_sync_sync_key_seq OWNED BY vision.aq_legacy_sync.sync_key;


--
-- Name: aq_log_hist; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_log_hist (
    log_date timestamp without time zone,
    log_type character varying(16),
    login_id character varying(32),
    user_id character varying(32),
    success_yn boolean,
    client_ip character varying(32)
);


--
-- Name: aq_map; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_map (
    map_key integer,
    map_name character varying(64),
    map_floor character varying(5),
    map_path character varying(128),
    zone_html text,
    model_key bigint,
    building_key integer,
    delete_yn boolean DEFAULT false,
    map_type character varying(8)
);


--
-- Name: aq_mgmt_asset_type; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_mgmt_asset_type (
    mgmt_asset_type_key integer NOT NULL,
    mgmt_asset_type_name character varying(45),
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_mgmt_asset_type_mgmt_asset_type_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_mgmt_asset_type_mgmt_asset_type_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_mgmt_asset_type_mgmt_asset_type_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_mgmt_asset_type_mgmt_asset_type_key_seq OWNED BY vision.aq_mgmt_asset_type.mgmt_asset_type_key;


--
-- Name: aq_model; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_model (
    model_key bigint,
    model_name character varying(64),
    model_type character varying(64),
    size integer,
    version integer
);


--
-- Name: aq_req_borrow; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_req_borrow (
    req_key integer NOT NULL,
    req_cnt integer,
    req_user_no character varying(45),
    req_team_key integer,
    recv_team_key integer,
    asset_type_key integer,
    state character varying(5) DEFAULT 'REQ'::character varying,
    state_date timestamp without time zone,
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_req_borrow_req_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_req_borrow_req_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_req_borrow_req_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_req_borrow_req_key_seq OWNED BY vision.aq_req_borrow.req_key;


--
-- Name: aq_sub_asset; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_sub_asset (
    sub_asset_key integer NOT NULL,
    asset_key integer,
    tag_key bigint,
    tag_kind character varying(5) DEFAULT 'N'::character varying,
    pos_model_key bigint,
    pos_map_key integer,
    pos_zone_key integer,
    pos_x integer,
    pos_y integer,
    pos_detail character varying(128),
    status character varying(5),
    status_date timestamp without time zone,
    battery double precision DEFAULT (0)::double precision,
    last_upd_date timestamp without time zone,
    sync_state character varying(5) DEFAULT 'N'::character varying,
    delete_yn boolean DEFAULT false,
    pos_team_key character varying(64)
);


--
-- Name: aq_sub_asset_sub_asset_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_sub_asset_sub_asset_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_sub_asset_sub_asset_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_sub_asset_sub_asset_key_seq OWNED BY vision.aq_sub_asset.sub_asset_key;


--
-- Name: aq_team; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_team (
    team_key integer NOT NULL,
    team_id character varying(32),
    team_name character varying(64),
    team_group_key integer,
    priority integer DEFAULT 0,
    map_key integer,
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_team_group; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_team_group (
    team_group_key integer NOT NULL,
    team_group_name character varying(64),
    team_group_id character varying(32),
    company_key integer,
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_team_group_team_group_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_team_group_team_group_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_team_group_team_group_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_team_group_team_group_key_seq OWNED BY vision.aq_team_group.team_group_key;


--
-- Name: aq_team_redirect; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_team_redirect (
    origin_code character varying(32) NOT NULL,
    redirect_code character varying(32) NOT NULL,
    delete_yn boolean DEFAULT false NOT NULL
);


--
-- Name: aq_team_team_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_team_team_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_team_team_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_team_team_key_seq OWNED BY vision.aq_team.team_key;


--
-- Name: aq_team_user; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_team_user (
    team_key integer,
    user_key integer,
    manager_yn boolean DEFAULT false,
    old_priority boolean DEFAULT false,
    priority integer DEFAULT 0
);


--
-- Name: aq_temperature_tag; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_temperature_tag (
    tag_key integer NOT NULL,
    tag_id character varying(10),
    limit_type character varying(5) DEFAULT 'M'::character varying,
    min_temperature double precision DEFAULT (0)::double precision,
    max_temperature double precision DEFAULT (50)::double precision,
    manufacturer character varying(64),
    model character varying(45),
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_temperature_tag_tag_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_temperature_tag_tag_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_temperature_tag_tag_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_temperature_tag_tag_key_seq OWNED BY vision.aq_temperature_tag.tag_key;


--
-- Name: aq_user; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_user (
    user_key integer NOT NULL,
    user_id character varying(45),
    user_name character varying(128),
    passwd character varying(256),
    mobile character varying(20),
    company_key integer,
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_user_user_key_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.aq_user_user_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: aq_user_user_key_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.aq_user_user_key_seq OWNED BY vision.aq_user.user_key;


--
-- Name: aq_wifi_tag; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_wifi_tag (
    tag_key bigint,
    tag_type character varying(10),
    tag_type_key integer,
    mac character varying(25),
    swversion character varying(32),
    serial_number character varying(25),
    delete_yn boolean DEFAULT false
);


--
-- Name: aq_wifi_tag_type; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_wifi_tag_type (
    tag_type character varying(10),
    tag_type_key integer
);


--
-- Name: aq_zone; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.aq_zone (
    zone_key integer,
    zone_name character varying(64),
    polygon text,
    in_state character varying(5),
    zone_type character varying(5),
    name_pos character varying(5),
    team_key character varying(64),
    map_key integer,
    model_key bigint,
    model_zone_name character varying(64),
    delete_yn boolean DEFAULT false
);


--
-- Name: asset_group_checkpoint_telemetry; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_group_checkpoint_telemetry (
    asset_group_checkpoint_id integer CONSTRAINT asset_group_checkpoint_telem_asset_group_checkpoint_id_not_null NOT NULL,
    asset_id integer NOT NULL,
    type character varying(16) NOT NULL,
    value real NOT NULL
);


--
-- Name: asset_group_checkpoint_times; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_group_checkpoint_times (
    id integer NOT NULL,
    asset_type_id integer NOT NULL,
    start_time integer NOT NULL,
    end_time integer NOT NULL,
    created timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: asset_group_checkpoint_times_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.asset_group_checkpoint_times_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_group_checkpoint_times_id_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.asset_group_checkpoint_times_id_seq OWNED BY vision.asset_group_checkpoint_times.id;


--
-- Name: asset_group_checkpoints; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_group_checkpoints (
    id integer NOT NULL,
    checkpoint_times_id integer NOT NULL,
    user_id character varying(100),
    latest boolean DEFAULT true NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    type character varying(16) NOT NULL,
    start_time integer NOT NULL,
    end_time integer NOT NULL,
    CONSTRAINT checkpoint_check_has_user CHECK ((NOT (((type)::text = 'check'::text) AND (user_id IS NULL)))),
    CONSTRAINT checkpoint_type CHECK (((type)::text = ANY (ARRAY[('check'::character varying)::text, ('miss'::character varying)::text])))
);


--
-- Name: asset_group_checkpoints_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.asset_group_checkpoints_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_group_checkpoints_id_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.asset_group_checkpoints_id_seq OWNED BY vision.asset_group_checkpoints.id;


--
-- Name: asset_group_notes; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_group_notes (
    id integer NOT NULL,
    asset_type_id integer NOT NULL,
    user_id character varying(100),
    user_name character varying(100) NOT NULL,
    note text NOT NULL,
    created timestamp without time zone NOT NULL
);


--
-- Name: asset_group_notes_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.asset_group_notes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_group_notes_id_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.asset_group_notes_id_seq OWNED BY vision.asset_group_notes.id;


--
-- Name: asset_groups_to_assets; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_groups_to_assets (
    asset_type_id integer NOT NULL,
    asset_id integer NOT NULL
);


--
-- Name: asset_groups_to_users; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_groups_to_users (
    asset_type_id integer NOT NULL,
    user_id character varying(100) NOT NULL
);


--
-- Name: asset_locations; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_locations (
    asset_id integer NOT NULL,
    map_id integer,
    zone_id integer,
    time_in_zone bigint NOT NULL,
    entered_zone_at timestamp without time zone NOT NULL,
    model_id bigint,
    id bigint NOT NULL,
    map_changed boolean DEFAULT false
);


--
-- Name: asset_locations_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.asset_locations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_locations_id_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.asset_locations_id_seq OWNED BY vision.asset_locations.id;


--
-- Name: asset_properties_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.asset_properties_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_properties; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_properties (
    id integer DEFAULT nextval('vision.asset_properties_id_seq'::regclass) NOT NULL,
    asset_id integer NOT NULL,
    asset_type_mongo_id character varying(50) NOT NULL,
    property_mongo_id character varying(50),
    value text,
    type character varying(50) NOT NULL,
    created timestamp without time zone DEFAULT now(),
    property_id integer
);


--
-- Name: asset_room_caregivers; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_room_caregivers (
    id integer NOT NULL,
    room_asset_id integer NOT NULL,
    person_asset_id integer,
    manual_name character varying(255),
    CONSTRAINT asset_room_caregivers_person_asset_id_and_manual_name_mutually_ CHECK ((((person_asset_id IS NULL) AND (manual_name IS NOT NULL)) OR ((person_asset_id IS NOT NULL) AND (manual_name IS NULL))))
);


--
-- Name: asset_room_caregivers_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.asset_room_caregivers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_room_caregivers_id_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.asset_room_caregivers_id_seq OWNED BY vision.asset_room_caregivers.id;


--
-- Name: asset_room_statuses; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_room_statuses (
    id bigint NOT NULL,
    room_asset_id integer NOT NULL,
    person_asset_id integer,
    room_status smallint NOT NULL,
    created timestamp with time zone DEFAULT now() NOT NULL,
    info character varying(255),
    CONSTRAINT asset_room_statuses_room_status_enum CHECK ((room_status = ANY (ARRAY[1, 2, 3])))
);


--
-- Name: asset_room_statuses_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.asset_room_statuses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_room_statuses_id_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.asset_room_statuses_id_seq OWNED BY vision.asset_room_statuses.id;


--
-- Name: asset_specs_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.asset_specs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_specs; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_specs (
    id integer DEFAULT nextval('vision.asset_specs_id_seq'::regclass) NOT NULL,
    specs text,
    type character varying(32),
    user_id character varying(100),
    key text,
    value text,
    map_id text,
    building_id text,
    asset_spec_id text,
    zone_id text,
    created timestamp without time zone DEFAULT now()
);


--
-- Name: asset_status_sets_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.asset_status_sets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_status_sets; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_status_sets (
    id integer DEFAULT nextval('vision.asset_status_sets_id_seq'::regclass) NOT NULL,
    name character varying(128) NOT NULL,
    deleted boolean DEFAULT false,
    created timestamp without time zone DEFAULT now(),
    disable_changes_when_charging boolean DEFAULT false
);


--
-- Name: asset_status_sets_to_asset_statuses; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_status_sets_to_asset_statuses (
    asset_status_set_id integer CONSTRAINT asset_status_sets_to_asset_statuse_asset_status_set_id_not_null NOT NULL,
    asset_status_id integer NOT NULL,
    created timestamp without time zone DEFAULT now()
);


--
-- Name: asset_status_sets_to_asset_types; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_status_sets_to_asset_types (
    asset_status_set_id integer NOT NULL,
    asset_type_id integer NOT NULL,
    created timestamp without time zone DEFAULT now()
);


--
-- Name: asset_status_times; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_status_times (
    id bigint NOT NULL,
    assets_to_asset_statuses_id bigint NOT NULL,
    entered_status timestamp without time zone NOT NULL,
    time_in_status bigint NOT NULL
);


--
-- Name: asset_status_times_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.asset_status_times_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_status_times_id_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.asset_status_times_id_seq OWNED BY vision.asset_status_times.id;


--
-- Name: asset_statuses_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.asset_statuses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_statuses; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_statuses (
    id integer DEFAULT nextval('vision.asset_statuses_id_seq'::regclass) NOT NULL,
    name character varying(64) NOT NULL,
    icon character varying(64) NOT NULL,
    deleted boolean DEFAULT false,
    created timestamp without time zone DEFAULT now(),
    special character varying(16),
    CONSTRAINT asset_status_special CHECK (((special IS NULL) OR ((special)::text = ANY (ARRAY[('default'::character varying)::text, ('in-charger'::character varying)::text]))))
);


--
-- Name: asset_type_title_properties; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_type_title_properties (
    asset_type_id integer NOT NULL,
    property_id integer NOT NULL,
    purpose character varying(16) NOT NULL,
    CONSTRAINT asset_type_title_properties_purposes CHECK ((((purpose)::text = 'primary_title'::text) OR ((purpose)::text = 'secondary_title'::text)))
);


--
-- Name: asset_types_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.asset_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_types; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.asset_types (
    id integer DEFAULT nextval('vision.asset_types_id_seq'::regclass) NOT NULL,
    parent_type_id integer,
    icon character varying(128),
    name character varying(128) NOT NULL,
    description text,
    card_desc text,
    engine_asset_group_id character varying(32),
    version integer,
    created timestamp without time zone DEFAULT now(),
    category character varying(16),
    ordinal integer DEFAULT 1 NOT NULL,
    checkpoint boolean DEFAULT false NOT NULL,
    temperature_unit character(1),
    CONSTRAINT asset_types_category CHECK (((category IS NULL) OR ((category)::text = ANY (ARRAY[('asset'::character varying)::text, ('person'::character varying)::text, ('sensor'::character varying)::text, ('room'::character varying)::text])))),
    CONSTRAINT sensor_has_temperature_unit CHECK ((NOT (((category)::text = 'sensor'::text) AND (ordinal = 1) AND (temperature_unit IS NULL))))
);


--
-- Name: assets_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.assets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: assets; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.assets (
    id integer DEFAULT nextval('vision.assets_id_seq'::regclass) NOT NULL,
    engine_asset_id bigint,
    asset_type_id integer NOT NULL,
    mac character varying(50),
    tag_id character varying(50),
    created timestamp without time zone DEFAULT now(),
    tag_type character varying(16),
    primary_title character varying(128),
    secondary_title character varying(128),
    external_id character varying(128),
    CONSTRAINT assets_tag_type_tag_id_mac_null_or_not_null_constraint CHECK ((((tag_type IS NULL) AND (tag_id IS NULL) AND (mac IS NULL)) OR ((tag_type IS NOT NULL) AND (tag_id IS NOT NULL) AND (mac IS NOT NULL)))),
    CONSTRAINT numeric_tag_id CHECK (((tag_id)::text ~ '^[0-9]+$'::text))
);


--
-- Name: assets_to_asset_statuses; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.assets_to_asset_statuses (
    asset_id integer NOT NULL,
    status_set_id integer NOT NULL,
    status_id integer NOT NULL,
    active boolean DEFAULT true NOT NULL,
    created timestamp without time zone DEFAULT now() NOT NULL,
    id bigint NOT NULL
);


--
-- Name: assets_to_asset_statuses_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.assets_to_asset_statuses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: assets_to_asset_statuses_id_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.assets_to_asset_statuses_id_seq OWNED BY vision.assets_to_asset_statuses.id;


--
-- Name: e_t_tableau; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.e_t_tableau (
    e_check character varying(16) NOT NULL
);


--
-- Name: event_actions; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.event_actions (
    id integer NOT NULL,
    event_id integer NOT NULL,
    type character varying(16) NOT NULL,
    "time" timestamp without time zone NOT NULL,
    remark text,
    user_id character varying(100),
    CONSTRAINT event_actions_type CHECK (((type)::text = ANY (ARRAY[('close'::character varying)::text, ('cancel'::character varying)::text, ('comment'::character varying)::text, ('accept'::character varying)::text, ('decline'::character varying)::text, ('sensor muted'::character varying)::text, ('create'::character varying)::text, ('label'::character varying)::text])))
);


--
-- Name: event_actions_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.event_actions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: event_actions_id_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.event_actions_id_seq OWNED BY vision.event_actions.id;


--
-- Name: event_log_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.event_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: event_log; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.event_log (
    id integer DEFAULT nextval('vision.event_log_id_seq'::regclass) NOT NULL,
    event_id integer NOT NULL,
    event_timestamp bigint NOT NULL,
    event_status character varying(64) NOT NULL,
    asset_id integer,
    asset_primary_title character varying(128),
    asset_secondary_title character varying(128),
    location_building_id integer,
    location_building_name character varying(128),
    location_map_id integer,
    location_map_name character varying(128),
    location_zone_id integer,
    location_zone_name character varying(128),
    rule_id integer NOT NULL,
    rule_name character varying(128),
    location_zone_group_id bigint,
    location_zone_group_name character varying(128),
    CONSTRAINT valid_event_status CHECK (((event_status)::text = ANY (ARRAY[('open'::character varying)::text, ('closed'::character varying)::text, ('in-progress'::character varying)::text])))
);


--
-- Name: event_rule_schedules; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.event_rule_schedules (
    event_rule_id integer NOT NULL,
    sun boolean,
    mon boolean,
    tue boolean,
    wed boolean,
    thu boolean,
    fri boolean,
    sat boolean,
    time_from integer NOT NULL,
    time_to integer NOT NULL,
    created timestamp without time zone DEFAULT now(),
    schedule_enabled boolean,
    CONSTRAINT day_selected CHECK (((sun IS NOT NULL) OR (mon IS NOT NULL) OR (tue IS NOT NULL) OR (wed IS NOT NULL) OR (thu IS NOT NULL) OR (fri IS NOT NULL) OR (sat IS NOT NULL)))
);


--
-- Name: event_rule_trigger_locations_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.event_rule_trigger_locations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: event_rule_trigger_locations; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.event_rule_trigger_locations (
    id integer DEFAULT nextval('vision.event_rule_trigger_locations_id_seq'::regclass) NOT NULL,
    event_rule_trigger_id integer NOT NULL,
    type text NOT NULL,
    location_id integer,
    CONSTRAINT location_id_not_null_when_type_not_all_and_not_empty CHECK (((type = 'all'::text) OR (type = 'empty'::text) OR (location_id IS NOT NULL)))
);


--
-- Name: event_rule_trigger_targets_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.event_rule_trigger_targets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: event_rule_trigger_targets; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.event_rule_trigger_targets (
    id integer DEFAULT nextval('vision.event_rule_trigger_targets_id_seq'::regclass) NOT NULL,
    event_rule_trigger_id integer NOT NULL,
    type text NOT NULL,
    target_id integer,
    CONSTRAINT type_not_all_target_id_not_null_constraint CHECK ((((type = 'all'::text) AND (target_id IS NULL)) OR ((type <> 'all'::text) AND (target_id IS NOT NULL))))
);


--
-- Name: event_rule_triggers_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.event_rule_triggers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: event_rule_triggers; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.event_rule_triggers (
    id integer DEFAULT nextval('vision.event_rule_triggers_id_seq'::regclass) NOT NULL,
    event_rule_id integer NOT NULL,
    type text NOT NULL,
    button_1 boolean DEFAULT false,
    button_2 boolean DEFAULT false,
    menu_button boolean DEFAULT false,
    motion_in_move boolean DEFAULT false,
    telemetry_use_delay boolean DEFAULT false,
    telemetry_minutes integer,
    battery_min_level integer,
    dwell_is_dwell boolean DEFAULT false,
    dwell_time integer,
    par_level_low_limit integer,
    par_level_high_limit integer,
    area_enter boolean DEFAULT false,
    telemetry_selected_type character varying(32),
    telemetry_use_custom_limits boolean DEFAULT false,
    telemetry_selected_custom_limit_type character varying(16),
    telemetry_above_value_1 numeric(10,3),
    telemetry_above_value_2 numeric(10,3),
    telemetry_below_value_1 numeric(10,3),
    telemetry_below_value_2 numeric(10,3),
    trigger_after boolean DEFAULT false,
    trigger_after_minutes integer,
    tag_active_inactive_before boolean DEFAULT false,
    tag_active_inactive_minutes integer,
    telemetry_use_both_probes_to_trigger boolean,
    safety_switch_confirm_timeout integer,
    button_1_long boolean DEFAULT false,
    button_2_long boolean DEFAULT false,
    par_level_area_type character varying(16),
    par_level_area_id bigint,
    external_switch_1 character varying(6),
    external_switch_2 character varying(6),
    suppress_when_charging boolean DEFAULT false,
    status_id integer,
    status_id_condition character varying(8),
    CONSTRAINT event_rule_triggers_status_id_condition CHECK (((status_id_condition IS NULL) OR ((status_id_condition)::text = ANY (ARRAY[('match'::character varying)::text, ('exclude'::character varying)::text])))),
    CONSTRAINT external_switch_status CHECK ((((external_switch_1 IS NULL) OR ((external_switch_1)::text = ANY (ARRAY[('open'::character varying)::text, ('closed'::character varying)::text]))) AND ((external_switch_2 IS NULL) OR ((external_switch_2)::text = ANY (ARRAY[('open'::character varying)::text, ('closed'::character varying)::text]))))),
    CONSTRAINT par_level_area_type_values CHECK (((par_level_area_type IS NULL) OR ((par_level_area_type)::text = ANY (ARRAY[('map'::character varying)::text, ('zone'::character varying)::text, ('zone-group'::character varying)::text])))),
    CONSTRAINT telemetry_selected_type_not_null CHECK ((((type = 'telemetry'::text) AND (telemetry_selected_type IS NOT NULL)) OR ((type <> 'telemetry'::text) AND (telemetry_selected_type IS NULL))))
);


--
-- Name: event_rules_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.event_rules_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: event_rules; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.event_rules (
    id integer DEFAULT nextval('vision.event_rules_id_seq'::regclass) NOT NULL,
    rule integer,
    version integer NOT NULL,
    engine_id character varying(32),
    disabled boolean DEFAULT false,
    deleted boolean DEFAULT false,
    name text,
    description text,
    created timestamp without time zone DEFAULT now(),
    expired timestamp without time zone,
    action text,
    model_id bigint NOT NULL,
    created_by_user character varying(100)
);


--
-- Name: event_tag_messages; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.event_tag_messages (
    event_id integer NOT NULL,
    asset_id integer NOT NULL,
    message character varying(512) NOT NULL,
    zone_id bigint,
    map_id bigint,
    model_id bigint
);


--
-- Name: event_telemetry; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.event_telemetry (
    event_id integer NOT NULL,
    type character varying(16) NOT NULL,
    value real NOT NULL,
    low real NOT NULL,
    high real NOT NULL
);


--
-- Name: event_types_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.event_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: event_types; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.event_types (
    id integer DEFAULT nextval('vision.event_types_id_seq'::regclass) NOT NULL,
    name character varying(128) NOT NULL,
    active boolean DEFAULT true
);


--
-- Name: events_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: events; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.events (
    id integer DEFAULT nextval('vision.events_id_seq'::regclass) NOT NULL,
    engine_asset_id bigint,
    engine_tag_id character varying(30),
    closing_time timestamp without time zone,
    position_observation text,
    asset_info text,
    event_rule_info text,
    cancelled boolean,
    closed boolean,
    "timestamp" timestamp without time zone NOT NULL,
    type character varying(50) NOT NULL,
    actions text,
    par_info text,
    created timestamp without time zone DEFAULT now(),
    asset_id integer,
    asset_type_id integer,
    event_rule_id integer,
    event_rule_version integer,
    building_id integer,
    map_id integer,
    zone_id integer,
    confirmed_on timestamp without time zone,
    confirmation_trigger character varying(32),
    CONSTRAINT event_confirmed_status_parameters CHECK ((((confirmed_on IS NULL) AND (confirmation_trigger IS NULL)) OR ((confirmed_on IS NOT NULL) AND (((confirmation_trigger)::text = 'none'::text) OR ((confirmation_trigger)::text = 'system'::text) OR ((confirmation_trigger)::text = 'originator'::text)))))
);


--
-- Name: events_to_event_types; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.events_to_event_types (
    event_id integer NOT NULL,
    event_type_id integer NOT NULL
);


--
-- Name: last_processed_emsg; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.last_processed_emsg (
    event_time bigint NOT NULL
);


--
-- Name: last_time_of_missed_checkpoint_run; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.last_time_of_missed_checkpoint_run (
    "timestamp" timestamp without time zone NOT NULL
);


--
-- Name: model_change_log_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.model_change_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: model_change_log; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.model_change_log (
    id integer DEFAULT nextval('vision.model_change_log_id_seq'::regclass) NOT NULL,
    model_id bigint NOT NULL,
    cause_id integer NOT NULL,
    cause_action character varying(16) NOT NULL,
    cause_type character varying(16) NOT NULL,
    effect_id integer NOT NULL,
    effect_type character varying(16) NOT NULL,
    effect_severity character varying(8) NOT NULL,
    effect_action character varying(32) NOT NULL,
    is_processed boolean DEFAULT false,
    processed_by character varying(32) DEFAULT NULL::character varying,
    processed timestamp without time zone
);


--
-- Name: models; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.models (
    id bigint NOT NULL,
    active boolean DEFAULT false,
    created timestamp without time zone DEFAULT now()
);


--
-- Name: par_counts; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.par_counts (
    id bigint NOT NULL,
    asset_type_id integer NOT NULL,
    area_type character varying(16) NOT NULL,
    area_id integer NOT NULL,
    model_id integer NOT NULL,
    par_count integer NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    CONSTRAINT par_counts_type CHECK (((area_type)::text = ANY (ARRAY[('map'::character varying)::text, ('zone'::character varying)::text, ('zone-group'::character varying)::text])))
);


--
-- Name: par_counts_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.par_counts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: par_counts_id_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.par_counts_id_seq OWNED BY vision.par_counts.id;


--
-- Name: par_counts_to_events; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.par_counts_to_events (
    par_count_id bigint NOT NULL,
    event_id integer NOT NULL
);


--
-- Name: patient_notes; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.patient_notes (
    id integer NOT NULL,
    patient_asset_id integer NOT NULL,
    note character varying(255),
    user_name character varying(100) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: patient_notes_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.patient_notes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: patient_notes_id_seq; Type: SEQUENCE OWNED BY; Schema: vision; Owner: -
--

ALTER SEQUENCE vision.patient_notes_id_seq OWNED BY vision.patient_notes.id;


--
-- Name: properties_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.properties_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: properties; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.properties (
    id integer DEFAULT nextval('vision.properties_id_seq'::regclass) NOT NULL,
    mongo_id character varying(64),
    property_group_id integer NOT NULL,
    label character varying(32) NOT NULL,
    type character varying(32) NOT NULL,
    created timestamp without time zone DEFAULT now()
);


--
-- Name: property_groups_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.property_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: property_groups; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.property_groups (
    id integer DEFAULT nextval('vision.property_groups_id_seq'::regclass) NOT NULL,
    mongo_id character varying(64),
    name character varying(32) NOT NULL,
    created timestamp without time zone DEFAULT now()
);


--
-- Name: property_groups_to_asset_types; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.property_groups_to_asset_types (
    property_group_id integer NOT NULL,
    asset_type_id integer NOT NULL
);


--
-- Name: report_types_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.report_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: reports_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.reports_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: saved_searches_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.saved_searches_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: saved_searches; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.saved_searches (
    id integer DEFAULT nextval('vision.saved_searches_id_seq'::regclass) NOT NULL,
    user_id character varying(100) NOT NULL,
    name character varying(128) NOT NULL,
    spec text NOT NULL,
    created timestamp without time zone DEFAULT now(),
    context character varying(16) NOT NULL,
    is_default boolean DEFAULT false,
    CONSTRAINT saved_searches_context CHECK (((context)::text = ANY (ARRAY[('telemetry'::character varying)::text, ('position'::character varying)::text, ('locations'::character varying)::text, ('rooms'::character varying)::text])))
);


--
-- Name: schema_migration_log; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.schema_migration_log (
    version integer NOT NULL,
    name character varying(64) NOT NULL,
    description character varying(256)
);


--
-- Name: sensor_limits_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.sensor_limits_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sensor_limits; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.sensor_limits (
    id integer DEFAULT nextval('vision.sensor_limits_id_seq'::regclass) NOT NULL,
    asset_id integer NOT NULL,
    high double precision NOT NULL,
    low double precision NOT NULL,
    type character varying(50) NOT NULL,
    created timestamp without time zone DEFAULT now(),
    CONSTRAINT valid_sensor_type CHECK (((type)::text = ANY (ARRAY[('temperature'::character varying)::text, ('temperature2'::character varying)::text, ('humidity'::character varying)::text])))
);


--
-- Name: tableau_file_versions; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.tableau_file_versions (
    type character varying(16) NOT NULL,
    name character varying(64) NOT NULL,
    version integer NOT NULL,
    datasource_type character varying(32),
    minor_version integer DEFAULT 0 NOT NULL,
    package character varying(128),
    CONSTRAINT tableau_file_versions_datasource_type CHECK (((datasource_type IS NULL) OR ((datasource_type)::text = ANY (ARRAY[('full-refresh-extract'::character varying)::text, ('incremental-refresh-extract'::character varying)::text, ('live-datasource'::character varying)::text])))),
    CONSTRAINT tableau_file_versions_type CHECK ((((type)::text = 'datasource'::text) OR ((type)::text = 'workbook'::text)))
);


--
-- Name: user_groups_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.user_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_groups; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.user_groups (
    id integer DEFAULT nextval('vision.user_groups_id_seq'::regclass) NOT NULL,
    external_id character varying(64) NOT NULL,
    name character varying(50) NOT NULL,
    created timestamp without time zone DEFAULT now()
);


--
-- Name: user_groups_to_asset_property_values; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.user_groups_to_asset_property_values (
    user_group_id integer NOT NULL,
    property_id integer NOT NULL,
    asset_type_id integer NOT NULL,
    created timestamp without time zone DEFAULT now(),
    value character varying(850)
);


--
-- Name: user_groups_to_asset_types; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.user_groups_to_asset_types (
    user_group_id integer NOT NULL,
    asset_type_id integer NOT NULL,
    created timestamp without time zone DEFAULT now()
);


--
-- Name: users; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.users (
    id character varying(100) NOT NULL,
    name character varying(100) NOT NULL,
    role character varying(100),
    created timestamp without time zone DEFAULT now(),
    first_name character varying(128),
    last_name character varying(128),
    email_1 character varying(255),
    email_2 character varying(255),
    phone_1 character varying(64),
    phone_2 character varying(64),
    phone_3 character varying(64),
    signature character varying(128),
    report_access boolean DEFAULT false,
    asset_id integer,
    use_12_hour_clock boolean DEFAULT true
);


--
-- Name: zone_group_types_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.zone_group_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: zone_group_types; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.zone_group_types (
    id integer DEFAULT nextval('vision.zone_group_types_id_seq'::regclass) NOT NULL,
    name character varying(64),
    version integer DEFAULT 0,
    created timestamp without time zone DEFAULT now()
);


--
-- Name: zone_groups_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.zone_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: zone_groups; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.zone_groups (
    id integer DEFAULT nextval('vision.zone_groups_id_seq'::regclass) NOT NULL,
    zone_group_type_id integer NOT NULL,
    name character varying(32) NOT NULL,
    color character varying(8) NOT NULL,
    created timestamp without time zone DEFAULT now()
);


--
-- Name: zones_id_seq; Type: SEQUENCE; Schema: vision; Owner: -
--

CREATE SEQUENCE vision.zones_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: zones; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.zones (
    name character varying(64),
    map_id integer NOT NULL,
    area text NOT NULL,
    created timestamp without time zone DEFAULT now(),
    zone_id integer NOT NULL,
    id integer DEFAULT nextval('vision.zones_id_seq'::regclass) NOT NULL,
    model_id bigint NOT NULL
);


--
-- Name: zones_to_zone_groups; Type: TABLE; Schema: vision; Owner: -
--

CREATE TABLE vision.zones_to_zone_groups (
    zone_group_id integer NOT NULL,
    zone_id integer NOT NULL
);


--
-- Name: aq_alarm_hist alarm_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_alarm_hist ALTER COLUMN alarm_key SET DEFAULT nextval('vision.aq_alarm_hist_alarm_key_seq'::regclass);


--
-- Name: aq_asset asset_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_asset ALTER COLUMN asset_key SET DEFAULT nextval('vision.aq_asset_asset_key_seq'::regclass);


--
-- Name: aq_asset_daily_check check_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_asset_daily_check ALTER COLUMN check_key SET DEFAULT nextval('vision.aq_asset_daily_check_check_key_seq'::regclass);


--
-- Name: aq_asset_location_hist hist_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_asset_location_hist ALTER COLUMN hist_key SET DEFAULT nextval('vision.aq_asset_location_hist_hist_key_seq'::regclass);


--
-- Name: aq_asset_memo memo_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_asset_memo ALTER COLUMN memo_key SET DEFAULT nextval('vision.aq_asset_memo_memo_key_seq'::regclass);


--
-- Name: aq_asset_msg msg_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_asset_msg ALTER COLUMN msg_key SET DEFAULT nextval('vision.aq_asset_msg_msg_key_seq'::regclass);


--
-- Name: aq_asset_state_hist hist_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_asset_state_hist ALTER COLUMN hist_key SET DEFAULT nextval('vision.aq_asset_state_hist_hist_key_seq'::regclass);


--
-- Name: aq_asset_temperature_hist hist_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_asset_temperature_hist ALTER COLUMN hist_key SET DEFAULT nextval('vision.aq_asset_temperature_hist_hist_key_seq'::regclass);


--
-- Name: aq_asset_type asset_type_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_asset_type ALTER COLUMN asset_type_key SET DEFAULT nextval('vision.aq_asset_type_asset_type_key_seq'::regclass);


--
-- Name: aq_asset_type_prop prop_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_asset_type_prop ALTER COLUMN prop_key SET DEFAULT nextval('vision.aq_asset_type_prop_prop_key_seq'::regclass);


--
-- Name: aq_company company_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_company ALTER COLUMN company_key SET DEFAULT nextval('vision.aq_company_company_key_seq'::regclass);


--
-- Name: aq_event_type event_type_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_event_type ALTER COLUMN event_type_key SET DEFAULT nextval('vision.aq_event_type_event_type_key_seq'::regclass);


--
-- Name: aq_events event_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_events ALTER COLUMN event_key SET DEFAULT nextval('vision.aq_events_event_key_seq'::regclass);


--
-- Name: aq_legacy_api req_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_legacy_api ALTER COLUMN req_key SET DEFAULT nextval('vision.aq_legacy_api_req_key_seq'::regclass);


--
-- Name: aq_legacy_org org_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_legacy_org ALTER COLUMN org_key SET DEFAULT nextval('vision.aq_legacy_org_org_key_seq'::regclass);


--
-- Name: aq_legacy_sync sync_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_legacy_sync ALTER COLUMN sync_key SET DEFAULT nextval('vision.aq_legacy_sync_sync_key_seq'::regclass);


--
-- Name: aq_mgmt_asset_type mgmt_asset_type_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_mgmt_asset_type ALTER COLUMN mgmt_asset_type_key SET DEFAULT nextval('vision.aq_mgmt_asset_type_mgmt_asset_type_key_seq'::regclass);


--
-- Name: aq_req_borrow req_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_req_borrow ALTER COLUMN req_key SET DEFAULT nextval('vision.aq_req_borrow_req_key_seq'::regclass);


--
-- Name: aq_sub_asset sub_asset_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_sub_asset ALTER COLUMN sub_asset_key SET DEFAULT nextval('vision.aq_sub_asset_sub_asset_key_seq'::regclass);


--
-- Name: aq_team team_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_team ALTER COLUMN team_key SET DEFAULT nextval('vision.aq_team_team_key_seq'::regclass);


--
-- Name: aq_team_group team_group_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_team_group ALTER COLUMN team_group_key SET DEFAULT nextval('vision.aq_team_group_team_group_key_seq'::regclass);


--
-- Name: aq_temperature_tag tag_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_temperature_tag ALTER COLUMN tag_key SET DEFAULT nextval('vision.aq_temperature_tag_tag_key_seq'::regclass);


--
-- Name: aq_user user_key; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.aq_user ALTER COLUMN user_key SET DEFAULT nextval('vision.aq_user_user_key_seq'::regclass);


--
-- Name: asset_group_checkpoint_times id; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_checkpoint_times ALTER COLUMN id SET DEFAULT nextval('vision.asset_group_checkpoint_times_id_seq'::regclass);


--
-- Name: asset_group_checkpoints id; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_checkpoints ALTER COLUMN id SET DEFAULT nextval('vision.asset_group_checkpoints_id_seq'::regclass);


--
-- Name: asset_group_notes id; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_group_notes ALTER COLUMN id SET DEFAULT nextval('vision.asset_group_notes_id_seq'::regclass);


--
-- Name: asset_locations id; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_locations ALTER COLUMN id SET DEFAULT nextval('vision.asset_locations_id_seq'::regclass);


--
-- Name: asset_room_caregivers id; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_room_caregivers ALTER COLUMN id SET DEFAULT nextval('vision.asset_room_caregivers_id_seq'::regclass);


--
-- Name: asset_room_statuses id; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_room_statuses ALTER COLUMN id SET DEFAULT nextval('vision.asset_room_statuses_id_seq'::regclass);


--
-- Name: asset_status_times id; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.asset_status_times ALTER COLUMN id SET DEFAULT nextval('vision.asset_status_times_id_seq'::regclass);


--
-- Name: assets_to_asset_statuses id; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.assets_to_asset_statuses ALTER COLUMN id SET DEFAULT nextval('vision.assets_to_asset_statuses_id_seq'::regclass);


--
-- Name: event_actions id; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.event_actions ALTER COLUMN id SET DEFAULT nextval('vision.event_actions_id_seq'::regclass);


--
-- Name: par_counts id; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.par_counts ALTER COLUMN id SET DEFAULT nextval('vision.par_counts_id_seq'::regclass);


--
-- Name: patient_notes id; Type: DEFAULT; Schema: vision; Owner: -
--

ALTER TABLE ONLY vision.patient_notes ALTER COLUMN id SET DEFAULT nextval('vision.patient_notes_id_seq'::regclass);


--
-- PostgreSQL database dump complete
--



SELECT format('ALTER DATABASE %I SET search_path = "$user", public, vision, arc', current_database()) \gexec


ALTER ROLE acloud SET search_path TO vision, public;