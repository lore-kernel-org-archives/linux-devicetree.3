Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876267;
	b=EVLlh8Rfv8sjtXtM//ePBxd7JalO9aSYO46JoTVjvLU2Whi35kzxc0xh9f9HHrPsc3zx
	 MVNMx0lQ/tqhvgKTsxD4rd0CSB2nAcyN/JCg9kADlZr0Q990W25ePk1skRpj73j0UTCw4
	 gxKVHZzxHaKxj80Wc6rzBikz269/HFXiEtWRLHPtGmr0RJj+dkQiru7sNJWdGiO5uOVY0
	 UsSJfD3Haf5KSFpmhZqgoNh1H8Rn1A5+LscdeI+E4k4ao3QhJtzmeoPZppyBHm1Q36FiM
	 9jXHGIi2WS5lDQPGfI8fG4Oof3YqXSnWzixqnOg/IFbs/Ss0QSQkrFJj1O8NFNi6Uag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876267;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=or4Mwh4c4yR7LOmQAVvz2qZze5EAO3lHIGE6p/MNKwQ=;
	b=pjUcNhbXzsnweAb3zRc5M6DU8mljk2+lITxhRmh5Z0hNlrQBL7pI/axO9Rritln/JbAa
	 M0hqYjlDQFbO6Kl3AfuG0vhCUG3axEnZk/7B/D6uW/9uilV8yzM/lpyXhxP3wXAj8539Q
	 w9gEcO9n5RrOUilxbODCfWmOksLKG+0sR2AUOlS+Y8zrh7zCrF18GpIieiyFCBe1tzDXK
	 56Fo0tYa4JyQulwlvVTE2uZoP9pjKNNYaxaIl8FNHS08Y0SCIsKA+sJV9wr4TU5JeRF63
	 efJoGifpuY2Ko27+Sm1wH+wSXvs4qaqxdxSGJGfPYejS4icRvXbRyfhWv0oJouFmwmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b3jSUg/7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AwPT/eAJ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4CF606A64A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4CF606A64A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3jSUg/7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AwPT/eAJ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQJkL1817441
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:04:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	or4Mwh4c4yR7LOmQAVvz2qZze5EAO3lHIGE6p/MNKwQ=; b=b3jSUg/7zIMTEpgw
	LJS9BVQcaTujqFHwW+ZUWkCIjGsRs61g/6M6uRY52k35vGi8RQYmbBB3kWSYdl5u
	lN7DC9KjOt1A5i2C/9qDZ/TR+wDGZzfIKZXVi+tlv9oMVLs9YQSChmC1OT7P/4Bz
	60PQ28pVl3OgtOhpdHVI2mwKvm4Vq1Cux0KMsvb5MuurTxe5YarMF1U9mmyVDZEe
	F1o7jhrFDaCVLoUCG9GMrYkYU9KuFpjdgErny2ezLa5+l4Ju/gbQsj5qcY70/Hl7
	g+Upy8OeWR05uvEwTbizaULoQYtUl9V7S3EYOA/H2QkjYQSoU/Btk5QasoUSv9O3
	0vwRVw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pgt98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:04:26 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f59742e5d1so501105ad.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876265; x=1798481065; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=or4Mwh4c4yR7LOmQAVvz2qZze5EAO3lHIGE6p/MNKwQ=;
        b=AwPT/eAJ/tnU+dO87h5XvUIer3phubvjEezhmlI9PLCBF/kO4eumv+npMGSZgkjVvQ
         7G/zqiWRFb67sR8a2heIs9vVL0eUr+moEfwSI3P/VYtbPUtx0+0I9pEfvH5hwr7FAgS6
         wahAxEZFTWkteUH2FmB+IOJJote/LnT4sdfGJVVIWxWduxz7swISG/xMucHxh7857fUi
         lsMSoBX5h1oUTNz/I9e7qyF0W35QIpeZg+3q+88J3Qh/gtFdVpC9LPMd1QWGgHnOpbQb
         PxUUS1I7IzUVy2P5OKq6BtYxe2HB9QwEYU08g5OsDCevMZp09AINiEWLN4MLLszOnOvI
         vKew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876265; x=1798481065;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=or4Mwh4c4yR7LOmQAVvz2qZze5EAO3lHIGE6p/MNKwQ=;
        b=Z0GBWXriL4QBG2/3tmN2EF5iH0cEqnYrSrMRako+YdRF7od5y4wgn1my5t+y2Ho44R
         792tML0YmOaFLJtcxB91iV1sj85ZhVTv7Cj+Vdfk9jPRiZeQrW9Yyi2yHCKo+4gXsj/S
         +6S/KrBoO/iaHZG8BZ1N6FpO9kzNKALF0M0GWQUWQzSzHMJAJK8BvrctHNRAYrewAOOL
         yn8k/43rTUmtLZivhjLrq8RRXvYLUAHnwA3aJREX1jg3t3K0LVDijbVR66txi5qUnN9r
         QKHJlkr1c7eEYBvWp8YTj2OZZYiaemcyn1QdbGga/zfjcd11GqL1LOXnb9sIAevreibe
         Y33A==
