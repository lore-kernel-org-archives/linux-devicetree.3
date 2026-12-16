Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448566;
	b=weyKEfl6nGal0YeFgpHneukqrNaogtPUU5EcmHEcEQvUy4+ZateQCgaPShO2t9LG+O3Q
	 LGSnP/0Xs88BuE2fIflAvufHFSQbUN4Rhqov8s6kskoqWpGdo14qHsh1hAEbVuGnXfLag
	 CBPLbf8unC6OlOG9qTDOy6wIfpEjKyZ8/Nzmwnym9hQIX2RTHSxc7IsLWIzIFs+qkeR66
	 GPdz6c28a4jc9nWBK1JFPuos3G+vWu6946DO51Crnd/Q7StDFVkzOZccSKJObwVlN9gh6
	 LxItb91HDeuoxDu7kQi7YqxoapwSjKabFTsPAPeSPZonnoGRaIlotc0O4E74KfrEgtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HKeGZpgdk2i8MXHNhZGXl/Ob2fR2i8WWS7EwMPBVaRY=;
	b=jarv5+Y1WlcELVkazaYh4OirOV+BQ1YZj8h00jyrw1ZzeARPTFfS4b7IzFqHYutGlJKf
	 HvFmd0TOW7QQZ3l+w2k5UcbUcobdF2WULp9XhD6ylPL9f4j+qEijelKLJhU4m6m2aWo+S
	 X+YU3hcisdL16i7Rj2+l+V7ZWCRvHBPCCtgnqBXBu112UiKjYhazIsa71rr16J7ZUQOLb
	 1MtKbOuWZ0+jMGzCxusMggstX71vxtn51OEbYgYOtjLxCJzrpY43n5thgCnxw/dTus+fs
	 z1p/yJUPDgFDmNMjXTooHSG8/hLINtqy/0yIyKcG5QhhfqCpR8JFgnNPAuzEmkVbj4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NKIXe/7w";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwV4DN7V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CEA606A32D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CEA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKIXe/7w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwV4DN7V
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpPnC831956
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HKeGZpgdk2i8MXHNhZGXl/Ob2fR2i8WWS7EwMPBVaRY=; b=NKIXe/7wqbZDaAuC
	y21m8jF7UXvlXfk4yuCfuNOqlbgZoWm0mWD/io7OGkgpJcbOHwMK6lbbzcS4OLps
	BvQIvt2oGdOJz6jTjOuQcj7eAZlqV69Dhm2UYrAchW99u7KIs/tbIHD8g6dJPRP1
	WpFUeDf+024OOmDN3YHywCbyicLYCIUGKpWeTeIcEPbFo+NDCeRZ8jU2IrX4AnLE
	PN3B3LFGwf7r+fmYCF8LjB2HpHG4BjJ3Q9tayd8PiH+GDVv7BWYf7UHJqcYXogCi
	wDWhXxO7L5uAG2kNs4j1//ZmXz+1WzvtiKfGDXHiDAjJAJhvcZ5bYhvuewXd1Q7R
	Dk7O5g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0jfc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:16:04 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-313c7315becso331063eec.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448563; x=1798053363; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKeGZpgdk2i8MXHNhZGXl/Ob2fR2i8WWS7EwMPBVaRY=;
        b=cwV4DN7VRMCsB6NA9w0/ZrmIQ4LRW6zJokC4TvaenyoSHc+V1C0VG1ls8i+kPtFqzy
         hlpAFoOhBxn2hDxU7bFV0Z9dx61f7Q6oa/h23XHaSEske9bbKKV4b+jXajWair+cc2fG
         2rdg9dTH9b7V4BR9eHQjdQduQZ+hjn6Ojx5cPzYqz6T6tboogXLWRvYv7vOKmLWokr9y
         jDEMVQOFerpmAJo9CAjeA6dkZ03lQKYMK6ClV9Y5g4Wj28TN6HXpF6OZwUYxIete6DY/
         W6TwaaSSvfuZYBEypmewkU+UANYGdsPgpt2a5SOnu1Bz6rufS2PmkW9u0bTzWJuNX3X9
         ui/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448563; x=1798053363;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HKeGZpgdk2i8MXHNhZGXl/Ob2fR2i8WWS7EwMPBVaRY=;
        b=dZBQLAAJocI23EKXmF9Bb6cH85oVddnwqOvdDtqGOJ7TycpoG1c6AoDDIkeuij7/f3
         Qqlit38ZHieWggIDMpkthtDOvlRuumyltFTBrFJ4/tBr/15J1iKxw40rIAZgTliklodZ
         ozDPFrkx+gckfSf9muMwLdPVihIyXKuD2bWpObjVmOj/tw+yAhW6isSK9aQBoSOsJbze
         KaBbZ9Whf7sdBHZdD9zWfoBw9Re8gJo6PZUMrKjGx558V1IWYdzjc92T8P84RzywaaWw
         +9sA53fGkJNo9OdMIoqcvjKNKuiaaTAz9id/55Obm4JaDi8OxMO3mMQeJrGUrrOqti67
         i36Q==
