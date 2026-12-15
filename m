Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345520;
	b=KctepTgNCqf40x2DQ5/QJUVwUJIXA1ZmrcazqCa9Dr2+l8g3G94R11K4ETtngPRc7rBZ
	 QO6rHvlq4sJ5QBv09jfaNgpFEyuyQ0zRY+alhd5KkeHpizyBsmXRl7Ur3f5dQ3TwRyqY/
	 RfXRjK2WSrNcEXEkQ4bgNH1G3nzPsgCgVC20Vvp3OarPziV4kjKwjegY2QmycawVKaKEE
	 uWgXjO6+Vf0nnp6IQzhiLEpwbATaIZpCoJP1+ffd7hoHRE9KH4nO8HMTUVZyOl50c/K7B
	 HLEF3AZUqd4a/RHmcn6z8Jpvkzez3OaPntvHe+60tp8CGh2fthKQdhGMJVBCWT+UQ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345520;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t4zQnbSwm4r25EEVDxpCUFR6O/ffpd6w/DNX8qYoNtA=;
	b=BXQCNWIvuP29UwuhyamIkBRNJLkETDGZWAg4qP7AqfpL/rBseAZtFi2pOximZmx9jJiA
	 S4o0ss16QMQX62w8xOyHSPloFhXy0qED1sFNrDkHBP27zQnv/03NuwhrX3fQLZTUxDu6m
	 zvjrPH0/OLFPEiRLnvqXPBkR/QzEjVfmCu0VAe4RBhWplUK7Rq5sRMgQGxiytMJwDVVVL
	 x2buESuGe01MRA/pji+FWsSAlOYBSqE4/F4nZH76HmkIjlpYOHSWGoBTsaNERthCIYFZM
	 cmPWbRJQQTrGmKImvkSuJstlk0uQFbg4F3l3a0EK3qV6lUp7kRUUE6/G5CnIvFyxSEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V6it8Ul0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KG6vEtXa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D802606A33C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D802606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V6it8Ul0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KG6vEtXa
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DRw2602885
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:38:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t4zQnbSwm4r25EEVDxpCUFR6O/ffpd6w/DNX8qYoNtA=; b=V6it8Ul0VNjPtSqG
	Fh0cv9m0BpX4fy1WYjzeVLYYtOAywWvtAkqAbirXBwzfXmrY0jMuZ5gwY3IeZrNS
	zfpkDibF833nJDCi/K6823zfG032CBYXbMNaZn/PP8n4FPtnSRJqOJFNmKrcUaaA
	EfqUNX/AkF/XnQqdtJLK99yOcVBkoRcUvNRi0E55vU0jE3qrmWa5L7cOXcd6/hZZ
	9iktjfDX33KBFBaS/joy3AaJdAiSXxSAR9U1e+DmXFwbRm5us3+4N0FSzlD+V60O
	DvR882qht2JjSgAwy0H77D4JCmycDiRmkkNsdyoQdM66LNDhndp/vGTt2gW3Hyr0
	oGWrKA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma21uh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:38:35 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1023187a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345514; x=1797950314; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4zQnbSwm4r25EEVDxpCUFR6O/ffpd6w/DNX8qYoNtA=;
        b=KG6vEtXapML5Y68yQnsa3zjyCBS05ust6JlMu+SRM906wJxg9+2YtEzU59MEtTLTsV
         t0tGvDzxyIC1fP4K/WNsDVx66nrJpQQASYQ8J4ytUQK2LsuetIqI4SnvaQ5mTw/XCGrq
         519vyRFsmhgIRUFMpZ/tFLOVPdvmse6CGI4YZmugPl+OgVBmNw8V+6Z4XjuUBPSpRMY7
         ckDABANn7sK8y4KltZN04xqm/WxzMXZP5DLmkPc980eGVl8DvQoo9NbFotnm/4R7KTqL
         lEqa6q+LUE5Ud46xo0ou0+1m7S0w2nOtQAAFVRUoTub6fGAGAtqwqnO38hwcyR6Zh/lZ
         BDcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345514; x=1797950314;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t4zQnbSwm4r25EEVDxpCUFR6O/ffpd6w/DNX8qYoNtA=;
        b=tibx/wOkbBgDewBaZpjXsNgcN/CT0hoz89MPjWk3r/cjtwH5uqAPQd8joNrxQ7lU5f
         +tk7GpE8p7gUmsnDLTNvUPJ8UV+jWIA/vfTL3eB9eJr3Dn3I0sgSs/uGH28twxwkDOnI
         2q4tTn6rs7BtyBDtR2hobrQKXswc/x1vxn6+nPRY1ihj47OXLimsq3Utodh1kU9D6Gp9
         NKT5vVseUOrqq3AMRTWChkoDUMtrviHLTyU9GDptXGHjW4jigmfFirXVeAH2TSDJ1DZk
         14EFu0kjybUhFNDE41LctKQFvZ0qrJ5vCt1CEmK+/rzeyoH2vNR2jv0Vz+gnYhDQq5jV
         9eOw==
