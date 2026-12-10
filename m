Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918757;
	b=wifPkFjwlEFLzSDkdKxZ0CD9pBK2ef/w+r9AFIEwkM4lL1KvqTuUuZHR+dObTqHVlm5I
	 SzWatk3tu0AmgwRpLyurRVXgazZGVsp2tRrQraxDgnAp33+2UP/mILhnrnm/93h3pYTgC
	 zVWZhdgghM/5TocjTj11px2oGErcktCYiPCHTE3HYlnOkG+5c1oTZ7/qrg+2cf+1uLNx7
	 qv6BZsww9sEQFEtarVMP+vkx745El2jG4UMbduhWu2UR4C+Zah9MaB85uc8dIMKv6hH/I
	 cbtlv/t+KDvj/SWkIZerTB4kROCsD/pXPfWV7yL0z3iMOetd5NaKNS3cfGYLQ+yVCEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918757;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=cvkwCW3qkIC3aolinU1k4BfqQt5dc8zZn3r2BoyYXZw=;
	b=YTGEC455HuoPZd9/ondNzsvrmHPUo1afSU6ZRrqtVdZm5Ij+c0LWLguSSznU419MI+g4
	 w4jTjHTSkm4w5/A2MpxWY5lMUspTOpx8doeKZ4vjy+l5ylL8BFqz2iRjh/czX+PK3xQgA
	 YkIt85gERM5yIl8R226Z+uytV9dc6BcJNuFQhSfkZrHwvsAdqovLO5NB35DE1NKmdGkqG
	 usttFFmk12QScntuDbOIdoIUzeloA+DuXPPIqvsbOVsETKr6q9aMdd6c6K6tAyFs3bWc7
	 khJv1SRD63nRwXE7HdZVuJWZ7cg5n4h/G+7yplVdWnhHGXW/BaVa4dyQ67Qk9O9kglA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3418606A31D;
	Thu, 10 Dec 2026 16:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3418606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918726t560ea88e
X-QQ-Originating-IP: w9a8RB4sM0CfptYKSzzQZd7f+UIK3nLFQ5K8tv4gXA0=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4038609543475359346
EX-QQ-RecipientCnt: 13
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:10 +0800
Subject: [PATCH v2 04/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a:
 Enable USB 3.0 and HDMI ports
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-4-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3979; i=sophon@radxa.com;
 h=from:subject:message-id; bh=5moZKYro1Xj/ftEAf4TvWjj5LpmEvDIjo82Wx22b0uc=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3dKv7I1dtlpvcXCh+Vy0bYb/z577Qn6zRYrfv53o
 VcJl0VhRykLgxgXg6yYIotCPMNc9srca0/FSvVg5rAygQxh4OIUgIls2cTI0JmevPXbmU+Ouu5u
 izJPZPx75X788nIFvZ1fhHba5f9fdZrhn+IWQ+N8T7/f0zjUmD/eqRJSU9P6oP9X5VXRg4Zptez
 rWQA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NhvpCzAv3WKApdy4dOW1eAjYwhxbFfOiP9kdc+E70swhOHjecDAoLiTd
	T9Inido2RinkppyqNPMU0+ltOmvi7UDlLyZVGgzPsAyUH7cIu1kg6SPtF8Ql/H6gy3AH5Nf
	iiNiTcoioguT3mAMDbt64eBhzzuQdkTVGLMBPP4WTAHzCE0S08n4xFk6sDZnuMk0du7y489
	o7rKRjVLl79C85tqLYMapRLS7u0/pG47C053z5uOYasNexGxzEsPp5dL5acztkuvI9Np9rF
	Zna2A9mEPqBKO8sTzXRrDdCGo+Wppgq4/ipA0vEu0HRHx8884VNoWM8Q26HdmXU03qosNw1
	cUZJtCCXcSE6U82MKP6WSkmqTFP0roIjnsKuvCklrGsYWuVonDhO9Yi9uW8Klgg3eUeJB3D
	QtR61YfiMiIP6XexsWU+//5rIAOPWX+Kyutbujd67coroaJAvHiL5BP40d6PkKOHGCQvya4
	claIC8pn1bzZm26Ih3eLP+4KiFR/xvWCqhYXQCIhP85V4NRPlTM0yuSVICvYVuOWCPSiZTs
	X4Lk4vL95trEvmrzSo22To2dx9WLS+cxbjbWAyfXk3HeXkqwY16y+HqzBdB3MRESwgXldLy
	Vk5Ic+BZE9vu0GRKx194ShKvvHhPOA38/vWcbI2p9tF5QVsNtiwkrtCPs5ueFq0VbVVZoAf
	kjSsyR/RhNp2xorN+thJsxvXUnrY1ZdJUwpz5ry6sqSIuNwGuGmrBNS5stZqL9Jf8nj5JZ4
	FfKMidX6lbls0V3KdAltCvrkS8HDkXl9KFBKt6/bIwP9a0Kh7nFR7xuWyGI8ndna+MUOTmQ
	xL3/3RhQupPhEfLJruL8lHJG6NMRX2rdqb8cAdqGDbNKAcTERmK/XnkCfg1zX6zrJcnAt7m
	E2jq3hF0MCkYI2JU8YUr74+jBcii82D+ABn7/3V8P8AVPn6yqbWdZFMxrf0olzq7lpEJs3p
	Se5QOnZufTCbMAQYIdWSS25M9w2/+yQ51s74EisljiC39IL7GsVBhJuK2spgueB6K7jvGM1
	kqh4hAw7BAT9JRHTBP/vT3oiYX/pnJoxto0DZIRuWY5kyPF1Vd
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

This board doesn't feature a regular Type-C port. The usb_1_qmpphy's
RX1/TX1 pair is statically connected to the USB-A port, while its RX0/TX0
pair is connected to the RA620 DP-to-HDMI bridge.

Add and enable the nodes for the features to work.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     | 151 +++++++++++++++++++++
 1 file changed, 151 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index 6372b6a9538e..cd5759d07ec5 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -119,6 +119,72 @@ usb2_3_connector: endpoint {
 		};
 	};
 
