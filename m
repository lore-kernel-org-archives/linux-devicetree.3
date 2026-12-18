Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576069;
	b=Qj1LXtAjfrJGvMfRqDEyj+pjhgAVfkWXhBX2rf2+PHmp+vm7BN9pSz098uvUxryYjpxL
	 YShntrWEkWuNLGTd+wvFXsjNudMulQwZ7Kk/BqvWCvBgNpB76oQDWOGOvsCwpoNPnz2jV
	 DtHfUYqKrW0i5PWPNjIrNJyAy4/6Xqp+WSdv+2exsmseJzhlrtps5yqCFc1QAfL8vwUaX
	 Qhy2Gla63OuOIlIvaWXtuP8En4vUGJDieYEMA6X1hTpqSyvW86jk1T6pFB8J39m+pWhP0
	 I0iyj+0QkH1UYkm8h57OXhCuH6ELvKCXceXdPkNiYT96EosaNQ6fOiIOeiWSdAxLHxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
	b=hik9FBkektbBBLtaHp9RXRQgZkVAge3ya9I7KiFEs+tET6kZQHWifoaI6CX3VbwAjiHl
	 rhsOwu2D01TZUN0O65x4BV74HG2NjpHR/2Es/RrdpS1V8AaKJ5+qM9Hjj1qdr0Au6gBnB
	 1IvEpXui/JVUrKnXyoWCXGnTKLBMPc31dD/lopgY0kVpxZUHTAPnQSqiCmsfaEJlyZ7cO
	 86eUZxGmEFQBnlMYQysvUAcF8+MlL69IWz5wTsYiqXViCk+080zwTrvxwCHxkJhZsr3f4
	 4QdSXCD3bJC0XY5nwH/zyoK88xty4v0mcju/ZUX22TVREp2/4urILhJFZNTAW/cKxFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhA1SAR7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V+8/n54q";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070B1606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 070B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhA1SAR7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+8/n54q
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3axeH938051
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:41:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=; b=fhA1SAR77bM2zjNh
	iYSV5FteLreha5oaCNUvH7uNKmht70qBSAM3I1XoIgECQsCPuJZ/TCZnZTnf9FMD
	MRIds+YLsLptRyCsCcOghptV8NN79NUyj4Db8+V+wEkw06r7MnZ89lFISNsJH+n/
	nXMZ57opnqv2XmzsxNKVcKGYzqkuLBAE5l2HXnuHjxprgcs02I0B0Oqw3vE5F3z+
	zQ23XmrAbP3CdfWNrdD4/86jnny6adHuf4CR6QX3FVMSgAwYzRsJQF4MIKChGGRW
	SFYc0aaFc6e2Q5Tqx6zaX1efvfQ10JWVg6gMqay5FJR1mHM6SN1xTiBD4OwnpNGm
	ZrRVZw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58x6t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:41:07 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1554548a91.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576067; x=1798180867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
        b=V+8/n54qAzCGWXdeJ+58uHfTpCotfyKutVcCldvvHW1a8fIk1jYH+9OtgeIV76HR4h
         a7sJaJZj+6OK3iCCpTRhW89Vwc/7uvhmvT1aVjepKvBL93olvujQzGxA1IMejfzs/k9G
         WVoHPdBHST6N7FNudJWGhaYHQRQYgQ+orMGgbjXaaH/3gNCqz+dUBgweGiwYYDkzi8qp
         SQLyvU46iX8zKnx7q1tCtO/eSDA3lP3j+jNFBmovF+JQVb2W6MZcBS0Ai6ZnHNAiZi3J
         ZqI+buWiyYTqTCQz/uTHaNVQuCjjruDBm0qijyhyPNZFFTSnsuyQchyemzoUd1iP5FKE
         s4ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576067; x=1798180867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
        b=MizzKW8TMmqX5b2CzkEsRD0iQVYre5f4o82/2hNt0YlmOYa2FqNDNKBCJDufhhqgS9
         XlbALSKo61/3s8gjrS9xVkwazQI7/0RQ3H6yn+GEuh+WPyPQm3PW0IsmaTUTIdnOzhRR
         TsX/QeEHElHKN4tRYsU+ElfFoorAnQ/LJIAWBHorfUgUk+9W+pWhPUg7E960n1dJbhQu
         BZtY5h/vswSmfXWoVo0I5wbwgFt0xub8rmBOE3HheS+2pgV/E1dmrVfOB4CS2YJN8qw4
         t2Zoy85Q8jMdOyRtDXsl/hRjNu7DGIPjGGyNP+frlWzylQwKFkQOHc1n7wf9mt2CY+RK
         6CHQ==
X-Forwarded-Encrypted: i=1; AL+hErF1U+PkOB8A3nJLYz7/ZAiDgJkuCOR978zwAnqY1E2BEqTiTpjr1Ebnp6fDEcy+OXut988g1t//LJxP@vger.kernel.org
X-Gm-Message-State: AB4q+uHWw5UwPaK73YXKbG86JS9MIaPwDud07D62z5FqVHK104KsFuRP
	TVHwzb+E2dNK94wHV81q9N5n5DEt4APNA3rRxhOFfn/f4HwTvCRMCXO/4NXaGv4/ISohpGEUyGl
	jQbvHjUDmbYYCO1bYaXqRruuVHGtoATrpwl4Sy2L5b+waHlHNpW7mHdtEhAHtKmBd
