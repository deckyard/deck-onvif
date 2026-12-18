# SPDX-License-Identifier: LGPL-3.0-only
# SPDX-FileCopyrightText: Copyright (C) 2026 mplx <mplx@jennifer-lang.dev>
# pragma-jennifer-version: >=0.29.0

# onvif - replies recorded from onvif_simple_server (roleoroleo, commit
# 7a2e335c, GPL-3.0, run in a throwaway container) on 2026-11-14: SOAP 1.2,
# prefix SOAP-ENV, faults with nested ter: subcodes and wsa5 headers,
# HTTP 400 for an authentication failure. Each is a fake answer:
# status, headers, an empty line, the body. Spliced into onvif_test.j.

# GetSystemDateAndTime, unsigned
def const SIM_TIME as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tds="http://www.onvif.org/ver10/device/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body>' +
    '<tds:GetSystemDateAndTimeResponse><tds:SystemDateAndTime><tt:DateTimeType>' +
    'Manual</tt:DateTimeType><tt:DaylightSavings>false</tt:DaylightSavings><tt:TimeZone><tt:TZ>' +
    'UTC0</tt:TZ></tt:TimeZone><tt:UTCDateTime><tt:Time><tt:Hour>19</tt:Hour><tt:Minute>' +
    '32</tt:Minute><tt:Second>4</tt:Second></tt:Time><tt:Date><tt:Year>2026</tt:Year><tt:Month>' +
    '11</tt:Month><tt:Day>14</tt:Day></tt:Date></tt:UTCDateTime><tt:LocalDateTime><tt:Time>' +
    '<tt:Hour>19</tt:Hour><tt:Minute>32</tt:Minute><tt:Second>4</tt:Second></tt:Time><tt:Date>' +
    '<tt:Year>2026</tt:Year><tt:Month>11</tt:Month><tt:Day>14</tt:Day></tt:Date>' +
    '</tt:LocalDateTime></tds:SystemDateAndTime></tds:GetSystemDateAndTimeResponse>' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# GetDeviceInformation
def const SIM_INFO as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tds="http://www.onvif.org/ver10/device/wsdl"><SOAP-ENV:Body>' +
    '<tds:GetDeviceInformationResponse><tds:Manufacturer>OnvifSim</tds:Manufacturer><tds:Model>' +
    'SimCam</tds:Model><tds:FirmwareVersion>0.0.1-sim</tds:FirmwareVersion><tds:SerialNumber>' +
    'SIM0000000001</tds:SerialNumber><tds:HardwareId>SIMHW1</tds:HardwareId>' +
    '</tds:GetDeviceInformationResponse></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# GetServices, IncludeCapability false
def const SIM_SERVICES as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><!-- TODO: 8 variant templates exist for GetServices ' +
    '(ptz/no_ptz x media2/no_media2 x with_capabilities/without). When updating ONVIF spec ' +
    'service version numbers, ALL 8 files must be changed consistently. A past omission in this ' +
    'file set (GetServices_ptz_media2.xml left at 2017 versions) demonstrates the risk. -->' +
    '<SOAP-ENV:Envelope xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tds="http://www.onvif.org/ver10/device/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><tds:GetServicesResponse>' +
    '<tds:Service><tds:Namespace>http://www.onvif.org/ver10/device/wsdl</tds:Namespace>' +
    '<tds:XAddr>http://172.17.0.3:8080/onvif/device_service</tds:XAddr><tds:Version><tt:Major>' +
    '19</tt:Major><tt:Minor>12</tt:Minor></tds:Version></tds:Service><tds:Service><tds:Namespace>' +
    'http://www.onvif.org/ver10/events/wsdl</tds:Namespace><tds:XAddr>' +
    'http://172.17.0.3:8080/onvif/events_service</tds:XAddr><tds:Version><tt:Major>18</tt:Major>' +
    '<tt:Minor>6</tt:Minor></tds:Version></tds:Service><tds:Service><tds:Namespace>' +
    'http://www.onvif.org/ver20/ptz/wsdl</tds:Namespace><tds:XAddr>' +
    'http://172.17.0.3:8080/onvif/ptz_service</tds:XAddr><tds:Version><tt:Major>20</tt:Major>' +
    '<tt:Minor>12</tt:Minor></tds:Version></tds:Service><tds:Service><tds:Namespace>' +
    'http://www.onvif.org/ver10/media/wsdl</tds:Namespace><tds:XAddr>' +
    'http://172.17.0.3:8080/onvif/media_service</tds:XAddr><tds:Version><tt:Major>19</tt:Major>' +
    '<tt:Minor>6</tt:Minor></tds:Version></tds:Service><tds:Service><tds:Namespace>' +
    'http://www.onvif.org/ver10/deviceIO/wsdl</tds:Namespace><tds:XAddr>' +
    'http://172.17.0.3:8080/onvif/deviceio_service</tds:XAddr><tds:Version><tt:Major>' +
    '17</tt:Major><tt:Minor>12</tt:Minor></tds:Version></tds:Service><tds:Service><tds:Namespace>' +
    'http://www.onvif.org/ver20/media/wsdl</tds:Namespace><tds:XAddr>' +
    'http://172.17.0.3:8080/onvif/media2_service</tds:XAddr><tds:Version><tt:Major>17</tt:Major>' +
    '<tt:Minor>12</tt:Minor></tds:Version></tds:Service><tds:Service><tds:Namespace>' +
    'http://www.onvif.org/ver20/imaging/wsdl</tds:Namespace><tds:XAddr>' +
    'http://172.17.0.3:8080/onvif/imaging_service</tds:XAddr><tds:Version><tt:Major>2</tt:Major>' +
    '<tt:Minor>0</tt:Minor></tds:Version></tds:Service></tds:GetServicesResponse></SOAP-ENV:Body>' +
    '</SOAP-ENV:Envelope>';

# GetCapabilities, Category All
def const SIM_CAPABILITIES as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tds="http://www.onvif.org/ver10/device/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><tds:GetCapabilitiesResponse>' +
    '<tds:Capabilities><tt:Device><tt:XAddr>' +
    'http://172.17.0.3:8080/onvif/device_service</tt:XAddr><tt:Network><tt:IPFilter>' +
    'false</tt:IPFilter><tt:ZeroConfiguration>false</tt:ZeroConfiguration><tt:IPVersion6>' +
    'true</tt:IPVersion6><tt:DynDNS>false</tt:DynDNS></tt:Network><tt:System>' +
    '<tt:DiscoveryResolve>true</tt:DiscoveryResolve><tt:DiscoveryBye>true</tt:DiscoveryBye>' +
    '<tt:RemoteDiscovery>true</tt:RemoteDiscovery><tt:SystemBackup>false</tt:SystemBackup>' +
    '<tt:SystemLogging>false</tt:SystemLogging><tt:FirmwareUpgrade>false</tt:FirmwareUpgrade>' +
    '<tt:SupportedVersions><tt:Major>17</tt:Major><tt:Minor>6</tt:Minor></tt:SupportedVersions>' +
    '<tt:SupportedVersions><tt:Major>2</tt:Major><tt:Minor>6</tt:Minor></tt:SupportedVersions>' +
    '<tt:SupportedVersions><tt:Major>2</tt:Major><tt:Minor>4</tt:Minor></tt:SupportedVersions>' +
    '<tt:SupportedVersions><tt:Major>2</tt:Major><tt:Minor>0</tt:Minor></tt:SupportedVersions>' +
    '</tt:System><tt:IO/><tt:Security><tt:TLS1.1>false</tt:TLS1.1><tt:TLS1.2>false</tt:TLS1.2>' +
    '<tt:OnboardKeyGeneration>false</tt:OnboardKeyGeneration><tt:AccessPolicyConfig>' +
    'false</tt:AccessPolicyConfig><tt:X.509Token>false</tt:X.509Token><tt:SAMLToken>' +
    'false</tt:SAMLToken><tt:KerberosToken>false</tt:KerberosToken><tt:RELToken>' +
    'false</tt:RELToken></tt:Security></tt:Device><tt:Events><tt:XAddr>' +
    'http://172.17.0.3:8080/onvif/events_service</tt:XAddr><tt:WSSubscriptionPolicySupport>' +
    'false</tt:WSSubscriptionPolicySupport><tt:WSPullPointSupport>true</tt:WSPullPointSupport>' +
    '<tt:WSPausableSubscriptionManagerInterfaceSupport>' +
    'false</tt:WSPausableSubscriptionManagerInterfaceSupport></tt:Events><tt:Imaging><tt:XAddr>' +
    'http://172.17.0.3:8080/onvif/imaging_service</tt:XAddr></tt:Imaging><tt:Media><tt:XAddr>' +
    'http://172.17.0.3:8080/onvif/media_service</tt:XAddr><tt:StreamingCapabilities>' +
    '<tt:RTPMulticast>false</tt:RTPMulticast><tt:RTP_TCP>true</tt:RTP_TCP><tt:RTP_RTSP_TCP>' +
    'true</tt:RTP_RTSP_TCP></tt:StreamingCapabilities></tt:Media><tt:PTZ><tt:XAddr>' +
    'http://172.17.0.3:8080/onvif/ptz_service</tt:XAddr></tt:PTZ><tt:Extension><tt:DeviceIO>' +
    '<tt:XAddr>http://172.17.0.3:8080/onvif/deviceio_service</tt:XAddr><tt:VideoSources>' +
    '1</tt:VideoSources><tt:VideoOutputs>0</tt:VideoOutputs><tt:AudioSources>1</tt:AudioSources>' +
    '<tt:AudioOutputs>1</tt:AudioOutputs><tt:RelayOutputs>1</tt:RelayOutputs></tt:DeviceIO>' +
    '</tt:Extension></tds:Capabilities></tds:GetCapabilitiesResponse></SOAP-ENV:Body>' +
    '</SOAP-ENV:Envelope>';

