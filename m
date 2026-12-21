Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859191;
	b=oRVh3aCZ9f5OshAjMnOHH3NqAW7OwbsCmEllYmD6IebWKa6SBERAbPG2JjXnlYuSbNWb
	 6BcrrnofEO9lpArd2WMd5IRpYPrLCLoxw75XIpG6z5cPhW0LWJTOcwxKpupRnjJ9zsR/X
	 quMu/+V/iM9wXkEg1/hMhImLVHK0CHtQUv8XY0j8THjQMh0UX5vQ4Thml6MErtDGMydCU
	 cF0sWCRN5OJvq7/mkcekUd0rso2vKSKna6t2YvrwzELKoW3pifQ0h/J9gb1W5FdgOjpE3
	 JhZZmSPlCi0jN+6CyE2p12WA+dD2Dkcux6PDWsd8s9hAjmk04xlu50JDiWfNigXZMCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859191;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vDbms9YZLdhykBwyZQdXXhdSdrN9VLiSkhS99R6pcZs=;
	b=mrjziy6FFCwbmtA/W8RU+m2x6DZMgjixFfXc25jq6+WldNuH6nU9uJceHO8NbZJsgiUi
	 T2jHPRwgVzBUcw7Ok7qWAFqjHN7NRtecxJd5x4ki/uHj1VPW8x2GvuO/DDkMUyDNDCKum
	 8/NirIrx9BosZPmaPeUPCzA6nDCJfJRsFnitMxWZDY9Bfqin3RriIcuhprc1SjwQMEr2c
	 ZewHxQ1cfCrFW9bar3Cl8IuNgOxYriLxdOa1YoBhS29GVbKJehK5Bb2MP9sICbayAUfIe
	 P0ZWS5aihu9YBoyh+zW/VyeTsvv6wCy5wBg5N0RQqOhfRZTPActjMuyYgepFkADzyIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QW8HT8Bl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ct4hOjOf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F7E606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F7E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QW8HT8Bl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ct4hOjOf
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVDVV2349959
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:19:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vDbms9YZLdhykBwyZQdXXhdSdrN9VLiSkhS99R6pcZs=; b=QW8HT8Blc2t606SU
	YxmJpNWmwPJcuvOVHGS/NNkkxayqEPk4JLMnLFa8BCG27q4lDeQnhSUpYvSQ0/bO
	kPhXPKIQK4Bi2updYm7bCkvK4/QD56U2tpyTG7kAe9u5v+1/FYgVMNgSGFZQIpYA
	v7/mkmeJqxPLuZegrM9NebB9eRSZFmwiTfhXYGlqdhvs6mDJRpBrwsorq56vOxc4
	k/FCmPH6cz7vNErYEHzm6ccPVazE+EWoTkOPKZ08yw6eaaplvt70SvVlBBLrsLAI
	6T2ngRUHMHg063MhwEzWavQ9DYIvZGFDJcZB89t+MY/GVvTE6jzmeV1vwdqCQDKt
	BNI8og==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j9amc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:19:50 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9b995a7dbso83978a91.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797859189; x=1798463989; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDbms9YZLdhykBwyZQdXXhdSdrN9VLiSkhS99R6pcZs=;
        b=Ct4hOjOfVxOxRYCqCBJj5OYMAhidDDbjf3bshqsz36erH4YGLiM/bKmVNUYZjMPVH3
         0+1j5BCe5LGqRlEAZe4YMsBigjnbPlOASufsyNtUXDfZ+foDeA6RW/Wb1WDrGN06b2eN
         UIaLsldAUqfLLVGjeSTKsdHkYKTSEyhIaZ3+0swO/iq8uy3RmD+f5wQ/jp8gf9fX7eoy
         qkGch3UF1SVBThPyDlyoGcmS/p7u4wkFBx2/PnP53uGltQuAmMmHZRr7GIhJ3QiZo0hL
         S8mC8+rUf9zn8l1Gx6L3oRDPBZWikiIYxBvkA+VJEtep9jQ0LmTJauLYZYXLcnZbUvJ+
         cCfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859189; x=1798463989;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDbms9YZLdhykBwyZQdXXhdSdrN9VLiSkhS99R6pcZs=;
        b=PwGvNSiDqPU0sYlQohvFW81K3WXHSIfGRpKExhmJP1yaLbSAB+vNaQj5D8RvBwkUUB
         jLKcgr7z+AmyjWA3PqWhSGShqhm5pWAdF6ofEt8Ms/xQCpChpRIAkoqqvRb2RcBhT2jf
         Acdz86CJCP3kVcO5wo518lPr6PEpddoAKxMD87E9YW73aLQIlaO1sR5zgJGelNnN5i1K
         rQMkGp7DFwuX79AKBlkEolhxLrRWgyFg6ubRqjzl6ZGMoSB0T4YpFnzAzsb+Zme+VXH6
         fye6IzUI1b0vuHmP7384Y3fKu/SFLV6hJDPPYqmM6t5GWcWmtbG3q47o0hKn6YPtRhkp
         JyUA==
