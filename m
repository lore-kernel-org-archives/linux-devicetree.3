Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725488;
	b=3njuruInzufxSOjgRoiMXm+NyK7hxwDIFt8sWHItsVUdXGYsFz6Z4I8vq7VHpIBwCNLe
	 Rg/KWh2v7VdGgW9+H8Kj248TOs5hvpXUWPIVwDQ/gaSqhr7bFFIlyDk+xMrU+J8DOlDuv
	 EeQZ3fOSZkTwfePyohzQW2tW4qUH6yoM/DwsdTz00L6oE9utPeSIk8FvR2v5gbjklkrne
	 q+q7TgQK/oGCkP+6P8HCYHcQPCSEMticeuQ+fWCBy0h1qh+OqXTAya2sF+vAhFwU9v0c2
	 WOFhxh4tQ8T1NbsKpKtylndhNeUqWS66j9s44ocr8ysWlx130zPS2cJipIqoByOyOCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7jCiUBglPh4IdKJVczm6939USIvGS/pjUXKb3/ecPIk=;
	b=hDMK/r+EzUx5tr4G07cBF5SNcdh26lRu7dkABptgw9FMB01e0M3MqvoXVl+Z6h7zHRtw
	 83BN9A4lG7RaFUGsGQxYOtMgCPCanvaVa4/u2QyJlb6ned57cQMThqLXmnFO3ZMIdkF3e
	 Z8zGXbJVmC5NTb0ohpMVM4WmsHPThXIQHuE2dCfC+ho+rOUBurDVI10tfoXdLxhNVAZc5
	 Urar0pr7D/bBGF1HJsMhYSy+qLQxYkNFSpKJtWWrBwekeie2oJludtI8ZU2IVTABCMZ+f
	 mqmFPm9dvsClMvGzUAl/isJY57fd9gqB2KVD8yuOf5VBkkuFsVtgLC/XZT2qr7oqMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jn/sg+6k";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vqdd3jzl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BC1606A333
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BC1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jn/sg+6k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vqdd3jzl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B866rqv4098309
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:24:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7jCiUBglPh4IdKJVczm6939USIvGS/pjUXKb3/ecPIk=; b=jn/sg+6kT2j3wIdb
	oohpBxm5O0IdFQOr1JD1gf2OZWu6CN4XRWgbjhv0APu4MuExgjX4WfGKK/kuWqaG
	AZwD++K6KEI3Rsp+FvLfsG4nYBBkcULXlsAJFkr7w9Mu7HL9HSAFBrdFRgTqciCx
	I9hqykSMUHNKO1aVt4WpNPlASqaksF4WDpLCdL90bHRB//odM6QikbnS9GvuR0Lu
	8qOoPGIgMtM/0QNeneIpZAHqzyIyvcsJnLCmuaMGh7qEhKHAGnnlg5adC2VUamDR
	7DhaF7fnIK7NLVJXBCtP1NTwCfCm0p83oHaIF0sxs6OpSUEwFb6Zn9eFUWKTnhfa
	GWd4wg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjg00-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:24:46 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd972129so91699156d6.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725485; x=1797330285; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7jCiUBglPh4IdKJVczm6939USIvGS/pjUXKb3/ecPIk=;
        b=Vqdd3jzlMOiFhPM9tlBx2Mj9ZnAh6S2gt2DlLSaJFYLt/pnhPcAcfFdEdVSlu/ZEUw
         YXxXArAs9F961U0wzGaqX2WsNNDshgOYBc3h9pv1Qc/9VglDvJ/Xx2SqtOaUrWZUWI3V
         1xQoZRyLsTYwgjkQtdkQSxUfHP0WRcrXrIitF0NAh6WyzA1yszmQ6hUIStTj2W2nrroQ
         I/noOGLd0bFmO1zjJ6mOn4glFGCdjnZ7S5BPyHxD/z4nCNHJMDHP5rds617PRXMLCoRA
         BnpJPto+uHXpzJ0HCAOG5+mE30CX68Mg2A7PPx8uo8VrDPLXJ2FWY42qwCl30PFmeUoo
         NY0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725485; x=1797330285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7jCiUBglPh4IdKJVczm6939USIvGS/pjUXKb3/ecPIk=;
        b=TpN2lLHBFO4tOnmPRndRB61movb5xcI+reUknwyr7m79pm2Dts19Kf/rTzDCMRjvLU
         AYa/w6R3oLQv+5EsF+7/Y7wKnrN4zuZYh/uPyr5Z7w9Z/LZZu7QyzfYSgkEIDoSbcUjf
         RZZqb9MwmDKVGS0TLfS7L/dS63wyl+f8JllH88e4KTEPjiZv4wOuivhEGdyKbHuNvIFj
         KL2kYdY18Y0uL5IodgcsezcUnLX5ttJIr4HP4mgdMbxiFWPgX6+/irpcf/xWYsDpoomy
         m3+ILvC9/q94LIaCWY2Mxj0fk0wz+7WGXkhAs/3jIfPkDwA4NRH3svEFuIsvbezyZbsa
         XRKQ==