# GetScopes
def const SIM_SCOPES as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tds="http://www.onvif.org/ver10/device/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><tds:GetScopesResponse>	    ' +
    '<tds:Scopes>
		<tt:ScopeDef>Fixed</tt:ScopeDef>
		<tt:ScopeItem>onvif://www.onvif.org/Profile/Streaming</tt:ScopeItem>
	    </tds:Scopes>
	    <tds:Scopes>
		<tt:ScopeDef>Fixed</tt:ScopeDef>
		<tt:ScopeItem>onvif://www.onvif.org/Profile/T</tt:ScopeItem>
	    </tds:Scopes>
	    <tds:Scopes>
		<tt:ScopeDef>Fixed</tt:ScopeDef>
		<tt:ScopeItem>onvif://www.onvif.org/hardware/SimCam</tt:ScopeItem>
	    </tds:Scopes>
	    <tds:Scopes>
		<tt:ScopeDef>Fixed</tt:ScopeDef>
		<tt:ScopeItem>onvif://www.onvif.org/name/OnvifSim</tt:ScopeItem>
	    </tds:Scopes>
</tds:GetScopesResponse></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# GetHostname
def const SIM_HOSTNAME as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tds="http://www.onvif.org/ver10/device/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><tds:GetHostnameResponse>' +
    '<tds:HostnameInformation><tt:FromDHCP>false</tt:FromDHCP><tt:Name>c9f524eca434</tt:Name>' +
    '</tds:HostnameInformation></tds:GetHostnameResponse></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# Media GetProfiles
def const SIM_PROFILES as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:trt="http://www.onvif.org/ver10/media/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><trt:GetProfilesResponse>' +
    '<trt:Profiles token="Profile_0" fixed="true"><tt:Name>Profile_0</tt:Name>' +
    '<tt:VideoSourceConfiguration token="VideoSourceConfigToken"><tt:Name>' +
    'VideoSourceConfig</tt:Name><tt:UseCount>2</tt:UseCount><tt:SourceToken>' +
    'VideoSourceToken</tt:SourceToken><tt:Bounds x="0" y="0" width="1920" height="1080"/>' +
    '</tt:VideoSourceConfiguration><tt:AudioSourceConfiguration token="AudioSourceConfigToken">' +
    '<tt:Name>AudioSourceConfig</tt:Name><tt:UseCount>2</tt:UseCount><tt:SourceToken>' +
    'AudioSourceToken</tt:SourceToken></tt:AudioSourceConfiguration>' +
    '<tt:VideoEncoderConfiguration token="Profile_0_VideoEncoderToken"><tt:Name>' +
    'Profile_0_VideoEncoder</tt:Name><tt:UseCount>1</tt:UseCount><tt:Encoding>H264</tt:Encoding>' +
    '<tt:Resolution><tt:Width>1920</tt:Width><tt:Height>1080</tt:Height></tt:Resolution>' +
    '<tt:Quality>100</tt:Quality><tt:RateControl><tt:FrameRateLimit>30</tt:FrameRateLimit>' +
    '<tt:EncodingInterval>1</tt:EncodingInterval><tt:BitrateLimit>5000</tt:BitrateLimit>' +
    '</tt:RateControl><tt:H264><tt:GovLength>40</tt:GovLength><tt:H264Profile>' +
    'High</tt:H264Profile></tt:H264><tt:Multicast><tt:Address><tt:Type>IPv4</tt:Type>' +
    '</tt:Address><tt:Port>0</tt:Port><tt:TTL>0</tt:TTL><tt:AutoStart>false</tt:AutoStart>' +
    '</tt:Multicast><tt:SessionTimeout>PT0S</tt:SessionTimeout></tt:VideoEncoderConfiguration>' +
    '<tt:AudioEncoderConfiguration token="Profile_0_AudioEncoderToken"><tt:Name>' +
    'Profile_0_AudioEncoder</tt:Name><tt:UseCount>1</tt:UseCount><tt:Encoding>AAC</tt:Encoding>' +
    '<tt:Bitrate>50</tt:Bitrate><tt:SampleRate>16</tt:SampleRate><tt:Multicast><tt:Address>' +
    '<tt:Type>IPv4</tt:Type></tt:Address><tt:Port>0</tt:Port><tt:TTL>0</tt:TTL><tt:AutoStart>' +
    'false</tt:AutoStart></tt:Multicast><tt:SessionTimeout>PT0S</tt:SessionTimeout>' +
    '</tt:AudioEncoderConfiguration><tt:PTZConfiguration token="PTZCfgToken" MoveRamp="0" ' +
    'PresetRamp="0" PresetTourRamp="0"><tt:Name>PTZCfg</tt:Name><tt:UseCount>0</tt:UseCount>' +
    '<tt:NodeToken>PTZNodeToken</tt:NodeToken><tt:DefaultAbsolutePantTiltPositionSpace>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/PositionGenericSpace</tt:' +
    'DefaultAbsolutePantTiltPositionSpace><tt:DefaultAbsoluteZoomPositionSpace>' +
    'http://www.onvif.org/ver10/tptz/ZoomSpaces/PositionGenericSpace</tt:' +
    'DefaultAbsoluteZoomPositionSpace><tt:DefaultRelativePanTiltTranslationSpace>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/TranslationGenericSpace</tt:' +
    'DefaultRelativePanTiltTranslationSpace><tt:DefaultRelativeZoomTranslationSpace>' +
    'http://www.onvif.org/ver10/tptz/ZoomSpaces/TranslationGenericSpace</tt:' +
    'DefaultRelativeZoomTranslationSpace><tt:DefaultContinuousPanTiltVelocitySpace>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/VelocityGenericSpace</tt:' +
    'DefaultContinuousPanTiltVelocitySpace><tt:DefaultContinuousZoomVelocitySpace>' +
    'http://www.onvif.org/ver10/tptz/ZoomSpaces/VelocityGenericSpace</tt:' +
    'DefaultContinuousZoomVelocitySpace><tt:DefaultPTZSpeed><tt:PanTilt x="1.0" y="1.0" ' +
    'space="http://www.onvif.org/ver10/tptz/PanTiltSpaces/GenericSpeedSpace"/><tt:Zoom x="1.0" ' +
    'space="http://www.onvif.org/ver10/tptz/ZoomSpaces/ZoomGenericSpeedSpace"/>' +
    '</tt:DefaultPTZSpeed><tt:DefaultPTZTimeout>PT00H00M05S</tt:DefaultPTZTimeout>' +
    '<tt:PanTiltLimits><tt:Range><tt:URI>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/PositionGenericSpace</tt:URI><tt:XRange>' +
    '<tt:Min>0.0</tt:Min><tt:Max>360.0</tt:Max></tt:XRange><tt:YRange><tt:Min>0.0</tt:Min>' +
    '<tt:Max>180.0</tt:Max></tt:YRange></tt:Range></tt:PanTiltLimits><tt:ZoomLimits><tt:Range>' +
    '<tt:URI>http://www.onvif.org/ver10/tptz/ZoomSpaces/PositionGenericSpace</tt:URI><tt:XRange>' +
    '<tt:Min>0.0</tt:Min><tt:Max>0.0</tt:Max></tt:XRange></tt:Range></tt:ZoomLimits>' +
    '<tt:Extension><tt:PTControlDirection><tt:EFlip><tt:Mode>OFF</tt:Mode></tt:EFlip><tt:Reverse>' +
    '<tt:Mode>OFF</tt:Mode></tt:Reverse></tt:PTControlDirection></tt:Extension>' +
    '</tt:PTZConfiguration></trt:Profiles><trt:Profiles token="Profile_1" fixed="true"><tt:Name>' +
    'Profile_1</tt:Name><tt:VideoSourceConfiguration token="VideoSourceConfigToken"><tt:Name>' +
    'VideoSourceConfig</tt:Name><tt:UseCount>2</tt:UseCount><tt:SourceToken>' +
    'VideoSourceToken</tt:SourceToken><tt:Bounds x="0" y="0" width="1920" height="1080"/>' +
    '</tt:VideoSourceConfiguration><tt:AudioSourceConfiguration token="AudioSourceConfigToken">' +
    '<tt:Name>AudioSourceConfig</tt:Name><tt:UseCount>2</tt:UseCount><tt:SourceToken>' +
    'AudioSourceToken</tt:SourceToken></tt:AudioSourceConfiguration>' +
    '<tt:VideoEncoderConfiguration token="Profile_1_VideoEncoderToken"><tt:Name>' +
    'Profile_1_VideoEncoder</tt:Name><tt:UseCount>1</tt:UseCount><tt:Encoding>H264</tt:Encoding>' +
    '<tt:Resolution><tt:Width>640</tt:Width><tt:Height>360</tt:Height></tt:Resolution>' +
    '<tt:Quality>100</tt:Quality><tt:RateControl><tt:FrameRateLimit>30</tt:FrameRateLimit>' +
    '<tt:EncodingInterval>1</tt:EncodingInterval><tt:BitrateLimit>5000</tt:BitrateLimit>' +
    '</tt:RateControl><tt:H264><tt:GovLength>40</tt:GovLength><tt:H264Profile>' +
    'Main</tt:H264Profile></tt:H264><tt:Multicast><tt:Address><tt:Type>IPv4</tt:Type>' +
    '</tt:Address><tt:Port>0</tt:Port><tt:TTL>0</tt:TTL><tt:AutoStart>false</tt:AutoStart>' +
    '</tt:Multicast><tt:SessionTimeout>PT0S</tt:SessionTimeout></tt:VideoEncoderConfiguration>' +
    '<tt:AudioEncoderConfiguration token="Profile_1_AudioEncoderToken"><tt:Name>' +
    'Profile_1_AudioEncoder</tt:Name><tt:UseCount>1</tt:UseCount><tt:Encoding>AAC</tt:Encoding>' +
    '<tt:Bitrate>50</tt:Bitrate><tt:SampleRate>16</tt:SampleRate><tt:Multicast><tt:Address>' +
    '<tt:Type>IPv4</tt:Type></tt:Address><tt:Port>0</tt:Port><tt:TTL>0</tt:TTL><tt:AutoStart>' +
    'false</tt:AutoStart></tt:Multicast><tt:SessionTimeout>PT0S</tt:SessionTimeout>' +
    '</tt:AudioEncoderConfiguration><tt:PTZConfiguration token="PTZCfgToken" MoveRamp="0" ' +
    'PresetRamp="0" PresetTourRamp="0"><tt:Name>PTZCfg</tt:Name><tt:UseCount>0</tt:UseCount>' +
    '<tt:NodeToken>PTZNodeToken</tt:NodeToken><tt:DefaultAbsolutePantTiltPositionSpace>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/PositionGenericSpace</tt:' +
    'DefaultAbsolutePantTiltPositionSpace><tt:DefaultAbsoluteZoomPositionSpace>' +
    'http://www.onvif.org/ver10/tptz/ZoomSpaces/PositionGenericSpace</tt:' +
    'DefaultAbsoluteZoomPositionSpace><tt:DefaultRelativePanTiltTranslationSpace>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/TranslationGenericSpace</tt:' +
    'DefaultRelativePanTiltTranslationSpace><tt:DefaultRelativeZoomTranslationSpace>' +
    'http://www.onvif.org/ver10/tptz/ZoomSpaces/TranslationGenericSpace</tt:' +
    'DefaultRelativeZoomTranslationSpace><tt:DefaultContinuousPanTiltVelocitySpace>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/VelocityGenericSpace</tt:' +
    'DefaultContinuousPanTiltVelocitySpace><tt:DefaultContinuousZoomVelocitySpace>' +
    'http://www.onvif.org/ver10/tptz/ZoomSpaces/VelocityGenericSpace</tt:' +
    'DefaultContinuousZoomVelocitySpace><tt:DefaultPTZSpeed><tt:PanTilt x="1.0" y="1.0" ' +
    'space="http://www.onvif.org/ver10/tptz/PanTiltSpaces/GenericSpeedSpace"/><tt:Zoom x="1.0" ' +
    'space="http://www.onvif.org/ver10/tptz/ZoomSpaces/ZoomGenericSpeedSpace"/>' +
    '</tt:DefaultPTZSpeed><tt:DefaultPTZTimeout>PT00H00M05S</tt:DefaultPTZTimeout>' +
    '<tt:PanTiltLimits><tt:Range><tt:URI>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/PositionGenericSpace</tt:URI><tt:XRange>' +
    '<tt:Min>0.0</tt:Min><tt:Max>360.0</tt:Max></tt:XRange><tt:YRange><tt:Min>0.0</tt:Min>' +
    '<tt:Max>180.0</tt:Max></tt:YRange></tt:Range></tt:PanTiltLimits><tt:ZoomLimits><tt:Range>' +
    '<tt:URI>http://www.onvif.org/ver10/tptz/ZoomSpaces/PositionGenericSpace</tt:URI><tt:XRange>' +
    '<tt:Min>0.0</tt:Min><tt:Max>0.0</tt:Max></tt:XRange></tt:Range></tt:ZoomLimits>' +
    '<tt:Extension><tt:PTControlDirection><tt:EFlip><tt:Mode>OFF</tt:Mode></tt:EFlip><tt:Reverse>' +
    '<tt:Mode>OFF</tt:Mode></tt:Reverse></tt:PTControlDirection></tt:Extension>' +
    '</tt:PTZConfiguration></trt:Profiles></trt:GetProfilesResponse></SOAP-ENV:Body>' +
    '</SOAP-ENV:Envelope>';

