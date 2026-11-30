Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074471;
	b=wqn5xE4Ik0EGnEepn7DoB5M/XH2ampXidT0Nx2qodz4+LVziB0kWpdR8ZDzQWUhMa3J0
	 HKXsZOMDiAQB1/8Abd4BGJqVvtK3ivS7Df5FuqgJD2b0OBS1Pi6k0j4xCdWqL87RlIGyn
	 k1i/gZLsst4C4S+3IwzXTUAkXOsbhBqSDRu60C/mBxHrF9zy/5G/OGsDB/nx3PdkWMIbJ
	 DBugfC/9G1GbMVUaJCrZ8L4UQsiStTiptWyoWbqL/BT/7AtYZi/dOW4koVr7o4Qdptn5m
	 TbOXl3rFzbLO9fwtRHYShlzkjGtVzBTzVZ1oWZxKG+Y8kEYVl60eQOG3dibYnZJ1ukg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=;
	b=vrdZJG8sO0+FbH91Xm9m4BvbXWHaId1RfRk/LhrZt3joJ3grV8NtbQioXWISFobB9zgX
	 95Rir97k7EuCnhGpxCTZd2QTXwB5lQ93hwgTQgN2CNUBnot0Z2+VPhFaAmr+Vj9xnXPFK
	 2TNWmTuezQXbYdHyFekMZLYI9HalTiW5YC2ZUhCo/aKbqxAC19haYK8Ik7xxWeNc3AxnD
	 Ai+0PWKtRxxFFe+LeviEoEog/7DmrN3UUPEsFqd7PTP+B6COZ8cSd1Zc4xIHh+zpi/yV3
	 MZEAdcpemMLOWScwTy1YJSHL9MHre6KRdxmepM0mi3HfMnMuU3x3ycYmtuHK3g9ZPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXELndv7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WDGakyAH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB141606A330
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB141606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXELndv7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WDGakyAH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQAZI3326950
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:34:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=; b=YXELndv7aUTG7vPt
	l5W3B7RFwogrD+pWWmwoD9CdJipZmUraszN6nYNhcwHtA7n6Nqor5B+41XCPcu8s
	Et/K/AWboClDqoZjvepDVr+Ig2y2Z1TkcKMMIuE7IV6+bI+R+yegrP8EGCEYt1uD
	pAG/9fedX1rS9uJkfTe/sDkOnTpPxTOXmE3O0Zc4sQTeYRHjEbYQBPdt1+C6nN8o
	YOqNfuSR0bVMP7SYAYaC4ZcTaROa1fFY90efmSXXhZ5Z8m0LwwNSRv9bpj3bfiqd
	NaUpxSE5/9h6SuPT2tVlm8SzhwQovjJaQRE9u0YbR/l1SyobdxhGbHE8hHwVbmnz
	YXcn1w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793jqvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:34:29 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3425098ae4bso10859150eec.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074469; x=1796679269; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=;
        b=WDGakyAH/x/4JyZIzOieuOuXlw7KfbmQPHQ/FGuFtHNMos17N+WrAVYnnF9zrPBLz8
         RgtT9Lq2sPlqldKz7zM79GbFenVYjmBN7vpI2dj05sZVf4uNo/HowbrwWdYbstQKPkmj
         GNV3rkUc5Q3VrsqEZJ4ZkdEV6G2/+fNUiySn8UdVcJxCheGGX7wyujx7479p+g4c+F/y
         XqgntXzH25XymP/2/WjK7pH2uPDfy3YbhYUxSPAX1HO/Grt42t4cWUAbgLSeiYYTGWD2
         S1ANl99PQoearEGkT2imdAvJPW86en9TRlkGbZWoUs3Al9qJAzc2OrT5GoBx3ZkBK2d9
         GnJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074469; x=1796679269;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=;
        b=f/yDaozUwfU4ZVUkEVHY8BFt6xDusqVSESFNrS4ERnXL+dY15gEpRhJPHBf/aEzsV4
         Hp/sezjvv7qk+c2K0roWLBbkAb809osf8MED961F3XmsG2J9HfKA45m9V50KLlzTfeKQ
         twrved3ABjW75OsDF3yPxV3DRy/hl1CAOJUtY/dfb8UgCLSIxQq+hTFWaywrNeOqdt2b
         zE3W9IUF7DWdhJJWhPPcB5zh3P9SgAgZt2p/bmF9Ud7EPCg55CoTtAZIBF5B4Cm5reCZ
         nFvePgZc9jRDvyAQgkXVHjRUHhsWSlCs6XNYWZ3QwfCP3fKi0QlyIYPNF8QE1mvvbzuZ
         WrQw==
X-Forwarded-Encrypted: i=1; AL+hErGHR6ZCMMT4Bt+1IXRrtqTpFzK8qEALPtCNHSZgHmLZrD+16JCbKfRtfNkNWrLFOS1O7OpTHEtvqI+H@vger.kernel.org
X-Gm-Message-State: APuU4Z+all2PSp5GrAFTlnMJad4aBBWq6oCRnGBUjDWAHS6h42anKXkJ
	BWK0HQefFKJ3rfTdaBg/PhHpSN31YeCzi0YYVQyZQ4nd6teMGwi6ztXI9WyKGJazLemGK7UAFUi
	7yyTNlQQ7Y7WV+Nsp4CBiRyipEPG+9LvL/u/a4k4y1yUpY/l66/OitfYSQTF85It6