X-Forwarded-Encrypted: i=1; AL+hErEn7BsgfiZep5YpzUp3OwIY1sgp3xMAhSgA5hubs7U/eKaqHdNS0uEXN/Mv7lpjHFyC1fJXNi5RU9wH@vger.kernel.org
X-Gm-Message-State: AB4q+uHfgspIbzzs8ozXOfbnSv+2rVVKxu5wGq4xYmTUXEvYbC7dGY35
	IVTPOG3oO2NP+ntH9DldKmuIxvidK8zhVl26fyIQYK+V3jy1mXMsZX5Ib7Jpy49maHDgySqNuYi
	c77O3nK3PfHPyTrughYBAXVSGe0+rdwqx31lZ/a8rNbAe4wMN/AJpX0nPi2mCOIXV
X-Gm-Gg: AZFdTZc+5/FXKqZlQ+sQkwLUTgcyO4r7YCJn2Z6Hgwtu1qyRRPz5ts9b3ZsUarG9e8D
	Iixygt+5cWOTpEQs38IlE05bqC+3olkj1Yl07kvvejjXVJ4R4Xnbv9+Rvw0l7ZcbBj2nP26mlhJ
	YQucKF4qd4e7lSb4y03gfPIdTmYEK4+ER9KYzhWKbwNjhstdfWqwzVr3785hKiEIy8FItCxz/tF
	+TKLiY6qWgibVe1YTWyL7MBZtZBSlo88eEDEfXn3u5qFu8TG1UmW0fF6Od3NvAsaDDTsQVD8Tyv
	VJbD8Pog9lHMRRwioHW837XxLDwrqplx8bYccMZlyZizqrRrgY7Mkpr5wqG7tcWtKmLj/GlhMD/
	TZ4ulzUrmH8GKeBbsgzk2a9Haswi08SXqZXcC39lMeoz1SFoF1r5XtDHSioWhbDXWeclBasTwea
	HE9RfPI99y/RCxmsPtWcqa
X-Received: by 2002:a17:90b:5650:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b9b4234bbbmr3722066a91.39.1797859189363;
        Mon, 21 Dec 2026 05:19:49 -0800 (PST)
X-Received: by 2002:a17:90b:5650:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b9b4234bbbmr3722044a91.39.1797859188838;
        Mon, 21 Dec 2026 05:19:48 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm11905064a91.6.2026.12.21.05.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:48 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 18:49:29 +0530
Subject: [PATCH v8 1/3] dt-bindings: i3c: Add support for Qualcomm I3C
 controller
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
Message-Id: <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-i3c@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859179; l=5779;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=k5M/ERyEoIcK4CejweUQ0H2SZWqLcC7QywqoZlpBGsg=;
 b=eexXhnOHonih+7y6GxE/KBwuuHBNFzHckuraNfGwAhTX3AJdhcmVE+jyDch9mUJsgFmY1UjQ2
 z7EmkCIG7xcAGKWP+QAmwaqEnF7yOKVw3mPC6QO94c8skK3RpMBAJPw
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX//ffWJSe0wXZ
 VhZ/N01uOWT0JghgJNqTLbZm4BJHh+j8yPTNHk6+2ygTnLYMIQErYmRVGoaxLjDUlkICy8tl9vF
 5ILpt+EXP0hoGh6eZGjGJ6x9JEX4KWo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX1/nKCONM+D6l
 PniBBhxRiRfvkvlNJfHS1dV89ggH/827MyymCjNNp6j7yMHSQUvvk7RH8clmWVfv14KihGbojK1
 gntp0NKSsYuOcVW7YSXg4RvJ+hkAGPHUo20KcV9IlfPoTMrHllghNvQwqFfwpw+Npi/RbmylzkA
 zpl7r3dYbxWGBn3Fyac9dKudsWTe1UPw0DN3zF/0Wppk5PiORpepZnqN0F+BvR89thbOGtlTogg
 DNkWNaxtp5qva90zDGTJMblluNvV8haicSPlM5rZ9Oed/V8WS/8hQqQ5LQfJrFJQgImKIcoioGm
 ovFLcprA10KSFzB8p8HLVpkVFX6e/Afme9L5Cv7cB3ImyAQvtZfejEwVXfj7ehXzQB7GKMk85E9
 QNr6jzuZYistz2bwkuXk836rn8637KoWFjINUm+ci3teZhGQWWPLvb5a+nfUCo2E3DQq52S83P4
 x07DaYPH7Q+ldvDaacg==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b292776 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=9dqj09EbuVqxlStf4QwA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: RdeEZfMJYsHoNTyn7GQsJQE4om4KkLMC
X-Proofpoint-GUID: RdeEZfMJYsHoNTyn7GQsJQE4om4KkLMC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

From: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>

Add device tree bindings for the Qualcomm GENI-based I3C controller.

The controller supports I3C SDR transfers in mixed-bus mode with both I2C
and I3C target devices present on the same bus. The binding describes the
I3C controller instance along with its associated In-Band Interrupt (IBI)
controller used for handling I3C target IBI events.

