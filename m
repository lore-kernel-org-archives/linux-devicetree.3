Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594270;
	b=26/2judJbnvxkDjZvXqYXW1BKo3aA56rSDDzJD4AUySzbdKJbLP0bvQ5l+sYMHPMzIv7
	 f4CBvARQeZ/JvPdMWJUcnRgkOt3qdSgJsLQlKYl6yU6vWAaPhv1S8xjhelNkboWA/tyzU
	 +Xhl0rN+bITYEcARhXTU99wrOLgmSEq3WY4W7YlHs58Iw05cAjZ0Emmi0cecoLVdprA0f
	 nC/44rrrSM4BUD4nWabjSB4aRU4fjoBej73ds0W4Jcqtxlt0QuOYEBxjT5uYgWkS2F7wn
	 bT3XeUk/SMIf7nTNaNusdNaOBVwRgraPqm9e5ZCnGwojvpkmfmkGeFyx4jjOerWfKdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
	b=pydeKZDw7t3q2q8UegI3ReL9H4Uj38BrVs+/Qwka7kj9ziufVGqLEPzjzfIsDJIQQhHT
	 Rke4cVInvhN9dncEO7Sn94ypwiY3jxy9ttV0u4tJMNyK8hOh7zX/LMdgXiCmw/9zNr30J
	 z+1H4c6xMXU6JBiAB7LWJiwFUa2LrwRNpCUn9Wd9ulZfqYX2pwP5w1+vJTP6/shjr+jaJ
	 CXgHCeWQ3aDHb4k0b65z+wBiI3vRLj49s2VmbH1KyohC9tLVNBvmBxGFeTWmADBSzWach
	 umFfk7XbauSGNHnew42nmy/gNyfqw5uNYZparkMuUpo2Cu2TzBEVgvXEQu4PerMXOkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+Cu58HH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EGYCV2ky;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF5B606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF5B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+Cu58HH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EGYCV2ky
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkYo471424
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:44:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=; b=S+Cu58HH6CTrwGw+
	Kjg+caYTaJ3M6FCmkehhHgyJflGX++SFhj8TOJ+u/iltVAJ3MrpUwUVJud9UxodJ
	9sSnwWb1HnlG/yjzxd3h7p6KwwvKebcygc/rRPQgvHHmMy1fCiJBC332eQ7e0Frh
	k5eDensAjT4EAKRhSAu4bYAMOS6HFl84FfIc49ohFPhnRndgH2YXxnsMpimLmhpd
	yN1K4Lku4n9tOIyPXmdkDRb0yDnH+OINEXBsOYZrrtyZQwgsW3w/SgkytrucRSGW
	Bztv1CnzjxtSbxw1pkxnVDHwJFI9oi2g79R9kMMFmu93xFKj0/rO6i8VZd/LbDSj
	6p2eJw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9r98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:44:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1826167a91.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594268; x=1798199068; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
        b=EGYCV2ky9bZVV29RkH1kDSGwwowYYGQivhNHnlgDlndEGZ3p57hevCF0NYscKoTcAP
         +R9hrtOcnTLC1xyBy4DSSJty8/E4nlJgBbDZkwN0f4bEA/zXFVjwkLVLWKQk3Cvh+gI0
         9hqZQff2OA7ah3RMf9ILntAUtbJhGNtICDgLHH8nOHJ+DW6XFkQJ1/u1OlF58m6M/kse
         usQJCuih8gDcjw6Bejtf5Z2JyznlveSMSRrK/UJJ7asUX5Z8G/48vwwgoW0htdNKEzgo
         k4rIzKQRDtibQHDxZJdZT3P+sIqAo3A1q40hQh50jIoyDT/yXffT65IKrBz5P7OgysZx
         FGhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594268; x=1798199068;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
        b=yzPAJidwKF7mVWWcrAVDmmfVIJHMuP11kYY1GtMOGj5xDs7lQxiCBubhgK21oPKhkv
         EuIvPOuDlp6Y4zTIcp8fI7QFo6eUMoCMToYFS4bM7JKuuXZRHuNY3V8Imz83nvTZqR54
         LoRUYnqmN10CWzehoFME//rGBsFKjsCGDfdU5wBU/LDbKDyatu4SuVuwn4PCqiVz1s41
         oqrjok+lfRywjGa1SjkgCOFqcD3K47EB5kf4bRauqZeKWS4TsjAGu3KIW1oMSDiiIo2l
         1JZsTh5fVKfi836ykvZAXu5FTuQiXKyeTEEK+JRD5jT1sCmCGZ9rJpuhy4ZmAVTkXmjw
         Jr4Q==
