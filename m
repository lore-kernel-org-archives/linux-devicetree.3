Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826132;
	b=Rw3Dd85sMds0J6ZQuuzrWxCQ6Jur3rT9wi/fXhBQkZzKMPFRrK/FDF8TdYNGEnEf8IU+
	 mpcgNYX3LpvahL1rUOdpvTygoyKITFcHDlhjTPdfMCC6u8L15yabhlZ3xgyUbPcpRF5Xl
	 s2fcPoMOrspXmz9NM9wXeQXaY2A7YunWI/eYAL0CNPibmqT7l+y3m2UvY078l5tNieEH3
	 R3YF5rqAGopRUxL+nRWL+DsLrq+QyqT0JQAudoCbw5er64jOvxxkPFw4NY3Tz7n4zpUOV
	 D6db7MpQ5ihW9yysYguBzl5FRj9paEfVG4SfDO9HcoSXM/SeqQjwtdREdFfQyzCXMLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1hiszdcfzdCGUJyecppq+zRwkuNF1B1hD+vsd51JBCU=;
	b=4HFjzyOSYYsBayuK2bjUmOy6iQo68nmUPDEBexSBGV3zrvjFMncJhTc/B8ABiqPlQx12
	 smY35FrT3QNX36DsWVljNok053JkzHjor7o0yQGOzeO33ct0UNJPvrfKEzfWqp1Fobg8T
	 qQSuwP34cWTWOvzI0u1rwiX8fZ1pQlSHahEF6F7lrihgaC4Cx8Npqv42sfbbB4b0grFad
	 W4OeaVSti6Ur+wgLGGYSF8jvug3wldoVRUj36yj4oaHCUAVgEwutR+iZdiULBVQzUv6tr
	 9PZGRe4ol/p1wx9CsCplvRq8PUXVrbP6Dz4He0rP4Fp443aSBY5bSWV8DMEjgfkOOOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jFMu0SiD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekQkhZ8X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A882606A692
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A882606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jFMu0SiD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekQkhZ8X
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASxT21101292
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:22:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1hiszdcfzdC
	GUJyecppq+zRwkuNF1B1hD+vsd51JBCU=; b=jFMu0SiDOfqQeiL0u72K6gWaRO1
	fQ8Nh9awiDEbHWWyhu91GMyK/WroFit97zsYUn89PVYO3pBmz/lVdEy3IqhzRK5s
	LYe1AL33xMsiizriFsstQkqeeVrsZvEzCswluTyLtdBW1hNUITNy8fIdkyhYGm/e
	DqXA94K1vyO57bIxFYpokEY9Mx/luEGK/zMUfZ6dcFP77DktOQmRu+Rf/cDmqJtQ
	g2Qom4Y7Z/4wwt6tH3zqw+6XS8rd+DcWUPgBNgeUz9Ah5C2F2La5eKVUSxE7Vuc5
	28KnLdSerRQJFpAtkPVHDKckqiXQYsLWSTyn+wdhp26dcy8VJiPizhryL1g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh93u2j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:22:10 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f398eed127so11273745ad.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826129; x=1797430929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1hiszdcfzdCGUJyecppq+zRwkuNF1B1hD+vsd51JBCU=;
        b=ekQkhZ8XOUS2uCSd7xIWXrpdeBvPP466muK0jZB/399EjvDoGwUga61ubGryxTb507
         n9fo3X/QJYxvcVIUAq+s9MKE+R7R6EevgQ67/apB6x55hPMyK/+nqQo2bVFyjE52XRoc
         66lOXLC42/ipNQU8lBHeBA3JsNWNGrjQ9Uv3BoeCLmuPv0oqf7/vXN9Trzfa7IBx9mgy
         nlm6WFQAsf1vygt8X4eJNjwUPfg5m/WpPN+FoKzR0q4RdIKOoJhnk4ctTA76mcULHl6o
         qOxUNBdmxAwe0+gm+Uieb5IXWwqUM7NOI08shuUq0qBZ0nSVrOxQliP6dalgP5rFozMo
         TLzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826129; x=1797430929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1hiszdcfzdCGUJyecppq+zRwkuNF1B1hD+vsd51JBCU=;
        b=yBccWuhrwh89YNFOBqkqk0DhXG25A4ICRi3swINxPFkUjonqVJdY1GWdpb4DMizLo1
         wc1Qll2KXeec1+nRhAJyje8vcsdmBjjB4El3lAR5gTR1VSK3Z1wVG7muB3NsqsVwwx8B
         AGF9n2H0blG1nHnxspxaDNOJI7YOaG6dQ4K0bGxm4yqr2mrE6sTH0tE4YZbWC8l4lLBG
         Yuq/VZcpgnZIGTzY0W4Y6YU93IHobH4wTdgkWytE1Yw9j5r46F6gA5rz+pIhuio5+9cI
         BgV0L0Zr6SKwqBf1hy2ashlX18396dY0fZ59ycr1Tuzy7R/+aYq0VL7eXEAib7yasf3/
         lkaA==