# Media GetStreamUri, Profile_0
def const SIM_STREAM as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:trt="http://www.onvif.org/ver10/media/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><trt:GetStreamUriResponse>' +
    '<trt:MediaUri><tt:Uri>rtsp://172.17.0.3:554/ch0_0.h264</tt:Uri><tt:InvalidAfterConnect>' +
    'false</tt:InvalidAfterConnect><tt:InvalidAfterReboot>false</tt:InvalidAfterReboot>' +
    '<tt:Timeout>PT0S</tt:Timeout></trt:MediaUri></trt:GetStreamUriResponse></SOAP-ENV:Body>' +
    '</SOAP-ENV:Envelope>';

# Media GetSnapshotUri
def const SIM_SNAPSHOT_URI as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:trt="http://www.onvif.org/ver10/media/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><trt:GetSnapshotUriResponse>' +
    '<trt:MediaUri><tt:Uri>http://172.17.0.3:8080/snapshot/snap.jpg</tt:Uri>' +
    '<tt:InvalidAfterConnect>false</tt:InvalidAfterConnect><tt:InvalidAfterReboot>' +
    'false</tt:InvalidAfterReboot><tt:Timeout>PT0S</tt:Timeout></trt:MediaUri>' +
    '</trt:GetSnapshotUriResponse></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# Media2 GetProfiles, Type All