X-Gm-Gg: AZFdTZd7/sKyVNIxBvSe9qBhS9HoUajMkFlZ65yr9NlmmpiYQ9gfrhfcHVSQjKkE+kc
	5/zNv9Gc1LncWe91POME4BazpJ6v0EufRPnNB+EpCalKetYgTkP8zBuMPwrFC+iKR9Zd+0/ALVU
	UWP9M8YIDRjmuF1kLJ2GsdmYVvUnXE0pSHEGQ9lZwCOF81uj3ttZu8WSzHrf6IFaadDP6gGlJsd
	eBYXavV9eRUeulHzxquIiyCP/0wKN4wVVMoNtopZn98HAxQkN9fxnY+v45qjok593qb5++siPEf
	sfyIOCDBwOdikiXM6oOWIEijpQZMXK/njQD629I/+QEUroMGmN/KaKnCzdRuZj8J4XbYJfI8q1j
	SsAvpIP+/67aHyHyutvhthbMOLKGA40hG4OCLHS2hHlUFBZmR2L/+YNpPxdGmcwucuBAWcjY9av
	TVzOmpU5eJLKeqhyk=
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr3293233a91.19.1797576066397;
        Thu, 17 Dec 2026 22:41:06 -0800 (PST)
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr3293193a91.19.1797576065815;
        Thu, 17 Dec 2026 22:41:05 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:41:05 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:10:32 +0530
Subject: [PATCH 2/2] arm64: dts: qcom: monaco-arduino-monza-camera-imx577:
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
Message-Id: <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=3749;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=SLTRyX6XsCazuCD36jNK5HJl0dltfLXwApfJCGb254g=;
 b=J1J3wNnlb/Z5qUdV4zfJCBnvWRhICHCP+US3mhJGPRRFg7QwME5+Gnt+kwBdIK83Tdd9uHssx
 k1ycs047QD1C43e8z8tGR4UQve7KwAxdqEfxSZWWxPopKxl3l6M9Xr+
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX1K2lVdOEJyIy
 y8Asb5LKEyM1WrwyT/7ir+Jv3tTPnxuLFo/gD/mKYn0pykIPJVNHrb8MtvjALsJKo7BcEEHmWeJ
 6q0dHKdSMyQ2h1LTgwOdNys8S5OSFdJVjShA8RRNiU31l9PkEMrqAzNiHpqEhBMsPrLlyrLMdmt
 MCcrqe5DNnFkjH+DPdbmrVW5ZtHYVoZcGJ/GoNR/f3zZmq/IPHgJqRVvPo21KGnAxHzbM8VTlLd
 3hUnrEl0PF4KFxPe9ntn1qf4YSUOdTVCGpha2F71UTPBUpoerBMzXv1NN+NBW9zr743I9uDaXtE
 oP5SVF5lEEj5mnXKBuIehDd/JOcX48hdvC3yHidNyT3BBB8Zj60G1Z4iIiYhbkyGBs8zBzDBBaC
 kpR8aVnGs/XS3sNp2DkD8czVNAR7PWiq5L3Mfm7AZQ7ROYQ9cwI8S8uvv754dzkFWA+eVapgdD9
 w6ch70Ob/CD/3n9w8Eg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX1Gz2qBXJqfZK
 O2SWU56iTfNY4jhbkndsdO/YaL51vg9eslzV1209Vwwg/2wvSy91SoTDf3GBHK0sF4/VvjhAX/Q
 iN8EdaoScOZXHIuOcFsT9htCNbA2xXk=
X-Proofpoint-ORIG-GUID: TF72D1MdYmigejhJpsPUKHWHhRM2QpkJ
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24d583 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=nFBmfCUKH4FirDOTGbYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: TF72D1MdYmigejhJpsPUKHWHhRM2QpkJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180026

Monaco Arduino Monza board does not include a camera sensor in its
default hardware configuration. Introducing a device tree overlay
to support optional integration of the IMX577 sensor via CSIPHY0.

The IMX577 module provides the sensor clock from its on-board oscillator.

Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 72 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 3 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea764d10ce2682d58c810a9cda087..0ddf349fbdaf8f2edef9455d84cdec597084baa9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -94,6 +94,9 @@ dtb-$(CONFIG_ARCH_QCOM)	+= milos-fairphone-fp6.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= milos-nothing-asteroids.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza.dtb
 
+monaco-arduino-monza-camera-imx577-dtbs	:= monaco-arduino-monza.dtb monaco-arduino-monza-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-camera-imx577.dtb
+
 monaco-arduino-monza-el2-dtbs	:= monaco-arduino-monza.dtb monaco-el2.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-el2.dtb
diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..36f3235649f745dd7e3eb48e5afd1982a4fb7378
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+#include <dt-bindings/gpio/gpio.h>
+
+&camss {
+	vdda-phy-supply = <&vreg_l4a>;
+	vdda-pll-supply = <&vreg_l5a>;
+
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			csiphy0_ep: endpoint {
+				data-lanes = <0 1 2 3>;
+				remote-endpoint = <&imx577_ep0>;
+			};
+		};
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 64 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam0_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cam_clk>;
+
+		/*
+		 * The IMX577 module derives its supply rails from the connector's
+		 * 3.3 V input using on-board regulators, so the sensor supplies
+		 * are not controlled by the SoC.
+		 */
+		port {
+			imx577_ep0: endpoint {
+				link-frequencies = /bits/ 64 <600000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy0_ep>;
+			};
+		};
+	};
+};
+
+&clocks {
+	cam_clk: cam-clk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <24000000>;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..95f467a333b793c2903bd641cfd57efb5e24bb0f 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -29,7 +29,7 @@ / {
 	#address-cells = <2>;
 	#size-cells = <2>;
 
-	clocks {
+	clocks: clocks {
 		xo_board_clk: xo-board-clk {
 			compatible = "fixed-clock";
 			#clock-cells = <0>;

-- 
2.34.1

