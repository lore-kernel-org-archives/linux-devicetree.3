Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423956;
	b=VxU8TF/ZnsrLMhmEBVjS+Sv5HxJNCFGPSclXqaTqPdD9xa6Qz+h+OowxPbo/i5QckuWb
	 aeoN7JxhReVa/Qmo04xoiXHFX0EsTSeSFNTlA7VhY8T1C4MPAV1+uzc7EX5GCyldvqNQb
	 wI6ra0JliYnLfXVpPimsNZHZLesbpsLYTpgm7DM31Defk2D86ilcMWl4miEwh2ZEH9hSV
	 0ZDlf/9yBu0HPpkjzjH0r4cGPwpC3GBPBQaHPdnVExepIX4D69bFzV75+9eYjRBHkHJjg
	 kpNdUxLiJ+qx/NLatXqV0DCBWwtc+QbVrxBMT8lTm/F21uC8uola7+KgHPuwqh3q2gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=;
	b=xgdeaWEjexSLZuM1UHUVKkra931eByFua9T8pa+9gHE9Vhl28e2QZt0H/3hLw0jMKz4S
	 pmUEhrxMoeU3KF1LAfcwpF54TPwZboffyi72dxLZRP5xMoQb7fXtTJVRKvx5wb8ip5u1/
	 eOBcY2njawcn8qr4BdRVb4rluHjZ9LhUN+piVfsbEI9TE0qWEw/zlxslOPUK+90EVwhQh
	 MoECyx9TcZqzfXekz9EWM2PsAdItG2GyHkHqUUFb+a9rCDzq4au0fAJQbd2cZM829z3Dc
	 RwCrY55Lm5gncT72TCPDSFXQNJA1jNb9TwCyaVt2F9KF9I5u5YW+8oPMWz2p9e4zzUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DLEYjK3A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll1dgr7n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DABF606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DABF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DLEYjK3A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll1dgr7n
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbE5U3506334
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:25:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=; b=DLEYjK3ALCZzWrRZ
	CoiqnMVVLd94NkmS/4nJnQkfKzD9tz3ee2PLHvtxXdMy7R8qYh9gmy2IZw21Vd8B
	+gxWLxJo4WN6qikV76v0x/ZtOg3FefvyLmMW1k2xJ2V4ORA3eD01YuOwl64TEmsX
	T9mEdzgnpfAP+CUzeMtvmtQ9FLNviQM2fDJmSJePgMaPw7AIr/JTIs1lYiaWAgtP
	WT/088/IagXsE1XpeRrCRRH5GuAXabTuN33J0aMY2kkmGYDkK4iiyNarh//r2g/x
	VvEDFyC0FzTsTLt4VAceRHdK52KwIK6l7tsM3/pL4/j+FWio7Lln0rCM6eXGXzR+
	pfst+w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7twr1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:25:55 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so2445622a91.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423954; x=1798028754; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=;
        b=Ll1dgr7n4gqDA6LRQ0kL4AZIMWQ1zmPILnaSXRXYETTdIkCmLQOp9TqLjWBrIxfO5Q
         9CcbhZLCQcZVJ2/HJRjtJrp61CO62GtNt939NyIcEFDRqr11etJlYL6M7zhep4jAu7mR
         mpUt7iwIx9cCCjVhTSm0HCaxeU57lzZWnfhM6Zxsqm3cBPa+EYVLVc2LsYe8pocIdu5q
         V5GfR1CmLHtaHhFPCin9+b8X/x/lqUHAxd8G07P81AFXTDvxyPnkqMaB+iiTQDB4FkpA
         Ajdg2k/xSdLeyw7qG5mBMJZeVpSWgVjBXnGUbDOfb6/cwsZIid0QIije3ShxMS51N+A7
         wS5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423954; x=1798028754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=;
        b=pIntTVTB05dK4Z2CzJL6ZW6yjT8PUV3yZQbXmGrA4qJR9qXDcCzGD3FzvtvkPFgPS4
         qD5l36gYN80mzE/IJ6iK3Rk1AZ4nJobtnzlYVWyewxL43CjrzQIun3OIHtO/bAMQbFJg
         T7HeqW/Ka7YM9AR7fyBjPyUGONdXNmkNXRrUIgr19VInaQHMqJc6xctJ50uKF0VY1ceH
         +1qMr7dIQgYouoOBtwR3SRPzt1X5b2kewPtidQmmhniFG4wO+LW/xtl8FcCnKMIsUjtX
         20MSh0rcZmsGGQnI4Wfb92aeHCRRqBVcvqiIne2QPFE6cGgTOBM93A5pRzg83UIvnzMd
         OhCw==