def const SIM_PROFILES2 as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tr2="http://www.onvif.org/ver20/media/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><tr2:GetProfilesResponse>' +
    '<tr2:Profiles token="Profile_0" fixed="true"><tr2:Name>Profile_0</tr2:Name>' +
    '<tr2:Configurations><tr2:VideoSource ViewMode="Original" token="VideoSourceConfigToken">' +
    '<tt:Name>VideoSourceConfig</tt:Name><tt:UseCount>2</tt:UseCount><tt:SourceToken>' +
    'VideoSourceToken</tt:SourceToken><tt:Bounds x="0" y="0" width="1920" height="1080"/>' +
    '</tr2:VideoSource><tr2:AudioSource token="AudioSourceConfigToken"><tt:Name>' +
    'AudioSourceConfig</tt:Name><tt:UseCount>2</tt:UseCount><tt:SourceToken>' +
    'AudioSourceToken</tt:SourceToken></tr2:AudioSource><tr2:VideoEncoder Profile="High" ' +
    'GovLength="40" token="Profile_0_VideoEncoderToken"><tt:Name>Profile_0_VideoEncoder</tt:Name>' +
    '<tt:UseCount>1</tt:UseCount><tt:Encoding>H264</tt:Encoding><tt:Resolution><tt:Width>' +
    '1920</tt:Width><tt:Height>1080</tt:Height></tt:Resolution><tt:Quality>10</tt:Quality>' +
    '<tt:RateControl><tt:FrameRateLimit>30</tt:FrameRateLimit><tt:BitrateLimit>' +
    '5000</tt:BitrateLimit></tt:RateControl><tt:Multicast><tt:Address><tt:Type>IPv4</tt:Type>' +
    '</tt:Address><tt:Port>0</tt:Port><tt:TTL>0</tt:TTL><tt:AutoStart>false</tt:AutoStart>' +
    '</tt:Multicast></tr2:VideoEncoder><tr2:AudioEncoder token="Profile_0_AudioEncoderToken">' +
    '<tt:Name>Profile_0_AudioEncoder</tt:Name><tt:UseCount>1</tt:UseCount><tt:Encoding>' +
    'MPEG4-GENERIC</tt:Encoding><tt:Bitrate>50</tt:Bitrate><tt:SampleRate>16</tt:SampleRate>' +
    '<tt:Multicast><tt:Address><tt:Type>IPv4</tt:Type></tt:Address><tt:Port>0</tt:Port><tt:TTL>' +
    '0</tt:TTL><tt:AutoStart>false</tt:AutoStart></tt:Multicast></tr2:AudioEncoder><tr2:PTZ ' +
    'token="PTZCfgToken"><tt:Name>PTZCfg</tt:Name><tt:UseCount>0</tt:UseCount><tt:NodeToken>' +
    'PTZNodeToken</tt:NodeToken><tt:DefaultAbsolutePantTiltPositionSpace>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/PositionGenericSpace</tt:' +
    'DefaultAbsolutePantTiltPositionSpace><tt:DefaultAbsoluteZoomPositionSpace>' +
    'http://www.onvif.org/ver10/tptz/ZoomSpaces/PositionGenericSpace</tt:' +
    'DefaultAbsoluteZoomPositionSpace><tt:DefaultRelativePanTiltTranslationSpace>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/TranslationGenericSpace</tt:' +
    'DefaultRelativePanTiltTranslationSpace><tt:DefaultRelativeZoomTranslationSpace>' +
    'http://www.onvif.org/ver10/tptz/ZoomSpaces/TranslationGenericSpace</tt:' +
    'DefaultRelativeZoomTranslationSpace><tt:DefaultContinuousPanTiltVelocitySpace>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/VelocityGenericSpace</tt:' +
    'DefaultContinuousPanTiltVelocitySpace><tt:DefaultContinuousZoomVelocitySpace>' +
    'http://www.onvif.org/ver10/tptz/ZoomSpaces/VelocityGenericSpace</tt:' +
    'DefaultContinuousZoomVelocitySpace><tt:DefaultPTZSpeed><tt:PanTilt x="1.0" y="1.0" ' +
    'space="http://www.onvif.org/ver10/tptz/PanTiltSpaces/GenericSpeedSpace"/><tt:Zoom x="1.0" ' +
    'space="http://www.onvif.org/ver10/tptz/ZoomSpaces/ZoomGenericSpeedSpace"/>' +
    '</tt:DefaultPTZSpeed><tt:DefaultPTZTimeout>PT00H00M05S</tt:DefaultPTZTimeout>' +
    '<tt:PanTiltLimits><tt:Range><tt:URI>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/PositionGenericSpace</tt:URI><tt:XRange>' +
    '<tt:Min>0.0</tt:Min><tt:Max>360.0</tt:Max></tt:XRange><tt:YRange><tt:Min>0.0</tt:Min>' +
    '<tt:Max>180.0</tt:Max></tt:YRange></tt:Range></tt:PanTiltLimits><tt:ZoomLimits><tt:Range>' +
    '<tt:URI>http://www.onvif.org/ver10/tptz/ZoomSpaces/PositionGenericSpace</tt:URI><tt:XRange>' +
    '<tt:Min>0.0</tt:Min><tt:Max>0.0</tt:Max></tt:XRange></tt:Range></tt:ZoomLimits>' +
    '<tt:Extension><tt:PTControlDirection><tt:EFlip><tt:Mode>OFF</tt:Mode></tt:EFlip><tt:Reverse>' +
    '<tt:Mode>OFF</tt:Mode></tt:Reverse></tt:PTControlDirection></tt:Extension></tr2:PTZ>' +
    '<tr2:AudioOutput token="AudioOutputConfigToken"><tt:Name>AudioOutputConfig</tt:Name>' +
    '<tt:UseCount>2</tt:UseCount><tt:OutputToken>AudioOutputToken</tt:OutputToken>' +
    '<tt:SendPrimacy>www.onvif.org/ver20/HalfDuplex/Client</tt:SendPrimacy><tt:OutputLevel>' +
    '1</tt:OutputLevel></tr2:AudioOutput><tr2:AudioDecoder token="Profile_0_AudioDecoderToken">' +
    '<tt:Name>Profile_0_AudioDecoder</tt:Name><tt:UseCount>1</tt:UseCount></tr2:AudioDecoder>' +
    '</tr2:Configurations></tr2:Profiles><tr2:Profiles token="Profile_1" fixed="true"><tr2:Name>' +
    'Profile_1</tr2:Name><tr2:Configurations><tr2:VideoSource ViewMode="Original" ' +
    'token="VideoSourceConfigToken"><tt:Name>VideoSourceConfig</tt:Name><tt:UseCount>' +
    '2</tt:UseCount><tt:SourceToken>VideoSourceToken</tt:SourceToken><tt:Bounds x="0" y="0" ' +
    'width="1920" height="1080"/></tr2:VideoSource><tr2:AudioSource ' +
    'token="AudioSourceConfigToken"><tt:Name>AudioSourceConfig</tt:Name><tt:UseCount>' +
    '2</tt:UseCount><tt:SourceToken>AudioSourceToken</tt:SourceToken></tr2:AudioSource>' +
    '<tr2:VideoEncoder Profile="Main" GovLength="40" token="Profile_1_VideoEncoderToken">' +
    '<tt:Name>Profile_1_VideoEncoder</tt:Name><tt:UseCount>1</tt:UseCount><tt:Encoding>' +
    'H264</tt:Encoding><tt:Resolution><tt:Width>640</tt:Width><tt:Height>360</tt:Height>' +
    '</tt:Resolution><tt:Quality>10</tt:Quality><tt:RateControl><tt:FrameRateLimit>' +
    '30</tt:FrameRateLimit><tt:BitrateLimit>5000</tt:BitrateLimit></tt:RateControl><tt:Multicast>' +
    '<tt:Address><tt:Type>IPv4</tt:Type></tt:Address><tt:Port>0</tt:Port><tt:TTL>0</tt:TTL>' +
    '<tt:AutoStart>false</tt:AutoStart></tt:Multicast></tr2:VideoEncoder><tr2:AudioEncoder ' +
    'token="Profile_1_AudioEncoderToken"><tt:Name>Profile_1_AudioEncoder</tt:Name><tt:UseCount>' +
    '1</tt:UseCount><tt:Encoding>MPEG4-GENERIC</tt:Encoding><tt:Bitrate>50</tt:Bitrate>' +
    '<tt:SampleRate>16</tt:SampleRate><tt:Multicast><tt:Address><tt:Type>IPv4</tt:Type>' +
    '</tt:Address><tt:Port>0</tt:Port><tt:TTL>0</tt:TTL><tt:AutoStart>false</tt:AutoStart>' +
    '</tt:Multicast></tr2:AudioEncoder><tr2:PTZ token="PTZCfgToken"><tt:Name>PTZCfg</tt:Name>' +
    '<tt:UseCount>0</tt:UseCount><tt:NodeToken>PTZNodeToken</tt:NodeToken>' +
    '<tt:DefaultAbsolutePantTiltPositionSpace>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/PositionGenericSpace</tt:' +
    'DefaultAbsolutePantTiltPositionSpace><tt:DefaultAbsoluteZoomPositionSpace>' +
    'http://www.onvif.org/ver10/tptz/ZoomSpaces/PositionGenericSpace</tt:' +
    'DefaultAbsoluteZoomPositionSpace><tt:DefaultRelativePanTiltTranslationSpace>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/TranslationGenericSpace</tt:' +
    'DefaultRelativePanTiltTranslationSpace><tt:DefaultRelativeZoomTranslationSpace>' +
    'http://www.onvif.org/ver10/tptz/ZoomSpaces/TranslationGenericSpace</tt:' +
    'DefaultRelativeZoomTranslationSpace><tt:DefaultContinuousPanTiltVelocitySpace>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/VelocityGenericSpace</tt:' +
    'DefaultContinuousPanTiltVelocitySpace><tt:DefaultContinuousZoomVelocitySpace>' +
    'http://www.onvif.org/ver10/tptz/ZoomSpaces/VelocityGenericSpace</tt:' +
    'DefaultContinuousZoomVelocitySpace><tt:DefaultPTZSpeed><tt:PanTilt x="1.0" y="1.0" ' +
    'space="http://www.onvif.org/ver10/tptz/PanTiltSpaces/GenericSpeedSpace"/><tt:Zoom x="1.0" ' +
    'space="http://www.onvif.org/ver10/tptz/ZoomSpaces/ZoomGenericSpeedSpace"/>' +
    '</tt:DefaultPTZSpeed><tt:DefaultPTZTimeout>PT00H00M05S</tt:DefaultPTZTimeout>' +
    '<tt:PanTiltLimits><tt:Range><tt:URI>' +
    'http://www.onvif.org/ver10/tptz/PanTiltSpaces/PositionGenericSpace</tt:URI><tt:XRange>' +
    '<tt:Min>0.0</tt:Min><tt:Max>360.0</tt:Max></tt:XRange><tt:YRange><tt:Min>0.0</tt:Min>' +
    '<tt:Max>180.0</tt:Max></tt:YRange></tt:Range></tt:PanTiltLimits><tt:ZoomLimits><tt:Range>' +
    '<tt:URI>http://www.onvif.org/ver10/tptz/ZoomSpaces/PositionGenericSpace</tt:URI><tt:XRange>' +
    '<tt:Min>0.0</tt:Min><tt:Max>0.0</tt:Max></tt:XRange></tt:Range></tt:ZoomLimits>' +
    '<tt:Extension><tt:PTControlDirection><tt:EFlip><tt:Mode>OFF</tt:Mode></tt:EFlip><tt:Reverse>' +
    '<tt:Mode>OFF</tt:Mode></tt:Reverse></tt:PTControlDirection></tt:Extension></tr2:PTZ>' +
    '</tr2:Configurations></tr2:Profiles></tr2:GetProfilesResponse></SOAP-ENV:Body>' +
    '</SOAP-ENV:Envelope>';

# Media2 GetStreamUri, RtspUnicast
def const SIM_STREAM2 as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tr2="http://www.onvif.org/ver20/media/wsdl"><SOAP-ENV:Body><tr2:GetStreamUriResponse>' +
    '<tr2:Uri>rtsp://172.17.0.3:554/ch0_0.h264</tr2:Uri></tr2:GetStreamUriResponse>' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# Media2 GetSnapshotUri
def const SIM_SNAPSHOT_URI2 as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tr2="http://www.onvif.org/ver20/media/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><tr2:GetSnapshotUriResponse>' +
    '<tr2:Uri>http://172.17.0.3:8080/snapshot/snap.jpg</tr2:Uri></tr2:GetSnapshotUriResponse>' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# PTZ GetStatus