X-Forwarded-Encrypted: i=1; AL+hErEAOlZ4Q3ktdmWfd2n8Sws4261eooz5eOkXMg7IJ+M4EVwPGXDr+cDkgKnwmoKHhJsE7rZMX2WnvLTc@vger.kernel.org
X-Gm-Message-State: AB4q+uHMrIk8uV6b9Yeh48MiGgHB0WsoVyOoPrqga94SacjZ21PHDunP
	oVgJOMaTpLIKRBFTVJV2HZL0CerLhQ5nhr5d2KwtDXw6vjMEAlnfJhVaRymxbceD2C79wEEoXTv
	n2ebfVfnt8+21/0w5hFr4OmRHAVGctVhGRRI12EJP3GEKFte8mO0/iEd2qWRehbyv
X-Gm-Gg: AZFdTZeAkKHfVyPqSckJRb1zUhOgifUhcVeks2zONdgQhXlhkWLSQvNlSagGsI3lCi/
	yU2RZ9Ru86I9d5Ybx8zdpXJQQcShaD+zr7/2ElpY9plQ4O0dJR5dIJbFk6l8nkKzb+a7nSCuB2J
	vPJTF8hGpmXGBorzQkdeBNHffKx9y57RHj6HdCyAsrSm8OEdpEK7BEAgEkcvp5XLrtWKiCFHUKd
	ffJaDrsJewsuauFSuCskNO5hRWFMNybOrRkXBAnNI+xOK7sOEEF8da+5DEtFts6KvCt6vObhPcl
	AFuK77D8w5oQI2I8TLqIWDIIu2eyPuff/zJz52pBDSwwXMq+nLp79gzpg1gJDPX8GBVbzWt0TPR
	X84Pdhw+8hd2IJT5qv8Wbf6x3YKtvNDIu24TCg5Aup6nKOhcCwlzZM7SftXgLqRuqBd238tMXD8
	5p7aevMDjlr0HQhfWgHFUQX3u1Qo9fMR9Wvdhr/ttNqbhD
X-Received: by 2002:a05:693c:a788:10b0:35f:ea17:d171 with SMTP id 5a478bee46e88-38a54484644mr4679569eec.2.1797448563206;
        Wed, 16 Dec 2026 11:16:03 -0800 (PST)
X-Received: by 2002:a05:693c:a788:10b0:35f:ea17:d171 with SMTP id 5a478bee46e88-38a54484644mr4679502eec.2.1797448562517;
        Wed, 16 Dec 2026 11:16:02 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14919116eec.10.2026.12.16.11.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:16:02 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:15:56 -0800
Subject: [PATCH v5 1/3] dt-bindings: media: qcom,mahua-iris: Add Mahua
 video codec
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
Message-Id: <20261216-mahua_iris_enable-v5-1-524f89fa4c91@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
In-Reply-To: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797448559; l=6364;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=tk87SX32wWAmf+nMPVtRrrM2scUJySC7gy98uFDo7to=;
 b=r5C0YtV3NJGmLHLpGPsTszjrZ8HCKyq18oh9FFaR+wzOLJotE2uh9HE8jSwqvu1FlgEEqTeuN
 f1WFHjUT+poBkQgrw7mTLXmNK6FSEw9533Fr9mYmM/jZ2d/WzL6X5xK
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-ORIG-GUID: cXMYThVCKqcfWIGapFY1Lsh7Jdjszq0e
X-Proofpoint-GUID: cXMYThVCKqcfWIGapFY1Lsh7Jdjszq0e
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22e374 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ZjsRUOjYzCQhN9IHvjYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX0CznHsR8F3G+
 xNCixyi3yyLlDc2M8WnnleN1a0LkHioc/aUIV8Uly901AYpyMei9SKGxYLJvv4AQ738uPYsJ1Ob
 e6D60ywklBCt+Sc2yyRArDFWfgEUg2o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfXwZCP63MT2lHM
 Hbe+L5CZ+qDC3Nlw9LF4sACTvKe3jSHsHDbdsg4NNrbCMK82r+H1QoPv8TauR+N5mkzJ9mlV/u8
 W5ogAQfCxDdNtgQiKMIYZy8rljZYT+FW/6dWszBH76HRpb2nRjAHkeo96i2DKBOBqe4e12mqVVi
 4IL4lxJOagl5A++ZMLMUa1hQhCkPgSsFg1pX2AZJI3h/B0eyabpDpVaWJq9kRCMeJXkZl2N7Wxc
 H7ji4TdonDnp0ZmwyZPD/htWFMTB0Gh56t37tAe6UdRvAhh9NUY0r9qWYbaEzNQPchCD4lbfRFV
 gYe3UDzvqHi61hMluK3//0ZL/SSsLTZSA3c4SjX/C1u6Nx7RxSGUOPMTkA1qNGtc5gkBBnfMQcP
 IYjYBqf7b83sNRUB5R5xSjtztCnxhRLQPQtwAIFsVUJ6h98lYzDmEGUqF9k49QNxmR/CuEFX1uQ
 PqipnFQF4gqwSd4hoSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076

