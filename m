Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423963;
	b=UkjCA0uxry0Mc/H3xH06yInfwMfJkrmiN+wgDqL3SLJPjxoUc2CeFgd2JSxafQBonknI
	 FzhMbYmHi4NWQp4KOv2N8ZaBMUHaCd4qd+ovkXJp+ETTiN9D7ve8H1gPxNL3dpKFM0H4A
	 CzUhoDcyFSKPPwNgAb5LHPs+q9Odb2D77ZegCDXho0FBEyzXwWaVT7wv3YBKd/a0CUa+b
	 lZLwWBVwBbTch/HvPLvXYlDukA7khoF0MMfO2KsYFePsRAqPSwedAIueO2bIuX9d698Y3
	 PWMwkc+ub9XUxfCPNA6BqlmOMacmMn7+mwy6CBLe2ZZWUiVItvVifP4rpNqG41DKVjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gR3hKqP7F9rZ4TUovaMWTK6T0kPxyfDf1GfnCwy5504=;
	b=cqHoVTW5hgDhRNoE0fYFtf7CTbD2vh8MFKLs4FfJftLDP9rkktxWQ6xlgk2MVMO2Fe5Y
	 Xwfyy9dfvPkOAxjqS+jegRge/1/slLHb1tjSNE8EKLciLSSx2GuHTv/PAusPkWDUcJsko
	 Ooyb9dnyQIAK8m2lG9XMpcEXAjoe4jN29+Hf9i5uu2jrkCW7MFJqruUlQ0Jfoub37FedH
	 o0YEjgoxWZjpJnlyK8i/K8NFEvvaJshtGss3QxkGwHGYiDqEV2ovtX46myAgyy1eMVh0i
	 9TubMgCvrY7OINwTQ6L/Hh2Gx7+Bg2hxBp3BsjBLkrqqZuViW9PBgFVIIFm6jpVl/aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VLKdkORP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UZ5mw0Dn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F31606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F31606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VLKdkORP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UZ5mw0Dn
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbHPX089115
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gR3hKqP7F9rZ4TUovaMWTK6T0kPxyfDf1GfnCwy5504=; b=VLKdkORP0ljOJAuZ
	JwXN2CaM5bdjed7uLxNidfq352QzNxvrFgG+j6pQts9A4FTmcBH4LRleXZBx7d+R
	nwS7ophAf8fVA5m2KNrwGHz4auJ7Pg5jtZiZTsZw46ZX0BwQsRnHFI7+A7HMXqzE
	Rbi+3VHL+oy3Qwmryqbjmn7x+fsZDg4Fzxsa6Y4JqOjR4Celpcd/RbwNQcwfpE7Q
	V+rCEvwsDJLowl1praAa6xUbpd2FPRh/fdmeaRvdbrCImvI2HXyINVQQhkbZBtVu
	O3IyXuyFSnVgJui00gbaEPWuqSxp/Q+Gqq04WrvIzMafpwcV1iTBabAzRr71nDop
	DJzOjg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2kvd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:01 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so1625493b3a.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:26:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423961; x=1798028761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gR3hKqP7F9rZ4TUovaMWTK6T0kPxyfDf1GfnCwy5504=;
        b=UZ5mw0DnZSI/QUcFqQTTWTYnCrLtf2fxN+Nawqw54VaLY+zANZNreXbTYKb/vkZZ0P
         u6cvCl+wZeILbpMJ7wANt8t6IqyPT349+Y93hx3ggzjEpJdJbWxf9Orsxqzv9HJrwZUU
         9k8rkAQ0JkIMok6RG5q0fPwE0ZfuCyn/E04/rx4sw/7qGxNSukf6oVdQjvbKsuv8wiVl
         BrPyvrdyx3hx+GAQk6W8xxBgqe5c5bQgTV9MUfKuWo2slFO2VF54/BzY4BqFe9pRgSyT
         oA71Gd0Y/Z1438yVvcoDY9pcNNmOgPVN9HMnF1zaNDvAGkHF0ffRg+k8ujdwQGhU8Xlp
         o98w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423961; x=1798028761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gR3hKqP7F9rZ4TUovaMWTK6T0kPxyfDf1GfnCwy5504=;
        b=X8PtZoLT7+rfH7B97cjy5E/t/02GilAqBtidlcOTE2QP5ZdvaOhoEveMCghGcvqPim
         C74GFJCFYKOS+kYym/BG8VJ6ki6ESmKahq+d2qfyDGGJhawBwXtyGjqOlzF4iK5l5KG1
         WFLN1cgwCbUp0B8TC/dJkXrMcZJKGmL+y8tPhpWuyn3yhZef1dPpgDUZrs8PwIZ3tbCj
         Xkuoy3NgH3wC5mPdsPqfC6ShlvPMjg1g3AU/hGVuwWNpK5jVFYAKKUtB8QbmDAb4P7ym
         A2X8RA9lHyGuow/1DNO72G7k+TVb5I6Y2tKN0whIR93+sj2lRd8hRAHMaOqLwbvjhwaE
         pT+w==