def const SIM_PTZ_STATUS as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tptz="http://www.onvif.org/ver20/ptz/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><tptz:GetStatusResponse>' +
    '<tptz:PTZStatus><tt:Position><tt:PanTilt x="180.000000" y="90.000000" ' +
    'space="http://www.onvif.org/ver10/tptz/PanTiltSpaces/PositionGenericSpace" /><tt:Zoom ' +
    'x="0.000000" space="http://www.onvif.org/ver10/tptz/ZoomSpaces/PositionGenericSpace" />' +
    '</tt:Position><tt:MoveStatus><tt:PanTilt>IDLE</tt:PanTilt><tt:Zoom>IDLE</tt:Zoom>' +
    '</tt:MoveStatus><tt:UtcTime>2026-11-14T19:32:04Z</tt:UtcTime></tptz:PTZStatus>' +
    '</tptz:GetStatusResponse></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# PTZ ContinuousMove
def const SIM_CONTINUOUS as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tptz="http://www.onvif.org/ver20/ptz/wsdl"><SOAP-ENV:Body>' +
    '<tptz:ContinuousMoveResponse/></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# PTZ Stop
def const SIM_STOP as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tptz="http://www.onvif.org/ver20/ptz/wsdl"><SOAP-ENV:Body><tptz:StopResponse/>' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# PTZ AbsoluteMove
def const SIM_ABSOLUTE as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tptz="http://www.onvif.org/ver20/ptz/wsdl"><SOAP-ENV:Body><tptz:AbsoluteMoveResponse/>' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# PTZ AbsoluteMove out of the node's space: ter:InvalidArgVal/ter:InvalidPosition
def const SIM_INVALID_POSITION as string init "500\nContent-Type: application/soap+xml\n\n" +
    '<SOAP-ENV:Envelope xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:wsa5="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wsrf-rw="http://docs.oasis-open.org/wsrf/rw-2" ' +
    'xmlns:wsntw="http://docs.oasis-open.org/wsn/bw-2" ' +
    'xmlns:ter="http://www.onvif.org/ver10/error"><SOAP-ENV:Header><wsa5:MessageID>' +
    '"urn:uuid:76931fac-dab2-46c2-8b87-6ae33f9a62d7"</wsa5:MessageID><wsa5:ReplyTo ' +
    'SOAP-ENV:mustUnderstand="true"><wsa5:Address>http://172.17.0.3:8080/onvif</wsa5:Address>' +
    '</wsa5:ReplyTo><wsa5:To SOAP-ENV:mustUnderstand="true">' +
    'http://172.17.0.3:8080/onvif/ptz_service</wsa5:To><wsa5:Action ' +
    'SOAP-ENV:mustUnderstand="true">http://www.w3.org/2005/08/addressing/soap/fault</wsa5:Action>' +
    '</SOAP-ENV:Header><SOAP-ENV:Body><SOAP-ENV:Fault><SOAP-ENV:Code><SOAP-ENV:Value>' +
    'SOAP-ENV:Sender</SOAP-ENV:Value><SOAP-ENV:Subcode><SOAP-ENV:Value>' +
    'ter:InvalidArgVal</SOAP-ENV:Value><SOAP-ENV:Subcode><SOAP-ENV:Value>' +
    'ter:InvalidPosition</SOAP-ENV:Value></SOAP-ENV:Subcode></SOAP-ENV:Subcode></SOAP-ENV:Code>' +
    '<SOAP-ENV:Reason><SOAP-ENV:Text xml:lang="en">Invalid position</SOAP-ENV:Text>' +
    '</SOAP-ENV:Reason><SOAP-ENV:Node>' +
    'http://www.w3.org/2003/05/soap-envelope/node/ultimateReceiver</SOAP-ENV:Node><SOAP-ENV:Role>' +
    'http://www.w3.org/2003/05/soap-envelope/role/ultimateReceiver</SOAP-ENV:Role>' +
    '<SOAP-ENV:Detail><SOAP-ENV:Text>The requested position is out of bounds</SOAP-ENV:Text>' +
    '</SOAP-ENV:Detail></SOAP-ENV:Fault></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# PTZ RelativeMove
def const SIM_RELATIVE as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tptz="http://www.onvif.org/ver20/ptz/wsdl"><SOAP-ENV:Body><tptz:RelativeMoveResponse/>' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# PTZ SetPreset Door
def const SIM_SET_PRESET as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="utf-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tptz="http://www.onvif.org/ver20/ptz/wsdl"><SOAP-ENV:Body><tptz:SetPresetResponse>' +
    '<tptz:PresetToken>PresetToken_1</tptz:PresetToken></tptz:SetPresetResponse></SOAP-ENV:Body>' +
    '</SOAP-ENV:Envelope>';

# PTZ GetPresets
def const SIM_PRESETS as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tptz="http://www.onvif.org/ver20/ptz/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><tptz:GetPresetsResponse>' +
    '<tptz:Preset token="PresetToken_1"><tt:Name>Door</tt:Name><tt:PTZPosition><tt:PanTilt ' +
    'x="90.0" y="45.0"/><tt:Zoom x="0.0"/></tt:PTZPosition></tptz:Preset>' +
    '</tptz:GetPresetsResponse></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# PTZ GotoPreset
def const SIM_GOTO_PRESET as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tptz="http://www.onvif.org/ver20/ptz/wsdl"><SOAP-ENV:Body><tptz:GotoPresetResponse/>' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# PTZ RemovePreset
def const SIM_REMOVE_PRESET as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="utf-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tptz="http://www.onvif.org/ver20/ptz/wsdl"><SOAP-ENV:Body><tptz:RemovePresetResponse/>' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# PTZ GotoPreset of a removed preset: ter:InvalidArgVal/ter:NoToken
def const SIM_NO_TOKEN as string init "500\nContent-Type: application/soap+xml\n\n" +
    '<SOAP-ENV:Envelope xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:wsa5="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wsrf-rw="http://docs.oasis-open.org/wsrf/rw-2" ' +
    'xmlns:wsntw="http://docs.oasis-open.org/wsn/bw-2" ' +
    'xmlns:ter="http://www.onvif.org/ver10/error"><SOAP-ENV:Header><wsa5:MessageID>' +
    '"urn:uuid:76931fac-dab2-46c2-8b87-6ae33f9a62d7"</wsa5:MessageID><wsa5:ReplyTo ' +
    'SOAP-ENV:mustUnderstand="true"><wsa5:Address>http://172.17.0.3:8080/onvif</wsa5:Address>' +
    '</wsa5:ReplyTo><wsa5:To SOAP-ENV:mustUnderstand="true">' +
    'http://172.17.0.3:8080/onvif/ptz_service</wsa5:To><wsa5:Action ' +
    'SOAP-ENV:mustUnderstand="true">http://www.w3.org/2005/08/addressing/soap/fault</wsa5:Action>' +
    '</SOAP-ENV:Header><SOAP-ENV:Body><SOAP-ENV:Fault><SOAP-ENV:Code><SOAP-ENV:Value>' +
    'SOAP-ENV:Sender</SOAP-ENV:Value><SOAP-ENV:Subcode><SOAP-ENV:Value>' +
    'ter:InvalidArgVal</SOAP-ENV:Value><SOAP-ENV:Subcode><SOAP-ENV:Value>' +
    'ter:NoToken</SOAP-ENV:Value></SOAP-ENV:Subcode></SOAP-ENV:Subcode></SOAP-ENV:Code>' +
    '<SOAP-ENV:Reason><SOAP-ENV:Text xml:lang="en">No token</SOAP-ENV:Text></SOAP-ENV:Reason>' +
    '<SOAP-ENV:Node>http://www.w3.org/2003/05/soap-envelope/node/ultimateReceiver</SOAP-ENV:Node>' +
    '<SOAP-ENV:Role>http://www.w3.org/2003/05/soap-envelope/role/ultimateReceiver</SOAP-ENV:Role>' +
    '<SOAP-ENV:Detail><SOAP-ENV:Text>The requested preset token does not exist</SOAP-ENV:Text>' +
    '</SOAP-ENV:Detail></SOAP-ENV:Fault></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# Imaging GetImagingSettings
def const SIM_IMAGING as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:timg="http://www.onvif.org/ver20/imaging/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body>' +
    '<timg:GetImagingSettingsResponse><timg:ImagingSettings><tt:Brightness>0.5000</tt:Brightness>' +
    '<tt:ColorSaturation>0.5000</tt:ColorSaturation><tt:Contrast>0.5000</tt:Contrast>' +
    '<tt:Exposure><tt:Mode>AUTO</tt:Mode></tt:Exposure><tt:Focus><tt:AutoFocusMode>' +
    'MANUAL</tt:AutoFocusMode></tt:Focus><tt:IrCutFilter>ON</tt:IrCutFilter><tt:Sharpness>' +
    '0.5000</tt:Sharpness><tt:WideDynamicRange><tt:Mode>OFF</tt:Mode></tt:WideDynamicRange>' +
    '<tt:WhiteBalance><tt:Mode>AUTO</tt:Mode></tt:WhiteBalance></timg:ImagingSettings>' +
    '</timg:GetImagingSettingsResponse></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# Imaging GetOptions
