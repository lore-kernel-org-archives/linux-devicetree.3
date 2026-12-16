Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407432;
	b=dqLZhAQtpMCcbHgsbWfk61bOk5DM5wGAHIt6E77l4CxdR9gaX+HrOp8xMvjIX3hxmr0f
	 s+JeGDi9BX+pQgqEGRFLSznBO5H2Btb9pfxbj7qrv5In7cJFBhP/krhYw+jAC6St+h418
	 Bds4n7anFLSS6aUD4XwF3+BZzEODGT5FGmjKoBGFj1ETkdaftg0VBIP8z29M26uWkTaLq
	 50cVc61cRQocMgODkn33Z6hMXSE1nBxUnlpU3roCivf1v6dxDZ+TZuzKaqjIIpfLTcBkO
	 hoPMeFv40VaPvBrNuic820qY0WTHdFdh/MF79dh6svusyj9GP4ZaMErHJLw5vmrmtZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ioO3CU/VIaj0tXwE+C1THzGPYC7Z5Rg971CQ1dS5H0s=;
	b=I5VwliC90SjhfZkfa8Y5gtq03i5x2sUiCGb44zrtrskLx6qXGbVC+osRK8jV8P/8W+6E
	 ES75ORHo1bRWgdxKqWt02EPkDVlFQMJsTebK5+RWanpDz8AYlw+fEjmrU05nA2iLzvfjF
	 jOHANGOuLQtDUwQETLCGiIITgK8PjS99NUYi/SV5XloQUEqQ2D9udF94G1th2b0ZRiKvC
	 D84u0VFRunfTZMU69e00In4uxykXIUCt6oH8iNpfYsio3+Rwgw3sdZqYIE1pkx5/eyYzN
	 Yv9nbBALQ4ElGb5ETG+AU5wFWmvQTM08a3a2wbGDjubwtboH/wgovx4a7A5OXKW8AmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnVkVKZ3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OGOiH4Ee;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80699606A333
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80699606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnVkVKZ3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OGOiH4Ee
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1rtUQ2956751
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ioO3CU/VIaj0tXwE+C1THzGPYC7Z5Rg971CQ1dS5H0s=; b=bnVkVKZ3I+9Kd7Pu
	9b5nzo937dDPO86CfajFr4Zum7INYgBhBs6KXmqF6gVwKSjvnp1Tzg2wXhbUptWI
	YdR5hVqyWKf9lfXxhduynzGj67kMeuxBMHe90PoYFY1R4KzzaoyuOOrp7XKrbyg7
	q83KEqqSPZ2yEGy35yzR5D3A19S74F/q9MfDcAJgCSHMrK+xJBRBb2T/ozzILMN7
	imF4JviGjHx82a6A+PowPDnVLgnT39UTAvFcMNZN7JOq7t4+30vjXCmGs4MXSN6V
	oe/E6yoPhRHHNfrjw/WWr8o0PIc0RyYBG5Ewnj8OrHsLlh4BftTu/rSNJWmm6XXi
	4TbALA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs19ys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:29 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1b4ce4493so144340a12.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407428; x=1798012228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ioO3CU/VIaj0tXwE+C1THzGPYC7Z5Rg971CQ1dS5H0s=;
        b=OGOiH4Ee+TJWJT6V/9KPn5uBEx9hD9O80NWUoQG6JCMvhb6hUXYVWrBoa6PbTUtn9u
         geAXqlMX7LUEwK9ov9ykNP2SRAM1h/3LMGTL0qluynRma0Ux5bxj6wrgFBk96kIB7qhg
         axuyhJ13pPEeZOQBh3ZGNNWeF7KHBG51ifiaBF5Mm/RCUBbRhbvC+oV2jTEt7e5DfnbH
         LYAblZQFvWwTKEuNxXYEeMbi+TK+JsB1rUZ2R54aJENfdtnY9iCX2QeDkjOtLNvMHNVQ
         2WGfoZe0LWOT1OWTy6WapUJNiZRNfTYFmiLOA1PA45XBrt2sZScUtdafZLNPHgSAOhGv
         PyNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407428; x=1798012228;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ioO3CU/VIaj0tXwE+C1THzGPYC7Z5Rg971CQ1dS5H0s=;
        b=0siVPSBF1ku/6LowWp4eeW5HEMWMQuHlg+xk0H+4hvcS7HEmb45s9Wzrm1lVV4OsGT
         M20lWU1UZLfW//aK6vaoZWC8FhLHeiV2OuAcsC7QZh78pZRuJu2q+S4MJjWTsEhx1sel
         hlaJGXtH3n0E4dlINLO2VWdH4tnW1BpWK4gE8U4Ok2dsZacEjzmgVmj0M9MtfgQoZ1cx
         h9nim2VPZiJ3zDlaGPWRohOWPTwjshyCIhaWUckV/TswyiAgY7obywGdR8dddWsxhGf9
         2nfVJalwgwV3OQrm+/B82DDlo3o0jgft1Szt2Y2bXi5CfbjV3+jDhKlcmlMLAZMSzO0O
         2cQg==
