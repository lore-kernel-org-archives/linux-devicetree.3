Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363457;
	b=nNfJoN39S6lXypIzMYOmONryJ9tqHYzX8aPvw1hqDIJlBuhKjGw1FDo8P6RDVMxKaPko
	 1NF8n5EqL6845JOEbmpq3CT438/vkMu9jJCpsvak7HnmfAgzJoWY2uTIp+2Xmq3kRgIpI
	 q7dfJkxx38ptSoDzAk1TXLDFC3f0UAWPWt9KHa2+KnCBfTQ13ay/a8vjJY4EVW3kU5ScO
	 V79GCtc3QXABQRXJY+VXM7CQIXP+DSY4z6J0GMO6VOqjIYIotI6k2ocMxNTUj7DWWjJkj
	 U0WMsOFFU03eL6aV0lYoPkeODR0A8ZwkWD1zfmtsRay6CKbJK47Y3Q16ljmYpmzKpbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TNVldNvcK86rS+lcFjGZ1W5fkUahHqfSsBHFqoiI+wk=;
	b=F9tQBZHAjXdd2HQkF6f/hyKs79wdoX4fBGjGL2uhd4WjbuzWIle29IKYW6BKanilipah
	 B2WXi6IeNCiwcKqAQwOMatW4Lj3Ht9x35iFp5ijKidu0OZgKFvmT+MZGY7VprEpQAugSy
	 05+nIj/I0y6tMYj4P1zB4ao+i66k8ULCkpIKhyOjlBUAtRQ/WZLnPmzmzcwQVCnbLTp1J
	 LLesmF7DSyFWgrmkxGWlS26Phr2nMfxcRUvePeBoLwk0CbHCLuYD10QOYAM3BZzHf5vlJ
	 EYdn3f20U9z6Y/DDslibPSXO5hFkBTJWpLMM0sLEePypL/bluHPDaV1AZV/jol4v4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pvyU4o1r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BF+7kWC0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E66606A335
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 05:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E66606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pvyU4o1r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BF+7kWC0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45IRXr1541399
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 05:50:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TNVldNvcK86rS+lcFjGZ1W5fkUahHqfSsBHFqoiI+wk=; b=pvyU4o1rRHzW+S+7
	ANAqHH+YSbkl70Er1bNQv449GV98shfCFVzTchG4dRS3O25DxyJFDmiI6ZG3n1Hi
	TFqksmbStffjKOvxscDNqM17FHWVJZrfk/yQG4aR4lhixX/fmvHvWQY9dK4yxv3x
	NKD7GJQOuI8VjV1wukgALA7aoJj6KLiQ02gYoHHpGhz6mzOdxa1s6HVQS46MizvS
	REuaxKTfSDGRZYB4ROAOfU4E90HICTSAc8RR4hOdDhPIRXQ7DRw9SZzcqCvA8pZE
	E/YZs5h0cMU4hhnCbzms4BU3P/8Nwyomiw/If1yUmlBwSnGZw8d/DgNlB6f4Ju6r
	GRvZzQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ng3md-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:50:55 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso521587a91.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 21:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363455; x=1796968255; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNVldNvcK86rS+lcFjGZ1W5fkUahHqfSsBHFqoiI+wk=;
        b=BF+7kWC0eeEAb9pKGMIlydbWm8JLRymL4X6ggTpmyeAPMhvNSUsLefLB8mlQ3ejUSA
         NV1NAHbmhEQN5B69X7tP63jXQUQjQCw+yRgLzNtdSSlAsb/hYbWVA8pIDPJYv2i5aZbC
         p9sJZYE1NfaWh0XasxTxZSkXQjTgn7hvf0SmCW4zreN71C6hxsETnXNonDuSm6hyHH7I
         vBg3cqgzs+FWjuKQxIw8kt1uhZ1JA7uPdsmUJ/mucqXFH13o9Brn6ollPk6sFei2fMfi
         ifdMD3SyXoex8gStizRFZmlxlMs5eMPZACYoKHhktBCcUzyXHmKyOBkhnsXCkCFDRnoo
         qMRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363455; x=1796968255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNVldNvcK86rS+lcFjGZ1W5fkUahHqfSsBHFqoiI+wk=;
        b=uU/A6B0NjZLpE7OgXIs3aI+3ZpR+QHj+V8anOfKn+qAI396Zg6AeNoSZ8xjQQ3BwXF
         RviMN+8hKKek6dH8fpDjVRxfWIdFwXagBj/bFGRAlftwWqQqZNtUg9mN7BP4S5WOLlXV
         5OFdw+k0ZDcarUI71ZQaU23HuiHEbmx4qsXxQKiClRce69Nyuj1vWP/lbp0ttlbRM+e6
         lqHjUDdVLy28qf4hLvG8sguIB46ptbm9S5cH7LxZp3TDiKbLTFoypJCZZMLcoLLAWlv+
         oCzaWlAS7DbYqOSAPbBhFlzHVql/2xRd0N/zqQRQ1yA8x8/VGN7Pl5SRe0EVH+Hs1NQK
         hbOg==
