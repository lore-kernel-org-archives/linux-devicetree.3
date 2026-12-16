Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427875;
	b=SnhhNP5pWacuvrFufW1YmVGDsm5L6QpGs6QuN9rpAh4xkteUTYzLZdcDuyKX5ddVKj7m
	 IrJ7NePquYQGuO2jF96kbeQM1Hl1lh0k5zLXKM6bRhiQLzzy3UJZPF5tB9ng8AOC4vD2v
	 iEwSwJr4M4aMGXt5qXaa0E/uwSRtezTO72epswcg/JBrgOSUMFSrsvrNd2OOBaTLMKXUb
	 dBN3hx/MqFhABbJNFEeeSSnRboGK5ihf8ZmjC37Zg/P2tRCfK4LW/92PERQVX5jO1+CWc
	 PnKXTCSzzEIAXDm2GX7Ec74L2v4L7uuV9KNThOokQ6mtEDunIBiqpir16hcu4e7MXhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427875;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=;
	b=zmfG0+b9S6By1yQlwPuxWm8OOQXPhyyLS/BMtVxGJEBFrZb229h1yyUvkKn77L8EC3Hk
	 MMXFN7B5Hrh5C4l4Hj4vLWLewQmp3ltJTn+VfMXUO/7vJYukNMRi66HAAT8YpFXzqT4ZK
	 RYeFaWj2o4wy4KOnWimrbp9q8oiX8CLgbOfE3aqCIcaYfCtW5XKzrBrhqpYPfr/xOaVbV
	 B7yCdmfSTtxgxBhkZXlHRhAzNBqWkjQsc57jrts6BCBeW6LUtU9vkr3rCiFndXbEdOx8y
	 DIs2JIMX3kRpekMGxWk49IwkurYFnxnaWhOeIFT79+UPahwHPwaey/ClepGj4lixjDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c5H8ZFtq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GI5VcvD+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF82606A699
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF82606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c5H8ZFtq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GI5VcvD+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGiq089101
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:31:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=; b=c5H8ZFtqmzwyiTPi
	1jTBqT8wRK8TdMurEURsdBQ6P0HV3VImZnswZGOTywB4+4bcXNzP1n+J5Zpgj16k
	WH7tckl4oNVKyKnJ+vB686GNDkx/16A32M8m3mONaffjuo9a5mNqlNWQB2mjzap1
	PsZ/3qupQ15pHDZz6ko/xiMmkUVP9+4XJfMgw8j755ywQUvUGaWxH4h6kJ+CzjUE
	GG8hiIZp4jpp1qgKHx7zQxjLe6T3IXnUKorPalveA5X3Tv8UUTnAZnemcW0fHokM
	KQWYdU42o5JohB8jwcdPruaC5US1/qWrzIsctDMS7V1EUW9Kale2siMFVfC9fX6m
	G86Vdg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2une-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:31:05 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so1913399a91.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427865; x=1798032665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=;
        b=GI5VcvD+6VyJfq6Lbph2sGxrNHNHE7NOCu23YLSF3zGBVVfYbDIBYdUGnHW0atx7dZ
         oPPLVBt9LcbIkfkyLwoD9LrTl/JNUykWi68J0IHmQMG2/P8JkEuB832TcJylGczSJGMO
         i1ArLkFAiOtFMcwT8E1h4bzS1MGmajr8bmAeSgD2OhvhYF0kMpkuKTr7tO/DztXeGpqn
         FHnG1P9u4Eg/rd8JAwTerP6ivQIL5n3Sww77TEd8/JY37OxT9B830F4VJtmjZ8pJ6JX3
         lbX1zOCaJVG3bAGftwT0LPefdsnE33gO5H/TfDYQYvDY7RtB+yRuJUp4lKr7eQxJKgsI
         kIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427865; x=1798032665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=;
        b=ZgUWfMUFi8MTlQC/ytjTNLWswC1pyKv/UhOqIDBHV4hV0H9x8G2e6l4S8YvNhBOoX1
         +QVuZHjrkHf4exb6QfVMj68Xwkb+n6dft1ehiK3T6tTp2VdFVLA1Gd7WVD0TuOzD17df
         GuysfvP17BS3GyXK7zePVyfxYt4QyZKm5c4GAcscvou3XbMTCeu2RpiWLrGJgnES7CUb
         OKD3dHv5bmtOoCCjWTkldxofi7mbU/iQx6J7dceSQxdmrMGYQMto7+CZosR+6A3CqVZ6
         ivR67dVuwOyWfaWh+vVUlRz78ZsVov4QUvLTXn3F0KTV0wKrolK4L/eUGj5O8HyWKPTS
         F2rQ==
