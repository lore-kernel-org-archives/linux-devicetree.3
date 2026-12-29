Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548116;
	b=u+ve67DbpjvmVNJW/Ib9/AFUe7kkSyDie6trQjCoroH02yQu078ezHnK0PYkHexSVT9Q
	 9mv6/3VTsxZiow985j4EF2FHBt8MJYsaef26Joo+MRJvmJ1qqJdYrzG/ivbzr/58OHcRD
	 uQTTGed3jHSMZZ+hexWEzLrMCzzPQFR219JKaZYDj3D9Wd2cY+duBQd0mw/7d0yDUHMWP
	 ni0JflCMw5B+RCy8HEzn9AtVqZfhk7RoHwEYRUXTYz6jtxHKyZyViPBfktEdVLkQwu/1I
	 pEjMvlZNw+5gT8dXTV5ZSJXEV9VEyJWE3828oCCVvuJubGcnNPzhDtX8vMJZagloAEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548116;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
	b=NqrPOfvzHT400bWhS8HFItGfaNWKBuHW4KBaEuIc7jfb/zvlUM0z4RCvqAJFj7fyE3yK
	 AaVGPicAi6xR3rpsgRp5g8lnCmSV8WA4249T9O4aOKAL1hLzc+YY0pVhY26HBUNVR3rNJ
	 3R5whLIjeygdYMqXdN2fduYrKay1zJ0Jn85CB4bgLmmoLZGFQZY+twtfeE0Pe6JV7pSCz
	 uZUx85Pn8wGNn7jiaiItQhhL5+cSYg4mDg5bMTxwuDQFWYQDjp/PbWQ1+IRBoYB38TKeu
	 c5TtrKNGi3uJW1aFixdTWhghcT+Abqx2sC0TLyzudOWTjLsyM/E3rQlKOFSf/hS7Pow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nGPCkoxB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZiq6aN3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CC4606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57CC4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nGPCkoxB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZiq6aN3
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBl5Ar4019198
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:41:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=; b=nGPCkoxBtH5X9G6K
	lCmWbS+tI2iZM+SX+XRJycluwUZNUGyiaGnO2TFA0eHL+r/KYDP3TBKujni8KzJX
	/pEgtFeQl2T3BvsVvOFnLubl6a7yBMXVAd/0Twsdytr4dUDtzNDO9RI6UypDC5y+
	WR7uB05VWAYJuMw4qDhsOmrZvefWiBLgAsSVUmEJlGHhVE0MPJg0XUDyoV5Esg8c
	bWfDG50A+V+klarTX9h2FdbPJN79cbQ8F8aPrKDRp3QeDnYN6g68c84fBxu5VT6J
	8CoesMeH8dJSKXfD4j+DAM4RbC3kG8v2NuB0K5/7eQoGJASN2UrfPZVMjYJZTlMl
	jkMjaA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justrbaan-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:41:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb6edcff86so8688337a91.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548113; x=1799152913; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
        b=cZiq6aN3S90XnlPZMCqJstjrPEwvdHnLS88/ZARQm96BKY5IlftFuymay5J3ftmpsX
         BVtnQvULy81ZAttf7yQWIaVX4EhGPVDSTqKp+A2/wSej/3v0CTs0Wpf9RxJZoik+Ae74
         M9Bxzkmf9KtMn1RovkQB+RTT4m+9d1LcSk+GN4/PRopNILjhlHCm+169lRZHG24P2tFQ
         d+HDiJ+oVW8U1yfntJJ9mItt1gRaQiD2o/FO8sec1nZ+b7bdaDc/UUymgjke6jhYyb1i
         wg0j8MtMneV2NugRc26Kh12xA8GztdtYnpOQHHbBgsm95oM4qceu/syefRpp+WH/GuhK
         QDrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548113; x=1799152913;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
        b=VagpQkpjI2lmeAEu447Q6UMfB0irixP757VzFaR3ThANwS/qLaDPnJd6ClYnG8WXg+
         LZlNVvz3AaQA+KaYPROO63g3f6prN/qn4ySDWg7FWb5e2SCKUVfrlse7vhtSAZAfCbZN
         W7JLfhzMJB5r5Vow7CF0al3YSuUPP98+8XPIvO6/yuW0E63Nt1cr3AQ0X+xBi3kZHf6S
         bULSJtagLSHtECH7UyZtAtzFxgohyaQOESMWbwLoG+1EPkBIanjUu6B5Xs7aCZz7rQXh
         4k8FaPUu18lNN7joFdtAEJ4BFaVpPplInzxIN721liWcRPns4+Z02hDnO2X8X8OSWRCw
         SKoQ==