def const SIM_IMAGING_OPTIONS as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:timg="http://www.onvif.org/ver20/imaging/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><timg:GetOptionsResponse>' +
    '<timg:ImagingOptions><tt:Brightness><tt:Min>0</tt:Min><tt:Max>1</tt:Max></tt:Brightness>' +
    '<tt:ColorSaturation><tt:Min>0</tt:Min><tt:Max>1</tt:Max></tt:ColorSaturation><tt:Contrast>' +
    '<tt:Min>0</tt:Min><tt:Max>1</tt:Max></tt:Contrast><tt:Exposure><tt:Mode>AUTO</tt:Mode>' +
    '<tt:Mode>MANUAL</tt:Mode></tt:Exposure><tt:Focus><tt:AutoFocusModes>AUTO</tt:AutoFocusModes>' +
    '<tt:AutoFocusModes>MANUAL</tt:AutoFocusModes></tt:Focus><tt:IrCutFilterModes>' +
    'ON</tt:IrCutFilterModes><tt:IrCutFilterModes>OFF</tt:IrCutFilterModes><tt:Sharpness><tt:Min>' +
    '0</tt:Min><tt:Max>1</tt:Max></tt:Sharpness><tt:WideDynamicRange><tt:Mode>ON</tt:Mode>' +
    '<tt:Mode>OFF</tt:Mode></tt:WideDynamicRange><tt:WhiteBalance><tt:Mode>AUTO</tt:Mode>' +
    '<tt:Mode>MANUAL</tt:Mode></tt:WhiteBalance></timg:ImagingOptions></timg:GetOptionsResponse>' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# Imaging SetImagingSettings
def const SIM_SET_IMAGING as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:SOAP-ENC="http://www.w3.org/2003/05/soap-encoding" ' +
    'xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" ' +
    'xmlns:xsd="http://www.w3.org/2001/XMLSchema" ' +
    'xmlns:chan="http://schemas.microsoft.com/ws/2005/02/duplex" ' +
    'xmlns:wsa5="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wsnt="http://docs.oasis-open.org/wsn/b-2" ' +
    'xmlns:wsrfbf="http://docs.oasis-open.org/wsrf/bf-2" ' +
    'xmlns:xmime="http://tempuri.org/xmime.xsd" ' +
    'xmlns:xop="http://www.w3.org/2004/08/xop/include" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema" ' +
    'xmlns:wstop="http://docs.oasis-open.org/wsn/t-1" ' +
    'xmlns:tds="http://www.onvif.org/ver10/device/wsdl" ' +
    'xmlns:tev="http://www.onvif.org/ver10/events/wsdl" ' +
    'xmlns:tmd="http://www.onvif.org/ver10/deviceIO/wsdl" ' +
    'xmlns:tptz="http://www.onvif.org/ver20/ptz/wsdl" ' +
    'xmlns:trt="http://www.onvif.org/ver10/media/wsdl" ' +
    'xmlns:tr2="http://www.onvif.org/ver20/media/wsdl" ' +
    'xmlns:timg="http://www.onvif.org/ver20/imaging/wsdl" ' +
    'xmlns:wsu="http://docs.oasis-open.org/wss/2004/01/' +
    'oasis-200401-wss-wssecurity-utility-1.0.xsd" xmlns:xenc="http://www.w3.org/2001/04/xmlenc#" ' +
    'xmlns:wsc="http://docs.oasis-open.org/ws-sx/ws-secureconversation/200512" ' +
    'xmlns:wsse="http://docs.oasis-open.org/wss/2004/01/' +
    'oasis-200401-wss-wssecurity-secext-1.0.xsd"><SOAP-ENV:Body><timg:SetImagingSettingsResponse ' +
    '/></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# Imaging GetMoveOptions
def const SIM_MOVE_OPTIONS as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:timg="http://www.onvif.org/ver20/imaging/wsdl" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema"><SOAP-ENV:Body><timg:GetMoveOptionsResponse>' +
    '<timg:MoveOptions><tt:Continuous><tt:Speed><tt:Min>-1</tt:Min><tt:Max>1</tt:Max></tt:Speed>' +
    '</tt:Continuous></timg:MoveOptions></timg:GetMoveOptionsResponse></SOAP-ENV:Body>' +
    '</SOAP-ENV:Envelope>';

# Imaging Move, Continuous
def const SIM_FOCUS_MOVE as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:SOAP-ENC="http://www.w3.org/2003/05/soap-encoding" ' +
    'xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" ' +
    'xmlns:xsd="http://www.w3.org/2001/XMLSchema" ' +
    'xmlns:chan="http://schemas.microsoft.com/ws/2005/02/duplex" ' +
    'xmlns:wsa5="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wsnt="http://docs.oasis-open.org/wsn/b-2" ' +
    'xmlns:wsrfbf="http://docs.oasis-open.org/wsrf/bf-2" ' +
    'xmlns:xmime="http://tempuri.org/xmime.xsd" ' +
    'xmlns:xop="http://www.w3.org/2004/08/xop/include" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema" ' +
    'xmlns:wstop="http://docs.oasis-open.org/wsn/t-1" ' +
    'xmlns:tds="http://www.onvif.org/ver10/device/wsdl" ' +
    'xmlns:tev="http://www.onvif.org/ver10/events/wsdl" ' +
    'xmlns:tmd="http://www.onvif.org/ver10/deviceIO/wsdl" ' +
    'xmlns:tptz="http://www.onvif.org/ver20/ptz/wsdl" ' +
    'xmlns:trt="http://www.onvif.org/ver10/media/wsdl" ' +
    'xmlns:tr2="http://www.onvif.org/ver20/media/wsdl" ' +
    'xmlns:timg="http://www.onvif.org/ver20/imaging/wsdl" ' +
    'xmlns:wsu="http://docs.oasis-open.org/wss/2004/01/' +
    'oasis-200401-wss-wssecurity-utility-1.0.xsd" xmlns:xenc="http://www.w3.org/2001/04/xmlenc#" ' +
    'xmlns:wsc="http://docs.oasis-open.org/ws-sx/ws-secureconversation/200512" ' +
    'xmlns:wsse="http://docs.oasis-open.org/wss/2004/01/' +
    'oasis-200401-wss-wssecurity-secext-1.0.xsd"><SOAP-ENV:Body><timg:MoveResponse />' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# Imaging Stop
def const SIM_FOCUS_STOP as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:SOAP-ENC="http://www.w3.org/2003/05/soap-encoding" ' +
    'xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" ' +
    'xmlns:xsd="http://www.w3.org/2001/XMLSchema" ' +
    'xmlns:chan="http://schemas.microsoft.com/ws/2005/02/duplex" ' +
    'xmlns:wsa5="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wsnt="http://docs.oasis-open.org/wsn/b-2" ' +
    'xmlns:wsrfbf="http://docs.oasis-open.org/wsrf/bf-2" ' +
    'xmlns:xmime="http://tempuri.org/xmime.xsd" ' +
    'xmlns:xop="http://www.w3.org/2004/08/xop/include" ' +
    'xmlns:tt="http://www.onvif.org/ver10/schema" ' +
    'xmlns:wstop="http://docs.oasis-open.org/wsn/t-1" ' +
    'xmlns:tds="http://www.onvif.org/ver10/device/wsdl" ' +
    'xmlns:tev="http://www.onvif.org/ver10/events/wsdl" ' +
    'xmlns:tmd="http://www.onvif.org/ver10/deviceIO/wsdl" ' +
    'xmlns:tptz="http://www.onvif.org/ver20/ptz/wsdl" ' +
    'xmlns:trt="http://www.onvif.org/ver10/media/wsdl" ' +
    'xmlns:tr2="http://www.onvif.org/ver20/media/wsdl" ' +
    'xmlns:timg="http://www.onvif.org/ver20/imaging/wsdl" ' +
    'xmlns:wsu="http://docs.oasis-open.org/wss/2004/01/' +
    'oasis-200401-wss-wssecurity-utility-1.0.xsd" xmlns:xenc="http://www.w3.org/2001/04/xmlenc#" ' +
    'xmlns:wsc="http://docs.oasis-open.org/ws-sx/ws-secureconversation/200512" ' +
    'xmlns:wsse="http://docs.oasis-open.org/wss/2004/01/' +
    'oasis-200401-wss-wssecurity-secext-1.0.xsd"><SOAP-ENV:Body><timg:StopResponse />' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# Events CreatePullPointSubscription, PT60S
def const SIM_SUBSCRIBE as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:wsa="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wsnt="http://docs.oasis-open.org/wsn/b-2" ' +
    'xmlns:tev="http://www.onvif.org/ver10/events/wsdl"><SOAP-ENV:Header><wsa:Action>' +
    'http://www.onvif.org/ver10/events/wsdl/EventPortType/CreatePullPointSubscriptionResponse</' +
    'wsa:Action></SOAP-ENV:Header><SOAP-ENV:Body><tev:CreatePullPointSubscriptionResponse>' +
    '<tev:SubscriptionReference><wsa:Address>' +
    'http://172.17.0.3:8080/onvif/events_service?sub=1</wsa:Address></tev:SubscriptionReference>' +
    '<wsnt:CurrentTime>2026-11-14T19:32:05Z</wsnt:CurrentTime><wsnt:TerminationTime>' +
    '2026-11-14T19:33:05Z</wsnt:TerminationTime></tev:CreatePullPointSubscriptionResponse>' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# Events PullMessages, the first: three Initialized properties