X-Forwarded-Encrypted: i=1; AL+hErFZUheteN3QWHfnA8+4PhHRb50+SXi2fKSiU8aYhoAnLBEs+CId9pQThJZG+rxazqrbI+1rXviyik91@vger.kernel.org
X-Gm-Message-State: AB4q+uGkycn7/jdQoIECz50T4s/FPZKGeMdHXNVuBYEXyNNwjDk2T9mt
	L+yji8NqPhtR6hyjJSFfiWLXp1PNfoHE3UGhTDmqhLp828IZyeetsghDWC5N65b95sGMTUtLHk8
	yWk9y5nktcfxkUliAVGI1aoKu0r3I2C6iURYPPx2o4U9btRnHxEMyAgoToRZyBhRt
X-Gm-Gg: AZFdTZexGEtfegQUkJ9Du/XUxqqxD5A2PrnWIlgZtRjJqDLzjUOFlnlPuBme7swYxKN
	Lkg9BAJkQkLHdYA3kN88UA8l8mkR9m3xdZlxph9Cxxq/d2yjY9NEBSJNcJagPyigH8xNrjojFg6
	2BnGbyyNPxzNE6KbdCx/Wr191EdQRoN4h76I67TFZ/0ZwvXMEchbzpjqhX9imifpdWMDUgSq3wv
	Ac79+6FB0TyNB9Ud/x5gZkomZT5vyeqDe29iRPL0IWehBaGlS0XAIMWQdECihWXGG6XaBKiN3iX
	mMQV9a3qvtCZSfTSuOvFo92yGHH+0tVpo1wCrptbDgX6ZOJMFoFCXBqXtd+zWYgO4fiITQJxqSQ
	wsJVQSk4xwOimEsdDTt6V8oQa7bad0Lno0+A/31i4q6VQjPepdsd5SJ6TfPBi7M0dynMmdNTHN2
	NDBwGoYu2sPL9rHf8IiKs=
X-Received: by 2002:a17:90b:17c7:b0:3b8:b72f:440 with SMTP id 98e67ed59e1d1-3b94c8e7b71mr2134066a91.13.1797427864524;
        Wed, 16 Dec 2026 05:31:04 -0800 (PST)
X-Received: by 2002:a17:90b:17c7:b0:3b8:b72f:440 with SMTP id 98e67ed59e1d1-3b94c8e7b71mr2133979a91.13.1797427863300;
        Wed, 16 Dec 2026 05:31:03 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm5126638b3a.12.2026.12.16.05.30.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:31:02 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:00:44 +0530