X-Forwarded-Encrypted: i=1; AL+hErEJAu1YBJyP363bf/MHIW95NHlhozgBaIL/0GWGXQgv4Rht7dSEHjlsfRBzP96ZdJ/8E9FOpK4hTJBd@vger.kernel.org
X-Gm-Message-State: AB4q+uG1U6yItAmeOHEHsUzWoaFYFN4YqXa5aesqgSd6OUWC4E5ukiN2
	6y2ypaG9vYDXzufS7vWzTde+/u/GFNyFAN13KYiosLjSOkHBR4+4S6zp9p0nLjTAzAn791ZqQjT
	VAkRnX5h1FfiiX2hBgPM9hEUnLk+OeFqlZRf5B1X/+TFhtzDYkF2IQl6SQxOXqZwH
X-Gm-Gg: AZFdTZfMiUXb4EKp7L4pDxDBcmvZNoaiK3tx0dbj+PgpJGeNsIkAEK4jFxGb2vg8HX5
	8MLJd0+cF7ybtpWyyVfsbBAYgZJafCBDh1JJ8XgU0Z9LWHQtBuVP8NwwWmnTYzD0sT9AvKNc62b
	VhrygpPMS+6z9e869QPZDa0VsOCOH83jWjMv8BU2lIfW8mriEYBC+UokwcNE1IRvxDigVi+1gth
	xwtF27p/SbLOTvvHQ1OV4WbmkLpRQdON6h/Y14s1EePYO7QZBYFu5qS/nmTgcrjuEhSVuAJpVc3
	BtLgDDQ2dTY3HGkuAGW+Uvd91OrOZP+yvgC/VhBVYHOIS/NutLZOr16O4knqkFEk2HXXRFyotC/
	3RyoEN+nTJSzEhh6pNhDZpPT91nBuv8NASz3DaU7KHMvZa2W+WGLBYPt2VcDqwPfluZrrm+PwUJ
	z9JiCbGTCi8KwvUg==
X-Received: by 2002:a17:90b:3850:b0:3bb:c456:a8cf with SMTP id 98e67ed59e1d1-3bbc456b1cfmr18215011a91.62.1798548113180;
        Tue, 29 Dec 2026 04:41:53 -0800 (PST)
X-Received: by 2002:a17:90b:3850:b0:3bb:c456:a8cf with SMTP id 98e67ed59e1d1-3bbc456b1cfmr18214990a91.62.1798548112620;
        Tue, 29 Dec 2026 04:41:52 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:41:52 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:27 +0530
Subject: [PATCH v10 3/8] dt-bindings: mfd: pm8008: Add mode constants for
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
Message-Id: <20261229-pm8010_i2c_support-v10-3-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=4084;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=cj4EG01bn4sNWXVaJicoyNGdMjeFyFQnS7lnqL2iqWU=;
 b=3mGy5whi/U1mQrfVsnxj7g6eEkNxzgTFZiM8Clyt3nVt7qbHyyId8f+dN8SGSuK0g0dkAHjmE
 RnYVBAFTpDjAUU2fhEkThTbZH4kPFI7P4UfMZjdYdJmSF1maw9DIqjz
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX1fu9/avLMVNR
 VXvF2AAJ7yznxCVSUrPnTzDD2mqnky1XaFIGpIFhWPOF1OGtWagq/D3hmcJgwZlusOJmDSQtAno
 ojPXR806x2LC5Uq9l/E72x0shoYRxdc=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b33aa92 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=yNR6ONQkNle-ALBSLl0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: qmVAb4CuB3BpGFR4SHwyC6Jz7xQbN_XW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX5kq7Dnxx4AFA
 JCtuPYChBHpVxMZvKAMT2Dbxn08DMYsHUnp2DYn9ku+tlgE5OvjPO5Ldozn+gz7k5QBGn9HrOzH
 gBgA8SeHBow3WU/T1+Fb9bm4BAUbDiikllgRo+Mgm3BmrSI99wSzyhll/8KzBlWeIJ8VHQrRZbM
 Xf9kxZfjUvx7ds2X2S+hufyt2B/bEr/bIv3poP2lUnwOe6w4uqi0FUw+DgFV+AiBiIX2nwY6mb6
 7LtNZEV5u+rdV0gUIezMHAL4NRqNHzgU075FTnZleTt1nwOdrf4WHrZB7S6HAvO/+hVo/asqOWO
 +QHd/mmz8U2sBks8OIzvKYaCQkZelScnUizbBzXM6EHvJ/G17jDvhclYmekZyK2FSp7it9V0gpe
 BB8mHXhSYI7Euo5WUjz0xf7YSCewW8z6fXcjiYB1oCUZP75btA8XEZJTpDp6hBhjgsZFDddF+dF
 bUtgombXmySZtPjRsSA==
X-Proofpoint-GUID: qmVAb4CuB3BpGFR4SHwyC6Jz7xQbN_XW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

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

