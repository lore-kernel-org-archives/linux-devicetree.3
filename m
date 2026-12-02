Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221015;
	b=jop3Lj8/AVITpJgG2cbKuQhgU6bR4ZHoZaJS/2W001fFNWXNLW+xpLQL7bsdIu/GaQ5J
	 8tTSJbawNpDSIQIb49cRGHfDfWVE9xOksdSNrWbenC5puSoq0xdf6OGJKa9GemW1vxcJC
	 JcCOlqPSkbhw5b0bhHjhlZPnFjU16Qz13rinLwRvwDB66cbpjOzZ6H3sDq9bcH76YbcuS
	 EPOkYWC/gmeOc9SwjXSi4I3zSBCanI7GChYI2IUmkZmX47vEa+hKbZ94mrP0KDHQdho84
	 7rdHs2ak/zJwKWMi/zuSrRIY8Qkrobql+mV7fyhUWv45ZK7fJQLJT2SR2o1meaMlDvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=49YFlJIWusstvMKsZ+oVD0CKvkAa52Gl/xH4xGcrTHY=;
	b=jD+NJMc4tJokozkGA48xprf273tEEtriPOqfvl9CDVTa4EmjvWq+yubVx3YyYRotorkg
	 yK6jryfoFxCEG7g3t6xoO1qNWG3cl0KR5I5cH9QATp0nvYOHfS+itAbWrZsv7bFjIvbhv
	 IRZY7Stp0KXXXD+3BPtkJOjHNkU188eW1LOUH3PsPfDj+7+sncOFeASY/6Dy1Xhz6vywB
	 9wdoSq1NYmsVkrelunfWMsg8ZmDvWtMxEGGBGq6xnZharK/jbAz41ziHQl1/56tPMoVnu
	 hPYyXhzNcZh5YWi6NiQASBE0nV2zTn6Dkx3E0lzURuQOQkkqBihCJIiA0VzljF/e5RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMInoCcw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LqKyrBO+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C3F606A69F
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C3F606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMInoCcw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LqKyrBO+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5Im74159919
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 14:16:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=49YFlJIWuss
	tvMKsZ+oVD0CKvkAa52Gl/xH4xGcrTHY=; b=BMInoCcwPdUQZQ0A3S8K1lyPyV7
	kq2WqYjQrz1U+y9phgInEFoU7GSDmzEykqGPJLdO67Ds08EZ0qpDPggL6ye+DJ1s
	/MrDST944BsiJCVVSs4auTpbbJFF3LaWBcEsqrucO8Wch00SYdTBOZ8b8RktRSTe
	ZnOwUmkDWpsF4y+IRoPupceUC8PK3uk1NSpZG71AdiZkMS3vuVX4wE7PAljSgCF2
	V6RjQKJav4YB/wkrhxwSeq0YJZyNheATbe6vTrk+z2iF/SpXecG5+5KrmuMR0AE0
	HBYfTbRP3BJtYXIYyBKKllINuay1oIStS68g3d5aD3wUzLitkcyXGcoruGA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a0nme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 14:16:54 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f08196b148so105002365ad.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796221014; x=1796825814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49YFlJIWusstvMKsZ+oVD0CKvkAa52Gl/xH4xGcrTHY=;
        b=LqKyrBO+tI990L1moeIA8dTun1V4Rr/lAy8J8CqVlfxycmok0vfHKFB3NYBBxyGD3Q
         Zdoo0sMykHxYOA7Nh1SHqL+mgH/y9fW7OcLfiMLI4PdepCL0XH3D1mXW+r64KeXs8Y+S
         Hr/gOTXYLSs+vXGlJsLlqM0IPf5gFryds+upshvt1929Mv3MDM/yB52RYWclZVMHRXOC
         gnNEVtc1cZb8VIC3UwWMW1ZFC1pDfzzma/TN7ba3QC3DjV+djTfJOn0sjCpndi+DyOz6
         IpCMsx82dc1CsYxY4RoXe00q7XjZijgrp9sR/ZaQyqDbTIK5nh6xdWPq+Y/eWHgUJE1b
         7s8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221014; x=1796825814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=49YFlJIWusstvMKsZ+oVD0CKvkAa52Gl/xH4xGcrTHY=;
        b=15cj9S10rAhMEl78MMAN21XWsz4Efu75OUJDmt40bwMowrYfdKg81tU0ZgeOgvwFty
         hJN7ABw5zW5peTgrSYCuzdPxHJteh4fuCpMUEs99iU7lUaHpPgUhhudoTyARy660dAWw
         sV2XC/A9XTWn/H/MEPPyh1nJklzWck6IWZg+i/Y7xDkn1aPwEo7AR/S8uRkkEdvN9844
         yKvBWgH4C6LRJH89g12SNQqjhqSvpbIdNMplcJ5sbGNCM+3PKWQ3al0RyOGUSogQ1tTy
         oumH/lFwYjJxu6vxyZIrT37FfipN+7iz2prqEWRscheCc80UFehKeEP6wYvArhMAkvPv
         4EYw==