X-Forwarded-Encrypted: i=1; AL+hErE4cWnAFGMzS+P5J6HOjeX5zqpo5uRf/l6Ev9qQvPwyNd9b1UJI8KcHTN2f+XHK/wmYya8buHzyhWU2@vger.kernel.org
X-Gm-Message-State: AB4q+uHpWYgc1oiNMk4AFJzZXDNQ+wBIKJMOnMlIz8iThRCgwSSQsJ+B
	nC87sIe4e0f1cIbs8c+DMADA5uE7YU/wov3JMPQEmka/UVm9twmN5c+SrMcHSF25laZlGWybW9q
	z9xTOmXmUqiyxaDGS26AmY3T+DmDXoMH76NxuwocQbLck6HZGqsqJau1FPru+xLwH
X-Gm-Gg: AZFdTZc7VwYvbus5YpveMOYfIIVljNHLwNJ7au3zS8N7erTTryFMh5u/yAMuOhxSiAy
	tpFKZ5gkxKHh889kw8e3XFc7LZdQcFwJl1RttVu0Gzpiqo96ajUvKSQBCt7IDAaaiSQlCFyaqGR
	6mIeQ0Z30Vqp9mTwRCAU8fM//ifQvoSVQbD4gglWguLtP+oGvwr/jKK72G9GY6By9pwD50fv0pr
	nlthvVyl84e+R+VMaDD/t+Dg0Vlto92znW7fyELjTzPjUBjY2NU9oNzWsL+y+87OPNVD+tFfeen
	lnIIF7S0G6nkTcT+wfimrhjqTQcwHMMu8qpZ4JuzVyddxWMH7IE+3fxfAPhfpNizizJBe6iKA2S
	HyJeNEGpuFquwSXdy8L+vwg4iC1gAyCerNkIX0mGcCWuGgirFMHs+W5WNggXeqMyG87RMfKiWPr
	gnfM+XlCawldKcZ4Q=
X-Received: by 2002:a17:90b:51c1:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b9460723b1mr2542775a91.39.1797423954109;
        Wed, 16 Dec 2026 04:25:54 -0800 (PST)
X-Received: by 2002:a17:90b:51c1:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b9460723b1mr2542730a91.39.1797423953579;
        Wed, 16 Dec 2026 04:25:53 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:25:53 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:36 +0530
Subject: [PATCH v3 01/10] dt-bindings: ptp: Document the TSCSS on Qualcomm
 SA8775P and QCS8300 SoCs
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
Message-Id: <20261216-tscss-v3-1-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXz1msuxkxH6hR
 S/hT8XhDKTczqqqC4RF9qitSIHsIpNBLiWJUsESAeGMNR9zHkg9U5xaNa75ftMFvz3vDwrrguPm
 D5jZuGHksxDnh72eJdN2ulXEcOWjgzadnrBAHcMf5aK1JZcreaURb/Ro11FouV8bi+6r2fI9ljl
 BwmbBRvCtTvumYr00yBmElLOW8KRe30w8a7vaknBG+Pg1VgrSepr8PgVgnVB3q/J9fNSfSnegJA
 KjucoZ1YH8yxDj30yNSHpM29BvYgrBmthKvIShz9/f0Wp2oTX1zviidlf2VR4RyV2eSGls8LYD1
 2lP5naK5XW3iTpbZMuFTeyh7fFzLQoDQzwERiDRu2jmpii0iUZj8uk38/px7Gjx9UlzgBT7Oe+f
 dBc0XV0ltbGKt0gH3D/iCctoAoMpkDp9daIK5eADkmQ/fbrcVY1oFptUov9jBeTx+sFv+K+G9cA
 PpD+pNOB3yQhEHC+03w==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b228353 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=mcFP9djfoIsIUEB4waUA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX6VfGvgemZoJK
 J7Dpyz/tmmuXhm/xaygCsANfE6xAzHYouOzyYD4C8UHvP/jhDdHbqQEZ31Go4WedXZZVdzXpnCh
 4ApZGtyNZUH00By1IrVlZv6I3g46Jr8=
X-Proofpoint-ORIG-GUID: 5qm1a7KK-LGGXUFREi_Qj9RiHeswHvss
X-Proofpoint-GUID: 5qm1a7KK-LGGXUFREi_Qj9RiHeswHvss
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Devicetree bindings for the Timestamp Counter Subsystem (TSCSS) found
on Qualcomm SA8775P and QCS8300 SoCs.

TSCSS is a time synchronization subsystem composed of two main blocks:
Timestamp Counter (TSC) and Event Timestamp Unit (ETU). The TSC block
provides a continuously running counter used for timekeeping, while the
ETU captures timestamps for external hardware event triggers.

