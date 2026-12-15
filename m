Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329799;
	b=rDVaWIRgo7Tj1/rimA2PvFF8i94+ZaHOYHSryuk+JoN0RLIGoxO9xt74F4DATiQ7Or6u
	 7aWmqmWAJatrNhWq5hrims33Buw6Y0RHLIK3xuCn0e1Saxg3EFbQBAxFzB+dPyee910g4
	 vthuBdAL26DJRxT0FlPcP9CsjSx/9QLBFtC6NXmRdA7gL1Xc4Yy7pVJnciJEVXKHGavJE
	 hRZ+He6LBVE3vk9Jg9WbU4ENeC9TjEZfaSTUaikBz9n9WojzX7kH+FJA2D8fxHQwUtw+G
	 4xFeC4Hz/f9JkQlR70v/eCS7nopJx23gj5Od3vlq/eNJX5hZLK7Pt/xT+hoLBj0JFnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329799;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
	b=wxSoEGoxCxPZ7RY0SqViPvzPvTsqmuIlBaOm/MFaiaLSS4XIccdLtruRfyqZqAnqpxEI
	 XL6jXqStj9Lxi1keTdzEFY/0RK7z78fht72I4JxqlGn2CE3fRVeOKCgVf4f5FWqmye47K
	 hhKIHdzqYaAAARvFPBsEIzZv9iEqJDRHe8/L25xAshe25bmI5QaOgbCEuH1k3gM8eUxNT
	 s9NnqXlYp5aTrBaYpFu/aP07eovHfn7aY3T9ccfZ3Rl2mJK4/X6pHSak2aR9ztOz1wWAT
	 VzMDuXsywVRF/3VcNCONNFj8LsXxx5JgB8aXwyiohoxrPwF3Nh3sCmUlXONPv29/hbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lBF0sPVa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYGRPlgF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788CE606A33C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788CE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lBF0sPVa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYGRPlgF
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nLwK1749232
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=; b=lBF0sPVaOV6fNmSU
	Cyo6gLSUJnqD5d9mlIj0nn2oeosZltgEgwtcZdJTGn3Cp9FxccGoQ5mAEtl/SgIX
	/Ob3SSLmRYNSf9ysMpK1MbsyGZL1olUGBOQ4k5vHyscJghIdHX0ggeChVkWJKcG9
	Wle5w3yfhuYFyeuzTdlGC3NxnTk9hcgxjOEEVE+Px/JsmTAf4I5++WIMGsqHcja2
	NnVD4i/yqSQ/OrLFidPV6FZLUi732jrYUHBpsU7wMtM+9/jgjNkQIN0HO8Vp9EdG
	3WIIz6OUkbyYAG6dWEqQXFCGd8WliAzAGCyFM+9p6w6chFzD2qUopB5VEaEy9xT7
	mziuGA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0xns-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:16:37 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so1726735c88.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329796; x=1797934596; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
        b=dYGRPlgFg6CAak9ypc4vFCbn8opJDV7sRsOtzVkWtOCT9wBXqhBLZ4tLYiJDhkS4Kr
         gaU9QQiznWV3kAtJx1UE8K7D6X8uydBhHdAqn3LcMFWnbg9X434sffQEwbVtIEi+mJ+1
         aGZ3KmQHnk0b0FTlydqTTo9l6qeGQkqF5JIZPqFdPcL5+QmmDwWk+NlbcYeORmh7BM/E
         LWfc/pBhyWyOe4mqTADbFRLW6IeyXcxSwTW99f09Nf7r7dQzT58SXgZY1rFTepspRB4o
         iTz1P72EEqoZo5lH9GTJ+5L/dCVcyYLntEGT6QBINuF4zjmLg+XXmLUfqUdzWdQkSNmk
         /paQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329796; x=1797934596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
        b=gWOmD0PV7HWZHqa6oay6vMU8CdDHC8Uve3VuEGmkUhldiuoYMhqE0YfDK1I+4MQWKS
         rzRDTAN21RMY8uCw+URj1469AFV37Xl3fu4oeJv1lBJaiLlhzNz2FQOBQPIVVUJp/pA2
         ilJvbfTzFfPGy5M+6xBLbqBABQGF3MawUColj68rgJkDAy+wIbSW9tuV4w376KOuRgm3
         IUm9lLxcttCgXttSmDcX1iGM5PNI7hRK8IfPxZixW+hMxK0h+8XKsoVlFGJPNlCX+Td+
         55knexH7BWK2xu6BQJXuuZ4PYZlM/78tfG4CGr2U5CHUd7KsVQoeV259kYk0HonQgcwn
         d89A==