X-Forwarded-Encrypted: i=1; AL+hErENF2XSileX6+Kf96X0L+qKsNrv9cmRYpf+6H3AXh0ijaIg0Vn6Kf5CWeANnm2V+NMO+UKHE6T8g8va@vger.kernel.org
X-Gm-Message-State: APuU4Z+vyJhXO2pEo1+lPmFRc7gDR4ID1hL+VuqYhfpeAW1rJSdrhvnW
	4ng7frOKVhw9OWqJ1T+YPriNmXCX3gWrjynWlESoq+c57fisjAqw9f89i134+MFspwL1Assvx+i
	tKzytiJAyzwHJ/LNiQvpKwAohC1PHcpfVqomVf6UiiDlTRy91xH8M9UZfjvnicS82
X-Gm-Gg: AZFdTZcuXoHu45g6I5OSLwwFfZ8rFKIoTKJZ1S+hKG4m9q0VPerUUyex8SLwOhIGkcB
	4H3LoeARVxfYU72c5kmzOdbVo96Iuoqgm/f+NXAPI5x+kTDR+hxIyav50AjYsH8iCQYxyGk4yk1
	lrklAi6SuZKkgqnyo0wkT1uEzaH4LlqTH98Xa5FsdK09UEokAwqwokKsElZfiYvN46GHepQ6Uf3
	UJSNiy+vjSiGlL/dSXQhEm0a8mNHRs1kMZ7bCFclc+KQhe7MJdfuZYEIXmUQ0Xi5ekhZYif340n
	0ah9snuGLpTEcCwmKyoUj+N0MqIiMWh62H4spNKk3zXlgelENFThtTJFdmIjuADPOf/3BtsJdyX
	CMAG32TBXwrwHC/P5LREXyUNR3dRT/k+ZP6j2Bb9gOlwwX7vUN1crAiciPxkCBE+z57QnGI6Gl1
	btQ5T0J3x35N0yqCVz5QAA/Tg789jTE8UcjrI51F0AalQUyBc+sIr/hGg=
X-Received: by 2002:a17:903:19cb:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f03f1c007dmr446404475ad.37.1796221013556;
        Wed, 02 Dec 2026 06:16:53 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f03f1c007dmr446404175ad.37.1796221013040;
        Wed, 02 Dec 2026 06:16:53 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f14c8a7281sm54505545ad.61.2026.12.02.06.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:16:52 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: qcom: Add Seca TLMM
