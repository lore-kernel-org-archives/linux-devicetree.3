Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260033;
	b=yQwyd1tT354YMyinO8haREEcIgInsD8jQ8TQXfMkHED5NGSYA0xUq+cKpW9KViQf3BpI
	 L/jzqi5VZuYlWXFbipMQapOzOcGdGhrFeYKpRQA1ydWWeY3LtPpalBW0hEA9WfwnGBkCo
	 r3lB/Kx2DgXENaQceqAEgIV6A8w/NmprF/qM/VmQ5RG+zAWdy2mDaB0E+G4Uy+tVADLZk
	 RBK5x+akGB5GCUEHfJLOG+LX5N6awLpLmmZ7dlD5zw2/uK+6wAL5qKduBZn96CDk1IKbR
	 +wxMTYByF+2hHuaWeSfdgQLdcO+43TtIlGTEoO208yjzQrWIcjdjM4sq7EPkLHEY3aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260033;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=;
	b=Q+efyYfCHdguZhZM+t9au4IDlgnXQklVEoG9eOlgovtNSQn8NeNuUuw8Msc8hGzlP1+5
	 kBLNmy0D1120c+fQfvakB4177FMA1rB0hnN49vSO0FWd4GUrmckv+tsc8db3JVJ3T7hPX
	 1P3O4xMuETXuPLwe9BOKpmyakQWhRt2bxxq2RuwpPha7xYQyBWgraBT123qUYwgb8tXER
	 BlcYcLDTM9w0ydERXJQ14xZFKfnec7Rx0lM5/ERLqJi0HFqazulLregWUf2qlkpINSboD
	 XLwaXltVB8xp5DWSbuXzQtQaXnZ4YthgAIpvvPtVuBWG+ZS+Ri34+eXK3+3gfy7TLUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTKUYyEO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X2F2D1YF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15FF606A6A1
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B15FF606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTKUYyEO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X2F2D1YF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk4YU1132433
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:53:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=; b=lTKUYyEO23susl4r
	lQ+c2833d2D9UKEwhY7UJpreCY46LIfmXWmXnF+qXAmLbGDpbJwzwqELB/wdBgHZ
	5LaSf8fVp7cjVlMV2zbRwl5/rP8KBcW+tJ6IrhfNs+dIAF2s1PWXeTEavE0WBn9H
	OKNIiX35SjcVsDA0EzXrcoUnnnlXdQ5LrciY326doad0R0BxPHB/n6hYbwWtZtva
	+UTan7BKMKimO00IjEQzfic1Q17MowJkvc1DvtFO392yOKWCHcICsDnToyd2nphZ
	dxykHFoIihIdIe4s8hy+56AtxRuwskbSaaSoP52b1HZeY8Kd52UNdwBA3pcNJJSK
	68Ur8w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphc19-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:53:51 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso2569798a91.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260031; x=1797864831; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=;
        b=X2F2D1YFdDRj7eDAYhbjPHWwTYb+N5wla0T8qOFPr5tXPezzgiP9/jXcTn9haH5SSl
         woT2TneLG9tj6pKXaRthb2AUaF132U6exc0zaMIJl9EEq2DsrtwOlg42rULMQvM5VReM
         C603S4BW9ejJXbYr/jeQ5Rf6jehnT0WHSJf06TLBOUy7/CAOuR7TvEn4/GCtiA7ezD3h
         c4RMaX348O9wh6wEjWPn2Kdd/Lpg5+4BO7UulcNhbZ2Oln0spc9S4xRdoJkFO+Wdyncp
         g3eCj8OelHT+pJ8eHNdkT7c15NToh8U8GMG2WAxjT08htVcRA+j0NRsioFAe6U+1/kOg
         Yyqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260031; x=1797864831;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=;
        b=KzrZynK2XAAo0ZtvA73WUPbgJLIHFI4goWnvdnPxRwvWOLVpbbH3nmq7AhzEXzVL0M
         Cu4c7mMd2dJ1kkg48hxu8yT/7fyxjKqMqqTc76WhFs/4oB/DekZsJUEksn38lBkL/s5L
         wJCIZScxda9TXhJY/idluiRi/3iI1mGlcqQymAD8iWrJ5Jv1yyN3p7aD/hHOcqepLtD7
         2Z0ZuEYITsz/xMOVAdcZlcDzLBHHG5r4L0Dxzbx8bn83ziv/6mjcA/2wtjNR64pgUZSa
         MtC5vzRj9RSHc5c9GA+GV8dUtFMd4d1eWtUq8+wqSMZNoiCKFpp3VLAJBqwTnfzKECK9
         Nukg==