X-Forwarded-Encrypted: i=1; AL+hErHjTQYWDvzArCIHHW1IZi9RhRwfKROJKCpdP2gQ9W9AnTaNNUhwl9xb7riMSl2Uc/QqKlM/ALt3Z5oT@vger.kernel.org
X-Gm-Message-State: AB4q+uEpvyrt6qxnMH1qQ7x4332dd3O9uZcD1pumIxkKK+CJmV6TCoU3
	T3xcEeDa6v/tkqQV3ODhsGy9mgii0G7DF6tpyU1GFfzf+ooDgXD38ZYIHJcKKXjRb8IiGy3l+EG
	e6mivcaTiKMQl4emJd1ifjWJC+4LcUczUS7puj2QgpFj3y7WAESLYwiDynTfR6+Nz
X-Gm-Gg: AZFdTZcpGpxM2OnTTMjLIwDG3gDtbkRKsYcusKpjkPTc3VC31ZbcQTFt9Q4AyFyJbT1
	mtDhueNlUrT0fIkmORR2h93HXkjRhgQTNR7s36IoloqwwYJWdUGh5diz5iP3tgcpkyE0Mrs4l82
	MDEwqxo6J5kyfe+/nMGy83GOO5xO9HwDEz2dLbU/BBtdSXTf8xpTOR7qr6aT43VyP8SqV+hjsnt
	GIZIVa4N2gOAj59O838ZNNZKr2sQYdXVLr74WK1BuNM6LNOjEX3Ygn2GJRBT7JZFStemrOEEhxB
	9iAcslLLzXnsT16kT5UwIxJaUqbejGmWzSZa8R09YF1umok01Y8PD7Y3M67e0V7vSEVw8j5TKly
	GBsNVfCJ4wiM8A2NKnPZtTB5yWOkTVRubbFPRY2YxSX5xK+0Xvf2qt8TFmUhVxijoNOu/RtoMPJ
	bhwfu+BWQKT51hXg==
X-Received: by 2002:a17:90b:52cf:b0:3a8:32f2:f4a5 with SMTP id 98e67ed59e1d1-3b9701e9296mr3602150a91.53.1797594268153;
        Fri, 18 Dec 2026 03:44:28 -0800 (PST)
X-Received: by 2002:a17:90b:52cf:b0:3a8:32f2:f4a5 with SMTP id 98e67ed59e1d1-3b9701e9296mr3602109a91.53.1797594267407;
        Fri, 18 Dec 2026 03:44:27 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:27 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:02 +0530
Subject: [PATCH v9 3/7] dt-bindings: mfd: pm8008: Add mode constants for
 PM8010 regulators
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
Message-Id: <20261218-pm8010_i2c_support-v9-3-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=4084;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=cj4EG01bn4sNWXVaJicoyNGdMjeFyFQnS7lnqL2iqWU=;
 b=aKHAxQlk2YBDpjBiugExo75H7NM89wyASq7scYHx96zPi6VSmfOVb/qZg7EKj9TU+x1SgfbCE
 xuyojBLOhTOBVe/9bUBNM26OVLlc6vvK/Jm58dxSd64jUdxP0h2NgEi
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX9757suXwbCsb
 jT/dncUBXwUbgDNoBTlLwR5bj7j/s0UFhh479sOJJtd2kh5fdKQ3jwuAQ952F7/b5l0mo6RNlSk
 dsp0wVz0xqIq+1Bj3GCHiCOhFWLyW7g=
