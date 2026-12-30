Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669501;
	b=wytzKoZcl+z2/tMLuQ64FCWNyUhgjf4JnP460oAuW9Wfh9ZnFNy8IJ5l2dvuUfxZiie5
	 j63Vtx66o37Aw2SuValWACM9o2Ta3MbehMrQwutx6AaBQP3hCSZXQZG/XY9jKC/wteSF3
	 xkG26r9OrXbu20pP1b0o0iaaIqqbuBCOtBaW4VCDHvhWXE5d2o65z24JutLbV1wOZAumY
	 wypOHzqBlSrT37+spdnvrpenZsc9ZxQvwZWU9vgIuteowK8qIY3dDOHUFUu7kc9MNMb+3
	 W2vyCHpb5UdIA2lE3+E6ljVaJD3sYmg/GY2/q0Yj0cr8G4i2vtn32t3zRMv8pyCD/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r0hZ0yyi4tQi7OxsV5d4qXjeukGxdZwmO+O+w4qOVik=;
	b=Z3n/7GSXpax7K/MTV2g/NWfrBGmROxzb4+ATccJdMp+gooshu/ss6JulmCeQbwQGvs1N
	 VVi9KpT2O/HCp9TBxYgi8ZRSJJ74lMYEWTyyh9kg51nHMHtq+v3UB+k3cisxqgoJOREkx
	 8RdPEdi0o5kHcM4gJJIltwdCcB3ha+cdGLBKPuKSD5wk8UI/y8zVgqveTV8tL1oxfvhbh
	 napIw98gc+ds2ZcyGMGJR6fHwUNEG1Wd8H6+Pzoq+VWDuS+JnKo6am3XLVD4cvEJvxTDu
	 uFw1JJ77j2hwFZ/TB2pTxc+GzW/rmtfnY2D0/JcUo7rI5q0mcaZ9EGJWDp29lgFLwIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U39wH0k3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7007606A68A;
	Wed, 30 Dec 2026 22:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7007606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U39wH0k3
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIuAAe3916250;
	Wed, 30 Dec 2026 22:24:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=r0hZ0yyi4tQ
	i7OxsV5d4qXjeukGxdZwmO+O+w4qOVik=; b=U39wH0k3TF/wWanFhkZjLr4Gd5W
	aUvFmzlGMsI5OU1099Ec+0XyjLtLSAq7ZuoKNEJRabxeSDdQIHcJaQ58s5dM4Tcu
	gz4xsbUhQfW9SuCZxOGj2One0bpBTWIRfCGUky/6w9ZjOY9xCE0pE2yfpcHpMBcO
	bZ4LFxnvo262p6e0xrhCIawnXRvUnRzdFvLj5fDj2qTMrNELtPCoiZpLKfpE1Bop
	0psfP/Qgfd7Kk6xE34iZuozBK1ysgCEdfQAdMFt1x/ymkKzUcLNnDiGXMjNS6CnA
	Qbt8QPwZo3w2LkxZICrVR8mslcrRwzsqaQE+RSaM8UYsR6WMFQPcGye7Nrg==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m393wk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:24:56 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUMOrJ01204353;
	Wed, 30 Dec 2026 22:24:53 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-pkumpatl-hyd.qualcomm.com [10.147.245.204])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BUMOrQ51204330
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:24:53 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 3914174)
	id 39FEC65D; Thu, 31 Dec 2026 03:54:53 +0530 (+0530)
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Subject: [PATCH v3 4/4] arm64: dts: qcom: maili-mtp: enable audio playback and capture
Date: Thu, 31 Dec 2026 03:54:50 +0530
Message-Id: <20261230222450.4076164-5-prasad.kumpatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230222450.4076164-1-prasad.kumpatla@oss.qualcomm.com>
References: <20261230222450.4076164-1-prasad.kumpatla@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b3584b8 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=UYOu4SKb2H_GWy770KQA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA4NyBTYWx0ZWRfX71ymjLpPR2dI
 UyjDri/ikI7xS1iiYHScvzCV0oV+w7cP+MrTVM3syHOU1HiFfeMkXzY267rxNZA5YjRHkoO9q9k
 pUKXh3XQooUNhBMudNnpccbbEZ4awro=
