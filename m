Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232714;
	b=j9NRbH5DKIzQ9HKgnfzCsyX/81o8X6zqEq3qKNiLyI/KpxhLJYDknABI/W4NpNFHWBvN
	 RdIymh/ed8k0MiwijIUYoqr6eNznFYSTBCfBE3vuXTjbXUpLK4W8LAFHYke314ko/wbjA
	 G79n8RqMHRrFV1pS2VnmLF5XTIdbH9GmBUASp/DUO6o68NZHdqCXCubbM3qWQwS3sTfjI
	 NN4C8TU5KDHuIICCt0FRd/jbdOMmp7aZZYo48pbbqa62DcvLxJ54PuXn7IbY45j1fyJFA
	 Btge+3yIuHFxSZ7Ec22avzwXBw6XKGmiORDjwk7JkD3U1xb9b5Vt0RAB8qVBq8ApSIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=;
	b=bjWMvRZkHAO+m1r6JNdH81GSOBqHu25+o6C+v/Y1tGjuC9i7vkxxcWZc62SlqBsxmhTa
	 dxhXjJX66E8iY9mkSmovck/2R/IBlhKLq9HWKyEvictq2snCa5gU4k+gvvHXRB6C1xm1A
	 AVGKB6g8WVNDgmvQ8QxaqBeFuK4vv7k0x9CLh56LvlfLVjUY7ALaY/3Z+ta7UiKpohyW6
	 JbHfpgcIvqZ8+Y7ZY/c0mSBNmzHLyeHI1MbKShMqpc9ZxnqvEGLQJ6XTDRTD4L3Egdsrv
	 jwkXrLHgEL0O1KMhfvwYaeBtgZFOkIT1UOlK+pkc0+ev8vV5ORsqsML63GljaQjLw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gypKznVJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eq1wptf9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619C1606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 619C1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gypKznVJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eq1wptf9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE57JPB1946603
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:18:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=; b=gypKznVJi3P0f8u9
	GR4o9NmIG03G2rfXv9bYtQnzEy6tyP6OdsTyTNcUjDOVsTjpHcQFU25xzbh+qBwZ
	aSs6Fu+LeQ8U5cMGk9NOgQ9gvQnlQxE8Lx6fKAreF5cn1w89ob8TMoNxnkrWmifv
	Wj72MSuVpmwl7IbeiapNFkq8vtTlCtlfHAgeULpoAeFOcW1UWUkNlOdTuETZ4z6O
	6tx1oyvo1Bi46eYiwOUr5Jxn+VbMui3uv+CErlP3K039CHGJyb0EIMsGAYhgesN6
	YxTn6mxmnjNKU2XuilFA7kVnqqW/39h06RXRzabx82efNtTHNjnkuBaAUGQyPiO3
	Io5Rkg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1grcmx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:18:33 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso4474067eec.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797232712; x=1797837512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=;
        b=eq1wptf9ij2VjSvhqBzVfxTBiFUVGKXMBEBC6p6R8PP0f2M1eEZxbkQWGpz5Vk/xvv
         vvPv5NwYZwxMIMvPlJ6FZIJLGlkbQ6ApilEum1KKmaIJk8Xz9qJdM93gHxc1yIdSWA9+
         Oz6jmXS5GZZ9pTvKT8wL506Mn/P5MAdrW0KGnbl83lbiVtpph8VXXhk/W3zi269fj2t2
         rL9IrDyYVsxO2D3DKRxvhdcUFbXU2QWRCsGff/wauSheRjJ3dUJ46Z9S26d+SRVsVNwv
         BMVzvk3uLNGexo/KDu2HgrHmHTJWdueHTcsA6fgRGltUC3j4mBjGPJbYKJWhMaWWjlg9
         qbkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232712; x=1797837512;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=;
        b=JQCPyqsKhfNqSCbaj1ZuoKEB1CGGhHVTfUDDgRi2K+2MhPRXVBI/V7juHADY++5kpB
         O2YZrPd+yIwdvyZtz7WiVrFX0aYSpBTkMa16vepOzzlOFX6Ve4m1gA6qa3IvjGdm8fCi
         pdzxmgraF00wV1oMndw4HZGflW4YMsQQ2DRqTimrVIuQ0FBrPI0RjS69LjOyqROYd0x4
         pF5rfWmusOww4CEosF3D6qIdYa39kmzPtJvQGtQmnPbc5J7BdG4mmo6dTLQOZhdhNVRL
         Pu1oBX48C92Q84eSv/6PfUGdOBTJi6X6DPYsrQKrwuEt/Ik215T/VX7AeXXyyjFThVpV
         pvYQ==