+	connector-3 {
+		compatible = "usb-a-connector";
+		vbus-supply = <&vcc_5v_peri>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb3_con_hs_in: endpoint {
+					remote-endpoint = <&usb_1_dwc3_hs>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb3_con_ss_in: endpoint {
+					remote-endpoint = <&usb_1_qmpphy_out_usb>;
+				};
+			};
+		};
+	};
+
+	hdmi-bridge {
+		compatible = "radxa,ra620";
+
+		pinctrl-0 = <&dp_hot_plug_det>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				hdmi_bridge_in: endpoint {
+					remote-endpoint = <&usb_1_qmpphy_out_dp>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				hdmi_bridge_out: endpoint {
+					remote-endpoint = <&hdmi_connector_in>;
+				};
+			};
+		};
+	};
+
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		label = "hdmi";
+		type = "a";
+
+		port {
+			hdmi_connector_in: endpoint {
+				remote-endpoint = <&hdmi_bridge_out>;
+			};
+		};
+	};
+
 	leds {
 		compatible = "gpio-leds";
 
@@ -533,6 +599,19 @@ &lpass_va_macro {
 	status = "okay";
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_dp {
+	status = "okay";
+};
+
+&mdss_dp_out {
+	data-lanes = <0 1>;
+	remote-endpoint = <&usb_dp_qmpphy_dp_in>;
+};
+
 &pcie0 {
 	pinctrl-0 = <&pcie0_clkreq_n>, <&pcie0_reset_n>, <&pcie0_wake_n>;
 	pinctrl-names = "default";
@@ -754,6 +833,22 @@ &sound {
 			"AMIC2", "MIC BIAS2",
 			"TX SWR_ADC1", "ADC2_OUTPUT";
 
+	dp0-dai-link {
+		link-name = "DP0 Playback";
+
+		codec {
+			sound-dai = <&mdss_dp>;
+		};
+
+		cpu {
+			sound-dai = <&q6apmbedai DISPLAY_PORT_RX_0>;
+		};
+
+		platform {
+			sound-dai = <&q6apm>;
+		};
+	};
+
 	wcd-playback-dai-link {
 		link-name = "WCD Playback";
 
@@ -997,6 +1092,58 @@ &ufs_mem_phy {
 	status = "okay";
 };
 
+&usb_1 {
+	dr_mode = "host";
+
+	status = "okay";
+};
+
+&usb_1_dwc3_hs {
+	remote-endpoint = <&usb3_con_hs_in>;
+};
+
+&usb_1_hsphy {
+	vdda-pll-supply = <&vreg_l10c_0p88>;
+	vdda33-supply = <&vreg_l2b_3p072>;
+	vdda18-supply = <&vreg_l1c_1p8>;
+
+	status = "okay";
+};
+
+&usb_1_qmpphy {
+	vdda-phy-supply = <&vreg_l6b_1p2>;
+	vdda-pll-supply = <&vreg_l1b_0p912>;
+
+	/delete-property/ orientation-switch;
+
+	status = "okay";
+
+	ports {
+		port@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			/delete-node/ endpoint;
+
+			/* RX0/TX0 is statically connected to RA620 bridge */
+			usb_1_qmpphy_out_dp: endpoint@0 {
+				reg = <0>;
+
+				data-lanes = <0 1>;
+				remote-endpoint = <&hdmi_bridge_in>;
+			};
+
+			/* RX1/TX1 is statically connected to USB-A port */
+			usb_1_qmpphy_out_usb: endpoint@1 {
+				reg = <1>;
+
+				data-lanes = <2 3>;
+				remote-endpoint = <&usb3_con_ss_in>;
+			};
+		};
+	};
+};
+
 &usb_2 {
 	dr_mode = "host";
 
@@ -1063,6 +1210,10 @@ &venus {
 };
 
 /* PINCTRL - additions to nodes defined in sc7280.dtsi */
+&dp_hot_plug_det {
+	bias-disable;
+};
+
 &pcie0_clkreq_n {
 	bias-pull-up;
 	drive-strength = <2>;

-- 
2.56.1