X-Forwarded-Encrypted: i=1; AL+hErFoskZZsVob5JFN8cnUNL/avfjBN+XjhEz2Q31Xggzw0F9cly4W2njewAmqPrqSaWHIntuwpnXQ8Cuw@vger.kernel.org
X-Gm-Message-State: AB4q+uFzW7LBblw2KALo2bPJ565+EN26a0dABXzJGRS6I9XfxJ4Npaaf
	F8LdvNEwSXR5wW56SiUipLyYYI8KQq7f+Dg4LpB2jWyomyWY6H/Qz/agzNqgbyvX2VHXtovgF7M
	8xeW0ojplbC2dr3AxBu+xSJ1WXgCZd7yYIFdtH5Lw+DalZME+4BhRPkcdjASX43SP
X-Gm-Gg: AZFdTZf3dK7Sse87caEiI6KVjdQB7Eo59uVlF460NGyGN6CfVg4yLuX0NwBzYMHffPc
	Lu45MAY89W7aKA6SnCG7fIkIpxAn1rEzG0TldZHSAWgVaGaW7y4WyQGzMTRU8bMCZZVG3zPpcDh
	XRn+wLTwnQtw1cEBFQrjvzd+IMaYAnJrVTrPjQVcUQ4gebr4R/LSSui1R4qo/y+BJoZuhQjgL1B
	hFIMMiJxJ3mCmi8T1AxIuUhpwvSkI1McNVGLz7GUaa0uHpzjdd8qaSda8XCMIe9BfH7Tb+fRLhR
	1y4psez2PN3EcWy1QzvnTuvNqXsZGSzigDiKp0kIMFM5R6ztH+Z0vtUQAYD/aYaXVD2wg39vCI8
	GWMSaOr4382jxHclW8x4TZ6Sm8t3NR7Fyv+pggemkM2EnO9H5xJiZN1VF5tC7mi2L4TsvUAhkaF
	F3c2Q=
X-Received: by 2002:a17:90b:3944:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b8e064f30fmr5189295a91.10.1797260030114;
        Mon, 14 Dec 2026 06:53:50 -0800 (PST)
X-Received: by 2002:a17:90b:3944:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b8e064f30fmr5189275a91.10.1797260029543;
        Mon, 14 Dec 2026 06:53:49 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:49 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:10 +0530
Subject: [PATCH net-next v5 03/10] dt-bindings: net: qcom,ethqos: add
 qcom,shikra-ethqos compatible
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
Message-Id: <20261214-shikra_ethernet-v5-3-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=4159;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=QDbaADg9LeMsFRaIY35gyIuH3MBmbB25ZG36D0ZKYEM=;
 b=03MEYsQJrRuVlsxo52MaVsySnV3d+TDRmAOOQGqaflL7zSSUcYMgsT0sZEVQQBogGsm/+8S96
 o55cDUKlkBYD8q4DXXsJCeQutciP11UCh/tL1ac/LAKK5uze+6ojkcG
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX9MJs60yZM15D
 jTVe9GCkDQR/2qcjkWN4zYw+nL0tfxsgfGkxGH4ODFXaDW1e67WeTzcuuUCKaBgHR4YeelTNWho
 gpixuhZTt1cD9aRyhKYYrkJieOxsr854s5zmDJzGiqVyfSFbmI9/676JbZSOOyVgoGM71fFUdAk
 FvNx15pF3ThKYufEYG3N8XpHObuACRwnFeYtW7ZYw4AEp5WeBmeV5kWfWSbEHk7nfmSTgOql5bl
 HfvFXWZEkajMSKjhkCKrIl/UQ1pVUeTBp8mjtN0tbh+NY6MRqaAN1rSCxaxu5jXYOCaHBa4ix+l
 OVfBxhsoOfyDoJ7Jz5GhviFWj3R032RHSdP3iFO96LnEYz3jlzklUsk01UG/RN0Pa6cjHEG93LY
 u3eVwmbqILvclJKrQsqoQfDBTsFP5iN3iGa2xCHmCG1qtknLZGnxJ9gMBW1t/v8Xqzo0mdL7PW+
 1RkzgLTUL2pCrhqgIVQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b2002ff cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=iZY8vWlYZPOy4iMPn4IA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: kWDwP6x89LoV4fAKNskigvz8H0IcF_ZQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8JuVqaq3jpJx
 6uZW6TZbkRV9uiDvR86iImeVxMBqfGQ61jfgNShNxmR+pw/fjZZTnlDnvxbhcN2n95m7FjsBt6M
 ky9BIWe4kCnOUR9y/PZG6sFFuo+j4Ng=