X-Forwarded-Encrypted: i=1; AL+hErE7n/XX/lsXoWxSJLsi4JPPr/Ks0EZWawUGpCRNg74MaQgDHeEoFfXLn9q8f+j0m7Et+/qw56T0rjDi@vger.kernel.org
X-Gm-Message-State: AB4q+uEOiQMV8PITVY8pN2kzDIKzhLMrma4Mo1zIb+WyERsbsys/gu2N
	0cse80IS1RvSXlO+jedYYOlg29GSxC4Lq0TzbckCaF1rgyVyDn3r7X7eLDCbMvQHtIPnphzaCcq
	wML4SnHkC9B+lHWNBvTOAVtCwzwCV1kbwSbMhMgUofZVzc0akwKVKdpvSP30RIhhR
X-Gm-Gg: AZFdTZdtCQPpIQ4u6eaFmJ57pFaeiaDJfiH3TD4wmqSbmw0cUUAZt6rtlOMoa/rETR+
	kcgtJArO4b1P/MvH5VRC2G1SXOxeth//Bze1V6zGrbteZvJUU2D17hAqrvnYQKxcr1tf16BMt0h
	Vim4OkQsjFMDX2hIg4JDCa6lezxOwbb2oyBfF2gdqQYzPV/2a6fkAoAIX3/VHy+ugnwLUxwnZ1K
	1loIAkweiW+xfjQHiGKkYYYDjilAWQ7sQgLujPeQyVeoLk1lfROCGV6FGHdMIPOAjCG2LpQC/24
	H0w3SwqHgEnP0yGqOf9X9WXVu1OWNA7mhxbFRVRLM5lM9srFQ6+ezIHY/XlJ728OxyYrmUvTNDw
	NzCC/p4798A2+1VeANSvbSN+0RRb5UF5vmtEMx0wjh/ARuatSLb28BWyRNQ83wIa8BzfqbmU52+
	vn2xzqBz3azmOsa2Ba5DItvLeKAvsKan9bpG/seFOg+7laEfR1PGOaTfkZxL8Cl5q6df4eWlsv7
	QV/WQ==
X-Received: by 2002:a05:6a00:2389:b0:8e6:e681:bbc9 with SMTP id d2e1a72fcca58-8f085c44cdbmr2704076b3a.0.1797407427185;
        Tue, 15 Dec 2026 23:50:27 -0800 (PST)
X-Received: by 2002:a05:6a00:2389:b0:8e6:e681:bbc9 with SMTP id d2e1a72fcca58-8f085c44cdbmr2704015b3a.0.1797407426366;
        Tue, 15 Dec 2026 23:50:26 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:26 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 6/7] arm64: dts: qcom: Add device tree for Monaco GearVM variant
