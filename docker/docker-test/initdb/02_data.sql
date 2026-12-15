\set ON_ERROR_STOP on
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
BEGIN;

-- vision.aq_alarm_msg: 9행
INSERT INTO vision.aq_alarm_msg ("alarm_code", "alarm_name", "message") OVERRIDING SYSTEM VALUE VALUES
('1', '대여신청', '[DEPT]에서 [CONTS]에 대한 대여를 요청하였습니다.'),
('2', '대여수락', '[DEPT]에서 [CONTS]에 대한 대여 요청을 수락하였습니다.'),
('3', '대여거절', '[DEPT]에서 [CONTS]에 대한 대여 요청을 거절하였습니다.'),
('4', '대여취소(자동)', '[DEPT]로 요청한 [CONTS]에 대한 요청은 10분동안 미응답으로 자동취소되었습니다.'),
('5', '대여취소', '[ASSET] 대여를 취소하였습니다. 자동반납 처리가 완료되었습니다.'),
('6', '수리완료', '[ASSET] 기기에 대한 수리가 완료되었습니다.'),
('7', '점검완료', '[ASSET] 기기에 대한 점검이 완료되었습니다.'),
('8', '확인불가', '[ASSET] 기기의 위치를 확인할 수 없습니다.'),
('9', '자동반납', '[ASSET] 1시간 동안 인수하지 않아 자동반납 처리되었습니다.');

-- vision.aq_config: 1행
INSERT INTO vision.aq_config ("arc_ip", "arc_id", "arc_pw", "vision_ip", "vision_id", "vision_pw", "vision_asset_type", "context_path", "active_model_key", "loc_diff_time", "borrow_limit_time", "use_darwin_yn", "auto_cancel_limit_time", "auto_return_limit_time", "ble_diff_time", "darwin_ip", "darwin_port") OVERRIDING SYSTEM VALUE VALUES
('localhost', 'admin', '', 'localhost', 'admin', '', '2', 'C:/RTLSWeb/apache_tomcat_v8.0.53/webapps/ac', '1524968437', '1800000', '600000', 't', '600000', '3600000', '30000', '119.6.6.157', '22503');
COMMIT;
ANALYZE;
