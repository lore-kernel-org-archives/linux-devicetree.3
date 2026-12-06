Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558214;
	b=AMJ+kTDGDJjB0/GlxXd5gGJf7MxYq9vxfXM432+GOfS1RMPpDiAAxtYrFVH7nhR+PmW4
	 3kgT213sKvU6zUB2d5oBiVk3FiKKXTHMMGJz+RYqGYEp8IsHvVJm18QDw0j4LAQ5EQ/D2
	 usceiEh1DNEKPsBzvpC3zyK3kc0Pdemhm+l2GFyGEJcnBIG1EICqxEJEw/era4x0dMeGB
	 HzeXFuBX2s9vPXNVC06+IMfO8kI8dU3nC7okfz61E8F8jx0mMJxA+H0WRI4ObeNnhRpau
	 LxS0tMhKvCtMwIGcvdzdtsomWckhFQfpayslP4NrBTBdIcjszL7DpAx0oEGhbQ1J4fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=;
	b=vU5ZI2kHpGTW8nsWiGrL2cPsZ8XYuKXseEvSIK/p32kMHBF8VN5dtUYqjVihUdxtdWTa
	 8Aq4mj28VVO/TiUZC+Nkm16djbEAV8Lp6ytLsoDQT5W6+i8PiW3drfcany8iv8iNplG55
	 zV671gf22AsvRaYLxcdY/Rgbi325N4K2peAGbsugSH62KyEMD/KYtDmPS7a7Tn7UI3no/
	 yTjqiuBd0Tsxkl3QdC7AEQE+ARDHGPiR47WD5IPxJYzoLXUwGCNqb+1woLTOIUDgtnLA2
	 +1lRqNVVjX/dpHuf8NhQhDqHInC8DHTp+d3HTymdWSEKZsmpwxk2NxDEJCOg5gPVWLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qqn8cPA2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll4sDhJ8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670D5606A324
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 11:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670D5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qqn8cPA2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll4sDhJ8
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AL2463923863
	for <devicetree@vger.kernel.org>; Sun, 6 Dec 2026 11:56:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=; b=Qqn8cPA2msdza+y8
	QLbrC19HpWapwo3XLXgoxmYfl2M0Hz7Sa12TpTsHGu2SFR6nmP9AC7geQBbJa6pM
	xKUdaMdXildHtb9McgOqAZ9V7Sm0TTLn0dwRd8xGC1v6HyeB+4vYjFStFEcOSGLJ
	ktmxQAxarRp+n2D2MKnnJ/udmBK5vMMQRqrFBBoemxh96D2xgn9dlAz1dpblESF0
	Ju6cl73O3S/Q5w3kMiDxjbnX5fv1in793hHzwO729EwO4v/ED5ZMEFG0gnatnMuj
	NvDPRRnQkvdvScHj+ifm9rqPFxuY3HZiazMVwRmJGxFsbACvGjeZx/M4D98i7g5F
	013BBQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs3fsx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 11:56:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so1345042eec.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 03:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796558207; x=1797163007; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=;
        b=Ll4sDhJ80i0+hF6o0T4NcSUCrA6LfvPOpFcdlgyAio6poJF7C0PvSLnb/dLp11wqS/
         h9+DX3nMCnEChfHdJaAKI3BzCWQSFYU3UPQ/m9fVvHK7nr1L/PBOh5So4wR7AEKTy0kR
         zKGiNVWgt+B1QO0nbETGdT+gv3jRwztXuzb29Hg+D4935wH++nGt0lCDW4JSmABhol2e
         UKq4JTpMZjlD7O1fDo7phn0kPAAR/UvzNPgTiGVsJxX3gM6QX7r9Qe5JlnpSS8CgCwjC
         dwo2KcS8yrGUI3XrXvIWT7O5Gj/BNoglJd7qgqipX4PmFE4tpgtFsQmp3n1FngKPTIyP
         Iivw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558207; x=1797163007;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=;
        b=Qf+pSX/pfp3rb8oOGXGNPulmuNr92Nm/8+Y08KkBc//huVDOieriE+BxyChaUu2TrE
         hk9aD18UiAG5ej1Tuk6u9vWsp+oADECCtRkx0Mxz07DyU0N7fvSpQwtzL87k/yWNvDg3
         lqhVm4xUKYFsxp2cyrbwmabKM0/Tc4xxdXDubhUqsqLmgKfDzrUBEL0E5GyYXZUwAe4u
         BzfJSzEMUmzBRXn+z8A0GYQJ6bbgdwvgxMSbAVISjX5Crza8zBJ+THnQAMr0+VLPSVgu
         E+WHutw9h38auAYjmSr4rSA45QAqMcUbujlV9JfDW0Ku1NYRJsNVqhii8PaeUvLCzHvS
         kNGg==