X-Forwarded-Encrypted: i=1; AL+hErH5hxVj3Lo64xG6M3huQ42vbMhSFJNboUxyjQLTRHY5L7SkeDIP8GiNUe9I7doQphU4gS7xnAx5ig6B@vger.kernel.org
X-Gm-Message-State: AB4q+uEB6sLAXc3cfDnGNiI2sPvTIHeMt29d072VsG7ViLOnIDHcG24u
	3OBkmWWguUjRRWvJ4Y3Ok8UtKu1HJirM1iXbEIlS4lkimvAzJibMbnfzP+Qotxjn2iOKwaUsuCr
	/9uFdMEm2Jo9A97aFIHVrfsrqgqGRWVl/br3KRLJvfcPvcWNxnkEPZERdNCwvl/VX
X-Gm-Gg: AZFdTZcYMsBjkXl8mym99q4HH9c6fHq27bRIHXOISK9sEDXQiaJpOa0kdpA5buGzAnE
	ACg66GrUucKX5SyiKUwt66DOwH0CvZaSUQztq8pi1kzhwCoZfRKqMyyC0Nrfj2CdALgOCBKvqKB
	TRSxYSbh6pN6zA4LwrLQzCRwx2dEYBHJ45lfVcleAXw6IJWO6sjSV7OEPW5Veq1rKUh2U1El2OQ
	lmQErpgln311CEEnQTLT3Bl5v+RDqRlNXvl6iSFD+OHRm9PbhoaWxpb4r66jXDBqxPNZtC7KrHM
	gCEbSGXA0XFnj7Y8hoq11NbwsTbO5KNwFkTM7kSuHxNNJHg+NQS4230WzM3OJjhlCi4rwm8EmOC
	6bZ2RLIwX9rQGLMWdA3rL9YRWEgrDnUY3bDufvbzjEAJX8FiCKIj/kO6UiKIrtkuFUvOj4pZIXE
	e3NgPSAfDo
X-Received: by 2002:a17:902:f78d:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f720ace03fmr41036535ad.50.1797876265442;
        Mon, 21 Dec 2026 10:04:25 -0800 (PST)
X-Received: by 2002:a17:902:f78d:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f720ace03fmr41036305ad.50.1797876264972;
        Mon, 21 Dec 2026 10:04:24 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:24 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:34:11 +0530
Subject: [PATCH v2 1/4] dt-bindings: pwm: Add Qualcomm Shikra PWM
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
Message-Id: <20261221-pwm_qcom_shikra-v2-1-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
In-Reply-To: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15-dev-aa3f6
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b296a2a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=CNHkx-WQ1zOwUfSxGOYA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX+/CYkiHhw0st
 PjH7z2K5pWa7IyjWm8SuJbiJWGiXImo+qTtuyjL9dIxK2VUH0y+1GIUEISVj5p6TpIsW8J608Gf
 pT67KJBRdnGf7dZQ3mMMh/KJ+xIfIDA=