X-Forwarded-Encrypted: i=1; AL+hErF1DWV1Q7yJGPnwy+LKYZDG9ivHBM9uJxk5z/FDCK6a5C9kS7JJlYvRSdqhKqCrvHJP1FcOBK3FpYtY@vger.kernel.org
X-Gm-Message-State: APuU4Z+T5ApeyxqgLcuKTUTuyGox9DIjeIdY7r1+YKlO3dEyTfT0yYEl
	/Q1J2akiE0fOdIFKF5oVJUB5YKi3CiH/oI7HZYaXpybMOWQ4qV8DYB6oNUEc26+p670s9f/AZqR
	L9c4/mbs66mhSOHPMr8solZOHXU1mSkegY6gTwLruQWX6kNBmoUVVEz64PR9b37xGk2IGEZrt
X-Gm-Gg: AZFdTZfO/BBBMgtKQ5q+vJqrPQdno0JpC0yVOm+RIpS8o6QdueidNbj/Uaxaw6tErGU
	6x/9PDQ9+/soIpPw1jhSIkA8+jc1f+cL6XtNAo9BpI9sXZeHKTNRr85AeC4n4SfyihrrSgi2pEV
	BGqR2NKIcQOd8Z/NIeW585Zd4RRGMnQ8hDKStA81svUUX8WLcQif9GNeRyncw4xCclXSB81WSFi
	q7lUx0vOOflT5lbVSomVigj59wggOUTJlDLAR2xHM3wy30hydplV6O23zBTX7u2OJGvl+Z9ok+A
	fGM1cLsqwbRmgmiyVTtlBgFKxceA3J15FnH+sX9LP+kaQCeNq7ALAyCv41aiToTut7qBKIvgz5o
	gqSZFCVCnMaiCIc+iQWBywf6B3je/LCrG4vYrHLpe6v92lVXtBujanNcvZAKAHsc26SJKEZZYXO
	6S19z8lgkhpHtX2CTOx8V2MTEw7+fBY1JhAfM5
X-Received: by 2002:a05:7300:1485:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-389f63c2acemr7218231eec.14.1797232711790;
        Sun, 13 Dec 2026 23:18:31 -0800 (PST)
X-Received: by 2002:a05:7300:1485:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-389f63c2acemr7218200eec.14.1797232711217;
        Sun, 13 Dec 2026 23:18:31 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm23461674eec.8.2026.12.13.23.18.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:18:30 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        yuanjie.yang@oss.qualcomm.com, tingwei.zhang@oss.qualcomm.com
Subject: [PATCH 2/2] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable eDP
Date: Mon, 14 Dec 2026 15:17:07 +0800
Message-ID: <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfXzz/ftIHcYtMI
 mdoNRtxiGU5PCkuFOVIuCEunJrvRJG8tPb36dVps2rgVGzMwN5jx3lbmSJjz/woImAB1CSB8aY/
 I8lF+G25KAZLxzkT1gdkaCsDtY+o1M/UnWm2jQ1r7Ie196eV3UB61U7jou5ESxXr8Luu1g2iy6V
 b2upFZ7D2SHJL5Z4YfZkVBiV76P1gyol8DJzRNIvAqOmfgXasGSQSAEsslFBEyoaTNjoZslIiDZ
 4U6aCSlhwZVqeRFghgtS3C45EI9dno8YL1KYxROpb9wUqa4pzo0BSI9/YmVXMwy3GskoVJyAFqA
 xhV1wqRmWRHOQM0xss4xeZlTS1WbOY0M9eHjvq2k1w3wTfUfS+bRqhej0Aw58Q/3i4nbGKHOJfm
 gWpuUPd/P+oT5C5E1Spxtd2wLUPBR9EiDNuPr7GfieiMSBVBPV3Dw0+dRsIBHeDeVskingDeWBy
 QKZQtvVS/p0hC1myXfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfXx8NuZhovLT3R
 6pLA/fYrNXaEsrFXOIpH/WOb6S0K9QYuE/dtbkJ1/tQQPWzpQYGfl80J5Fg0TxbDqwfzJK0ZwES
 FoE9aJVxtKe//TAB2Z11vyfhi7FyicE=