Add a devicetree binding for the Iris3.9 video encoder and decoder block
found on the Qualcomm Mahua SoC. This is a single core derivative,
leveraging most of Glymur data with the clks, resets present only
for vcodec0 core.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 .../devicetree/bindings/media/qcom,mahua-iris.yaml | 201 +++++++++++++++++++++
 1 file changed, 201 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..9d02c05633c00134a585fd49e4cba125f8d74c30
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
@@ -0,0 +1,201 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,mahua-iris.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Mahua SoC Iris video encoder and decoder
+
+maintainers:
+  - Vikash Garodia <vikash.garodia@oss.qualcomm.com>
+
+description:
+  The Iris video processing unit on Qualcomm Mahua SoC is a video encode and
+  decode accelerator.
+
+properties:
+  compatible:
+    const: qcom,mahua-iris
+
+  clocks:
+    maxItems: 6
+
+  clock-names:
+    items:
+      - const: core_iface
+      - const: core
+      - const: vcodec0_core
+      - const: vcodec0_iface
+      - const: core_freerun
+      - const: vcodec0_core_freerun
+
+  dma-coherent: true
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: cpu-cfg
+      - const: video-mem
+
+  operating-points-v2: true
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 4
+
+  power-domain-names:
+    items:
+      - const: venus
+      - const: vcodec0
+      - const: mxc
+      - const: mmcx
+
+  resets:
+    maxItems: 4
+
+  reset-names:
+    items:
+      - const: core_bus
+      - const: vcodec0_bus
+      - const: core
+      - const: vcodec0_core
+
+  non-pixel:
+    type: object
+
+    properties:
+      iommus:
+        maxItems: 3
+
+required:
+  - clocks
+  - clock-names
+  - compatible
+  - dma-coherent
+  - interconnects
+  - interconnect-names
+  - power-domains
+  - power-domain-names
+  - resets
+  - reset-names
+
+allOf:
+  - $ref: qcom,venus-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    video-codec@aa00000 {
+        compatible = "qcom,mahua-iris";
+        reg = <0x0aa00000 0xf0000>;
+
+        clocks = <&gcc_video_axi0c_clk>,
+                 <&videocc_mvs0c_clk>,
+                 <&videocc_mvs0_clk>,
+                 <&gcc_video_axi0_clk>,
+                 <&videocc_mvs0c_freerun_clk>,
+                 <&videocc_mvs0_freerun_clk>;
+        clock-names = "core_iface",
+                      "core",
+                      "vcodec0_core",
+                      "vcodec0_iface",
+                      "core_freerun",
+                      "vcodec0_core_freerun";
+
+        dma-coherent;
+
+        interconnects = <&hsc_noc_master_appss_proc &config_noc_slave_venus_cfg>,
+                        <&mmss_noc_master_video &mc_virt_slave_ebi1>;
+        interconnect-names = "cpu-cfg",
+                             "video-mem";
+
+        interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
+
+        memory-region = <&video_mem>;
+
+        operating-points-v2 = <&iris_opp_table>;
+
+        power-domains = <&videocc_mvs0c_gdsc>,
+                        <&videocc_mvs0_gdsc>,
+                        <&rpmhpd RPMHPD_MXC>,
+                        <&rpmhpd RPMHPD_MMCX>;
+        power-domain-names = "venus",
+                             "vcodec0",
+                             "mxc",
+                             "mmcx";
+
+        resets = <&gcc_video_axi0c_clk_ares>,
+                 <&gcc_video_axi0_clk_ares>,
+                 <&videocc_mvs0c_freerun_clk_ares>,
+                 <&videocc_mvs0_freerun_clk_ares>;
+        reset-names = "core_bus",
+                      "vcodec0_bus",
+                      "core",
+                      "vcodec0_core";
+
+        #address-cells = <1>;
+        #size-cells = <1>;
+        dma-ranges = <0x0 0x0 0xffe00000>;
+
+        non-pixel {
+            iommus = <&apps_smmu 0x1940 0x0000>,
+                     <&apps_smmu 0x1944 0x0000>,
+                     <&apps_smmu 0x19e0 0x0000>;
+            iommu-ranges = <0x25800000 0xda600000>;
+        };
+
+        pixel {
+            iommus = <&apps_smmu 0x1943 0x0000>;
+        };
+
+        video-firmware {
+            iommus = <&apps_smmu 0x19e2 0x0000>;
+        };
+
+        iris_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-240000000 {
+                opp-hz = /bits/ 64 <240000000 360000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-338000000 {
+                opp-hz = /bits/ 64 <338000000 507000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_svs>;
+            };
+
+            opp-366000000 {
+                opp-hz = /bits/ 64 <366000000 549000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-444000000 {
+                opp-hz = /bits/ 64 <444000000 666000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_nom>;
+            };
+
+            opp-533333334 {
+                opp-hz = /bits/ 64 <533333334 800000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_turbo>;
+            };
+
+            opp-655000000 {
+                opp-hz = /bits/ 64 <655000000 982000000>;
+                required-opps = <&rpmhpd_opp_nom>,
+                                <&rpmhpd_opp_turbo_l1>;
+            };
+        };
+    };

-- 
2.34.1