X-Forwarded-Encrypted: i=1; AL+hErGKt7ksBMt8w9G7W2ek4yW/GmrD4Lfi74/yWY8F0PiD3TmMsiBoi5U/IFLXu5IwhsIGhfKG/4xdBTFB@vger.kernel.org
X-Gm-Message-State: APuU4Z8Q14Y2b8VvqwAteOdiAyi73zCoXS9QHfDxZHsYXLrrdAR266rU
	qI3SFz6Y7mlnY1rEKC3SZWzqSKdNs2fv9h6ikAj2EHr0mrekV4YTlMt7kOiaPR5FHl8gfcJraU+
	eI+fzkZ6ZG9DVXZbx136DL4sD5T16GKfHPvkZ4+rV62Gl6b0sxogUR4eg0NksE0ZT
X-Gm-Gg: AZFdTZfY1OVFFZnKHnwvbECjob9m+AXzSgKY9qYA+ftB4w0FQprRBWl64YYKTIT4YLL
	6qLcrwmHrHoKyrRApvG3zAnTiMtqTUNz4qH0FRmQOx75eWbdr6AwENhW1WJ697mXzPs2lh/8aM2
	B1f60zQK+L9dC+OZG/7h3BuJbA1Ek92ZPhor2h/wTUD4oVVB92AciiMNVpy1T1rJZUBSP179tPG
	3s7WgJRXZD4JVbuhnJu1SqYPRuTPxaOEMtiNkKLyRaZ0I2g0IqQYW7DZbRn2uJGc+qD4ocahsYP
	zlSPs1SAslb+FZ30D2EBQc9/qw0rOqUkwYSZnzmbsVtUSssGJbkW7HGSuSzBFqh7nwt7lSc/hQo
	ajfVj1lqbF/FvPqDZ9AVN1o7A9Ky8c7pQ+XmrE7dUw0vELVQDfFZ2WG9edN2XRVkpeN4o69ZWGU
	ltR0tJkpTBAAhDh8hj
X-Received: by 2002:a05:701b:2052:10b0:1b5:7351:955f with SMTP id a92af1059eb24-1b6252bc715mr8392305c88.27.1797329796172;
        Tue, 15 Dec 2026 02:16:36 -0800 (PST)
X-Received: by 2002:a05:701b:2052:10b0:1b5:7351:955f with SMTP id a92af1059eb24-1b6252bc715mr8392277c88.27.1797329795605;
        Tue, 15 Dec 2026 02:16:35 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3168854c88.2.2026.12.15.02.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:16:35 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 02:15:08 -0800
Subject: [PATCH net-next v2 1/2] dt-bindings: net: add Qualcomm IPQ5210 AHB
 MDIO controller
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
Message-Id: <20261215-qcom_ipq5210_ahb_mdio-v2-1-3f94c718e1d1@oss.qualcomm.com>
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
In-Reply-To: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
To: Luo Jie <jie.luo@oss.qualcomm.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        lei.wei@oss.qualcomm.com, quic_kkumarcs@quicinc.com,
        quic_linchen@quicinc.com
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329793; l=3833;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=ouBhNYgtCxQKeRLKTAns8VcOBvTPKa0fUgoprsz01Hs=;
 b=DWxpcWJykQVhHzaaO44ecph12dxgJ2Jh3Qgjl8e3c9mPgLgFNTfBz6I3u7UWztp9tX7Uzmdnh
 lHSbdBMGyuvB2EzeDxHs/0pOyZbtkfu4b3C3+QpgyCUqmmF1Tdayybo
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXxjskkUKcq+Ei
 eVS+mAXJ0/YKWSNtbbiVAehBkvl349GiDZ/qDm7SEVDWOu5w2CGT87ffLGxLVPVFcw+mr/T55S2
 tX000kNU1cgBreDsJ6Dzhvk+9ETZAEg=