Introduce qcom,tscss.yaml to hold the properties and constraints common
to all Qualcomm TSCSS bindings, referenced from the per-SoC schemas via
$ref, so that later SoC additions do not need to duplicate them.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 .../bindings/ptp/qcom,sa8775p-tscss.yaml           | 97 ++++++++++++++++++++++
 .../devicetree/bindings/ptp/qcom,tscss.yaml        | 78 +++++++++++++++++
 2 files changed, 175 insertions(+)

diff --git a/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml b/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml
new file mode 100644
index 000000000000..a0e50bf43f7f
--- /dev/null
+++ b/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ptp/qcom,sa8775p-tscss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Timestamp Counter Subsystem (TSCSS) on Qualcomm SA8775P and QCS8300
+
+maintainers:
+  - Imran Shaik <imran.shaik@oss.qualcomm.com>
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+allOf:
+  - $ref: qcom,tscss.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,sa8775p-tscss
+      - items:
+          - const: qcom,qcs8300-tscss
+          - const: qcom,sa8775p-tscss
+
+  reg:
+    items:
+      - description: TSC register region.
+      - description: ETU register region.
+
+  reg-names:
+    items:
+      - const: tsc
+      - const: etu
+
+  interrupts:
+    items:
+      - description:
+          Summary interrupt raised based on an external event for any
+          of the ETU slices.
+
+  interrupt-names:
+    items:
+      - const: etu_summary
+
+  pinctrl-names:
+    minItems: 1
+    maxItems: 16
+
+  qcom,etu-slice:
+    minItems: 1
+    maxItems: 16
+
+  qcom,etu-event-sel:
+    minItems: 1
+    maxItems: 16
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    soc {
+      #address-cells = <2>;
+      #size-cells = <2>;
+
+      ptp@1c80000 {
+        compatible = "qcom,sa8775p-tscss";
+        reg = <0x0 0x01c80000 0x0 0x2000>,
+              <0x0 0x01c90000 0x0 0x10000>;
+        reg-names = "tsc", "etu";
+
+        clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+                 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
+                 <&gcc GCC_TSCSS_ETU_CLK>;
+        clock-names = "ahb", "cntr", "etu";
+
+        assigned-clocks = <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
+        assigned-clock-rates = <15625000>;
+
+        interrupts = <GIC_SPI 766 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "etu_summary";
+
+        pinctrl-0 = <&cci_timer0>;
+        pinctrl-1 = <&cci_timer1>;
+        pinctrl-names = "slice1", "slice2";
+
+        qcom,etu-slice = <1 2>;
+        qcom,etu-event-sel = <1 2>;
+      };
+    };
+...
diff --git a/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml b/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml
new file mode 100644
index 000000000000..50b5e54f3db0
--- /dev/null
+++ b/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ptp/qcom,tscss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Timestamp Counter Subsystem (TSCSS) Common Properties
+
+maintainers:
+  - Imran Shaik <imran.shaik@oss.qualcomm.com>
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+description: |
+  Qualcomm TSCSS is a time synchronization hardware IP consisting of two
+  sub-blocks - the Timestamp Counter (TSC) and the Event Timestamp Unit
+  (ETU). The TSC and ETU are exposed through separate register regions.
+
+  The TSC block is a timestamp generator that maintains a running counter
+  used for system timekeeping, and is functional with just the AHB and
+  counter clocks.
+
+  The ETU block captures TSC timestamps for external hardware events. Each
+  ETU slice binds a slice number to an external event selector. Whether a
+  board wires up any ETU slice depends on the vendor; interrupts,
+  interrupt-names, pinctrl-names, qcom,etu-slice and qcom,etu-event-sel
+  only apply once a slice is connected.
+
+properties:
+  clocks:
+    items:
+      - description: TSC AHB configuration clock.
+      - description: TSC global counter clock.
+      - description: TSC ETU clock.
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: cntr
+      - const: etu
+
+  pinctrl-names:
+    minItems: 1
+    maxItems: 32
+    items:
+      pattern: "^slice[0-9]+$"
+
+  qcom,etu-slice:
+    description:
+      ETU slice number for each entry in interrupts, interrupt-names,
+      pinctrl-<n>, pinctrl-names and qcom,etu-event-sel.
+    minItems: 1
+    maxItems: 32
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+
+  qcom,etu-event-sel:
+    description:
+      External event selection value for each ETU slice listed in
+      qcom,etu-slice.
+    minItems: 1
+    maxItems: 32
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+
+required:
+  - clocks
+  - clock-names
+
+allOf:
+  - if:
+      required:
+        - qcom,etu-slice
+    then:
+      required:
+        - interrupts
+        - interrupt-names
+        - qcom,etu-event-sel
+
+additionalProperties: true
+...

-- 
2.34.1