X-Proofpoint-GUID: WKIUSwnnHyXSLIkabJ1_kBRBre2hHp6V
X-Proofpoint-ORIG-GUID: WKIUSwnnHyXSLIkabJ1_kBRBre2hHp6V
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251c9c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=yNR6ONQkNle-ALBSLl0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX08NYYLyAT/xF
 0BaYhVOr/1FXrZzX2b9iLzVbqoPHqQEthV+AGU99WKWBia3+oWx0hEgkSOjLfnRWK4RtBctGD3F
 sLrbkJVe3SKUh0QV1n33u3LdSlYh0xcAk7iuWC+rZ4/pkNNnFPlk3DAR02g/RAoWX27fsh6PXi+
 v3au3YcF1N25HHW/LvGIfbsVA+L2D01ztslNhgVPhZXdalT24rgHgA8M2QiQjhB5v/KEvn3YCRZ
 YgX9LbcNRWrrbTMDB7rsBBbn8CexymJgxRksWviVMljH/3xWmlPAsGtnY6L1lWTDSJDD8RYeiWQ
 CUwRlJbNRU6Eygoj7Ila8Nj4fsPZCEfUbo/FugBlG7bCApc6daPSd3KnJxORKhxTRcPfJt4xZpg
 KAb6Rt+f7weBVsyvB32QfFj4m60ynzQldwgqBWoLL9zVAGCMzufQ9XwBWoEJ9UbhBkW7k4xUH05
 DCsuv1abwYkwTW1I7QA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

Add macros for the raw mode values to be used by the PM8010
regulator-allowed-modes and regulator-initial-mode device tree
properties. Document the values in the binding and note that they
apply only to the I2C-connected PM8010 (qcom,pm8010-i2c), since
qcom,pm8010-rpmh-regulators uses a different set of mode constants.

Also constrain the regulator-allowed-modes and regulator-initial-mode
properties in the qcom,pm8008 binding to the values of these new macros.
Mode voting is supported in HW only for LDO1 and LDO2 of PM8010, so add
constraints to reflect this too.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/mfd/qcom,pm8008.yaml       | 40 +++++++++++++++++++++-
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  | 22 ++++++++++++
 2 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 2701aa755f31..19db1cec4621 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -82,9 +82,32 @@ properties:
     type: object
     additionalProperties: false
     patternProperties:
-      "^ldo[1-7]$":
+      "^ldo[1-2]$":
         type: object
         $ref: /schemas/regulator/regulator.yaml#
+
+        properties:
+          regulator-allowed-modes:
+            description:
+              Values are defined in
+              include/dt-bindings/regulator/qcom,pm8008-regulator.h. 0
+              selects PM8010_REGULATOR_MODE_LPM (low power mode) and 1
+              selects PM8010_REGULATOR_MODE_NPM (normal power mode).
+            items:
+              enum: [ 0, 1 ]
+          regulator-initial-mode:
+            description:
+              See regulator-allowed-modes above for the meaning of 0 and 1.
+            enum: [ 0, 1 ]
+        unevaluatedProperties: false
+
+      "^ldo[3-7]$":
+        type: object
+        $ref: /schemas/regulator/regulator.yaml#
+
+        properties:
+          regulator-allowed-modes: false
+          regulator-initial-mode: false
         unevaluatedProperties: false
 
 required:
@@ -103,6 +126,21 @@ required:
   - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,pm8008
+    then:
+      properties:
+        regulators:
+          patternProperties:
+            "^ldo[1-2]$":
+              properties:
+                regulator-allowed-modes: false
+                regulator-initial-mode: false
+
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/regulator/qcom,pm8008-regulator.h b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
new file mode 100644
index 000000000000..4b4b41c2a78a
--- /dev/null
+++ b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries. */
+
+#ifndef __QCOM_PM8008_REGULATOR_H
+#define __QCOM_PM8008_REGULATOR_H
+
+/*
+ * These constants may be used to specify modes for the regulator-allowed-modes
+ * and regulator-initial-mode device tree properties of LDO1 and LDO2 on the
+ * I2C-connected PM8010 (compatible = "qcom,pm8010-i2c"). They do not apply to
+ * qcom,pm8010-rpmh-regulators, which uses the RPMH_REGULATOR_MODE_* constants
+ * from include/dt-bindings/regulator/qcom,rpmh-regulator.h instead.
+ *
+ * PM8010_REGULATOR_MODE_LPM: Low power mode in which a small load current
+ *				is allowed.
+ * PM8010_REGULATOR_MODE_NPM: Normal power mode in which the full rated
+ *				current of the LDO is allowed.
+ */
+#define PM8010_REGULATOR_MODE_LPM		0
+#define PM8010_REGULATOR_MODE_NPM		1
+
+#endif

-- 
2.43.0

