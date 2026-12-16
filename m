Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407433;
	b=rp7ChI+miwTq/kbNPtd7a8ZpTrcL+hTwP0yNxQqJ1/ZvfQJZUg0VKO1HMMk8Mo/+qFx2
	 jnlDlnugvh8r6T6xB1T1I/9D//WMT05uY2ZoMVNERayI3OAh0zSXBPYKsa1NCmajbA+tj
	 Hj/2YQmUV+LDZ54fEPUxG7JcyXisD1AwILFneMPYZpzmefdN6RA1WUQgPMmp6tnE/P23A
	 j0PHTMo+s9R5EOV8kHAmVQaEJ7Tsdg7/72UWPo0sQn4j8gprog+zI5M3R8KjWPU9dn4gX
	 iyWNof/TN6jsGCSrSiZZI7oLz5tybX6unAbIVeakLWSp8ywzLJhkrO1R6dGQYMrBgcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407433;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9F26KfuIG0rxXMBFFi5KfcTlSsgeh/BmeNP6FdlMwEo=;
	b=LVwUVfjL+f24QamGD75HRFAGiM5ThaupByy1ILekm7N/WLpW+pQ+9RHJcfzKw7zYYJnJ
	 apzdj+ZcW0kJzT76+nMOq4CSUDFuKgJSqStn4Ezfg7YAuq4nIUxkVGCN9omzRNSp3vlsk
	 tAlslR1HhVzb8VKk1PI7PfOTEjnaDXqH04hNAWd+qSfcxfrcOw4Cfvy7A1Qvs39ZjLBfp
	 X5tDkHy8okYMQQxWCbtHU6Qfo3cOGT+TitGd2bnZC/m0Wyd2kIzU6UuuOxz583gY6win5
	 iFYQRKmrdkMkcKf42JuRjW/wvIUqh0vAkKTokRLxF7Yy3thrTHrsGnZBAr6yCRi0obg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oIjKODML;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSfJ28C7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387FD606A333
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387FD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oIjKODML;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSfJ28C7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rJLg105805
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9F26KfuIG0rxXMBFFi5KfcTlSsgeh/BmeNP6FdlMwEo=; b=oIjKODMLtBElaKef
	7cUcAKoekNcTS+mtvadPdMrB9qvimWZcXR7Uvn0BwN952wwEoikZVWktTiqXryyz
	hhr824HpMazVS5qzwxZeHe468chRZP2agcaqaxm/Sg6Aq1/1Dm/spanP6bu1ywHf
	78Tij9VThyBITvYux5Dq7zHS+rW3O8rL/t2tSwJs3twlmzOithZYma0pjb+eUTbW
	Ip5e0q0mnbcH5D3Q2eA7lvvVrdTa1hHjOcO/BAF7WOJcUR9w36YVtIyGxzZNbayF
	BRCXDQZCZoM7+NDOQmgqWF9KCuFu1O5ZYjJrMaBWcZBg8eyQJ76z71pvpwOIkrVa
	NBQNpg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1rew7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:31 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4be864bd5so313848a91.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407431; x=1798012231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9F26KfuIG0rxXMBFFi5KfcTlSsgeh/BmeNP6FdlMwEo=;
        b=PSfJ28C79Rrl/Sl0MXl0Ni2ur8bGu2Hsa4tdC0x5sxb5TuFKm34EVMUwR9CUwOectw
         PiI3ePGNhRAdeYEqjNiKNBgfq4UAq8rtSxEPobh/mj76D/8bah40SQbkBuKFCApUi5FM
         YIv75fvDZHJ/PFQaByFC5fhJWiygmtkyhfSKuWlek+1Q9fal+BcKdlaLknJ0YXLYBUZt
         D440YQ2n/SA3/jVBGZ8W3VVdDmNOtw4QfAr+/4X2Q4V0p4tLCy1GkW1PLIBaT2o8gprR
         QkvB3khaHnfcDC6JCMkxjJ54exEcU/IB37Ry0afrlBQd46MKZ+xlrcjqF9Hc/87LSyrj
         obpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407431; x=1798012231;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9F26KfuIG0rxXMBFFi5KfcTlSsgeh/BmeNP6FdlMwEo=;
        b=2E1fu8L3G05JLrhnBu5QQF/84OVoe2NDi6QmfYtL6e0IwzhrHkqmZ6i8VFvFmHwea7
         Kfy7D0l5gRWUNJu6f8rOHiU6liMU34isHn5U7ubvoDgS081r2pBRMR1iH5V3JfwSOKHq
         224O4bq9Lk22sMNX9OW0HpyEioUSkf4gF1wesZJonjB/S0ndmbS5sfHzYj7Ol37lHwM/
         8UbV3m3HTUM94TvvOW2iNVjF0eSY2RQMMQMqFOLTBg919h/WAuPYxtrkfjEVzUvb9ds5
         9opvggc4PzcBUQbBf5w4tQYXplCEHcv9miGThS2CSPN8rMgv5PLrZuTNIk3UfLzi9wdF
         aNig==
