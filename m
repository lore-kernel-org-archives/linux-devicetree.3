Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709948;
	b=BbTTP8vZJbLWNg1QyoJVW//E0dtwfaNDcwQAR9Anwhkzrnzy7wr40RO5E7Srx0uEGMad
	 ElJYK/WfVqa6u4G8QtHjsowLjxAOoj1ha7Oeu+a76Bg7uwgcdjfg/7Kg2O3xTq1Tkh+FK
	 w3VHt8KCfIhg5jWU7Mv7QEoiqpe4Zp3pk68u9iADNKgc0vI1RPdInUowcqXUjkx5tHcel
	 A2AL/MFsXK4kO//x+7mIQ/Jk0J7Vbn7AQa4WPIHY3gmAry/8ZxwYXyOyRd15V1D0hR9/b
	 6DVBj2/lVHlABeLkdYpdHSYYB/K8NZ9IQ/KoOE3v7YoV/Umvh36FJs/gCLMNYDXegjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=;
	b=fXwtXuDHdhPvLqWRX6qQO0IE8BxpJn9YzZbSYB/AH9a5yIqGOYCLnSit0QgzdGJTuq4o
	 Z2jovT5aSKf/sctIGc3A01LT+6JBmyhbN9qmYz1JJMsM7CVHN49D9uqvYlLOF27UNzsD2
	 SEHfxq/EIAT5jT+VlbedtzJ7+soS1tEvLrpnXrCRVKcS5KInSuD0Rw4gnUUOLTFCyXBPn
	 1+QuliN0osObOwMwxx1uRUwUiz5iQaglCw19akRSMw1sZvY30IRVmJTs16hbCd70puxAr
	 ie8q4n4wjTZridfKq01YA1qMXSpr2L4oKGtYdPG5fduJOCsmOmA1Lym7ofqKepLgy5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KQayC8dg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Whx09Mu7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9502C606A685
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9502C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KQayC8dg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Whx09Mu7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VRSk1762908
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=; b=KQayC8dgttoKTq68
	8sbUycZ2goB705xkbFUgtN08tY+ohdsdDMWX/7xop4r2GSeUtAYi8Pjh97vvJQvk
	5QwIpJ/52hv94OKwNaE56PYpYLr7hLNbzBROfBngkUW8HPNlctY2J6DTeB/fNW14
	Esbci/XYpwjZ7ullTrHJbiZsx9wlY365YuTqF3pH8yGyrheWhXOeekzNr8kn7wzU
	C32AEsvirjK8PWMSjCfjrvwpqyAo0IRT4IAYt2U4JYAI/v+ZijsuRa2EX9cwzIwk
	UDtnyUD0v6JvMc1JZQcPka7SVdMUb9pWNzpE9aZ+lKSU+nUqIGCkm250EyMUUqs/
	HQ2vZA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh47j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:39:06 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb86c39250so4825346a12.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 01:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709946; x=1799314746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=;
        b=Whx09Mu7MDs/T2OKGPiwoPRFtLYUDwWPRZ3kfrOTBYqRG8S7R7qFKbrz1lYvwGuFrU
         CaOjtCPJB1oOMW8W6SqAKUoNlRMxCqgg+UFv+fMv6GtV/jey42KeXewK2eH5ddkjICB8
         eZYpTQxLR4X73vRANPQtItzb/BOtINHnhewUkTEk7wATG+PJJY0qb5foeSg7JUm4DpGD
         3A9V9g2UH5+B7e2BhSF3ouTPJwXqUKf9iIq5ePV12iPZ5i/orOiSKnQT6zFbck8a1VpP
         djQ8Oaal9TG8E9zg2t4F2/IdiHIRZtVS+fiiKfUDez98rIAdJR4w8BY/YCWVTgOTscrR
         sang==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709946; x=1799314746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=;
        b=otMR3oz3vY5JPO7E/OiVCJ4ffMWyekyw861+JTZYmdLeElFewXykTWp4oceahfIMik
         ynqJ37euU+7zmsnVHC9fbH6spSszPiny08hyrME8BNlTgkmIKfNZRohOHHrbAnN3gfSa
         BDs6M/v4aQKgx7K/uCj/XG8lGpNCaUa6LbvKCgLrDvIeFerl+EoE90WAnUGtikHY9z3I
         Vmm9026geG3xz5ivN7/KyjOW7jsxAVfh5eVl67zty++LbVgPo0fVLXmq6uS0KWNJrO87
         NlqRsdMgRSqQ1Pw6vuKDjSjNO0fdaJxImdhZawMqyy3PytwnRVtSreg1x53qVIAbK1Ef
         zEbQ==