X-Forwarded-Encrypted: i=1; AL+hErGoJHxy3F3zEE4yxY/VqPfco8+YwkC+PuI5fqqODq5Xgw5MHZ32u09wWu1/iYwGmlPGtaW4DFggShku@vger.kernel.org
X-Gm-Message-State: AB4q+uGyJyNnqE6gCWxh+eQvGxBIZa+WQZTIhedTFHY1Vd2I1N17pYHG
	LS8lOc/xhfadj4T6nCi7uSYIGXqKMXxG/lgXjZ8uy+dkgLWJE8RKmrIavO84cWhgkS2n7pBsO34
	IIaqWqIfDFgrRa7Xb3JcO/pOAjN6uy9Ekv0kFCrfmE47UxODGclyFPBwRDNJY7Bvn
X-Gm-Gg: AZFdTZdWFwi9/Utne5Zd/9wg0mhvlSRHVKWVkkr0c2xJ7KHDjrH+AlUHo1y5Vb8sYq6
	K9140lUuYL1/7obZcXddwLOpzz05L3zmGVTNLqZ0w8YrZpmpMqczQAovgIvSh1SEUPzTx7FXd7N
	aWeKeh8sRe+9dRWtcUe5p46djDEARAslLb3lF5QNFaxLPqIFiNJ/rZBt+V2xQ9nBacaHKXmWtMG
	9qCQ1TO60vTWL06OC+EMjAJJZ9ZfaLj1JJ669gtFe7kSRxymn6wZjBSgBVkbZ3mJpsX6MJoDorV
	sSwUlM2/Yq1M5uRRWHoDZifO4Jd0al4tzpRR7xSp8L7h1ecBpF0wgNDlouInaYmF7twDWc16sIk
	8r4HQcBqfr/BrqyU3oL1PsaySVQyXtfx9mwuZ03ux6fjI4HvLN23GcvXndNsSSQKQUnIHHHLoIR
	y2JVSG77xChs9spi0=
X-Received: by 2002:a17:90b:2245:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b94d093050mr1110117a91.14.1797423960600;
        Wed, 16 Dec 2026 04:26:00 -0800 (PST)
X-Received: by 2002:a17:90b:2245:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b94d093050mr1110064a91.14.1797423959726;
        Wed, 16 Dec 2026 04:25:59 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:25:59 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:37 +0530