X-Proofpoint-GUID: 0Fuk-ibUIaOPCEGDjfsLQI-noijEURRn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX/W6kFBp/boXb
 h0HajlelScsobVZLn9RONv4kTXr0yWwRQFeK+HuJTt277dZzqUTAptyhnEwipl2fNU60KosrH8P
 Qn0hbYr7n2XuY79o2uVrl8dA/170WZyNlHa881JVn3lZebTQWXp/1MNa19j3L5E8DoaLf8FUW+5
 UHzL00Os8doffUjfCj0gd7hFoQvEuc/cqKdE651GBLR2cpULOeMeg0qVrZAA7mrXD6aEg5IWGGr
 +zVVw1LHZksOeMRXURNxftJjevd+uv3yE4QoSOZIfySv4R3miyiSsm/BOHtouG9Bk3YGFg6/7ey
 4t6Y+EjssJBJWMmFQiF1yXKJk6Olvwqz2irNsV/tn1JJPQj8FmM1kW0ereq6bLbh2RRh+WgsdFc
 lqH4lP0mTka4Z3se++ybmSO+YrkP39AlQalF2UF1OgY/1pFMlutKON/wMFPEMqErbwqtmkbyzeT
 DqL5uccWWNNjgrNzyCA==
X-Proofpoint-ORIG-GUID: 0Fuk-ibUIaOPCEGDjfsLQI-noijEURRn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210041

Document the Pulse Width Modulation (PWM) controller on Qualcomm Shikra
SoCs. The controller has ten PWM channels in a single register region.
The channels share an output-enable register, an AHB clock and a PWM
core clock.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 .../devicetree/bindings/pwm/qcom,shikra-pwm.yaml   | 79 ++++++++++++++++++++++
 1 file changed, 79 insertions(+)

diff --git a/Documentation/devicetree/bindings/pwm/qcom,shikra-pwm.yaml b/Documentation/devicetree/bindings/pwm/qcom,shikra-pwm.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..5ae9f2e1b48aca75bd9a3ed880825fc53ae80bdc
--- /dev/null
+++ b/Documentation/devicetree/bindings/pwm/qcom,shikra-pwm.yaml
@@ -0,0 +1,79 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pwm/qcom,shikra-pwm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Shikra PWM controller
+
+maintainers:
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+description: |
+  The Qualcomm PWM (Pulse Width Modulation) block on Shikra contains
+  10 independent PWM channels in a single register region. The channels
+  share an output-enable register, an AHB clock and a PWM core clock.
+  The first cell of a consumer PWM specifier selects the channel
+  (0 through 9).
+
+  The PWM source input clock, pwm_core, is given by:
+
+    F_PWM_CLK = 19.2 MHz / N
+
+  where N is an integer from 1 through 512. The output frequency range
+  for a given PWM source clock is:
+
+    f_out(max) = F_PWM_CLK / 2
+    f_out(min) = F_PWM_CLK / 65536
+
+allOf:
+  - $ref: pwm.yaml#
+
+properties:
+  compatible:
+    const: qcom,shikra-pwm
+
+  reg:
+    maxItems: 1
+    description: Register region covering the shared control and all PWM channels.
+
+  clocks:
+    items:
+      - description: AHB bus clock for the PWM block.
+      - description: Gate clock shared by every frame (pwm_core).
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: core
+
+  "#pwm-cells":
+    const: 3
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - "#pwm-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,shikra-gcc.h>
+
+    / {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        pwm@4700000 {
+            compatible = "qcom,shikra-pwm";
+            reg = <0x0 0x04700000 0x0 0xa01c>;
+            clocks = <&gcc GCC_PDM_AHB_CLK>, <&gcc GCC_PWM0_XO512_CLK>;
+            clock-names = "ahb", "core";
+            assigned-clocks = <&gcc GCC_PWM0_XO512_CLK>;
+            assigned-clock-rates = <9600000>;
+            #pwm-cells = <3>;
+        };
+    };

-- 
2.34.1