X-Forwarded-Encrypted: i=1; AL+hErFFzvZ2ocIGyhvM3ngNjnNABEMmcuBccky9DZuJZGm1CbLSsUFxesO6U4Z8IUkP9Tm2rt/EWi/YRnfw@vger.kernel.org
X-Gm-Message-State: AB4q+uGv33M1D8QzRaWAdB++ev3lEJIDThXXvjXAOV8s/l3Sutz8hBcD
	ktHLmyv6OQB+N2FRY1flWihLyyzMM3pc+mRzgTpnWLg/ffGxqVHTnh0D9Q+bysPlJZozEKvLOin
	CxzUlUJbP+U5ium2N2OOSNMO4Aoj0ZowUzQ8z/cKOpInRSs2HXBcnGdfy4ynEBToC
X-Gm-Gg: AZFdTZfnv3lAqklMMsg/6mj8/A/mzQhNWezF2TU8rFQownRPrMQBsCsBBs3xaKWWz/u
	JOttLw21Q/p2eFspzaiQNLXsDAMU5NYAQX6VGbSoRzwwYK1lh9SrlKiTu9O2Kd3wpgG0WYc+gTi
	pjUM9xR3id+G/rfadK6BjcrjFQ5Jw5g/Stmt5LLaU0KUyUtr4s+L70d7Ib6hfUe9qfa8cwSlpbL
	LoN1h1Oq3so0bLItB+wB20RusEhwsm5aiytIF8CmzSHeFcT4Fgl2RokGckTFOCrRpjpYGzm/BHi
	FnmOgy/ZXYRIerivWIHsYcf010vjMUVgwqZh4yOwJqYeuXEJqshQz0OgWwCQncZKQpuZR9ksM/+
	bC9VeOKyT6tfgOABRSXp9FG7fi6m7dxOu3QUuGQMAK+pw6t5aktICbMZAI7wiObYLl/bkk9iEen
	UJyqcXjdzK2GvAtLFywQ4pnRpIA9zBAk2E3+oXtRReMiXwG99fiKSXFLLyUjpa74j9I9O5J8sUK
	c74Dw==
X-Received: by 2002:a17:90a:ec87:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b945ea5e69mr3376513a91.1.1797407430841;
        Tue, 15 Dec 2026 23:50:30 -0800 (PST)
X-Received: by 2002:a17:90a:ec87:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b945ea5e69mr3376454a91.1.1797407430162;
        Tue, 15 Dec 2026 23:50:30 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:29 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 7/7] arm64: dts: qcom: monaco: Enable monaco-sa7255p-ride board support
