Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253063;
	b=r8rG7kTUFcHXeFuYisqqVTvwBSM7e8AsawENcFvRm2cmBWgjYZP+1/F5ItL+Segs2E2h
	 HhfNYvFrmTqNKGIB2Wg13VvIIgGcZH3AHfBD4xEpoZ6X+LhOxWaQ9HAXJ1q6isMDNsf6I
	 fDgm+w4rLxS0CAKsdK8MP8BXvExo8oPLiOsEIP2NvmlpoyAkwvrNzlEevW5puXmnl3taO
	 2tfwu4lzHsWw6PD5GdfnaIByLDZDlw49Y28oQmnbPaAZyfTYAMIdN+WL6w4jRmjf1ymot
	 Ml78sUyZmmHleqygMSF4VlOctOAobaO45gd2JhLSkAWDGXNtx8nSWAGybfDl/lC9cag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253063;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DeX0uYQzVWUAcXinhAu6G/V9F6eDrQeCgN0paG3P8QM=;
	b=CZkEJEOUbN2vHcbtJpoTZZW6ffjhp4edvbS7OSP2AuDIdCCTnVS6mUx1rKygVZ9+bWg3
	 DoTB6trjxfd0kJrvpzaVw1tN6ZEJYJZw7WDhs29/wSSb6K5uU1J/pV/p21B7eeTdwJ7TO
	 ISCXbIQpAEJIjcperH7MYBdSFhF3F8IIHLBJDqXkD856v6CwjXVfQLY1Ory/5VU55OiMU
	 fNBPhbAhWfnn1kXvFL9KZGypDD8Dy3KUEx54qQ2GKvYxcAKZyrWramEYHqD+UbHQgRkvX
	 +M38oizhrU+EwxaBICAXo0kZdbXrk5or+FhwC7Aqn1xfhBpYYOe2WA+mDabnZ5++O3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFNdJtOz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0nw5Xmm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFE4606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BFE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFNdJtOz;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0nw5Xmm
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHIak1197314
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:57:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DeX0uYQzVWUAcXinhAu6G/
	V9F6eDrQeCgN0paG3P8QM=; b=MFNdJtOz4k1zRLhDnz3b+uR0NcwoUrJjVvtz+9
	aLDZvZf/Xe18JrJPLfumyPfwGtEghb1Ym9UWg4/H8KfCbjk50VOHxjsPLhuvSDSX
	Bmowz5rC1wjEPZlG3kM1JKD7+9blKrqUSTDVIePMTJ48D3NyMC3wuYt7+7uVdmiV
	VuO6WpbGvmKdBe/qKSE9eVcpe6GZGXKjAKlhsBliOOpgRzXPHg8AJ8+gkRCKIIBC
	GGciUztgeLmxNvbNs+SWyqt7Z0fONj//qV+40pEjN8GuBUPj6x9oz7geXSsmChcB
	u2DGNPaEhk6ayTfDHHFeNGk71mRsrAAoLrgVfVok9XBiBMYw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8cam-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:57:41 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso2603879a91.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253060; x=1797857860; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DeX0uYQzVWUAcXinhAu6G/V9F6eDrQeCgN0paG3P8QM=;
        b=D0nw5XmmsGKWYxjYI9GUNfw0x8yyVdyL7dDTIoPcfQ6NZ45WT5uTFvfZt2os1gjibd
         qQBq1XCiaoZfmcnpDwuFyL1FlpWWMQXbmFVAMp4o4n1bgIKy12dTUyhXbYwADIc7KTEY
         XUwzeZL4FOC2g7twuNVzVrxu3pHjPPNnAXYDuP+aCbVMLkDnpdAgATKLqgAu9dWRM8f6
         p7I7CdTe7M5QmN9YnSUAU9JNwyDvYRf7P4gN9hpPnREiNIB9PkYtdeICqUr6s6m3Y+Cv
         oxuQBknZOonhmh+8Sl8mga2oGehu1jvWjMcKPm1BvQ4tF2Qih7quzsEGks5djRWJ3ShM
         5JKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253060; x=1797857860;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DeX0uYQzVWUAcXinhAu6G/V9F6eDrQeCgN0paG3P8QM=;
        b=1P741F+XaEYdUjafjXitRb+saSpvkOl16Aa7K5l4wfXh0Np7T7OA82nK4RmqB0VQIz
         MiY065+xdBnI9CiBZfl2F5JdSZXIdP4vT0fehIg6Rv5F/Rw0ogemteExxih3QPfy1GNx
         CE53+3iK+BiLG75urEzp2O7iAaLcAbUZLlJP68puO7P33dXfSUH4gp5x44IMiTz8SrsX
         Wx+uhtVjQnxDxqNlAn2wftdLXYB8gImoxr7GUaDSq8QwTiSGT1hxoA8IFSrVJlDmVxqi
         4RtYW1d+HuFIpMkHtXMn3Mi6BOOyd4ldkY8Ohinj3jJQ6jE74936wwWGwSFMRsYWBZof
         a2nw==