X-Forwarded-Encrypted: i=1; AL+hErHIG6qqHvVIwVnLiE6STo9NlsIIBxrFWyAtdBgHJZMC53nym1CTFxehBOQM9tl4oqFHG1bEpn9gpPL0@vger.kernel.org
X-Gm-Message-State: APuU4Z9Dew1u7DHuDV5iYk66E/NaM4onobPWTwEXS9u9+NSC1rK5Da/S
	tmZpqLmCxu+fanO1At9/IVUJnLVzKNh7Tm1Cw5gsXwuMzD28fk6pqh2kg7v1i3iK0P1ErRhbVWv
	jwEjDmyyyfpXoJE6aWDrbfNU6AdlDnuc0F4lw0i4W1dxXxuvs9a3YdmP+cloO5HKI
X-Gm-Gg: AZFdTZf6HrUVsndpHwXIRfsjO2r+8E0z/fe9eLlx3V5BJWJD2qHM2W6ak/7Qliy4mer
	sL2zUsw73OXPT+8NABAQ7m23p54ApLcfMwHmcmZex9Kw6THgOP+bhAcJTUsKWJwrTnsVgmUbUYY
	sUsKlYMNUszZ1Oxs0GuhBKraalz4VzRdOZ7aCnZG/wc7HI3vbXpqOxLWxD+bGyveMGfT1W/W2Q+
	IbBs7LMXfxK6xmbZdkRt1057wxcMA3kZ4jyJFVi8xSHy/eroKopsxfwewDcaFWqvvvoln1wPHE8
	a2zcsOODzl6KzV6gijp2z467AC1hRHRVibCqN5uwAW8yKFBPiICz5u9Jo9YHmkgUPugkjf48r9J
	ERYvPJQUEFjD7PUBOtJxHfiaFXGmXurmPp9YRpC7UkcOBsNt4OPg6jRF0eF1xEicLaelh
X-Received: by 2002:a17:90b:5688:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b5e061c059mr842333a91.10.1796363454919;
        Thu, 03 Dec 2026 21:50:54 -0800 (PST)
X-Received: by 2002:a17:90b:5688:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b5e061c059mr842305a91.10.1796363454325;
        Thu, 03 Dec 2026 21:50:54 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.50.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:54 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:04 +0530
Subject: [PATCH v6 3/8] dt-bindings: mfd: pm8008: Add mode constants for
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
Message-Id: <20261204-pm8010_i2c_support-v6-3-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=2975;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=k0dAzlc1xO1DIvtQa9QwSP3IAqPb6/PUW7sWWTZ2C9g=;
 b=3qTCf4L2XHt1fy8T0NoqPqNzGNRDfHzstzMYQbCwukNihtSvuwnPYbYI9DXl//svxE09Lsurk
 mDloMa1cbRaAi02puO9teOhFEgXfnyQCtfIZ0h/CpWOGVoY9Ko61MUR
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-ORIG-GUID: atzVDKov4V_vT8ZYlIxUqwyYgMRS3sFE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX0tYd2qzvjZm6
 kLTyzuGKw0fbUcSLslScZH8heQytC7WAIphqGXj19d5u4HZG/BIVTzj/5zRj93QUYK3KubjoHnL
 IoQ8XC47Moe9RU2J0dOzhBkP66F79yI=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b1254bf cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=b4tvTeB4hZa7ZnYZCL8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX81zka3SgSNq7
 9etgDpNnO8LKg7YxXfoBy7aUdzqxGpU/R5g1AuEYhVC/xWkKfoSbAznxPCiJCmrJXXxKrt1QSNg
 qg4phroGnEeseSgXGT4LCvUsiLw4GXjtKxybRfmNC66Yqv2iPt9yQax9oG3RBGrSsVctRIp27jS
 4HJnjq0AHPho39bBNgc6NkUGIjNQ0ZGdrkcNQwZh2zy600BPggp8jjJ68FYbhav2GUE3UlRfBQw
 AgcyZz0dhRzVE5AE8qcGleS0KM/ZfptoRquncEohjtaLYXO9z8FMx9sjz904rJmwanmlFJHRBjy
 VK5WAShgxulR4OKdw5nxQOxzqBusTKepIfJVxvHDfvPbm6Jl+zjcQ7Y8TJF+5DlJF7G0IHor+t1
 21ik0sOwmTj3fL01ObJqzQ6OCtqn8zQ0Red9IqUgVP/9OsrvwGF7QkSjwvSx2Ad5aMFMFIEqKJC
 CbHGvWzD4UDMaA8QvSw==
X-Proofpoint-GUID: atzVDKov4V_vT8ZYlIxUqwyYgMRS3sFE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

Add macros for the raw mode values to be used by the PM8010
regulator-allowed-modes and regulator-initial-mode device tree
properties.

Also constrain the regulator-allowed-modes and regulator-initial-mode
properties in the qcom,pm8008 binding to the values of these new macros.
Mode voting is supported in HW only for LDO1 and LDO2 of PM8010, so add
constraints to reflect this too.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 .../devicetree/bindings/mfd/qcom,pm8008.yaml       | 33 +++++++++++++++++++++-
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  | 19 +++++++++++++
 2 files changed, 51 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 2701aa755f31..64d4e26d16fa 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -82,11 +82,42 @@ properties:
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
+            items:
+              enum: [ 0, 1 ]
+          regulator-initial-mode:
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
 required:
   - compatible
   - reg
diff --git a/include/dt-bindings/regulator/qcom,pm8008-regulator.h b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
new file mode 100644
index 000000000000..26d5d5c427c9
--- /dev/null
+++ b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries. */
+
+#ifndef __QCOM_PM8008_REGULATOR_H
+#define __QCOM_PM8008_REGULATOR_H
+
+/*
+ * These constants may be used to specify modes for PM8010 regulator device
+ * tree properties.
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