X-Gm-Gg: AZFdTZdmd8GRnez/MI1DVKEjdvGuyGm8F4H8o0vC6fAmnjIQoTusJ7l5c/lKcaFJk8G
	blGzaDy0BUxWYo0LByf6LxXAWZ6OK0aUWPKOg9JvZxGslF0uqsa73244tBs8M3BbxhmExD5zI0Q
	KdTGWLwEly7BhsbmX4AxpVmxlSkm8yUm/PjkD0xckzr4jOcp1Td52/YsthBPL5xIZw2qsHWfFXS
	5oP0gmArgvbJkPipvt6nVyDJVpuRHoeIVMgcQMAvwRghrkBUV9GTs2ZRdcDwM0ZaS0SQgYckO/c
	P2HK9jke8q0XFbwKQKOUXw85BC2T08zKcVwuqZ+OLyiISA2YpEds6i9ivshQ4QkMEVOOhWuO+4Z
	co1ufmn3FFwZDyE2F97XavTw21WW88308jn9FjM82S5Nv8yRdSY53jibtXd0WfS/tJYf4XjoxCX
	g8heUFCnBvPQ==
X-Received: by 2002:a05:7301:fd07:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38570844f7cmr33255823eec.11.1796074468629;
        Mon, 30 Nov 2026 13:34:28 -0800 (PST)
X-Received: by 2002:a05:7301:fd07:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38570844f7cmr33255798eec.11.1796074468070;
        Mon, 30 Nov 2026 13:34:28 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:27 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:03:56 +0530
Subject: [PATCH v8 1/9] ASoC: dt-bindings: qcom: Add Shikra RX and VA macro
 codecs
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
Message-Id: <20261201-add_shikra_support-v8-1-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=2759;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=1wWU/fHvgrdslnFoPP/V15JOViW3cYARtHoBh8ReS+E=;
 b=Hs21QreZ1Ik8v41Byju3ba+eYdh95PTI0tpqhxip1ehUN2q1og+zhe6VZWXslvVzJghARex7s
 9XzvTRFPMOiBSh0TBZ/6Dy3qLdPA2bhj8d0LwsHUG5Ygq2IxKYTaBrt
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+XGNP2fWETHJ
 KqrD0v8Q4dMO1qxTSsC1ry38XUVSLZ5sdIV92AEvRlhwd0IIra+OF7ZVCpwxL43HTZTOn5pN4UV
 Ve2CFdsp5QFLIGLW3o16TFhxZ7ypO4E=
X-Proofpoint-ORIG-GUID: DVof_R7C17ONGycFDmx0CtqUDo79z5Zd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1vf+bjC5T/yg
 4uq0aYht5mMoBGAq/emQS5+Nb9RqAAf/ayRcbpk5Z/adG8lK+NuSdBRmmlsqOCNQqSebrwrU1cl
 PBfSwpD2ur5/2gX4+CHr8nyFUFkRdY81g6tMv0U0DrsPltjoPqOAbPORjTdJZyd9qqLPU2BpaED
 /7mroNz9jqCBEe39pxrxcpyaCgiZUf/CtsGsxGM1uf1j1UtWJMUBwAbhSm44egVaDwt51LyQE+3
 GFLg/GtfuoB8VeMWgq/koefGJeX61r6SCgUEdG2ZVvYtomWSqbCYKcwk4L8/2H7FIi13NnyVkDy
 kACA+YS/KlT1CKAGRNDVdJlQ8TQmGOHpMOfN3qXqlcHM1aQzD9A/Tz+XEPFe0JTaIUnv40tOlF2
 lDnfipYpM3cznhC02l0MueVscrcBh38xSnYnyhUjW7nCB0Ob5HpuM+qOmGocb7dRduoxOh4iEWT
 2G7pZ75rxf0FWh4FsNA==
X-Proofpoint-GUID: DVof_R7C17ONGycFDmx0CtqUDo79z5Zd
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0debe5 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=enWoqSm7ZukIuFDY9bkA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

Document compatibles for Qualcomm shikra rx and va macro codecs.
This SoC does not provide macro and dcodec clock so reflect that in
the bindings.

Shikra integrates LPASS codec version 4.0, which is not backwards
compatible with the already described compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../devicetree/bindings/sound/qcom,lpass-rx-macro.yaml  | 16 ++++++++++++++++
 .../devicetree/bindings/sound/qcom,lpass-va-macro.yaml  | 17 +++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 5e1940fc3e9f..4dd3e4be8051 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -14,6 +14,7 @@ properties:
     oneOf:
       - enum:
           - qcom,sc7280-lpass-rx-macro
+          - qcom,shikra-lpass-rx-macro
           - qcom,sm6115-lpass-rx-macro
           - qcom,sm8250-lpass-rx-macro
           - qcom,sm8450-lpass-rx-macro
@@ -143,6 +144,21 @@ allOf:
             - const: dcodec
             - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          enum:
+            - qcom,shikra-lpass-rx-macro
+    then:
+      properties:
+        clocks:
+          maxItems: 3
+        clock-names:
+          items:
+            - const: mclk
+            - const: npl
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index a5466e61b0b1..eeefe2171c57 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -14,6 +14,7 @@ properties:
     oneOf:
       - enum:
           - qcom,sc7280-lpass-va-macro
+          - qcom,shikra-lpass-va-macro
           - qcom,sm6115-lpass-va-macro
           - qcom,sm8250-lpass-va-macro
           - qcom,sm8450-lpass-va-macro
@@ -171,6 +172,22 @@ allOf:
             - const: macro
             - const: dcodec
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,shikra-lpass-va-macro
+    then:
+      properties:
+        clocks:
+          minItems: 2
+          maxItems: 2
+        clock-names:
+          items:
+            - const: mclk
+            - const: npl
+
 unevaluatedProperties: false
 
 examples:

-- 
2.34.1