Date: Wed,  2 Dec 2026 19:46:42 +0530
Message-ID: <c4cf2f1fa386fb5ad4d58ecd87882579b336ecff.1796221003.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: -su4p7kb5UdsiFa_7d6MbfRcB49XbDe_
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b102856 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=RS--hHaVoNrYE_hnkMsA:9 a=1OuFwYUASf3TG4hYMiVC:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX97WdBf3DUX+E
 yXmppFcyVXgJZ8N65MDK3SsFj32w4/FX31RvxUq5laFDRhnzkyBGP74QWrjMkWx/eI5S2cprE22
 LdRapueBkYWkZabCizWQRfC+64j7p3/7+BedK+0Zb1pKKlcyiSdEb3PgaMB3lbyD4hwr5cx/710
 zbxoRchsSTtEgH2R42iPhHhPKG74MnkzsPPAeNDAUMJbZxgdHtw8FoVNanSpx6PGsVa7Z9kd0tH
 ueUxqwPpT/b/D9rla8TmhCDKZS1xUNtyQzMwVSJxh2pwb9x/DczPbUh0rYlur0kmbul6L7hwvcy
 yLsNPzj+l+0kD/mbWZPdmmgmaShFgO4N5LxoZf4UPSmXU9FiTk5qMbAgntDc3PFASKakq9LQxHi
 Ve3Q452ikDMZg460Mek8ZW2YohMWkQPV/yE4LSpVXndV1ZKjgIqwxIlFdS3N8jEPriZcEtodIVN
 t3Pl5D1pxhdUvWZ+oyg==
X-Proofpoint-GUID: -su4p7kb5UdsiFa_7d6MbfRcB49XbDe_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX175Nl5VY3z6A
 vqutxVSGAW8Owxu12SzpcnIlGjnStXE4UI+9Fzs9XDjnvVVVg4InGbHy+HeDoWLWWc6+Y3kL2+j
 C/XbM7xr+uZ0LdPEqdt7lCbiOqJlOwM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056

Add device tree bindings for TLMM pin controller found in Qualcomm
Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 .../bindings/pinctrl/qcom,seca-tlmm.yaml      | 135 ++++++++++++++++++
 1 file changed, 135 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