def const SIM_PULL as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:wsa="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wstop="http://docs.oasis-open.org/wsn/t-1" ' +
    'xmlns:wsnt="http://docs.oasis-open.org/wsn/b-2" ' +
    'xmlns:tev="http://www.onvif.org/ver10/events/wsdl" ' +
    'xmlns:tns1="http://www.onvif.org/ver10/topics" xmlns:tt="http://www.onvif.org/ver10/schema">' +
    '<SOAP-ENV:Header><wsa:Action>' +
    'http://www.onvif.org/ver10/events/wsdl/PullPointSubscription/PullMessagesResponse</wsa:' +
    'Action></SOAP-ENV:Header><SOAP-ENV:Body><tev:PullMessagesResponse><tev:CurrentTime>' +
    '2026-11-14T19:32:05Z</tev:CurrentTime><tev:TerminationTime>' +
    '2026-11-14T19:33:05Z</tev:TerminationTime><wsnt:NotificationMessage><wsnt:Topic ' +
    'Dialect="http://www.onvif.org/ver10/tev/topicExpression/ConcreteSet">' +
    'tns1:VideoSource/MotionAlarm</wsnt:Topic><wsnt:Message><tt:Message ' +
    'UtcTime="2026-11-14T19:32:05Z" PropertyOperation="Initialized"><tt:Source><tt:SimpleItem ' +
    'Name="Source" Value="VideoSourceToken"/></tt:Source><tt:Data><tt:SimpleItem Name="State" ' +
    'Value="false" /></tt:Data></tt:Message></wsnt:Message></wsnt:NotificationMessage>' +
    '<wsnt:NotificationMessage><wsnt:Topic ' +
    'Dialect="http://www.onvif.org/ver10/tev/topicExpression/ConcreteSet">' +
    'tns1:RuleEngine/MyRuleDetector/PeopleDetect</wsnt:Topic><wsnt:Message><tt:Message ' +
    'UtcTime="2026-11-14T19:32:05Z" PropertyOperation="Initialized"><tt:Source><tt:SimpleItem ' +
    'Name="VideoSourceConfigurationToken" Value="VideoSourceToken"/></tt:Source><tt:Data>' +
    '<tt:SimpleItem Name="State" Value="false" /></tt:Data></tt:Message></wsnt:Message>' +
    '</wsnt:NotificationMessage><wsnt:NotificationMessage><wsnt:Topic ' +
    'Dialect="http://www.onvif.org/ver10/tev/topicExpression/ConcreteSet">' +
    'tns1:Device/Trigger/Relay</wsnt:Topic><wsnt:Message><tt:Message ' +
    'UtcTime="2026-11-14T19:32:05Z" PropertyOperation="Initialized"><tt:Source><tt:SimpleItem ' +
    'Name="RelayToken" Value="RelayOutputToken_0"/></tt:Source><tt:Data><tt:SimpleItem ' +
    'Name="LogicalState" Value="inactive" /></tt:Data></tt:Message></wsnt:Message>' +
    '</wsnt:NotificationMessage></tev:PullMessagesResponse></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# Events PullMessages after a motion event
def const SIM_PULL_MOTION as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:wsa="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wstop="http://docs.oasis-open.org/wsn/t-1" ' +
    'xmlns:wsnt="http://docs.oasis-open.org/wsn/b-2" ' +
    'xmlns:tev="http://www.onvif.org/ver10/events/wsdl" ' +
    'xmlns:tns1="http://www.onvif.org/ver10/topics" xmlns:tt="http://www.onvif.org/ver10/schema">' +
    '<SOAP-ENV:Header><wsa:Action>' +
    'http://www.onvif.org/ver10/events/wsdl/PullPointSubscription/PullMessagesResponse</wsa:' +
    'Action></SOAP-ENV:Header><SOAP-ENV:Body><tev:PullMessagesResponse><tev:CurrentTime>' +
    '2026-11-14T19:32:09Z</tev:CurrentTime><tev:TerminationTime>' +
    '2026-11-14T19:33:05Z</tev:TerminationTime><wsnt:NotificationMessage><wsnt:Topic ' +
    'Dialect="http://www.onvif.org/ver10/tev/topicExpression/ConcreteSet">' +
    'tns1:VideoSource/MotionAlarm</wsnt:Topic><wsnt:Message><tt:Message ' +
    'UtcTime="2026-11-14T19:32:08Z" PropertyOperation="Changed"><tt:Source><tt:SimpleItem ' +
    'Name="Source" Value="VideoSourceToken"/></tt:Source><tt:Data><tt:SimpleItem Name="State" ' +
    'Value="true" /></tt:Data></tt:Message></wsnt:Message></wsnt:NotificationMessage>' +
    '</tev:PullMessagesResponse></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# Events Renew, PT120S
def const SIM_RENEW as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="utf-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:wsa="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wsnt="http://docs.oasis-open.org/wsn/b-2"><SOAP-ENV:Header><wsa:MessageID>' +
    'uuid:76931fac-dab2-46c2-8b87-6ae33f9a62d7</wsa:MessageID><wsa:RelatesTo>' +
    'urn:uuid:8f48f58a-f0c7-4b2c-9053-35715518b883</wsa:RelatesTo><wsa:To ' +
    'SOAP-ENV:mustUnderstand="1">http://www.w3.org/2005/08/addressing/anonymous</wsa:To>' +
    '<wsa:Action SOAP-ENV:mustUnderstand="1">' +
    'http://docs.oasis-open.org/wsn/bw-2/SubscriptionManager/RenewResponse</wsa:Action>' +
    '</SOAP-ENV:Header><SOAP-ENV:Body><wsnt:RenewResponse><wsnt:TerminationTime>' +
    '2026-11-14T19:34:09Z</wsnt:TerminationTime><wsnt:CurrentTime>' +
    '2026-11-14T19:32:09Z</wsnt:CurrentTime></wsnt:RenewResponse></SOAP-ENV:Body>' +
    '</SOAP-ENV:Envelope>';

# Events Unsubscribe
def const SIM_UNSUBSCRIBE as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:wsa="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wsnt="http://docs.oasis-open.org/wsn/b-2" ><SOAP-ENV:Header><wsa:Action>' +
    'http://docs.oasis-open.org/wsn/bw-2/SubscriptionManager/UnsubscribeResponse</wsa:Action>' +
    '</SOAP-ENV:Header><SOAP-ENV:Body><wsnt:UnsubscribeResponse/></SOAP-ENV:Body>' +
    '</SOAP-ENV:Envelope>';

# Events PullMessages after Unsubscribe: ResourceUnknownFault
def const SIM_RESOURCE_UNKNOWN as string init "500\nContent-Type: application/soap+xml\n\n" +
    '<SOAP-ENV:Envelope xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:wsa5="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wsrf-rw="http://docs.oasis-open.org/wsrf/rw-2" ' +
    'xmlns:wsntw="http://docs.oasis-open.org/wsn/bw-2" ' +
    'xmlns:ter="http://www.onvif.org/ver10/error"><SOAP-ENV:Header><wsa5:MessageID>' +
    '"urn:uuid:76931fac-dab2-46c2-8b87-6ae33f9a62d7"</wsa5:MessageID><wsa5:ReplyTo ' +
    'SOAP-ENV:mustUnderstand="true"><wsa5:Address>http://172.17.0.3:8080/onvif</wsa5:Address>' +
    '</wsa5:ReplyTo><wsa5:To SOAP-ENV:mustUnderstand="true">' +
    'http://172.17.0.3:8080/onvif/events_service</wsa5:To><wsa5:Action ' +
    'SOAP-ENV:mustUnderstand="true">http://www.w3.org/2005/08/addressing/soap/fault</wsa5:Action>' +
    '</SOAP-ENV:Header><SOAP-ENV:Body><SOAP-ENV:Fault><SOAP-ENV:Code><SOAP-ENV:Value>' +
    'SOAP-ENV:Receiver</SOAP-ENV:Value><SOAP-ENV:Subcode><SOAP-ENV:Value>' +
    'wsrf-rw:ResourceUnknownFault</SOAP-ENV:Value><SOAP-ENV:Subcode><SOAP-ENV:Value>' +
    'wsrf-rw:ResourceUnknownFault</SOAP-ENV:Value></SOAP-ENV:Subcode></SOAP-ENV:Subcode>' +
    '</SOAP-ENV:Code><SOAP-ENV:Reason><SOAP-ENV:Text xml:lang="en">Resource ' +
    'unknown</SOAP-ENV:Text></SOAP-ENV:Reason><SOAP-ENV:Node>' +
    'http://www.w3.org/2003/05/soap-envelope/node/ultimateReceiver</SOAP-ENV:Node><SOAP-ENV:Role>' +
    'http://www.w3.org/2003/05/soap-envelope/role/ultimateReceiver</SOAP-ENV:Role>' +
    '<SOAP-ENV:Detail><SOAP-ENV:Text></SOAP-ENV:Text></SOAP-ENV:Detail></SOAP-ENV:Fault>' +
    '</SOAP-ENV:Body></SOAP-ENV:Envelope>';

# a wrong password: HTTP 400, ter:NotAuthorized
def const SIM_NOT_AUTHORIZED as string init "400\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="utf-8"?><env:Envelope ' +
    'xmlns:env="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:ter="http://www.onvif.org/ver10/error"><env:Body><env:Fault><env:Code><env:Value>' +
    'env:Sender</env:Value><env:Subcode><env:Value>ter:NotAuthorized</env:Value></env:Subcode>' +
    '</env:Code><env:Reason><env:Text xml:lang="en">Sender not Authorized</env:Text></env:Reason>' +
    '<env:Detail><env:Text>The action requested requires authorization and the sender is not ' +
    'authorized.</env:Text></env:Detail></env:Fault></env:Body></env:Envelope>';