X-Proofpoint-ORIG-GUID: 8BOsH4mdt5K1qOtPDAH3MonkzUBEYQca
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1f9849 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=8fCLvRzxrTBRzoNViqoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 8BOsH4mdt5K1qOtPDAH3MonkzUBEYQca
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140028

The Advantech SOM-6820 routes eDP0 (EDP0_TX0/TX1 only) to a Chrontel
CH7513 eDP-to-LVDS bridge, which feeds the LVDS port of the COMe
connector on the SOM-DB5830 carrier board. The bridge is not described
as a bridge node, since it is controlled over the AUX channel like an
eDP panel and is handled by the generic edp-panel driver.

Enable the eDP0 controller and PHY, describe the panel limited to two
lanes at up to HBR, and add the supply regulator and the PWM backlight
used for the LVDS panel.

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   | 89 ++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts b/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
index e2c2a162c999..28c3dcafd89e 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
@@ -20,6 +20,15 @@ aliases {
 		serial0 = &uart21;
 	};
 
+	backlight: backlight {
+		compatible = "pwm-backlight";
+		pwms = <&pmk8550_pwm 0 5000000>;
+		enable-gpios = <&pmc8380_3_gpios 4 GPIO_ACTIVE_HIGH>;
+
+		pinctrl-0 = <&edp_bl_en>, <&edp_bl_pwm>;
+		pinctrl-names = "default";
+	};
+
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
@@ -53,6 +62,20 @@ dp1_connector_in: endpoint {
 			};
 		};
 	};
+
+	vreg_lvds_panel: regulator-lvds-panel {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VLVDS_PANEL_PWR";
+
+		gpio = <&tlmm 70 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&edp_reg_en>;
+		pinctrl-names = "default";
+
+		regulator-boot-on;
+	};
 };
 
 &mdss {
@@ -75,6 +98,44 @@ &mdss_dp1_out {
 	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
 };
 
+&mdss_dp3 {
+	/delete-property/ #sound-dai-cells;
+
+	pinctrl-0 = <&edp0_hpd_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	aux-bus {
+		panel {
+			compatible = "edp-panel";
+
+			backlight = <&backlight>;
+			power-supply = <&vreg_lvds_panel>;
+
+			port {
+				edp_panel_in: endpoint {
+					remote-endpoint = <&mdss_dp3_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dp3_out {
+	data-lanes = <0 1>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000>;
+
+	remote-endpoint = <&edp_panel_in>;
+};
+
+&mdss_dp3_phy {
+	vdda-phy-supply = <&vreg_l3j_0p8>;
+	vdda-pll-supply = <&vreg_l2j_1p2>;
+
+	status = "okay";
+};
+
 &pcie3_port0 {
 	reset-gpios = <&tlmm 143 GPIO_ACTIVE_LOW>;
 	wake-gpios = <&tlmm 145 GPIO_ACTIVE_LOW>;
@@ -95,6 +156,27 @@ &pcie6a_port0 {
 	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
 };
 
+&pmc8380_3_gpios {
+	edp_bl_en: edp-bl-en-state {
+		pins = "gpio4";
+		function = "normal";
+		power-source = <1>;
+		input-disable;
+		output-enable;
+	};
+};
+
+&pmk8550_gpios {
+	edp_bl_pwm: edp-bl-pwm-state {
+		pins = "gpio5";
+		function = "func3";
+	};
+};
+
+&pmk8550_pwm {
+	status = "okay";
+};
+
 &thermal_zones {
 	gpuss-0-thermal {
 		trips {
@@ -162,6 +244,13 @@ trip-point0 {
 };
 
 &tlmm {
+	edp_reg_en: edp-reg-en-state {
+		pins = "gpio70";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	usb0_dp_hpd_default: usb0-dp-hpd-default-state {
 		pins = "gpio122";
 		function = "usb0_dp";

-- 
2.43.0