X-Forwarded-Encrypted: i=1; AL+hErEW/vqe5FcNcQhKG7izqHtoWFlLPcGk5L8BLGx2oZ09VjeTwGcIctSJBA7FewGR4o6Ao8WqLWRywzCL@vger.kernel.org
X-Gm-Message-State: AB4q+uFNxezm0xbEYfC3nVsB9bfL6LcMZ2TL2SEBsldi2poTpQuKD7nd
	pcrUS0jXIk3oFW/jguXusCqrPneLarrDT5iyWNObJgnIbXe863GE+QuO8QWct3qFHNLJOwwXNyd
	aZ4AiL7C2eKZIet59H41zDFiVYCb+vVCgStMx5Ax7D3VjeD+YiAnkHhclAEjvYpCnnqoxn5nv
X-Gm-Gg: AZFdTZd8p3DotaE2HC+dVSWNYA24xSzFDT6rd6eN2HSqHKqMKm9P/DOA5lBegSTmEtM
	uNUQRq1SScC9wy3ABgg4MjpYGYh2JAqPNfHL3mEV9fREfwrZzZHUWnzruF9Zm79wcZIeAEx4mpm
	yQiItMRGyRzLLV4FJMWhejITe7gNmk0F0O/zpA0FPtVRDkWXgKWSWtV/aAV3V1s3Rmuzn7OXBJn
	YpRpucxGAm0s1+MyBUxLRjKLQorKnUWV2YG+1nhfhlynwKZY1hzntoHFsaFOZ34gzcqfb0ZH6Tb
	0Oktk173zMQFylPO1iZT4T+gWlok5nA9Cv28Q63PLKPDrh0WlaEqQiy2vKxZeBtNlMYPb978uYV
	JX6Ujw5fQA9VZ+PKgW9tPZLh8FWtvJFDuGIHj6aKUpKCcIkzLaGl71HBYaXlsT0v1s4utdIhtJW
	qMVCE48Gtd
X-Received: by 2002:a05:7300:14c2:b0:386:b12f:c693 with SMTP id 5a478bee46e88-3875221805dmr8738377eec.39.1796558207319;
        Sun, 06 Dec 2026 03:56:47 -0800 (PST)
X-Received: by 2002:a05:7300:14c2:b0:386:b12f:c693 with SMTP id 5a478bee46e88-3875221805dmr8738359eec.39.1796558206748;
        Sun, 06 Dec 2026 03:56:46 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm30568621eec.26.2026.12.06.03.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:56:46 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 17:26:29 +0530
Subject: [PATCH v4 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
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
Message-Id: <20261206-qcom_spel_driver_upstream-v4-1-168697736e95@oss.qualcomm.com>
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
In-Reply-To: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796558197; l=3987;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=HVI9EbzEsBB6ESWH6uGZXUndO/V7OEJfigFoHvUg/lM=;
 b=WpZvgjgi6C2dMpTAo/U53VOr5EXmoclj/oqmAjTEs78rIhNDgfp4Qy4w6rUBC0JN+p8NsM9b9
 FYKVdiNRuRSDRROpKqTaByvj6zwf6S5rkmPq/jUWXLhLwV1bOI9HT8d
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX271ObUVd0r44
 GNJQ5OkF18WxTA+hoD5OPxUyTm4B55rRHCuN4CZD1+T80FUHOIx/LGcmCP6Ax3+A6lNjtMMl2D6
 vihqHHjJU4ZZ7WQHLb6uK2gRq6S8CEqkIvXILAZvml6b+cXospT7CkIM0ULUPpe4R8B/ns19Ldh
 o+OqBvk0CsfEOqb+4Nt3296uM8cS4ZZAzjOBOQk8wZA/0XKb+NblEPeqBMj6Ra8HiZEsz3ttznT
 JoWYUIwAusq8gehpnE2YxeRYUptYPUGJNoDNEtZdO8lAE3pJ+jNBni5bvYlR9wX1EjpidC68BVz
 I4OThIc5sNKzUy5/X+EgLeVWQ7SpeHP+KW/yV/uuy3fQUhNo2n67k5s/x1HktkrjoLhMuK1xkI3
 l2Pm8xvdWJREuwzHu7ztksO3sPHtbGGmAJK4iMDmLMhz7QWpiD96vRIKlr5XcoyDBKU3ffztB72
 MVfgOIEF8h7BKeERNVQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b154d80 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=1jCPeVIQljjuBcNLk_MA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfXwZ9TkBycBK6C
 cFC+/G+LKntMUw4zbF/qsLaZS26I6CBWCkr9yG9T02JYOI9uo7jBCLQ0S+r57CO/9+JKjxCtFUB
 npERHvOqdWaILE0eJhUHbtK3RYo/MtI=
X-Proofpoint-ORIG-GUID: tTMHRRxIwE3RnVME_BDhJoD1XDNw4UE4
X-Proofpoint-GUID: tTMHRRxIwE3RnVME_BDhJoD1XDNw4UE4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060038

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
CPU clusters, GPU, memory, and peripheral subsystems. Each domain can have
independent power limits and monitoring.

Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,glymur-spel.yaml        | 63 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 +++
 2 files changed, 69 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
new file mode 100644
index 000000000000..ebc77b47b01e
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
@@ -0,0 +1,63 @@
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
+  CPU clusters, GPU, memory, and peripheral subsystems. Each domain can have
+  independent power limits and monitoring.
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