Subject: [PATCH v7 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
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
Message-Id: <20261216-qcom_spel_driver_upstream-v7-1-f278b31eb4ef@oss.qualcomm.com>
References: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427853; l=4178;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=IoK+Jlp/yu3orHwGvnv6QwUwQyH+KSned7SIyIrGdzQ=;
 b=w1yRPI+Y2cbV+3wh2kt9BHwgCJ/mNBwhIMihTRmRjCjD9qY4Eepm5WHeAyiBDxnygOPIET1HZ
 11cj/XnBhgIBeZkAydK6IwpWaGAeJ1PXM5N1SyraUK7h0oLJ4LBasKF
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22929a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=fCl0h3FBMmny1odEQuoA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: qOh2zwUnv3y9_x78vAdI3ia__h8WIMge
X-Proofpoint-GUID: qOh2zwUnv3y9_x78vAdI3ia__h8WIMge
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX8Uo3GB1/iq+B
 yQ1yHVEUT2tVwrqBl/khl8soOnhapilF9q5B7n7h7icjBtfquY/c5m07l7PH5hpPIEkuujHf/tW
 cgZbyDQXR0oOP+Dq+JxsL0pXLS6Sv0M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX3mzAuMM5K834
 m8BJ15XrzwWnVHGpgEAsUkb17sWldfC8q1iye/9qrjU7H8UImx1kdiXOZ+szRpU7am81ivTGXh1
 MH+wpjXEUG0gelXB/zhMVgJeORiBdNmGAuqT6lgdiUU2QPMMoIAJSdJoFZW9zsVPOjRVFED/H/H
 Xm06QIUbm67+Vh6ot3Gs+bgKztkwUREIYCVqUD+Mrr0Y/wjJrOQeE96/VSJcdXIHdtuxNOAMTTR
 Q0+pHi7bKR1rSUsqnYd5LC/VTm09cKN7SUUYhr8w1MbeyS6ZhhC2WzbVShao6eMQt0icqgjJsOS
 uJdjnBSh8phrn35G0QckytPp7JcxkjHZLyvHqz3qJR4uEbgudXjV/G0H/RCvte4bCsO3z9QSHUL
 C84RrOSLD5OdlE1lehl85z46+PzN51CywP7/eYBZOTsPnfGBUvFdvRVbQs4g6XrlBhBUssSefX5
 93fLyCMsrr3O3Q5P9Jg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
that provides power monitoring and limiting capabilities for various
power domains in Qualcomm SoCs.

SPEL enforces power consumption limits to prevent thermal overload,
maintain system stability, and comply with platform power budgets.
It provides:
- Hardware-enforced power capping with configurable power limits
- Time window controls for power averaging
- Energy counter monitoring for each power domain
- Automatic throttling when power limits are exceeded

The hardware supports multiple power domains including system (SYS), SoC,
CPU clusters, GPU, memory, and peripheral subsystems, each with independent
energy monitoring. Configurable power limits are currently supported on the
SYS and SoC domains.

Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,glymur-spel.yaml        | 64 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 ++
 2 files changed, 70 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
new file mode 100644
index 000000000000..0a2233908cff
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
@@ -0,0 +1,64 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,glymur-spel.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Glymur SoC Power and Electrical Limits (SPEL)
+
+maintainers:
+  - Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
+
+description: |
+  The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block that
+  provides power monitoring and limiting capabilities for various power domains
+  in Qualcomm SoCs.
+
+  SPEL enforces power consumption limits to prevent thermal overload, maintain
+  system stability, and comply with platform power budgets. It provides
+    - Hardware-enforced power capping with configurable power limits
+    - Time window controls for power averaging
+    - Energy counter monitoring for each power domain
+    - Automatic throttling when power limits are exceeded
+
+  The hardware supports multiple power domains including system (SYS), SoC,
+  CPU clusters, GPU, memory, and peripheral subsystems, each with independent
+  energy monitoring. Configurable power limits are currently supported on the
+  SYS and SoC domains.
+
+properties:
+  compatible:
+    const: qcom,glymur-spel
+
+  reg:
+    maxItems: 3
+
+  reg-names:
+    items:
+      - const: config
+      - const: constraints
+      - const: nodes
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        power-limits@ef3b000 {
+            compatible = "qcom,glymur-spel";
+            reg = <0x0 0x0ef3b000 0x0 0x1000>,
+                  <0x0 0x0ef3d000 0x0 0x1000>,
+                  <0x0 0x0ef3e000 0x0 0x1000>;
+            reg-names = "config",
+                        "constraints",
+                        "nodes";
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..d256df53948d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23534,6 +23534,12 @@ F:	Documentation/networking/device_drivers/cellular/qualcomm/rmnet.rst
 F:	drivers/net/ethernet/qualcomm/rmnet/
 F:	include/linux/if_rmnet.h
 
+QUALCOMM SPEL POWERCAP DRIVER
+M:	Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
+
 QUALCOMM SPMI CONTROLLER (PMIC ARBITER) DRIVER
 M:	Abel Vesa <abelvesa@kernel.org>
 M:	David Collins <david.collins@oss.qualcomm.com>

-- 
2.43.0