X-Forwarded-Encrypted: i=1; AL+hErFHqwCj6Jnbeh4pecChVXntnWijH5q1KH38yQh88Ulf4ayJ7nhCxT0ChtduR7/ay/LX2Az0/a999Ikd@vger.kernel.org
X-Gm-Message-State: AB4q+uHd13nfUaKBUQGjfqE6cpEv+UHWW7qqd5SPcZkSSzhO3u9EOaAJ
	n7u6hVh+kki0N3hk4m9WizYH5172EVLityYo+jNwmIWK265dkhzAQ28AczyM2DSpN+kHFIIekyU
	nZ2b1ZulT7N4+2aQLrW58bxdkse3Cqf0W7/qXphMvSP3CtflYh9iNuMyPxkQZuG3N
X-Gm-Gg: AZFdTZcAN8XxD+Tg4xiC2EQMJ0XOBIgS6EoFAv9/hJ5yOS3job4Kiv5QmasTWSVmD/5
	/UCjfC9x2jFp9/BT4+9pWhkz++9T9olXsZmRUZ8snt3OwAi2bQ3v1P4jWGe1veEXyd0kqPvUwmp
	+wpxlRPL31k3v7XdMavsT/G5fF7xNb8sMUsp0PmBHZgFFiXPqA/CRrK/jqW+nyvv6Nw75hFhnkV
	7DEsBrBADH0zt5v1JPLqFjlHChLmGDHX106mSdwuyRBwwsEmepUbJk0LKpiEYEk91fnL7T8yqq7
	rxVV9rje7+dvz13LpKF7g1Kc1aBsrY1z/GHiVL04z+UwOf4HVUwdnF6gNul7GgTr6OByQvEntz8
	N2sUuA3O4YClEca3Zfb0pnS8RkfSSRDnHv1QXGMzgsc0vp85y+ax1WR7vV5AMYNc95UK22vX3ux
	1WlBxyu9ninVUfFRtvyC9G1NJl59sZF25wnAQnn5l1TA==
X-Received: by 2002:a05:6214:4402:b0:921:2578:9091 with SMTP id 6a1803df08f44-921e24791f9mr184701896d6.35.1796725485069;
        Tue, 08 Dec 2026 02:24:45 -0800 (PST)
X-Received: by 2002:a05:6214:4402:b0:921:2578:9091 with SMTP id 6a1803df08f44-921e24791f9mr184701726d6.35.1796725484587;
        Tue, 08 Dec 2026 02:24:44 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:44 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:56 +0800