new file mode 100644
index 000000000000..be683e31332b
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
@@ -0,0 +1,135 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/qcom,seca-tlmm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Technologies, Inc. Seca TLMM block
+
+maintainers:
+  - Yadu M G <yadu.mg@oss.qualcomm.com>
+
+description:
+  Top Level Mode Multiplexer pin controller in Qualcomm Seca SoC.
+
+allOf:
+  - $ref: /schemas/pinctrl/qcom,tlmm-common.yaml#
+
+properties:
+  compatible:
+    const: qcom,seca-tlmm
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  gpio-reserved-ranges:
+    minItems: 1
+    maxItems: 90
+
+  gpio-line-names:
+    maxItems: 181
+
+patternProperties:
+  "-state$":
+    oneOf:
+      - $ref: "#/$defs/qcom-seca-tlmm-state"
+      - patternProperties:
+          "-pins$":
+            $ref: "#/$defs/qcom-seca-tlmm-state"
+        additionalProperties: false
+
+$defs:
+  qcom-seca-tlmm-state:
+    type: object
+    description:
+      Pinctrl node's client devices use subnodes for desired pin configuration.
+      Client device subnodes use below standard properties.
+    $ref: qcom,tlmm-common.yaml#/$defs/qcom-tlmm-state
+    unevaluatedProperties: false
+
+    properties:
+      pins:
+        description:
+          List of gpio pins affected by the properties specified in this
+          subnode.
+        items:
+          oneOf:
+            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-7][0-9]|180)$"
+            - enum: [ ufs_reset ]
+        minItems: 1
+        maxItems: 16
+
+      function:
+        description:
+          Specify the alternative function to be configured for the specified
+          pins.
+
+        enum: [ gpio, aoss_cti, atest_char, atest_usb20, atest_usb21,
+                aud_intfc0_clk, aud_intfc0_data, aud_intfc0_ws, aud_intfc10_clk,
+                aud_intfc10_data, aud_intfc10_ws, aud_intfc1_clk,
+                aud_intfc1_data, aud_intfc1_ws, aud_intfc2_clk, aud_intfc2_data,
+                aud_intfc2_ws, aud_intfc3_clk, aud_intfc3_data, aud_intfc3_ws,
+                aud_intfc4_clk, aud_intfc4_data, aud_intfc4_ws, aud_intfc5_clk,
+                aud_intfc5_data, aud_intfc5_ws, aud_intfc6_clk, aud_intfc6_data,
+                aud_intfc6_ws, aud_intfc7_clk, aud_intfc7_data, aud_intfc7_ws,
+                aud_intfc8_clk, aud_intfc8_data, aud_intfc8_ws, aud_intfc9_clk,
+                aud_intfc9_data, aud_intfc9_ws, aud_mclk0_mira, aud_mclk0_mirb,
+                aud_mclk1_mira, aud_mclk1_mirb, aud_mclk2_mira, aud_mclk2_mirb,
+                aud_refclk0, aud_refclk1, bist_done, ccu_async_in, ccu_i2c_scl,
+                ccu_i2c_sda, ccu_timer, dbg_out, dbg_out_clk, ddr_bist_complete,
+                ddr_bist_fail, ddr_bist_start, ddr_bist_stop, ddr_pxi, dp_rx0,
+                dp_rx00, dp_rx01, dp_rx0_mute, edp0_hot, edp0_lcd, edp1_hot,
+                edp1_lcd, edp2_hot, edp2_lcd, emac0_mcg, emac0_mdc, emac0_mdio,
+                emac0_ptp, emac1_mcg, emac1_mdc, emac1_mdio, emac1_ptp,
+                gcc_gp1_clk, gcc_gp2_clk, gcc_gp3_clk, gcc_gp4_clk, gcc_gp5_clk,
+                gcc_gp6_clk, gcc_gp7_clk, gcc_gp8_clk, jitter_bist, lbist_pass,
+                mbist_pass, mdp0_vsync_out, mdp1_vsync_out, mdp_vsync_e,
+                mdp_vsync_p, mdp_vsync_s, pcie0_clk_req_n, pcie1_clk_req_n,
+                pcie2_clk_req_n, pcie3_clk_req_n, phase_flag, pll_bist_sync,
+                pll_clk_aux, prng_rosc0, prng_rosc1, pwrbrk_i_n, qdss, qdss_cti,
+                qspi, qup0_se0, qup0_se1, qup0_se2, qup0_se3, qup0_se4,
+                qup0_se5, qup1_se0, qup1_se1, qup1_se2_01, qup1_se2_23,
+                qup1_se3_01, qup1_se3_23, qup1_se4, qup1_se5, qup1_se6,
+                qup2_se0, qup2_se1, qup2_se2, qup2_se3, qup2_se4, qup2_se5,
+                qup2_se6, qup3_se0_mira, qup3_se0_mirb, sailss_ospi, sdc4,
+                sdc4_clk, sdc4_cmd, smb_alert, smb_alert_n, smb_clk, smb_dat,
+                tb_trig_sdc4, tmess_prng0, tmess_prng1, tsc_timer, tsense_clm,
+                tsense_pwm, usb0_hs, usb0_phy_ps, usb1_hs, usb1_phy_ps, usb2_hs,
+                usxgmii0_phy, usxgmii1_phy, vsense_trigger_mirnat, wcn_sw,
+                wcn_sw_ctrl ]
+
+    required:
+      - pins
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    tlmm: pinctrl@f100000 {
+        compatible = "qcom,seca-tlmm";
+        reg = <0x0f100000 0xc0000>;
+        interrupts = <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
+        gpio-controller;
+        #gpio-cells = <2>;
+        interrupt-controller;
+        #interrupt-cells = <2>;
+        gpio-ranges = <&tlmm 0 0 181>;
+        wakeup-parent = <&pdc>;
+
+        qup_uart15_default: qup-uart15-default-state {
+            pins = "gpio147", "gpio148";
+            function = "qup2_se2";
+            drive-strength = <2>;
+            bias-disable;
+        };
+    };
+...
-- 
2.43.0