X-Forwarded-Encrypted: i=1; AL+hErEsidwIwT+j/xDcXROQmuF3bT5ED7pp2Zpt232z6NeXbsfYVPJzv4RqxOocXQunWwq7vh2lUu/ze+Bv@vger.kernel.org
X-Gm-Message-State: AB4q+uHfits02aHVXzXNRVpHs1akc7aigOETPpoxIlh+/chTlCxbl4cT
	snDmBY89FR+Uqw/X9OtzZdUErXWcpnpWfbRmjx9bdY77OjAcrf42HFqF8k1D0MTjituwFaPCg4A
	XpS2eg3t4ZiHawDXS7XhQlK6xLxiLCID8IR4Go0tudV3ZHoNS5mtF7YTRcUs8MQ96
X-Gm-Gg: AZFdTZeE2Foy88WezvH8wtVQY3jID+QwsuYSq3mjFJzVtqaO7tOl9grDUVaPRLzOfyN
	+RWbSRfHhpLA3XDAdS+xgA3LkuzcTGJGQxpYL43dwhx4VR4P6eaAaZp35aFQdYd+1SI0uakYinU
	I8I24ARQNIVLGdHm+CxduoRTMm5nbJaGeDcJwvnsllyX3tG4lftM5gDQpGoDyyEZ+leTMoFjIqK
	lAs6roDYBl5LeE/ErFCQMdxU3TFep+zbkxfdxwPLTbfUOq1YdLyG0CJfSSNb1ctkBIBC0l+P7V2
	ihomBYPlYJObd32tdsJukBoK/OqtVyYD9xDk8b0/UI+qOwmKkVHpbzSFVBGQN+1WEde5mKw7fMu
	JODVA45QAjtRhFvHrgRMU/MVycxw1bBvXQ6nDoc8o9S39sAp/tNT/ujlDZA2Rs9VrwemW7Z87uM
	5BItVHIUTroXrJ3A==
X-Received: by 2002:a17:90a:dfce:b0:3b5:4162:368e with SMTP id 98e67ed59e1d1-3b8e9fd4728mr7162423a91.25.1797345514146;
        Tue, 15 Dec 2026 06:38:34 -0800 (PST)
X-Received: by 2002:a17:90a:dfce:b0:3b5:4162:368e with SMTP id 98e67ed59e1d1-3b8e9fd4728mr7162397a91.25.1797345513657;
        Tue, 15 Dec 2026 06:38:33 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:33 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:54 +0530
Subject: [PATCH v8 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261215-pm8010_i2c_support-v8-6-bcc15d4e5c75@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=2216;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=szi9mQHufVfTSqLkFkJICfOR+87zYADLWYRQddi7Kqw=;
 b=01RdCLvWLOE/QLNnwENe2tDlBM29Ua7o5DSYVv3udbKeA+g7NwOPStR6ElHF0Uzf5IJC78/t4
 fuEeNbC0emWBZEhBVJOe3mn/it5Y8ZHgtUV4oIorXRAVpKTDSHAgfLI
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2150eb cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=4cxIWt7mJY01c5oq_VAA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX5oJfHEQQXOvO
 5Er0ak/H2jCfqB1+ddo6sVencWTUQgegQdYuZ/TpLjxLUn6I2avoQUIzUlWtEWsI12kOhfmSCGe
 4JBh3g1pcdqhocPUGjXxIa1t6UnSqi4jcPbAb1Ey1wp94ZKqHLbdv5u6yq/K5tTSAiQIBW7uLPx
 k8pwyYPOQ0a1VgehQ6YlJWGpPmrxa5mnlEICY/LRoLBhT3xZY5yGy84I2hPh3+XgXrAdXhm7byv
 +BSV4GZK5BvMztukWZdK7GxtRNNua6NBs1STATaPyLVw219XbITmoTb6HaENxg0+cc8bEsfPJV9
 vYTfhNe4O9ECUtBBZU3BB85ycvwe8jWssF0kvAT2gf5BMLCUeLDLrzny2HI/ud5LFo0wdR0plAF
 n4Y+rmPj9LRV/kPsk+IQ3Wah0pnn8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX9ZBzwX3vGp0Z
 RGoh5KJn97R2tGGf7aVX6i/PlWHLeGn4bZJ9RN0OOOwz98U+ZRKRV76NwQDYeTBUBqw6kPn9HsQ
 9nrUaN78QgJCavm2J4EnPRvq2zDFUrk=
X-Proofpoint-GUID: VHkF2Uj69HTRFXEbgwul1Jfc2OM_SgZB
X-Proofpoint-ORIG-GUID: VHkF2Uj69HTRFXEbgwul1Jfc2OM_SgZB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 adultscore=0 bulkscore=0
 spamscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150058

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

Use an allOf: if/then/else to keep interrupt-controller and the
interrupt-cells count tied together while allowing interrupts to be
described with either the 'interrupts' or 'interrupts-extended'
property, matching the existing in-tree qcom,pm8008 users.

Also disallow #interrupt-cells in the else branch, alongside
interrupts, so that a node omitting interrupt-controller cannot still
declare #interrupt-cells and pass dtbs_check.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 .../devicetree/bindings/mfd/qcom,pm8008.yaml          | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 19db1cec4621..e409cd7e7bfb 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -122,8 +121,6 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
 allOf:
@@ -141,6 +138,22 @@ allOf:
                 regulator-allowed-modes: false
                 regulator-initial-mode: false
 
+  - if:
+      required:
+        - interrupt-controller
+    then:
+      required:
+        - "#interrupt-cells"
+      oneOf:
+        - required:
+            - interrupts
+        - required:
+            - interrupts-extended
+    else:
+      properties:
+        interrupts: false
+        "#interrupt-cells": false
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