X-Forwarded-Encrypted: i=1; AL+hErEs0kOQUvSrWsxE85Dw47aes/xIuFuuRHeQaqnWGxM8Y74Q/dXLF3cEFPZU3q1o02qHxoMBRHE6PFKO@vger.kernel.org
X-Gm-Message-State: AB4q+uG5cvoEtp21HyworHXbw5A2sGLD+ws2rC9dW8hGN/Mv3YcP9U65
	nMk7zMMQG5OiN47Sm/EUcYMYnMM2aosdQH3rYDRm5lQBv08SQr5hRYBouI15KSxXvxEss2bMdK6
	1ZHEc2IL/ZYtBUWhYq9zPophBnrJqj0pLKJEQjZQtmrxSHVHqR42dfPXc3Kgv42Aa
X-Gm-Gg: AZFdTZeeuqCSfnX8RA/JGOAE+UXc6X3ZJa/MZwVW/ulVpFACOI3+BYgsry7ckV45Yd2
	HcdSpEURsd1WE1JDQNXLMDg7a79IvPUVl6qqE4ieIVGUvTZniR390SQev4Tbp5CML+FZ3vDk3hQ
	E1LfVWzwZ0E0pXAZ5yQmbWx4Uz4PzCyBGe40FXbAXfaw9wIVuFIrzAr/4aoVGM6yFRI8hPJshbO
	rUJ6GGhrSON+PeZy6xm8nGM3+pakg98iD3GgZFewyuREzZNnV9cRMrgsUcz5JRS6gTwI0RE6jK9
	SditAtWNVUOQOfMrDYRsJlqitimS05zgefYj9L4WTaADvmkYgmPwxFqhn0WM9Il6wh5hSjtUpqP
	2lP5FauzpXRdPC/a4t+oP/6YPzAcEH4FoX5b46xvvSK1tsDWdnDCB+EOMsLtVJNNjyRpW/ZY9kR
	Vc2kU=
X-Received: by 2002:a17:90b:2807:b0:3b9:c50c:d7bf with SMTP id 98e67ed59e1d1-3bbbb0e7e82mr20778469a91.14.1798709946051;
        Thu, 31 Dec 2026 01:39:06 -0800 (PST)
X-Received: by 2002:a17:90b:2807:b0:3b9:c50c:d7bf with SMTP id 98e67ed59e1d1-3bbbb0e7e82mr20778449a91.14.1798709945501;
        Thu, 31 Dec 2026 01:39:05 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:39:05 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:39 +0530
Subject: [PATCH v3 09/10] dt-bindings: iio: adc: Add support for QCOM PMIC5
 Gen4 ADC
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
Message-Id: <20261231-pmic5_gen4_adc-v3-9-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=2717;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=T2EnCyCYHKduIypc4TrVpzAgZHp4BiGeR/r1P9QK8ls=;
 b=fmfigDzbDnGc7smHPEHzMy2/CAtFQS01/ndPdFnNTGSh7xqWLjeCHXYE7sXunzsOsHmKOAcfW
 DEL3Cx9q4KbCKuCfPXFRd+TSrDFCHrDnCweAXuKlX2PFnWykTawHCeI
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: CS1VHNt9bPMYqczidKRgu4owsxr6iegs
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3622ba cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=r-B89w4kQ6UFD_XIchQA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXyAiHUyIpMhxr
 JepkflUW4jq+mL5eHgxoN0PYkyDWHnPlHG1XwKGobQ6zv5Mn5dpgKn6QUoMy1QU4Gf+ZXmOvacd
 v+wq2Uy2T/4WA7vRecm7ni9ilF0uis4=