X-Forwarded-Encrypted: i=1; AL+hErEnOUgLEjo5OtmaFVcD4flnd1ZNoqF/MYN2z+CwJ/7hGp8rUodCCB/JiyLADsjGBrKYybvZe7H+W0M+@vger.kernel.org
X-Gm-Message-State: AB4q+uGBbGn2y6mjW2fiv506Ae6OUxrhKH1buNBPdLV/S2DMgLm7TtUi
	5UmI7v60ft0kOnP6rOYTRf8obnBxMuE5vT/RP/6b1RrWx6uOnX917t8Ta7bdHXlAF3CC8PUq8mY
	PXXdP1obmaLOplN8JDuvEMNyWpjGR+UQkY24ujr0HskTcMWFpmKTSj9YRUtGbZbkh
X-Gm-Gg: AZFdTZcnP1ROYMzQWcxUVoBhk2fL6TSsb6/rVQ/PU2KwkkM6+uoDMxkzEoZTSdKUb71
	tKYH4oFCaOd25zsdgoUMloViEOhtO/nHMAGwedHRy44Y8tF/byCVCJ6N+Ylg5Ou3ZkhlVBvUde3
	t8mjGx8Eob84C64YgL5hyLzTBzuCPo1zmIGIsJzEpqSUaFf/f7/TOQYvU5YkKubI/HE1mmSsJbU
	+/yVj3T7PLxIMQArXlMJppVdMIdCHCRfJeUWH6TYGFJHDFO6oUd2QPmP5gi7rgRN0wLLK/NaMdr
	fYctS14tjoPUHwbpRC2HZCFAsUikyFKPwBxh2C24AOub3ufQmPfmduN4WJB3DdgBR5pQ/bpaUb8
	WmTPSon6DZUS3JyQ90ghjwcWp3PpSQC/88L35z74TMTvZbhQDyLnLSrYOiZPQ8ubKJZxRUv0iGR
	E6
X-Received: by 2002:a17:90b:3b4e:b0:3b5:b11d:c9fe with SMTP id 98e67ed59e1d1-3b8e07537f8mr5030329a91.65.1797253059984;
        Mon, 14 Dec 2026 04:57:39 -0800 (PST)
X-Received: by 2002:a17:90b:3b4e:b0:3b5:b11d:c9fe with SMTP id 98e67ed59e1d1-3b8e07537f8mr5030305a91.65.1797253059445;
        Mon, 14 Dec 2026 04:57:39 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2a6fsm3530725b3a.19.2026.12.14.04.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:57:38 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:27:31 +0530
Subject: [PATCH] arm64: dts: qcom: shikra: Enable GT911 touch on CQS and
 CQM EVKs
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
Message-Id: <20261214-touch-changes-v1-1-40b5d24c88bd@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIALvnH2sC/yXMQQ5AMBCF4avIrDXRiVS5ilhQg7FAOoikcXfF8
 svL+wMIeSaBKgng6WThdYnQaQJuapeRFPfRgBkajTpX+3q4Sf2bqNJiV1iTG1sgxM/maeDr69X
 Nbzm6mdz+RuC+H/hey/JxAAAA
X-Change-ID: 20261214-touch-changes-982b78646872
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253056; l=4466;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=rrOp63oXrRd/Cgt1jkDD/ISdcGGzhQqfi4PsLKmmnCA=;
 b=N80lFbsCkgHwvtR9rtvn/heJe8l2m+tQs59ONxOBJ1kNbPb7aDR6iqu0z6MkwJGvc0BPgEbju
 CNuuyfNi5O4AuW9uex1JuJfFyBNpE81bfYnggv7HHOECjmxnDIWH6Ij
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX2LBCMHqs1Htn
 TzzUxC8e+5CpV3YkRFwMDKi/1Sglvk7ejHdmeXc+pk+2iaF4ShCj5oZb8qIPNcDV+j4thmS1ym/
 vDSVo90EmJlsm8t/mQTrxK6YAZYU6uGip+5Kj5aSzizKAXq767vB8vi6KtZPhiGoWw6qHOavSnH
 mrgE6+aW8IxlHcN+PWGSM068TLOzxDt0FEN4wOwjqeBjjOGskhY8sd2N/cp+oqHQ/jc8L0QhCAa
 wyodkPKv5MMUEUfmdzvB3PtVG7JzrFJSQftCD4AN+BAUWhDpuFNTup/NBEbLJMzmI8qoQe7mAmv
 Pv6bfEgBvcZzlOgY1XrVcKCvzV14yCfSuCV25E/2QPHzDqEaEGAuwIacxe+Slxp8lU5MUT4NB6P
 M8XhhItGBB86/kaSYptCNbLTSiR5W1o5jU6eJQ4PRr8jLP1owc1IA8x7VadblRBKf0ExqYyU7Ai
 QOrEWcGMGgVgvo+JmeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXxbEqg6ToXXiA
 koZWp1DkXhtIp5EKmFxAN9Sk+PI7x96N8tc/GYgGtysEp7Q/hRl4+yENX/VuabJNI+yH0le8I+P
 coq7QCmm3eA6fuZ9q+/kWWaMS/jFJ1w=