Subject: [PATCH v3 02/10] dt-bindings: ptp: Document TSCSS hardware on
 Qualcomm QDU1000 SoC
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
Message-Id: <20261216-tscss-v3-2-28cc093b4321@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b228359 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=bG7T3eTEKvyUblibmv4A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: uo706caatgw6oVZvum24EPg-Vw5NWseI
X-Proofpoint-GUID: uo706caatgw6oVZvum24EPg-Vw5NWseI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX04X3B6z61UZz
 c7sI9tvg0tA/21KqyT8EHoFyh4t3M4ULzfo2UFxDSiYc4j0fvhWAsWloqQdRs0ong24RwMnbjGw
 Cr103HKK1Rz5Kh3kmWlK5wLxxWv1+rw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX1OqsAeVSwgQR
 YB1X6Flswk6PqDwQZEQOnILpyN14A8E6M5XYRoocY0sWAHh3mwwAl4YQsF5X6AEM4qmESv8ldct
 2hy9bqO1P++oszehg72wbeEah8NymufTqjha7DtU1ukc0II3WP8R1/N3+DO3aGOVzL4DSDhnTsF
 1v9Jmw9sAz5buSM0UdjbfWE/gqkME2ZcCJZAhr/n+vd0zGr7M0sETyki3og99si1dA4z4MgPdAc
 jD197DgBDTWv9RwIEK3XexzrLmI28/qKtf+BI7c9VLVOr7a1Sw671DYj0BIg/yqUeWMnc47IZZr
 0QqACzVtQ6S9ZSLLNYdl8o2+N+KbN7YGZ175hCKT2bA+xBDpzOTdThh/IdFu45Dtg1zEChPGQAl
 Y/sivpdbMoL+PEw0QgVIrx/Xpw7jmcYwojqELtWXAatNwcauq3CJ7AC42oWuOOqtOd0nHhWY8Hg
 b4+z69kavWgzp1CPRaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Devicetree bindings for the Timestamp Counter Subsystem (TSCSS) found
on Qualcomm QDU1000 SoC.

TSCSS is a time synchronization subsystem composed of two main blocks:
Timestamp Counter (TSC) and Event Timestamp Unit (ETU). The TSC block
provides a continuously running counter used for timekeeping, while the
ETU captures timestamps for external hardware event triggers.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 .../bindings/ptp/qcom,qdu1000-tscss.yaml           | 99 ++++++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/Documentation/devicetree/bindings/ptp/qcom,qdu1000-tscss.yaml b/Documentation/devicetree/bindings/ptp/qcom,qdu1000-tscss.yaml
new file mode 100644
index 000000000000..e0eccdec41de
--- /dev/null
+++ b/Documentation/devicetree/bindings/ptp/qcom,qdu1000-tscss.yaml
@@ -0,0 +1,99 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ptp/qcom,qdu1000-tscss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Timestamp Counter Subsystem (TSCSS) on Qualcomm QDU1000 SoC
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
+    const: qcom,qdu1000-tscss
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
+    minItems: 1
+    maxItems: 16
+    description:
+      Per slice interrupt raised based on an external event mapped to
+      that ETU slice.
+
+  interrupt-names:
+    minItems: 1
+    maxItems: 16
+    items:
+      pattern: "^slice[0-9]+$"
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
+    #include <dt-bindings/clock/qcom,qdu1000-gcc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    soc {
+      #address-cells = <2>;
+      #size-cells = <2>;
+
+      ptp@1da0000 {
+        compatible = "qcom,qdu1000-tscss";
+        reg = <0x0 0x01da0000 0x0 0x2000>,
+              <0x0 0x01db0000 0x0 0x10000>;
+        reg-names = "tsc", "etu";
+
+        clocks = <&gcc GCC_TSC_CFG_AHB_CLK>,
+                 <&gcc GCC_TSC_CNTR_CLK>,
+                 <&gcc GCC_TSC_ETU_CLK>;
+        clock-names = "ahb", "cntr", "etu";
+
+        assigned-clocks = <&gcc GCC_TSC_CNTR_CLK>;
+        assigned-clock-rates = <500000000>;
+
+        interrupts = <GIC_SPI 329 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 333 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 334 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "slice1", "slice5", "slice6";
+
+        pinctrl-0 = <&tod_pps>;
+        pinctrl-1 = <&gps_pps>;
+        pinctrl-2 = <&hardsync_pps>;
+        pinctrl-names = "slice1", "slice5", "slice6";
+
+        qcom,etu-slice = <1 5 6>;
+        qcom,etu-event-sel = <1 3 2>;
+      };
+    };
+...

-- 
2.34.1