Date: Wed, 16 Dec 2026 13:19:53 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-6-39a5230075c0@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2242c5 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=uQd1CpjfprTzC7XeMz8A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: xP6RQgbKW5IHtHBusYuoOtqO_9LLdEe0
X-Proofpoint-GUID: xP6RQgbKW5IHtHBusYuoOtqO_9LLdEe0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX9uR//z22vyNN
 jOIMwCyxYToeBt1h+QQnwp2G7z+l82XJSnwajspmgjg1P8FNqcp+5dlbuuk9tjuKXcYQJNArcvD
 7rQwyY+oG8U021aZa9Kc2CkpZpmjSkQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX4V6IJlVKIMLE
 KUv+CPgHt13I+BPo/fcfn9QZUY1/yi4/sNUFUP/bmf1G4l1Rq1N/hScgybRy/gr3ikdQEvBmOpw
 jt7dhB0cgeCE7UBRywuq165iGigvKvV8qPEYYGroTt9rhmF0jHNTM1bacRtUTq14wESTi8MOTLb
 M3QvUSIX1/DeU/uhA9Z4BxsD2lDQGEyyzkd253OmjeD264Nzsf/rEHV7Ve6wxcPqJ3J0SjcM07R
 MHlE7o53S0Gx4NvG8bUrIyZH1tBSnpkAXPoT9dVtAH2bxsIZi8FpqXbyKQDkx4HcbrX025qg0De
 /x58TfG/3Mahjuo6Oi2i9S+AQEEvBYT4u6MVWGbGKifOBFQW4r3mva6Faevht0Am+xwQfKxblsk
 E471/IYNi6NwxEK9oZFJ6R+H9NSJC4zZmsil9yReJcJv2QDMAjow8IuxpZCZcu2iu92vZohwZpi
 NQUerAQFrMGRBAw03ew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

Add monaco-gearvm.dtsi for the Monaco GearVM variant (SA7255P), where
firmware configures platform resources such as clocks, interconnects
and TLMM.

Device drivers request these resources through the SCMI power, reset and
performance protocols. Each device driver gets a dedicated SCMI channel
and doorbell, and the SCMI server runs in a VM reached through the
Qualcomm SMC/HVC transport driver.

Add labels for the firmware and reserved-memory nodes in monaco.dtsi, so
that monaco-gearvm.dtsi can override them by label.

Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-gearvm.dtsi | 3052 +++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi        |    4 +-
 2 files changed, 3054 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-gearvm.dtsi b/arch/arm64/boot/dts/qcom/monaco-gearvm.dtsi