X-Proofpoint-ORIG-GUID: OEE_w9oHkhopC29_CXzSMNYVOP6hdzw1
X-Proofpoint-GUID: OEE_w9oHkhopC29_CXzSMNYVOP6hdzw1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA4NyBTYWx0ZWRfX5+eOEqKWvv5X
 6b+niNiloVmRCnPoE23yN7+duucBw86kWy7zklP7xJcKyITv7diNi4ef4Hb643rhroQgqGF3ojH
 P7kq1g9dZbtKl52NOjsr8JrzKsSZK7zrSumSadtE3f6ffpVBNaiJ5iQkP0pd4Ed5Mve4rcKdtl6
 /xh4Z0rh2hnKHc6sc1inUCvPzvQ+juDnHoIIo5Gm8TN3C5G0zpFn3HMC9PjOdR3hEbamYjaowd1
 rLggGw6wlVV8+SY9SYtSDxvNCPKhyYWSt3d/WcU7e/VOs9QABCuP7gkvdzKJqNwa2Auw3BNTqNi
 h37n4vuy6tBW7czgNzE0ngSJwTeFJ4GVf8jMusu1BicDT9tEdwfZHD4XdT4cCwUvha/tu/BAoT4
 mWAJGJg4rGq7/b0II9GJlQzheoOWKAxk/GA03heoMZYN5GvJu1ND578F6ljoCOIYqE8MDBd4oKW
 UESTtf6Om216fCOQrnA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300087

Wire up the audio use cases on the Maili MTP board on top of the LPASS
nodes added to the SoC dtsi.

Add the sound card with the TDM playback, WCD playback/capture and VA
DMIC capture DAI links and the associated audio routing. Describe the
WCD9395 codec, enable the RX and TX SoundWire controllers with their
WCD RX/TX satellite ports, and add the WSA8855 speaker amplifier on
i2c3. Configure the VA macro DMIC supply and the required TLMM pin
states (WCD reset, WSA IRQ, WSA shutdown).

The board uses the regulator rails and PMIC GPIOs provided by the
included PMIC dtsi files for the codec supplies and speaker amplifier
shutdown control.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 205 +++++++++++++++++++++++++
 1 file changed, 205 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index a5d6f4107290..23fd5d77a2a5 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -7,9 +7,11 @@
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/linux-event-codes.h>
+#include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+#include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
 #include "maili.dtsi"
 #include "pm8010-kaanapali.dtsi"	/* SPMI1: SID-C/D */
 #include "pmd8028-kaanapali.dtsi"	/* SPMI1: SID-4 */
@@ -30,6 +32,34 @@ aliases {
 		serial0 = &uart7;
 	};
 
+	wcd939x: audio-codec {
+		compatible = "qcom,wcd9395-codec", "qcom,wcd9390-codec";
+
+		pinctrl-0 = <&wcd_default>;
+		pinctrl-names = "default";
+
+		qcom,mbhc-buttons-vthreshold-microvolt = <75000 150000 237000 500000
+							 500000 500000 500000 500000>;
+		qcom,mbhc-headphone-vthreshold-microvolt = <50000>;
+		qcom,mbhc-headset-vthreshold-microvolt = <1700000>;
+		qcom,micbias1-microvolt = <1800000>;
+		qcom,micbias2-microvolt = <1800000>;
+		qcom,micbias3-microvolt = <1800000>;
+		qcom,micbias4-microvolt = <1800000>;
+		qcom,rx-device = <&wcd_rx>;
+		qcom,tx-device = <&wcd_tx>;
+
+		reset-gpios = <&tlmm 161 GPIO_ACTIVE_LOW>;
+
+		vdd-buck-supply = <&vreg_l15b_1p8>;
+		vdd-io-supply = <&vreg_l15b_1p8>;
+		vdd-mic-bias-supply = <&vreg_bob1>;
+		vdd-px-supply = <&vreg_l3f_1p2>;
+		vdd-rxtx-supply = <&vreg_l15b_1p8>;
+
+		#sound-dai-cells = <1>;
+	};
+
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
@@ -126,6 +156,94 @@ pmic_glink_dp_out: endpoint {
 		};
 	};
 