X-Proofpoint-GUID: kWDwP6x89LoV4fAKNskigvz8H0IcF_ZQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

Shikra's EMAC requires two additional clocks for NOC interconnect
access (axi-noc, pcie-tile-axi-noc) beyond the standard four, and an
OPP table with required-opps to vote VDD_CX to SVS when the NOC clocks
are enabled.

The three clocks under the EMAC RCG gate DMA NOC access. They are outside
the interconnect provider's control.

Add qcom,shikra-ethqos to the compatible enum and use an if/else
block to constrain Shikra to exactly six clocks and require
operating-points-v2 and power-domains. Shikra's EMAC supports RGMII only.
Existing compatibles retain their four-clock layout.

Add the relevant compatible to the binding document for snps,dwmac as
well.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: simplify the Shikra clock-name constraints and explain EMAC clock
ownership of the DMA NOC access clocks.

v4: moved operating-points description to the top-level, and added
power-domains as a required property for Shikra.
---
 .../devicetree/bindings/net/qcom,ethqos.yaml       | 44 ++++++++++++++++++++--
 .../devicetree/bindings/net/snps,dwmac.yaml        |  2 +
 2 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
index ef520f810577..3dd2bda1af51 100644
--- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
@@ -14,9 +14,6 @@ description:
   dwmmac based Qualcomm ethernet devices which support Gigabit
   ethernet (version v2.3.0 and onwards).
 
-allOf:
-  - $ref: snps,dwmac.yaml#
-
 properties:
   compatible:
     oneOf:
@@ -32,6 +29,7 @@ properties:
           - qcom,qcs404-ethqos
           - qcom,sa8775p-ethqos
           - qcom,sc8280xp-ethqos
+          - qcom,shikra-ethqos
           - qcom,sm8150-ethqos
 
   reg:
@@ -57,9 +55,11 @@ properties:
       - const: sfty
 
   clocks:
-    maxItems: 4
+    minItems: 4
+    maxItems: 6
 
   clock-names:
+    minItems: 4
     items:
       - const: stmmaceth
       - const: pclk
@@ -67,6 +67,8 @@ properties:
       - enum:
           - rgmii
           - phyaux
+      - const: axi-noc
+      - const: pcie-tile-axi-noc
 
   iommus:
     maxItems: 1
@@ -81,6 +83,14 @@ properties:
       - const: cpu-mac
       - const: mac-mem
 
+  operating-points-v2:
+    description: |
+      For Shikra, the OPP table specifies the rates for the NOC access
+      clocks in "stmmaceth", "axi-noc", "pcie-tile-axi-noc" order.
+
+  opp-table:
+    type: object
+
   phys: true
 
   phy-names:
@@ -95,6 +105,32 @@ required:
   - clock-names
   - reg-names
 
+allOf:
+  - $ref: snps,dwmac.yaml#
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,shikra-ethqos
+    then:
+      properties:
+        clocks:
+          minItems: 6
+        clock-names:
+          minItems: 6
+          contains:
+            const: rgmii
+      required:
+        - operating-points-v2
+        - power-domains
+    else:
+      properties:
+        clocks:
+          maxItems: 4
+        clock-names:
+          maxItems: 4
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
index 69d88a9b1925..6f52ed99c752 100644
--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
@@ -76,6 +76,7 @@ properties:
         - qcom,sa8255p-ethqos
         - qcom,sa8775p-ethqos
         - qcom,sc8280xp-ethqos
+        - qcom,shikra-ethqos
         - qcom,sm8150-ethqos
         - renesas,r9a06g032-gmac
         - renesas,r9a08g046-gbeth
@@ -569,6 +570,7 @@ allOf:
                 - qcom,sa8255p-ethqos
                 - qcom,sa8775p-ethqos
                 - qcom,sc8280xp-ethqos
+                - qcom,shikra-ethqos
                 - qcom,sm8150-ethqos
                 - snps,dwmac-4.00
                 - snps,dwmac-4.10a

-- 
2.34.1