Document the required resources, interrupts, clocks, and dependencies
needed to represent the hardware in device tree.

Signed-off-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 .../devicetree/bindings/i3c/qcom,geni-i3c.yaml     | 120 +++++++++++++++++++++
 .../devicetree/bindings/soc/qcom/qcom,geni-se.yaml |   6 ++
 2 files changed, 126 insertions(+)

diff --git a/Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml b/Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml
new file mode 100644
index 000000000000..70716ef11d69
--- /dev/null
+++ b/Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml
@@ -0,0 +1,120 @@
+# SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i3c/qcom,geni-i3c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Geni based QUP I3C Controller
+
+maintainers:
+  - Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+
+description:
+  Qualcomm GENI-based I3C controller implementing an MIPI I3C bus master.
+  The controller supports SDR transfers in mixed bus mode with both I2C and
+  I3C target devices present on the same bus.
+
+  The controller consists of a GENI Serial Engine (SE) responsible for I3C
+  bus transactions and an associated dedicated IBI controller (IBI_C) block.
+  The IBI_C block is required for the firmware-defined I3C address phase. Its
+  manager interrupt is required; the optional GPII interrupt is reserved for
+  future In-Band Interrupt (IBI) and Hot-Join support.
+
+  I3C controller nodes must be child nodes of a GENI-based Qualcomm Universal
+  Peripheral(QUP) wrapper. Refer to the GENI QUP wrapper binding described in
+  Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml.
+
+allOf:
+  - $ref: i3c.yaml#
+  - $ref: /schemas/soc/qcom/qcom,se-common-props.yaml#
+
+properties:
+  compatible:
+    const: qcom,geni-i3c
+
+  reg:
+    items:
+      - description: SE (Serial Engine) register address space
+      - description: IBI controller (IBI_C) register address space
+
+  clocks:
+    maxItems: 1
+
+  interrupts-extended:
+    minItems: 2
+    items:
+      - description: Core Serial Engine (SE) IRQ
+      - description: IBI controller (IBI_C) manager IRQ
+      - description: Optional IBI controller (IBI_C) GPII IRQ
+
+  interconnects:
+    minItems: 2
+    maxItems: 3
+
+  interconnect-names:
+    minItems: 2
+    items:
+      - const: qup-core
+      - const: qup-config
+      - const: qup-memory
+
+  operating-points-v2: true
+
+  power-domains:
+    maxItems: 1
+
+  dmas:
+    maxItems: 2
+
+  dma-names:
+    items:
+      - const: tx
+      - const: rx
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts-extended
+  - interconnects
+  - interconnect-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/qcom,kaanapali-gcc.h>
+    #include <dt-bindings/interconnect/qcom,kaanapali-rpmh.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        geniqup@8c0000 {
+            compatible = "qcom,geni-se-qup";
+            reg = <0x0 0x008c0000 0x0 0x2000>;
+            clocks = <&gcc GCC_QUPV3_WRAP_2_M_AHB_CLK>,
+                     <&gcc GCC_QUPV3_WRAP_2_S_AHB_CLK>;
+            clock-names = "m-ahb", "s-ahb";
+            #address-cells = <2>;
+            #size-cells = <2>;
+            ranges;
+
+            i3c@880000 {
+                compatible = "qcom,geni-i3c";
+                reg = <0x0 0x00880000 0x0 0x4000>,
+                      <0x0 0x0ecb0000 0x0 0x10000>;
+                clocks = <&gcc GCC_QUPV3_WRAP2_S0_CLK>;
+                interrupts-extended = <&intc GIC_SPI 353 IRQ_TYPE_LEVEL_HIGH>,
+                                      <&pdc 63 IRQ_TYPE_LEVEL_HIGH>;
+                interconnects = <&clk_virt MASTER_QUP_CORE_2 &clk_virt SLAVE_QUP_CORE_2>,
+                                <&gem_noc MASTER_APPSS_PROC &config_noc SLAVE_QUP_2>,
+                                <&aggre_noc MASTER_QUP_2 &mc_virt SLAVE_EBI1>;
+                interconnect-names = "qup-core", "qup-config", "qup-memory";
+                #address-cells = <3>;
+                #size-cells = <0>;
+            };
+        };
+    };
+...
diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml
index c01ad421a122..422e4fa82f44 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml
@@ -81,6 +81,11 @@ patternProperties:
     description: GENI serial engine based I2C controller.
     $ref: /schemas/i2c/qcom,i2c-geni-qcom.yaml#
 
+  "i3c@[0-9a-f]+$":
+    type: object
+    description: GENI serial engine based I3C controller.
+    $ref: /schemas/i3c/qcom,geni-i3c.yaml#
+
   "serial@[0-9a-f]+$":
     type: object
     description: GENI Serial Engine based UART Controller.
@@ -106,6 +111,7 @@ allOf:
 
       patternProperties:
         "spi@[0-9a-f]+$": false
+        "i3c@[0-9a-f]+$": false
         "serial@[0-9a-f]+$": false
     else:
       properties:

-- 
2.34.1