new file mode 100644
index 000000000000..215141fcca46
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-gearvm.dtsi
@@ -0,0 +1,3052 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "monaco.dtsi"
+
+/delete-node/ &sail_ss_mem;
+/delete-node/ &deepsleep_backup_mem;
+/delete-node/ &trusted_apps_mem;
+
+/ {
+	clocks {
+		bi_tcxo_div2: bi-tcxo-div2-clk {
+			compatible = "fixed-factor-clock";
+			clocks = <&xo_board_clk>;
+			clock-mult = <1>;
+			clock-div = <2>;
+			#clock-cells = <0>;
+		};
+
+		gpll0_board_clk: gpll0-board-clk {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+		};
+	};
+};
+
+&adreno_smmu {
+	power-domains = <&scmi15_pd 0>;
+};
+
+&camera_mem {
+	reg = <0x0 0x95200000 0x0 0x800000>;
+};
+
+&cpufreq_hw {
+	clocks = <&bi_tcxo_div2>, <&gpll0_board_clk>;
+	clock-names = "xo", "alternate";
+};
+
+&firmware {
+	scmi0: scmi-0 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem0>;
+
+		/* We expect the bootloader to update the IRQ number */
+		interrupts = <GIC_SPI 963 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi0_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi0_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi0_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi1: scmi-1 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem1>;
+
+		interrupts = <GIC_SPI 964 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi1_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi1_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi1_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi2: scmi-2 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem2>;
+
+		interrupts = <GIC_SPI 965 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi2_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi2_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi2_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi3: scmi-3 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem3>;
+
+		interrupts = <GIC_SPI 966 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi3_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi3_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi3_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi4: scmi-4 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem4>;
+
+		interrupts = <GIC_SPI 967 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi4_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi4_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi4_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi5: scmi-5 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem5>;
+
+		interrupts = <GIC_SPI 968 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi5_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi5_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi5_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi6: scmi-6 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem6>;
+
+		interrupts = <GIC_SPI 969 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi6_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi6_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi6_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi7: scmi-7 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem7>;
+
+		interrupts = <GIC_SPI 970 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi7_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi7_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi7_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi8: scmi-8 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem8>;
+
+		interrupts = <GIC_SPI 971 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi8_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi8_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi8_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi9: scmi-9 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem9>;
+
+		interrupts = <GIC_SPI 972 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi9_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi9_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi9_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi10: scmi-10 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem10>;
+
+		interrupts = <GIC_SPI 973 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi10_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi10_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi10_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi11: scmi-11 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem11>;
+
+		interrupts = <GIC_SPI 974 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi11_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi11_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi11_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi12: scmi-12 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem12>;
+
+		interrupts = <GIC_SPI 975 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi12_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi12_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi12_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi13: scmi-13 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem13>;
+
+		interrupts = <GIC_SPI 976 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi13_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi13_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi13_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi14: scmi-14 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem14>;
+
+		interrupts = <GIC_SPI 977 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi14_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi14_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi14_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi15: scmi-15 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem15>;
+
+		interrupts = <GIC_SPI 978 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi15_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi15_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi15_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi16: scmi-16 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem16>;
+
+		interrupts = <GIC_SPI 979 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi16_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi16_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi16_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi17: scmi-17 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem17>;
+
+		interrupts = <GIC_SPI 980 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi17_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi17_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi17_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi18: scmi-18 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem18>;
+
+		interrupts = <GIC_SPI 981 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi18_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi18_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi18_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi19: scmi-19 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem19>;
+
+		interrupts = <GIC_SPI 982 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi19_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi19_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi19_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi20: scmi-20 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem20>;
+
+		interrupts = <GIC_SPI 983 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi20_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi20_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi20_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi21: scmi-21 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem21>;
+
+		interrupts = <GIC_SPI 984 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi21_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi21_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi21_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi22: scmi-22 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem22>;
+
+		interrupts = <GIC_SPI 985 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi22_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi22_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi22_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi23: scmi-23 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem23>;
+
+		interrupts = <GIC_SPI 986 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi23_sensor: protocol@15 {
+			reg = <0x15>;
+			#thermal-sensor-cells = <1>;
+		};
+	};
+
+	scmi24: scmi-24 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem24>;
+
+		interrupts = <GIC_SPI 987 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi24_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi24_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi24_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi25: scmi-25 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem25>;
+
+		interrupts = <GIC_ESPI 0 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi25_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi25_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi25_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi26: scmi-26 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem26>;
+
+		interrupts = <GIC_ESPI 1 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi26_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi26_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi26_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi27: scmi-27 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem27>;
+
+		interrupts = <GIC_ESPI 2 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi27_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi27_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi27_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi28: scmi-28 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem28>;
+
+		interrupts = <GIC_ESPI 3 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi28_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi28_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi28_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi29: scmi-29 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem29>;
+
+		interrupts = <GIC_ESPI 4 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi29_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi29_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi29_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi30: scmi-30 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem30>;
+
+		interrupts = <GIC_ESPI 5 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi30_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi30_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi30_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi31: scmi-31 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem31>;
+
+		interrupts = <GIC_ESPI 6 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi31_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi31_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi31_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi32: scmi-32 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem32>;
+
+		interrupts = <GIC_ESPI 7 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi32_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi32_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi32_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi33: scmi-33 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem33>;
+
+		interrupts = <GIC_ESPI 8 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi33_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi33_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi33_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi34: scmi-34 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem34>;
+
+		interrupts = <GIC_ESPI 9 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi34_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi34_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi34_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi35: scmi-35 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem35>;
+
+		interrupts = <GIC_ESPI 10 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi35_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi35_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi35_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi36: scmi-36 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem36>;
+
+		interrupts = <GIC_ESPI 11 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi36_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi36_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi36_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi37: scmi-37 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem37>;
+
+		interrupts = <GIC_ESPI 12 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi37_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi37_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi37_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi38: scmi-38 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem38>;
+
+		interrupts = <GIC_ESPI 13 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi38_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi38_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi38_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi39: scmi-39 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem39>;
+
+		interrupts = <GIC_ESPI 14 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi39_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi39_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi39_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi40: scmi-40 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem40>;
+
+		interrupts = <GIC_ESPI 15 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi40_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi40_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi40_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi41: scmi-41 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem41>;
+
+		interrupts = <GIC_ESPI 16 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi41_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi41_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi41_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi42: scmi-42 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem42>;
+
+		interrupts = <GIC_ESPI 17 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi42_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi42_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi42_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi43: scmi-43 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem43>;
+
+		interrupts = <GIC_ESPI 18 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi43_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi43_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi43_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi44: scmi-44 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem44>;
+
+		interrupts = <GIC_ESPI 19 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi44_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi44_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi44_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi45: scmi-45 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem45>;
+
+		interrupts = <GIC_ESPI 20 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi45_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi45_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi45_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi46: scmi-46 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem46>;
+
+		interrupts = <GIC_ESPI 21 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi46_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi46_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi46_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi47: scmi-47 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem47>;
+
+		interrupts = <GIC_ESPI 22 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi47_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi47_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi47_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi48: scmi-48 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem48>;
+
+		interrupts = <GIC_ESPI 23 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi48_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi48_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi48_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi49: scmi-49 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem49>;
+
+		interrupts = <GIC_ESPI 24 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi49_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi49_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi49_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi50: scmi-50 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem50>;
+
+		interrupts = <GIC_ESPI 25 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi50_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi50_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi50_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi51: scmi-51 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem51>;
+
+		interrupts = <GIC_ESPI 26 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi51_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi51_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi51_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi52: scmi-52 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem52>;
+
+		interrupts = <GIC_ESPI 27 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi52_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi52_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi52_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi53: scmi-53 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem53>;
+
+		interrupts = <GIC_ESPI 28 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi53_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi53_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi53_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi54: scmi-54 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem54>;
+
+		interrupts = <GIC_ESPI 29 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi54_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi54_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi54_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi55: scmi-55 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem55>;
+
+		interrupts = <GIC_ESPI 30 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi55_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi55_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi55_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi56: scmi-56 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem56>;
+
+		interrupts = <GIC_ESPI 31 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi56_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi56_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi56_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi57: scmi-57 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem57>;
+
+		interrupts = <GIC_ESPI 32 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi57_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi57_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi57_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi58: scmi-58 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem58>;
+
+		interrupts = <GIC_ESPI 33 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi58_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi58_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi58_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi59: scmi-59 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem59>;
+
+		interrupts = <GIC_ESPI 34 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi59_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi59_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi59_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi60: scmi-60 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem60>;
+
+		interrupts = <GIC_ESPI 35 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi60_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi60_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi60_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi61: scmi-61 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem61>;
+
+		interrupts = <GIC_ESPI 36 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi61_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi61_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi61_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi62: scmi-62 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem62>;
+
+		interrupts = <GIC_ESPI 37 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi62_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi62_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi62_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+
+	scmi63: scmi-63 {
+		compatible = "qcom,scmi-smc";
+		arm,smc-id = <0xc6008012>;
+		shmem = <&shmem63>;
+
+		interrupts = <GIC_ESPI 38 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "a2p";
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		arm,max-msg = <10>;
+		arm,max-msg-size = <256>;
+		arm,max-rx-timeout-ms = <3000>;
+
+		status = "disabled";
+
+		scmi63_pd: protocol@11 {
+			reg = <0x11>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi63_dvfs: protocol@13 {
+			reg = <0x13>;
+			#power-domain-cells = <1>;
+		};
+
+		scmi63_rst: protocol@16 {
+			reg = <0x16>;
+			#reset-cells = <1>;
+		};
+	};
+};
+
+&i2c0 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 0>,
+			<&scmi9_dvfs 0>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c1 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 1>,
+			<&scmi9_dvfs 1>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c2 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 2>,
+			<&scmi9_dvfs 2>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c3 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 3>,
+			<&scmi9_dvfs 3>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c4 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 4>,
+			<&scmi9_dvfs 4>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c5 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 5>,
+			<&scmi9_dvfs 5>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c6 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 6>,
+			<&scmi9_dvfs 6>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c8 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 8>,
+			<&scmi9_dvfs 8>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c9 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 9>,
+			<&scmi9_dvfs 9>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c10 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 10>,
+			<&scmi9_dvfs 10>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c11 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 11>,
+			<&scmi9_dvfs 11>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c12 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 12>,
+			<&scmi9_dvfs 12>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c13 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 13>,
+			<&scmi9_dvfs 13>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c14 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 14>,
+			<&scmi9_dvfs 14>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c15 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 15>,
+			<&scmi9_dvfs 15>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&i2c16 {
+	compatible = "qcom,sa7255p-geni-i2c", "qcom,sa8255p-geni-i2c";
+	power-domains = <&scmi9_pd 16>,
+			<&scmi9_dvfs 16>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&lpass_tlmm {
+	status = "disabled";
+};
+
+&qupv3_id_0 {
+	compatible = "qcom,sa7255p-geni-se-qup", "qcom,sa8255p-geni-se-qup";
+};
+
+&qupv3_id_1 {
+	compatible = "qcom,sa7255p-geni-se-qup", "qcom,sa8255p-geni-se-qup";
+};
+
+&qupv3_id_3 {
+	compatible = "qcom,sa7255p-geni-se-qup", "qcom,sa8255p-geni-se-qup";
+};
+
+&reserved_memory {
+	sail_ss_mem: sail-ss-region@8c000000 {
+		reg = <0x0 0x8c000000 0x0 0x4000000>;
+		no-map;
+	};
+
+	hyp_mem: hyp@90000000 {
+		reg = <0x0 0x90000000 0x0 0x600000>;
+		no-map;
+	};
+
+	xbl_boot_mem: xbl-boot@90700000 {
+		reg = <0x0 0x90700000 0x0 0x100000>;
+		no-map;
+	};
+
+	uefi_log: uefi-log@908b0000 {
+		reg = <0x0 0x908b0000 0x0 0x10000>;
+		no-map;
+	};
+
+	reserved_mem: reserved@908f0000 {
+		reg = <0x0 0x908f0000 0x0 0xe000>;
+		no-map;
+	};
+
+	secdata_apss_mem: secdata-apss@908fe000 {
+		reg = <0x0 0x908fe000 0x0 0x2000>;
+		no-map;
+	};
+
+	aoss_backup_mem: aoss-backup-region@91b00000 {
+		reg = <0x0 0x91b00000 0x0 0x40000>;
+		no-map;
+	};
+
+	cpucp_backup_mem: cpucp-backup@91b40000 {
+		reg = <0x0 0x91b40000 0x0 0x40000>;
+		no-map;
+	};
+
+	tz_config_backup_mem: tz-config-backup@91b80000 {
+		reg = <0x0 0x91b80000 0x0 0x10000>;
+		no-map;
+	};
+
+	ddr_training_data_mem: ddr-training-data@91b90000 {
+		reg = <0x0 0x91b90000 0x0 0x10000>;
+		no-map;
+	};
+
+	cdt_data_backup_mem: cdt-data-backup@91ba0000 {
+		reg = <0x0 0x91ba0000 0x0 0x1000>;
+		no-map;
+	};
+
+	tz_ffi_mem: tz-ffi@91c00000 {
+		compatible = "shared-dma-pool";
+		reg = <0x0 0x91c00000 0x0 0x1400000>;
+		no-map;
+	};
+
+	audio_mdf_mem: audio-mdf-region@ad000000 {
+		reg = <0x0 0xad000000 0x0 0x2000000>;
+		no-map;
+	};
+
+	firmware_mem: firmware-region@b0000000 {
+		reg = <0x0 0xb0000000 0x0 0x800000>;
+		no-map;
+	};
+
+	hyptz_reserved_mem: hyptz-reserved@beb00000 {
+		reg = <0x0 0xbeb00000 0x0 0x11500000>;
+		no-map;
+	};
+
+	shmem0: scmi-mem@d0000000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0000000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem1: scmi-mem@d0001000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0001000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem2: scmi-mem@d0002000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0002000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem3: scmi-mem@d0003000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0003000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem4: scmi-mem@d0004000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0004000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem5: scmi-mem@d0005000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0005000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem6: scmi-mem@d0006000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0006000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem7: scmi-mem@d0007000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0007000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem8: scmi-mem@d0008000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0008000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem9: scmi-mem@d0009000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0009000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem10: scmi-mem@d000a000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd000a000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem11: scmi-mem@d000b000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd000b000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem12: scmi-mem@d000c000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd000c000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem13: scmi-mem@d000d000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd000d000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem14: scmi-mem@d000e000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd000e000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem15: scmi-mem@d000f000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd000f000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem16: scmi-mem@d0010000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0010000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem17: scmi-mem@d0011000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0011000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem18: scmi-mem@d0012000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0012000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem19: scmi-mem@d0013000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0013000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem20: scmi-mem@d0014000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0014000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem21: scmi-mem@d0015000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0015000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem22: scmi-mem@d0016000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0016000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem23: scmi-mem@d0017000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0017000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem24: scmi-mem@d0018000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0018000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem25: scmi-mem@d0019000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0019000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem26: scmi-mem@d001a000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd001a000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem27: scmi-mem@d001b000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd001b000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem28: scmi-mem@d001c000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd001c000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem29: scmi-mem@d001d000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd001d000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem30: scmi-mem@d001e000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd001e000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem31: scmi-mem@d001f000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd001f000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem32: scmi-mem@d0020000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0020000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem33: scmi-mem@d0021000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0021000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem34: scmi-mem@d0022000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0022000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem35: scmi-mem@d0023000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0023000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem36: scmi-mem@d0024000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0024000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem37: scmi-mem@d0025000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0025000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem38: scmi-mem@d0026000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0026000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem39: scmi-mem@d0027000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0027000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem40: scmi-mem@d0028000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0028000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem41: scmi-mem@d0029000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0029000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem42: scmi-mem@d002a000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd002a000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem43: scmi-mem@d002b000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd002b000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem44: scmi-mem@d002c000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd002c000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem45: scmi-mem@d002d000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd002d000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem46: scmi-mem@d002e000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd002e000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem47: scmi-mem@d002f000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd002f000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem48: scmi-mem@d0030000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0030000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem49: scmi-mem@d0031000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0031000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem50: scmi-mem@d0032000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0032000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem51: scmi-mem@d0033000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0033000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem52: scmi-mem@d0034000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0034000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem53: scmi-mem@d0035000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0035000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem54: scmi-mem@d0036000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0036000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem55: scmi-mem@d0037000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0037000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem56: scmi-mem@d0038000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0038000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem57: scmi-mem@d0039000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd0039000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem58: scmi-mem@d003a000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd003a000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem59: scmi-mem@d003b000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd003b000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem60: scmi-mem@d003c000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd003c000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem61: scmi-mem@d003d000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd003d000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem62: scmi-mem@d003e000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd003e000 0x0 0x1000>;
+		no-map;
+	};
+
+	shmem63: scmi-mem@d003f000 {
+		compatible = "arm,scmi-shmem";
+		reg = <0x0 0xd003f000 0x0 0x1000>;
+		no-map;
+	};
+
+	firmware_logs_mem: firmware-logs@d0040000 {
+		reg = <0x0 0xd0040000 0x0 0x10000>;
+		no-map;
+	};
+
+	firmware_audio_mem: firmware-audio@d0050000 {
+		reg = <0x0 0xd0050000 0x0 0x4000>;
+		no-map;
+	};
+
+	psail_mem: psail@d0054000 {
+		reg = <0x0 0xd0054000 0x0 0x1000>;
+		no-map;
+	};
+
+	firmware_reserved_mem: firmware-reserved@d0055000 {
+		reg = <0x0 0xd0055000 0x0 0x9b000>;
+		no-map;
+	};
+
+	firmware_quantum_test_mem: firmware-quantum-test@d00f0000 {
+		reg = <0x0 0xd00f0000 0x0 0x10000>;
+		no-map;
+	};
+
+	deepsleep_backup_mem: deepsleep-backup-region@d1800000 {
+		reg = <0x0 0xd1800000 0x0 0x200000>;
+		no-map;
+	};
+
+	trusted_apps_mem: trusted-apps-region@d1a00000 {
+		reg = <0x0 0xd1a00000 0x0 0x1900000>;
+		no-map;
+	};
+};
+
+&scm {
+	memory-region = <&tz_ffi_mem>;
+};
+
+&spi0 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 0>,
+			<&scmi10_dvfs 0>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi1 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 1>,
+			<&scmi10_dvfs 1>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi2 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 2>,
+			<&scmi10_dvfs 2>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi3 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 3>,
+			<&scmi10_dvfs 3>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi4 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 4>,
+			<&scmi10_dvfs 4>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi5 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 5>,
+			<&scmi10_dvfs 5>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi6 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 6>,
+			<&scmi10_dvfs 6>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi8 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 8>,
+			<&scmi10_dvfs 8>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi9 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 9>,
+			<&scmi10_dvfs 9>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi10 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 10>,
+			<&scmi10_dvfs 10>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi12 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 12>,
+			<&scmi10_dvfs 12>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi13 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 13>,
+			<&scmi10_dvfs 13>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi14 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 14>,
+			<&scmi10_dvfs 14>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi15 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 15>,
+			<&scmi10_dvfs 15>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&spi16 {
+	compatible = "qcom,sa7255p-geni-spi", "qcom,sa8255p-geni-spi";
+	power-domains = <&scmi10_pd 16>,
+			<&scmi10_dvfs 16>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart0 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 0>,
+			<&scmi11_dvfs 0>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart1 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 1>,
+			<&scmi11_dvfs 1>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart2 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 2>,
+			<&scmi11_dvfs 2>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart3 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 3>,
+			<&scmi11_dvfs 3>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart4 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 4>,
+			<&scmi11_dvfs 4>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart5 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 5>,
+			<&scmi11_dvfs 5>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart6 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 6>,
+			<&scmi11_dvfs 6>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart7 {
+	compatible = "qcom,sa7255p-geni-debug-uart",
+		     "qcom,sa8255p-geni-debug-uart";
+	power-domains = <&scmi11_pd 7>,
+			<&scmi11_dvfs 7>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart8 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 8>,
+			<&scmi11_dvfs 8>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart9 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 9>,
+			<&scmi11_dvfs 9>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart10 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 10>,
+			<&scmi11_dvfs 10>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart11 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 11>,
+			<&scmi11_dvfs 11>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart12 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 12>,
+			<&scmi11_dvfs 12>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart13 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 13>,
+			<&scmi11_dvfs 13>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart14 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 14>,
+			<&scmi11_dvfs 14>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart15 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 15>,
+			<&scmi11_dvfs 15>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&uart16 {
+	compatible = "qcom,sa7255p-geni-uart", "qcom,sa8255p-geni-uart";
+	power-domains = <&scmi11_pd 16>,
+			<&scmi11_dvfs 16>;
+	power-domain-names = "power",
+			     "perf";
+};
+
+&ufs_mem_hc {
+	compatible = "qcom,sa7255p-ufshc", "qcom,sa8255p-ufshc";
+	power-domains = <&scmi3_pd 0>;
+};
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 2b57503916b1..0212bcf5cf2a 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -316,7 +316,7 @@ eud_in: endpoint {
 		};
 	};
 
-	firmware {
+	firmware: firmware {
 		scm: scm {
 			compatible = "qcom,scm-qcs8300", "qcom,scm";
 			qcom,dload-mode = <&tcsr 0x13000>;
@@ -410,7 +410,7 @@ system_pd: power-domain-system {
 		};
 	};
 
-	reserved-memory {
+	reserved_memory: reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <2>;
 		ranges;

-- 
2.34.1