Subject: [PATCH v4 06/10] arm64: dts: qcom: hamoa-iot-evk-camera-imx577:
 Add DT overlay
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
Message-Id: <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=3247;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=ucWQbAMKRhk9pmMOMc67d+bH7Ayi6rVzIUzy9TPGi7w=;
 b=xdWTfCJ2Hg+4SOQ8yyf0UrX1O6qk1y4W8ZZVb31cnouqEwKs8EkjcveibQD5pW/3V9HGSMLvt
 MnyX0Zxk7EqAisV13O8BjOGlu3xgFBfaKbfFUlJptS5I+uQnqfA3Ck2
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: IA_KshPeYyj-qCnKpHm3NzC995K4fRit
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17daee cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=mAyPl-DPwURhq-uS1GcA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX/1U/ZYrPVKFz
 9G06OPsn7trMVsatWh++E2D6Eq0QQ8ZcACLDv2puNIZXV2potTM2u1feaGF6ZCZAfDJ3hZJyvta
 Tuo7k3ETMb20x3ASM3hd8V08Os7SEOs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX854qZSyl24eG
 7JUIfYefK9cPjXpBKYhNNUPTHozyILwbihnsiTpnVQ6eqHo60Ewid5NVC3YwAHv9dlIq1DEeRii
 TIbwKkwjn9SbYGSabqQIoH76EzDGfumvJMV8VhvHwiQlDIUGZhVd/Af+K4YFuPdsuU2Ti23QTiW
 vBWSWHMGWIVDcVKIV0Lvo4G29rlyScLgsuC4IVZSZ5Z4jAhJsxbgQ0fOiRl2JeZDsBgdNiOFck4
 VEPqL1h1K8JrOKgJFtgIrhTAsCiK9aTe5AypbSArwVuFQwOTwkMRV5eMPXr2zH1ChzrfrAI7wmK
 bHIUhh0qXIxIk6cadGRhs21TQFs+/fHLe1p208yWcz8wu9xmBCu5bBXMxSI3eM1J2XlLSQ/gifj
 gOnSjZ76oI2cFAcxO/ckiT90+jpc6dpxXbpA7qiKrfYVbnnAeG+HLD9RtDqa73Z/Wq24dfg3NiE
 Q4Gk79tWHFE37c0jZLA==
X-Proofpoint-ORIG-GUID: IA_KshPeYyj-qCnKpHm3NzC995K4fRit
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

Enable IMX577 via CCI0 on Hamoa IoT EVK.

The Hamoa IoT EVK board does not include a camera sensor by default.
Add a DT overlay for the optional Arducam 12.3MP IMX577 Mini Camera
Module, connected to CSIPHY1 over a 4-lane MIPI CSI-2 D-PHY link,
clocked from MCLK1 and powered from the CAM1 3.3V supply.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso | 76 ++++++++++++++++++++++
 2 files changed, 79 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 9072da5c38485a70239c41bb9499dc505907361d..d2ca8e9ecd5d834b0d37a6585783e18205b5736e 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -34,6 +34,9 @@ hamoa-advantech-som-db5830-el2-dtbs	:= hamoa-advantech-som-db5830.dtb x1-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-advantech-som-db5830-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk.dtb
 
+hamoa-iot-evk-camera-imx577-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-camera-imx577.dtb
+
 hamoa-iot-evk-edp-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-edp.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-edp.dtb
 
diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..25ca2b208e49501533cff00f0d44505cf8e92fa2
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,x1e80100-camcc.h>
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
+
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy1_in_port {
+	camss_csiphy1_ep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy1_out_ep>;
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c1 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 110 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk1_default>, <&cam_reset1_default>;
+		pinctrl-names = "default";
+
+		clocks = <&camcc CAM_CC_MCLK1_CLK>;
+		assigned-clocks = <&camcc CAM_CC_MCLK1_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		avdd-supply = <&vreg_cam1_3p3>;
+		dovdd-supply = <&vreg_l4m_1p8>;
+
+		port {
+			imx577_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <600000000>;
+				remote-endpoint = <&csiphy1_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy1 {
+	vdda-0p9-supply = <&vreg_l2c_0p8>;
+	vdda-1p2-supply = <&vreg_l1c_1p2>;
+
+	status = "okay";
+};
+
+&csiphy1_in_port {
+	csiphy1_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&imx577_ep>;
+	};
+};
+
+&csiphy1_out_port {
+	csiphy1_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy1_ep>;
+	};
+};

-- 
2.34.1