X-Proofpoint-ORIG-GUID: yWmIbzljxoDclazu-IB1j-DIQMSyJnHY
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fe7c5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Bm8Rtl2eF__PaQSl8U0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: yWmIbzljxoDclazu-IB1j-DIQMSyJnHY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140051

The Qualcomm Shikra CQS and CQM EVKs boards use a Goodix GT911
touchscreen controller on I2C4 with the DLC0697 DSI panel.

Describe the touchscreen interrupt, reset GPIOs and 3.3V supply, then
enable the touchscreen on both boards. Link the touchscreen to the DSI
panel and set the 1080x1920 touch resolution.

Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
This patch deps on the following patches that are under review:
https://lore.kernel.org/all/20260930-shikra-dt-changes-v5-0-8eaf658a0e38@oss.qualcomm.com/
https://lore.kernel.org/all/20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com/
---
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts  |  9 ++++-
 arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi | 50 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts  |  9 ++++-
 3 files changed, 66 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
index a39da32d0b63..f3a6ab452f2e 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
@@ -61,12 +61,19 @@ &mdss {
 	status = "okay";
 };
 
+&touchscreen {
+	status = "okay";
+	panel = <&panel>;
+	touchscreen-size-x = <1080>;
+	touchscreen-size-y = <1920>;
+};
+
 &mdss_dsi0 {
 	vdda-supply = <&pm4125_l5>;
 
 	status = "okay";
 
-	panel@0 {
+	panel: panel@0 {
 		compatible = "dlc,dlc0697", "ilitek,ili7807s";
 		reg = <0>;
 
diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi b/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
index 5668018c9312..eedf99c0cceb 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
@@ -5,6 +5,7 @@
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/iio/qcom,spmi-vadc.h>
+#include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 
 #include "shikra.dtsi"
@@ -16,6 +17,18 @@ aliases {
 		serial1 = &uart8;
 	};
 
+	vreg_touch_3p3: regulator-touch-3p3 {
+		compatible = "regulator-fixed";
+		regulator-name = "touch_panel_extavdd";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&tlmm 63 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <233>;
+		pinctrl-0 = <&touch_power_en>;
+		pinctrl-names = "default";
+	};
+
 	gpio-keys {
 		compatible = "gpio-keys";
 		label = "gpio-keys";
@@ -134,6 +147,22 @@ vreg_pmu_ch1: ldo4 {
 	};
 };
 
+&i2c4 {
+	status = "okay";
+
+	touchscreen: touchscreen@5d {
+		compatible = "goodix,gt911";
+		reg = <0x5d>;
+		interrupts-extended = <&tlmm 85 IRQ_TYPE_EDGE_FALLING>;
+		irq-gpios = <&tlmm 85 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&tlmm 76 GPIO_ACTIVE_HIGH>;
+		pinctrl-0 = <&touch_int &touch_reset>;
+		pinctrl-names = "default";
+		AVDD28-supply = <&vreg_touch_3p3>;
+		status = "disabled";
+	};
+};
+
 &pm4125_adc {
 	pinctrl-0 = <&pm4125_adc_gpio5_default>, <&pm4125_adc_gpio6_default>;
 	pinctrl-names = "default";
@@ -364,6 +393,27 @@ &tlmm {
 			       <138 1>, /* NFC Secure IO */
 			       <155 11>; /* eMMC Boot */
 
+	touch_power_en: touch-power-en-state {
+		pins = "gpio63";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	touch_reset: touch-reset-state {
+		pins = "gpio76";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	touch_int: touch-int-state {
+		pins = "gpio85";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	sw_ctrl_default: sw-ctrl-default-state {
 		pins = "gpio88";
 		function = "gpio";
diff --git a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
index 41e7d972092a..00fd884c5e29 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
@@ -61,12 +61,19 @@ &mdss {
 	status = "okay";
 };
 
+&touchscreen {
+	status = "okay";
+	panel = <&panel>;
+	touchscreen-size-x = <1080>;
+	touchscreen-size-y = <1920>;
+};
+
 &mdss_dsi0 {
 	vdda-supply = <&pm4125_l5>;
 
 	status = "okay";
 
-	panel@0 {
+	panel: panel@0 {
 		compatible = "dlc,dlc0697", "ilitek,ili7807s";
 		reg = <0>;
 

---
base-commit: 6532eedcb200a455dd5c8587a036a45bf56aa05d
change-id: 20261214-touch-changes-982b78646872

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