X-Forwarded-Encrypted: i=1; AL+hErGcVKEKHuoheHV37oRHaF+A8n1sO8SCv21cOWZHznZUKVOY2QvNOLuQpNIuqq//2PXFdz4oxVAvQFRQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEdNb/JXt8dCM0dmFUMknGajS0eMrGSt83NUwUdFlYBU7r1S1vV
	+i0t641GvZF4gY3BMNU7HUeJtgJIHzKQljqrtWHe0FbWnvrIlZuX7/XYAm7lhwdslcMYkqpHy3v
	xcoTyCzhXRu1OcVx5CPMh4gYOzcUTb0tvg5ElB3rHk3zv5lqv+I0skS0lgquJb8X9
X-Gm-Gg: AZFdTZenH4oxJ1J5Ln2mbojia6oZIhLAMYXY5tMR85p85OUJ0zozLuyv7BBC1Enljx8
	X9bxgKdf51USbvi+038EW4Z0zXMOgkihY9e0e955z7Dz8h8EaoMIrfl11pPx5wXUBCmGXpVWPje
	VnagG/cOBHDScuLSy3Zs8E9w8o1syO/YJMX1LnshI10ORD2TeUfunk3d9P23iNuai55AnY5qIpW
	ygGD/C0YGt21/gFEFjoHaYqwaC0VItYZRxX06sbi6RfMiEoArecRsGDg9TVb1g8+8Z9uFGGE5tU
	JY9CjAKE2yeBWk305HNObDrufHdqQnh6UNU6arD0EHlLb/1468mmrPpRYBDgcVKwsjOIiuuqAec
	xQENZ8Cc9FewGp+p3xloJfd8CRIqzhJB8FMfaMHYRYxYDJCz7I7QKy7nn4LpBll+zvoJfUR6wvZ
	b5na4sPA==
X-Received: by 2002:a17:902:da87:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f42c42b6ddmr32823365ad.45.1796826129493;
        Wed, 09 Dec 2026 06:22:09 -0800 (PST)
X-Received: by 2002:a17:902:da87:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f42c42b6ddmr32822765ad.45.1796826128559;
        Wed, 09 Dec 2026 06:22:08 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:08 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 2/7] dt-bindings: usb: Add qcom,sa8255p-dwc3 for firmware-managed resources
Date: Wed,  9 Dec 2026 19:51:47 +0530
Message-Id: <20261209142152.3389756-3-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b196412 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=HmkRj0nT5UQon3SBszkA:9 a=324X-CrmTo6CU4MGRt3R:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX4PZnBNyx5r1r
 Ra2JC6EoV6N77INdkg1Q9IpB4sxMsUpGiVdq+mU6RbzzlDF0XU9edhwIZfUkr5kjWS1wSE1zVrr
 aKN+W6PxN8dzM0qahd5rQDn0EW7PtImlo286k/M4E8Dh691zIhRekB6DCto9dLvw7BDa7g30a2m
 7VFxuY8FY+9fdte4P2L7AvGKDVHUl6i/hZCxq6QC4ozIvYrYIU9qpfsBl/8FhLlU+u2+8z4X6nZ
 sx+aCgjg/mfSYJphe/+8kCYs3EfNxVHHWt9cGVE0m7tm6PzfiW/xZeXukl2oF1bCkQB3JfsFiO9
 jttLdo7YS6Y3OqCppOyqJVb70+y/0rngpLSJBY7dn/fXPkiJSapqjPFlgawLSVUEO2Yhf2TL/bE
 RoBLJljf/x6By5SHoEDniE2C1x8t0UpF3cQ6UtNMiojap6CPnSr1SU7o99J6XU7BNJU0efvMVGb
 Jqk4et6LR/CRo609dvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX2gJVrSsnCS3z
 qfvcgqpTfeOjcNuMwC4pWUjiOphk1++Kd9G9UQf6soM1sAGHCzoKndCDyO4GwePt9wwbwgoQHOW
 uEyvXN4uPqpwvRPE9egDjdKb8hu7AUQ=