X-Proofpoint-GUID: e1iGNlx7j8MS65PXBkoZj93cbLLC6Wbx
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b211385 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ZmQNSAdwoy7qap7d36IA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX4iPdpjLPmX0q
 N37gU/trm7z9AWjtEdszYrl16u46Iyu9lJu63CfcZPfkCgsAdrmCexH4itIxESXjg62l/Hwxuji
 uzz0XQjjewf3ow1OncIQ0wUohmbMx0ctPDKGeO7aIXOyPG8kWawy2Gez+PnMzv12vSL9G4R/Xe7
 wOTW3JgfyyojJeNhhwcPqEr6U/awkSsTFQ+o9JldIefZkLFMC/vdxEVofZP1GO76Zgg7D7K+4Tu
 xt54LP9ayCnSBJz2e5CX2cUSm5VU3t2ntjmgh4uHQJvxST0LhUrpYk8PRFvBsYU4+HcIe9TYRuh
 6Dgi6F/4EQiZqURX/hcsp4TBwktRCN7PPhVSgWrVl8jZvUYRInKhspvwUKlTMn6bC1c78KmRlDu
 wThQf68sGXEKx/cNJ4/xlw11PBAY5T2+9qqgm9j8nXf/w48uXl2HoBHo9v4IEi4KlYhOA7alyCw
 adZ3iWenCPCzh6jQg+g==
X-Proofpoint-ORIG-GUID: e1iGNlx7j8MS65PXBkoZj93cbLLC6Wbx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040

The IPQ5210 SoC integrates an Ethernet PHY whose MMD registers
(PMA/PMD, PCS, AN and Vendor2) are not accessed over a real MDC/MDIO
bus; they are mapped into an AHB register window. Add a binding for
the controller that exposes this window as a Clause 45 MDIO bus. The
window gives access to exactly one PHY and does not decode a PHY
address, so the bus is limited to a single Clause 45 PHY at address 0.

The controller takes the AHB clock and the AHB reset for register
access, plus the system clock and the system reset. The AHB register
window itself is not accessible until the system clock is running and
the system reset is deasserted, so they are resources of the
controller's register access path and are described on the MDIO node
rather than on the PHY node.

There is no MDC clock and no preamble, so clock-frequency and
suppress-preamble do not apply.

Signed-off-by: Luo Jie <jie.luo@oss.qualcomm.com>
---
 .../bindings/net/qcom,ipq5210-mdio-ahb.yaml        | 102 +++++++++++++++++++++
 1 file changed, 102 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml b/Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml
new file mode 100644
index 000000000000..d1e531d5e847
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml
@@ -0,0 +1,102 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/qcom,ipq5210-mdio-ahb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm IPQ5210 AHB MDIO Controller
+
+maintainers:
+  - Luo Jie <jie.luo@oss.qualcomm.com>
+
+description:
+  The IPQ5210 SoC integrates an Ethernet PHY whose MMD register banks (PMA/PMD,
+  PCS, AN and Vendor2) are mapped into an AHB register window instead of being
+  accessed over a real MDC/MDIO bus. This controller exposes that window as a
+  Clause 45 MDIO bus. The window gives access to exactly one PHY and does not
+  decode a PHY address, so the bus has a single Clause 45 PHY at address 0.
+
+allOf:
+  - $ref: mdio.yaml#
+
+properties:
+  compatible:
+    const: qcom,ipq5210-mdio-ahb
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AHB clock for register access
+      - description: System clock
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: sys
+
+  resets:
+    items:
+      - description: AHB reset for register access
+      - description: System reset
+
+  reset-names:
+    items:
+      - const: ahb
+      - const: sys
+
+  clock-frequency: false
+
+  suppress-preamble: false
+
+patternProperties:
+  '@[0-9a-f]+$':
+    type: object
+
+    properties:
+      compatible:
+        contains:
+          const: ethernet-phy-ieee802.3-c45
+
+      reg:
+        const: 0
+
+    required:
+      - compatible
+      - reg
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,ipq5210-gcc.h>
+    #include <dt-bindings/reset/qcom,ipq5210-gcc.h>
+
+    mdio@1400000 {
+        compatible = "qcom,ipq5210-mdio-ahb";
+        reg = <0x01400000 0x200000>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+        clocks = <&gcc GCC_MDIO_GEPHY_AHB_CLK>,
+                 <&gcc GCC_GEPHY_SYS_CLK>;
+        clock-names = "ahb", "sys";
+        resets = <&gcc GCC_MDIO_GEPHY_AHB_ARES>,
+                 <&gcc GCC_GEPHY_SYS_ARES>;
+        reset-names = "ahb", "sys";
+
+        ethernet-phy@0 {
+            compatible = "ethernet-phy-ieee802.3-c45";
+            reg = <0>;
+        };
+    };

-- 
2.43.0