+	maili_sound: sound {
+		compatible = "qcom,maili-sndcard", "qcom,sm8450-sndcard";
+		model = "MAILI-MTP";
+
+		audio-routing = "IN1_HPHL", "HPHL_OUT",
+				"IN2_HPHR", "HPHR_OUT",
+				"AMIC2", "MIC BIAS2",
+				"VA DMIC0", "MIC BIAS1",
+				"VA DMIC1", "MIC BIAS1",
+				"VA DMIC2", "MIC BIAS3",
+				"VA DMIC3", "MIC BIAS3",
+				"TX SWR_INPUT", "ADC2_OUTPUT";
+
+		pinctrl-names = "default", "sleep";
+		pinctrl-0 = <&lpi_i2s1_active>;
+		pinctrl-1 = <&lpi_i2s1_sleep>;
+
+		va-dmic-dai-link {
+			link-name = "VA DMIC Capture";
+
+			codec {
+				sound-dai = <&lpass_vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai VA_CODEC_DMA_TX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wcd-capture-dai-link {
+			link-name = "WCD Capture";
+
+			codec {
+				sound-dai = <&wcd939x 1>, <&swr2 0>, <&lpass_txmacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai TX_CODEC_DMA_TX_3>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wcd-playback-dai-link {
+			link-name = "WCD Playback";
+
+			codec {
+				sound-dai = <&wcd939x 0>, <&swr1 0>, <&lpass_rxmacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wsa-playback-dai-link {
+			link-name = "WSA Playback";
+
+			codec {
+				sound-dai = <&wsa885x>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai AIF_TDM_RX_1>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+	};
+
 	sdcard_vdd_3p0: sdcard-vdd-3p0 {
 		compatible = "regulator-fixed";
 
@@ -805,6 +923,38 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&i2c3 {
+	status = "okay";
+
+	wsa885x: speaker@c {
+		compatible = "qcom,wsa8855";
+		reg = <0x0c>;
+
+		interrupt-parent = <&tlmm>;
+		interrupts = <98 IRQ_TYPE_EDGE_FALLING>;
+
+		pinctrl-0 = <&wsa885x_spkr_sd_n &wsa885x_irq_gpio>;
+		pinctrl-names = "default";
+
+		powerdown-gpios = <&pmh0110_f_e0_gpios 11 GPIO_ACTIVE_LOW>;
+
+		vdd-1p8-supply = <&vreg_l2d_1p8>;
+		vdd-io-supply = <&vreg_l4g_1p2>;
+
+		qcom,battery-config = "1s";
+
+		#sound-dai-cells = <0>;
+	};
+};
+
+&lpass_vamacro {
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	vdd-micb-supply = <&vreg_l10b_1p8>;
+	qcom,dmic-sample-rate = <4800000>;
+};
+
 &pcie0 {
 	status = "okay";
 };
@@ -905,6 +1055,16 @@ wlan_en: wlan-en-state {
 	};
 };
 
+&pmh0110_f_e0_gpios {
+	wsa885x_spkr_sd_n: wsa885x-spkr-sd-n-state {
+		pins = "gpio11";
+		function = "normal";
+		input-disable;
+		output-enable;
+		power-source = <1>; /* 1.8V */
+	};
+};
+
 &pmh0110_i_e0_gpios {
 	volume_up_n: volume-up-n-state {
 		pins = "gpio13";
@@ -953,6 +1113,15 @@ &pon_resin {
 	status = "okay";
 };
 
+&q6apmbedai {
+	dai@b5 {
+		reg = <AIF_TDM_RX_1>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF1_IBIT
+			  LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
+};
+
 &remoteproc_adsp {
 	firmware-name = "qcom/maili/adsp.mbn",
 			"qcom/maili/adsp_dtb.mbn";
@@ -996,6 +1165,28 @@ &sdhc_2 {
 	status = "okay";
 };
 
+&swr1 {
+	status = "okay";
+
+	wcd_rx: codec@0,4 {
+		compatible = "sdw20217010e00";
+		reg = <0 4>;
+
+		qcom,rx-port-mapping = <1 2 3 4 5 9>;
+	};
+};
+
+&swr2 {
+	status = "okay";
+
+	wcd_tx: codec@0,3 {
+		compatible = "sdw20217010e00";
+		reg = <0 3>;
+
+		qcom,tx-port-mapping = <3 3 3 4>;
+	};
+};
+
 &tlmm {
 	gpio-reserved-ranges = <36 4>,	/* NFC eSE SPI */
 			       <119 2>,	/* SoCCP */
@@ -1007,6 +1198,20 @@ sw_ctrl_default: sw-ctrl-default-state {
 		function = "gpio";
 		bias-pull-down;
 	};
+
+	wcd_default: wcd-reset-n-active-state {
+		pins = "gpio161";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	wsa885x_irq_gpio: wsa885x-irq-state {
+		pins = "gpio98";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
 };
 
 &uart7 {
-- 
2.34.1