X-Proofpoint-ORIG-GUID: UG1yGg4KVp3guBoHXnEZ1_hIssqFhAUR
X-Proofpoint-GUID: UG1yGg4KVp3guBoHXnEZ1_hIssqFhAUR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090054

On Qualcomm automotive SoC sa8255p, platform resources like clocks,
interconnects, resets, regulators and GDSC are abstracted and managed
collectively by firmware.

Add a new binding file for firmware-managed USB controllers where
access to these resources is exposed as two power domains:
- Power domain: Controls power supply (GDSC) to the USB controller
- Bus domain: Controls clocks and interconnects for data transfer

The binding makes power-domains and power-domain-names properties mandatory
for firmware-managed platforms. Clocks and interconnects are managed by
firmware through these power domains and are therefore not described.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/usb/qcom,sa8255p-dwc3.yaml       | 114 ++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml

diff --git a/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
new file mode 100644
index 000000000000..50361fe97c7a
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/qcom,sa8255p-dwc3.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SA8255P USB3 Controller with Firmware-Managed Resources
+
+maintainers:
+  - Wesley Cheng <wesley.cheng@oss.qualcomm.com>
+  - Faisal Hassan <faisal.hassan@oss.qualcomm.com>
+
+description:
+  USB controller on Qualcomm SA8255P automotive SoC where platform resources
+  such as clocks, interconnects, resets, regulators and the GDSC are
+  abstracted and managed collectively by firmware through SCMI (System
+  Control and Management Interface).
+
+  Access to these firmware-managed resources is exposed as two power
+  domains, one gating the power supply (GDSC) to the controller, and one
+  gating the clocks and interconnects used for data transfer.
+  Both are SCMI power domains that are only switched on and off, and
+  neither carries performance levels.
+
+properties:
+  compatible:
+    const: qcom,sa8255p-dwc3
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 6
+
+  interrupt-names:
+    items:
+      - const: dwc_usb3
+      - const: pwr_event
+      - const: hs_phy_irq
+      - const: dp_hs_phy_irq
+      - const: dm_hs_phy_irq
+      - const: ss_phy_irq
+
+  power-domains:
+    maxItems: 2
+
+  power-domain-names:
+    items:
+      - const: power
+      - const: bus
+
+  resets:
+    maxItems: 1
+
+  iommus:
+    maxItems: 1
+
+  phys:
+    maxItems: 2
+
+  phy-names:
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+  dma-coherent: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - power-domains
+  - power-domain-names
+  - resets
+  - phys
+  - phy-names
+
+allOf:
+  - $ref: snps,dwc3-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb@a800000 {
+        compatible = "qcom,sa8255p-dwc3";
+        reg = <0x0a800000 0x10000>;
+
+        interrupts-extended = <&intc GIC_SPI 349 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 352 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 351 IRQ_TYPE_LEVEL_HIGH>,
+                              <&pdc 8 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 7 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 13 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "dwc_usb3",
+                          "pwr_event",
+                          "hs_phy_irq",
+                          "dp_hs_phy_irq",
+                          "dm_hs_phy_irq",
+                          "ss_phy_irq";
+
+        power-domains = <&scmi_pd 1>, <&scmi_pd 2>;
+        power-domain-names = "power", "bus";
+        resets = <&scmi_rst 0>;
+
+        iommus = <&apps_smmu 0x0a0 0x0>;
+        phys = <&usb_1_hsphy>, <&usb_1_qmpphy>;
+        phy-names = "usb2-phy", "usb3-phy";
+    };
+...
-- 
2.34.1