# GetStreamUri of an unknown profile: ter:InvalidArgVal/ter:NoProfile
def const SIM_NO_PROFILE as string init "500\nContent-Type: application/soap+xml\n\n" +
    '<SOAP-ENV:Envelope xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:wsa5="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wsrf-rw="http://docs.oasis-open.org/wsrf/rw-2" ' +
    'xmlns:wsntw="http://docs.oasis-open.org/wsn/bw-2" ' +
    'xmlns:ter="http://www.onvif.org/ver10/error"><SOAP-ENV:Header><wsa5:MessageID>' +
    '"urn:uuid:76931fac-dab2-46c2-8b87-6ae33f9a62d7"</wsa5:MessageID><wsa5:ReplyTo ' +
    'SOAP-ENV:mustUnderstand="true"><wsa5:Address>http://172.17.0.3:8080/onvif</wsa5:Address>' +
    '</wsa5:ReplyTo><wsa5:To SOAP-ENV:mustUnderstand="true">' +
    'http://172.17.0.3:8080/onvif/media_service</wsa5:To><wsa5:Action ' +
    'SOAP-ENV:mustUnderstand="true">http://www.w3.org/2005/08/addressing/soap/fault</wsa5:Action>' +
    '</SOAP-ENV:Header><SOAP-ENV:Body><SOAP-ENV:Fault><SOAP-ENV:Code><SOAP-ENV:Value>' +
    'SOAP-ENV:Sender</SOAP-ENV:Value><SOAP-ENV:Subcode><SOAP-ENV:Value>' +
    'ter:InvalidArgVal</SOAP-ENV:Value><SOAP-ENV:Subcode><SOAP-ENV:Value>' +
    'ter:NoProfile</SOAP-ENV:Value></SOAP-ENV:Subcode></SOAP-ENV:Subcode></SOAP-ENV:Code>' +
    '<SOAP-ENV:Reason><SOAP-ENV:Text xml:lang="en">No profile</SOAP-ENV:Text></SOAP-ENV:Reason>' +
    '<SOAP-ENV:Node>http://www.w3.org/2003/05/soap-envelope/node/ultimateReceiver</SOAP-ENV:Node>' +
    '<SOAP-ENV:Role>http://www.w3.org/2003/05/soap-envelope/role/ultimateReceiver</SOAP-ENV:Role>' +
    '<SOAP-ENV:Detail><SOAP-ENV:Text>The requested profile does not exist</SOAP-ENV:Text>' +
    '</SOAP-ENV:Detail></SOAP-ENV:Fault></SOAP-ENV:Body></SOAP-ENV:Envelope>';

# an unknown operation: ter:ActionNotSupported
def const SIM_NOT_SUPPORTED as string init "500\nContent-Type: application/soap+xml\n\n" +
    '<SOAP-ENV:Envelope xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:wsa5="http://www.w3.org/2005/08/addressing" ' +
    'xmlns:wsrf-rw="http://docs.oasis-open.org/wsrf/rw-2" ' +
    'xmlns:wsntw="http://docs.oasis-open.org/wsn/bw-2" ' +
    'xmlns:ter="http://www.onvif.org/ver10/error"><SOAP-ENV:Header><wsa5:MessageID>' +
    '"urn:uuid:76931fac-dab2-46c2-8b87-6ae33f9a62d7"</wsa5:MessageID><wsa5:ReplyTo ' +
    'SOAP-ENV:mustUnderstand="true"><wsa5:Address>http://172.17.0.3:8080/onvif</wsa5:Address>' +
    '</wsa5:ReplyTo><wsa5:To SOAP-ENV:mustUnderstand="true">' +
    'http://172.17.0.3:8080/onvif/device_service</wsa5:To><wsa5:Action ' +
    'SOAP-ENV:mustUnderstand="true">http://www.w3.org/2005/08/addressing/soap/fault</wsa5:Action>' +
    '</SOAP-ENV:Header><SOAP-ENV:Body><SOAP-ENV:Fault><SOAP-ENV:Code><SOAP-ENV:Value>' +
    'SOAP-ENV:Receiver</SOAP-ENV:Value><SOAP-ENV:Subcode><SOAP-ENV:Value>' +
    'ter:ActionNotSupported</SOAP-ENV:Value><SOAP-ENV:Subcode><SOAP-ENV:Value>' +
    'ter:NotSupported</SOAP-ENV:Value></SOAP-ENV:Subcode></SOAP-ENV:Subcode></SOAP-ENV:Code>' +
    '<SOAP-ENV:Reason><SOAP-ENV:Text xml:lang="en">Optional Action Not ' +
    'Implemented</SOAP-ENV:Text></SOAP-ENV:Reason><SOAP-ENV:Node>' +
    'http://www.w3.org/2003/05/soap-envelope/node/ultimateReceiver</SOAP-ENV:Node><SOAP-ENV:Role>' +
    'http://www.w3.org/2003/05/soap-envelope/role/ultimateReceiver</SOAP-ENV:Role>' +
    '<SOAP-ENV:Detail><SOAP-ENV:Text>The requested action is not implemented by the ' +
    'device.</SOAP-ENV:Text></SOAP-ENV:Detail></SOAP-ENV:Fault></SOAP-ENV:Body>' +
    '</SOAP-ENV:Envelope>';

# SystemReboot
def const SIM_REBOOT as string init "200\nContent-Type: application/soap+xml\n\n" +
    '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope ' +
    'xmlns:SOAP-ENV="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:tds="http://www.onvif.org/ver10/device/wsdl"><SOAP-ENV:Body><tds:SystemRebootResponse>' +
    '<tds:Message>Rebooting...</tds:Message></tds:SystemRebootResponse></SOAP-ENV:Body>' +
    '</SOAP-ENV:Envelope>';

# the ProbeMatches datagram answering a Probe for NetworkVideoTransmitter;
# its RelatesTo is replaced by the fake
def const SIM_PROBE_MATCHES as string init
    '<s:Envelope xmlns:s="http://www.w3.org/2003/05/soap-envelope" ' +
    'xmlns:a="http://schemas.xmlsoap.org/ws/2004/08/addressing" ' +
    'xmlns:d="http://schemas.xmlsoap.org/ws/2005/04/discovery" ' +
    'xmlns:tdn="http://www.onvif.org/ver10/network/wsdl"><s:Header><a:MessageID>' +
    'uuid:031042d3-7521-44f6-6021-d0774874b84f</a:MessageID><a:RelatesTo>' +
    'urn:uuid:25257656-e64b-48f1-bb19-6274d548ab3d</a:RelatesTo><a:To>' +
    'http://schemas.xmlsoap.org/ws/2004/08/addressing/role/anonymous</a:To><a:Action>' +
    'http://schemas.xmlsoap.org/ws/2005/04/discovery/ProbeMatches</a:Action><d:AppSequence ' +
    'InstanceId="0" MessageNumber="2"/></s:Header><s:Body><d:ProbeMatches><d:ProbeMatch>' +
    '<a:EndpointReference><a:Address>urn:uuid:7942f1d6-13d6-5a0f-aad3-40accdebcb0d</a:Address>' +
    '</a:EndpointReference><d:Types>tdn:NetworkVideoTransmitter</d:Types><d:Scopes>' +
    'onvif://www.onvif.org/Profile/Streaming onvif://www.onvif.org/Profile/T ' +
    'onvif://www.onvif.org/hardware/SimCam onvif://www.onvif.org/name/OnvifSim</d:Scopes>' +
    '<d:XAddrs>http://172.17.0.3:8080/onvif/device_service</d:XAddrs><d:MetadataVersion>' +
    '0</d:MetadataVersion></d:ProbeMatch></d:ProbeMatches></s:Body></s:Envelope>';

# the MessageID of the recorded Probe, which SIM_PROBE_MATCHES answers
def const SIM_PROBE_ID as string init "urn:uuid:25257656-e64b-48f1-bb19-6274d548ab3d";

# lighttpd's challenge for the snapshot (mod_auth, Digest MD5)
def const SIM_CHALLENGE as string init 'Digest realm="OnvifSim", charset="UTF-8", algorithm=MD5, ' +
    'nonce="6af8b739:34d1cd4cffde1865642fa6e4e233453c", qop="auth"';

# the snapshot, a 64x48 JPEG, base64
def const SIM_JPEG as string init
    '/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAYEBQYFBAYGBQYHBwYIChAKCgkJChQODwwQFxQYGBcUFhYaHSUfGhsjHBYW' +
    'ICwgIyYnKSopGR8tMC0oMCUoKSj/2wBDAQcHBwoIChMKChMoGhYaKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgo' +
    'KCgoKCgoKCgoKCgoKCgoKCgoKCj/wAARCAAwAEADASIAAhEBAxEB/' +
    '8QAHwAAAQUBAQEBAQEAAAAAAAAAAAECAwQFBgcICQoL/' +
    '8QAtRAAAgEDAwIEAwUFBAQAAAF9AQIDAAQRBRIhMUEGE1FhByJxFDKBkaEII0KxwRVS0fAkM2JyggkKFhcYGRolJicoK' +
    'So0NTY3ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqDhIWGh4iJipKTlJWWl5iZmqKjpKWmp6ipqrKzt' +
    'LW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uHi4+Tl5ufo6erx8vP09fb3+Pn6/' +
    '8QAHwEAAwEBAQEBAQEBAQAAAAAAAAECAwQFBgcICQoL/' +
    '8QAtREAAgECBAQDBAcFBAQAAQJ3AAECAxEEBSExBhJBUQdhcRMiMoEIFEKRobHBCSMzUvAVYnLRChYkNOEl8RcYGRomJ' +
    'ygpKjU2Nzg5OkNERUZHSElKU1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6goOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqs' +
    'rO0tba3uLm6wsPExcbHyMnK0tPU1dbX2Nna4uPk5ebn6Onq8vP09fb3+Pn6/' +
    '9oADAMBAAIRAxEAPwDz6iiivAPqAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKAP/9k=';