Date: Wed, 16 Dec 2026 13:19:54 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXxMcl1WTkleWs
 Syn/jabu0ONNKHNTgj8BMUupTU94W2DIvo2kwbr8TWuUhFrzo4eBqQ8rPLqr7tlZODIFmm2gx2g
 jMOaWfDzpzKSF1Nl6+hPpNXyHdvrw9rC/fG+ip66pOquaC9kTuScGVqmJDoXfM1wm6kgSY1jpQ4
 AMLBFcGCbkuy2XNLEJEqJJs1+2l525y+A/biGNyHjRzsSO5pcbKc3i553TkWFIY8Buv4D6GhTJx
 DP3kn9KwWdl+HPlQvdt0FBp4QMguloyCwvVWe/48RvGbHuMqUZa6y2Zzd77xtB+URpSGOWbLoPc
 0DQDTxTiOVk2JKH4hZHOis1Bfk40izRD4HFqR0yD734GO5EdGyarYmfP3XBWkhp1/L3hOnA6+Vh
 CeUuvwzGHgrgz0Qq8NsLuVd4gxtfQABFvjyFimS1E79b4mmtO6NTzrUMwQG1LyF/50KSuXdkeXX
 PWfapo6itvv86+SGNrA==
X-Proofpoint-ORIG-GUID: DQe1MO_QCwgnzNjVyeV6fjgqePmq-EL7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX6x+xOw2z9QwF
 AiJ3gbUKqTOZY0CnHFA6657J9EZfoymPIymNZ1msUEC9+O21DUWYekA/T+T9K7amrQE97cq5ymO
 IoPJBOn0Zs5x5ekcwlaE1mlwNQGRTLo=
X-Proofpoint-GUID: DQe1MO_QCwgnzNjVyeV6fjgqePmq-EL7
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2242c7 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Pw1uSOPAoSyo2yRJmlUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Add initial device tree support for the Monaco SA7255P Ride board. Enable
UFS storage, UART7 as the serial console, I2C, SPI and UART interfaces,
thermal zones for PMM8654AU sensors, and SCMI protocol nodes.

Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                |   1 +
 arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts | 223 +++++++++++++++++++++++
 2 files changed, 224 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..aef00db95538 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -116,6 +116,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= monaco-ac-evk-ifp-mezzanine.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-el2.dtb
 monaco-evk-ifp-mezzanine-dtbs	:= monaco-evk.dtb monaco-evk-ifp-mezzanine.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-ifp-mezzanine.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-sa7255p-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8216-samsung-fortuna3g.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-acer-a1-724.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-alcatel-idol347.dtb
diff --git a/arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts b/arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts
new file mode 100644
index 000000000000..b32842afa23a
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts
@@ -0,0 +1,223 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include "monaco-gearvm.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. SA7255P Ride";
+	compatible = "qcom,sa7255p-ride", "qcom,qcs8300";
+
+	aliases {
+		i2c15 = &i2c15;
+		serial0 = &uart7;
+		serial1 = &uart12;
+		serial2 = &uart2;
+		spi10 = &spi10;
+		ufshc1 = &ufs_mem_hc;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	thermal-zones {
+		pmm8654au_0_thermal: xo-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 0>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pmm8654au_1_thermal: ufs0-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 1>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pmm8654au_2_thermal: soc0-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 2>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pmm8654au_3_thermal: sail-xo-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 3>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pmm8654au_4_thermal: pmic-c-die-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 7>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pmm8654au_5_thermal: pmic-a-die-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 9>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pmm8654au_6_thermal: sdram1-thermal {
+			polling-delay-passive = <100>;
+			thermal-sensors = <&scmi23_sensor 14>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+	};
+};
+
+&gpll0_board_clk {
+	clock-frequency = <300000000>;
+};
+
+&i2c15 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+&qupv3_id_0 {
+	status = "okay";
+};
+
+&qupv3_id_1 {
+	status = "okay";
+};
+
+&scmi3 {
+	status = "okay";
+};
+
+&scmi9 {
+	status = "okay";
+};
+
+&scmi10 {
+	status = "okay";
+};
+
+&scmi11 {
+	status = "okay";
+};
+
+&scmi15 {
+	status = "okay";
+};
+
+&scmi23 {
+	status = "okay";
+};
+
+&spi10 {
+	status = "okay";
+};
+
+&uart2 {
+	status = "okay";
+};
+
+&uart7 {
+	status = "okay";
+};
+
+&uart12 {
+	status = "okay";
+};
+
+&ufs_mem_hc {
+	status = "okay";
+};

-- 
2.34.1