X-Proofpoint-ORIG-GUID: CS1VHNt9bPMYqczidKRgu4owsxr6iegs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX23+TbpxKZy96
 iwTiWvFaQvfTAjLDOWRILqovQgNjeD+yxyf0AyeCt5gpyBKNJwE+YeZ1FjDn+FviyqmBIRN87QT
 43oTzHbBWu2QkfqCSmA+OcxJT6xhOEsYdK1sHE8HYvBhRCYAMK7ryrd3KNnbBevij+oukOLwi/T
 2KgPuEb8ye6/F6PmOcMlIEvj/H9fe5eRzUZOHcxsE+ye0qngOzblfSky5SFr+UZ0PhUcAhoIbVz
 kYFxbHcSFyV8AEcU8N+9/ln1LCb20yumXqJEvNGbXc5j6U/WO0rTorr7hJLGZfxnqvELTgO9+xH
 ebrLVrPHcwdrdJDdflnYmH0bTIyZFdtLHKPe7cly2PP1ZEoixu8LepcXuo9CfS0j4RGp9zsyaDP
 RMVTK4V8I7BMX9O2HiV3ClTiFLuKGhjwCFb3Iw386GZaqERZ3kSoI8QxWC6goyUUKcyBl48Yz3H
 e98BtkgtpvOXZJ5q4Uw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

At present, support is present for Gen4 ADC channels under a master PMIC
with Gen3 ADC. Add a compatible string "qcom,spmi-adc5-gen4" to support a
master PMIC with Gen4 ADC. ADC channels under such a device can be
considered to be of type Gen4 ADC by default.

To support any exceptions (Gen3 ADC channels under a Gen4 master), add the
"qcom,adc5-gen3" ADC channel property, analogous to "qcom,adc5-gen4", to
indicate that a channel is of type Gen3 ADC.

Add constraints to ensure that "qcom,adc5-gen4" and "qcom,adc5-gen3"
channel properties are only valid if the top-level compatible string is
of the opposite type. A channel without either of these properties can be
assumed to be of the same type indicated by the master PMIC's compatible
string.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 .../bindings/iio/adc/qcom,spmi-adc5-gen3.yaml      | 39 +++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
index baa1e5d76e1f..cb161a234a54 100644
--- a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
@@ -21,9 +21,14 @@ description: |
   All boards using a particular (SOC + master PMIC) combination will have the
   same number of ADC SDAMs supported on that PMIC.
 
+  PMIC5 Gen4 ADC is similar to Gen3 ADC, with some differences such as
+  improved ratiometric conversion resolution.
+
 properties:
   compatible:
-    const: qcom,spmi-adc5-gen3
+    enum:
+      - qcom,spmi-adc5-gen3
+      - qcom,spmi-adc5-gen4
 
   reg:
     items:
@@ -92,6 +97,38 @@ patternProperties:
           handled correctly.
         type: boolean
 
+      qcom,adc5-gen3:
+        description:
+          Indicates channel is of type ADC5 Gen3. This is needed in cases where
+          the master PMIC has a Gen4 ADC peripheral, but some of the other PMICs
+          under it have Gen3 ADC peripherals.
+        type: boolean
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,spmi-adc5-gen4
+
+    then:
+      patternProperties:
+        "^channel@[0-9a-f]+$":
+          properties:
+            qcom,adc5-gen4: false
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,spmi-adc5-gen3
+
+    then:
+      patternProperties:
+        "^channel@[0-9a-f]+$":
+          properties:
+            qcom,adc5-gen3: false
+
 required:
   - compatible
   - reg

-- 
2.43.0

