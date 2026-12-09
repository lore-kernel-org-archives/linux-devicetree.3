Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836448;
	b=LNJh6OpEs3JqcTaCbxvzhNx4z/J7nrcQ+cODmyWeoPWHzeByXdmpq7ut3r6s8WAiV4cp
	 WiyOlRv1PUNJclRAUZKX6iRwV8e8C42N51UufMj2X6tMCJPx9gk2Zkj8QNRW9SRyD06M/
	 fBZal39sYFutZUX2ODEHFKXMKsb21QlzvxKhe09x/PB4G7A011Q4ui0Wel41+JMrRRqb5
	 9yqymycMYmsPD/Ol6qJDk7yR8wxi5HYA/0i5/go14oZ79ExFAQIJ4lbj8wxm49BFG6zTq
	 kMZY4WeflWRvG11YJFkub7GhoUtE9zQtPyQP4KavVSaa/wAv+nEhez+nk4Bsjqcuolg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=312B9C6n0UKKu6NJESvzkUE//S3M9JdnPEV0pkxNzjc=;
	b=VHpcdeEteEzYOz2XMsk6BessEQ0Veun+Km0bUfGsMQn8Zdzjn8Ybn/c0UD2F9ZZxgwqu
	 8NPa2s7O7UbCk06fjjBX8KtK6yXXKHJwUQvbWQhMO4bjpOSEb1mpGdMw+RNxTKUuAgrmu
	 hUJbEEhS3qQghnwGRXgFB9EomsKwQgTQd9zJg73EVQ+4knjcm+mCEuhfSGeZP19e8e83o
	 z/LAcHYF39Ku6ijBokhlLjI+p+DvMuH7F0KOha8K1RRAKwN/WdKlwo7cItkVb8rq2HCZy
	 YNwMx41cZKqUQHYtLgvUhw78RiCsgrNBmRbYw+wGO3B1Z4UXZ8Yecip48GfFMKcWIKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuIFsVzi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aOb3ol8B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3950C606A33E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3950C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuIFsVzi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aOb3ol8B
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9VDJ3135531
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 17:14:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	312B9C6n0UKKu6NJESvzkUE//S3M9JdnPEV0pkxNzjc=; b=UuIFsVziOAzUyTvy
	GVHAAcRCtgFPyWJl4L3U/miVzUefb9H1Mrvu5jFFFL1PHHA0Yv56QBR9Xfi7x3Jm
	vl7XqrTUxQSnOEhl5jC1PhN0m+hJcvrManJlozvNzTzpcLpddGCi0MiFS4nkTUtq
	+5qpevTc+sjfOKBwEey4bY/19tJloS4zz3daqZP6GMVc0+CU17OrhfhTfRe01qBW
	D0vHrZNn4w12XqTcUgE9Cp16YjgeDfbRjUVa6krDfmB2hxbuA4thRlV9RzrTWPUK
	bKEsA8VAghjaoNtXdX9U7aVCpcS/wecx+vfZbmOG136j/jObwsuoZo14Y/g9RgHd
	UxUo6A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb5200j8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 17:14:07 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2273d58baso959672b3a.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796836446; x=1797441246; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=312B9C6n0UKKu6NJESvzkUE//S3M9JdnPEV0pkxNzjc=;
        b=aOb3ol8BSfxixWLhPHIKagRm2ME7iGL0D90IpDCMfRb8UYWYQfONbny3iUi7KYdaN8
         1HqYd5dnSlniTM8cLtLXTNiCdc6RI0DXSbb+zTtwFo7RrFIPKhW0BzI8yCoeyz6/NgdP
         mP0L/KWyTbm8K06UQTLUbq0pNeaDImzFk5bvbWH9h3LrhLFmKYyq4tVdwkVBH3BOtSMt
         M8yjLx2LCBGUUiNvTo+Dqnu5qvh9GbyHzPcSfsgFhNp1qpEArrwv+BIf33SaL1B/NuTZ
         kENJjRPhxWmL9ZlTwtpAM7VU2yKjjo090SjKroE1tqS3hwFdegs2rv33blCOAFFPO6vl
         XXhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836446; x=1797441246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=312B9C6n0UKKu6NJESvzkUE//S3M9JdnPEV0pkxNzjc=;
        b=Mvy+rUglU4TpC1javVnncepyMSTH6p0EwCaRN77ngzwg+cBrH+BLKCJ3RDqShxEMiV
         dIvCAkLoCT3b2vdi7Vt9gWzDJspUXInJRkgVifqlwpo3KAxCxe0o/ymNuTOvrVYSra2b
         4pxhGBRUQIUF9YK7R8CddcHQZyo9S0BXycxie3+mmiOQSaA/42fuWum1Kt5cHKqp+VGr
         HfxeIxHXdSyM5BwkxgxfXbu/5d+vtVe7ARfcsKhuernHyAHCmKbcysNLrWnrZUMQIA1y
         Byd3oFsuzDWqj34j4iTd8ZXZSU2FzqNYuTvXdtDbvGRX062AW37QwgwGbTLOCS+NOHSw
         y4CA==
X-Forwarded-Encrypted: i=1; AL+hErFWpnlo5UlKOym8UnOQmWDPMD6Xefp0z/XXiTZhmkQj2Tu8WnQPg2cWLGY8S+QcvMIXbpwuQmyMeuWS@vger.kernel.org
X-Gm-Message-State: AB4q+uFajaEfilyCdQza1m9Kmq5nimkJ3uNCeg7XLbjdxsp8QKNNgGKS
	AdJnm9n6KlOyt2ZNUzwqxM7HW8j6WCvOrCs8Ze+gxLwielCfhVt1otRNFaHP2XqZDOAiTbYFTGT
	Io6VrPY153LFFyGnCo9bJyPUwJZr5XaG6QNr9sTxKJarBMZXb3g+JJcMrw+FFD7L/
X-Gm-Gg: AZFdTZek8RZE3NP6BkQg6DgAuqYBUc/nimW1FjJxuNBwP4E81rPmHchy5R1osHBNwTS
	I4O5SSO8uozKoQ3bbGbqX63wYAwp9Ds8YmokpPJauyJg6uvLt9gsceNyD9Str/T4Y3g16ApR25h
	9lQRzIMN6oP55So9oYZ/QFHM9fVusV1XPVqE88TzSXuGurpbC/p09VRbQSBvNSUqBByz3oNih6X
	yr/2I2jI9qpI2h6JdKIAGI0WGj3D+nyn3WPh9zUE/aSHLLi5ibFEh5IZnZjSXF9jf4WUkDOm2uG
	L0S54jg/0LdGlvI+HarKFrzwm8DkPZmn89X9C44lJpD6HxT+2pfQGRkRKlt5N3XG1yFCbsYH4AL
	qh38YgTIKvQv3HCwSPsKKviVIfaYmeoSuv99RdamKy6cal9/H9to3Pfa6GzQ4QsNKgXHA9n5meO
	WLgt8Y23O+
X-Received: by 2002:a05:6a00:18a1:b0:8e0:467b:9b2c with SMTP id d2e1a72fcca58-8e4f94a933amr3612402b3a.16.1796836446024;
        Wed, 09 Dec 2026 09:14:06 -0800 (PST)
X-Received: by 2002:a05:6a00:18a1:b0:8e0:467b:9b2c with SMTP id d2e1a72fcca58-8e4f94a933amr3612383b3a.16.1796836445618;
        Wed, 09 Dec 2026 09:14:05 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e5fa5f1ee6sm835896b3a.24.2026.12.09.09.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:14:05 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:43:46 +0530
Subject: [PATCH v6 1/2] dt-bindings: i2c: Add Qualcomm I2C target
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
Message-Id: <20261209-i2c-qcom-slave-v6-1-95a3a3b5d8bd@oss.qualcomm.com>
References: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
In-Reply-To: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
To: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796836437; l=2790;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=vuxpQQHSHpogoXgcj1g6nYIyqWnif7Aqe4zqMtU2VSg=;
 b=BYTKnyfBU5XW6dMxbHAYib1VTVZdLyJPLSFEG+j6tOYtsiWJvxJzUUxCsb8KRRZY9HYPSNj1x
 lk3hcoUc3V7CFRa126NTxgZ4hTgH+UK98LeRKDmLkfH3ptQXtdbRv0n
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-GUID: kjfuWlXi5qERNYc4puHOP8-tF3wagA7Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NCBTYWx0ZWRfX3hwi4bbeV0DI
 LVGCF8+sOl0aLXKKliYLC/4J1NB+GCaUGYlW8Em9rpcYhInh2pfXvcfvlixVkFSQlPYushuTeb2
 8vhIaITHib16FtQ5fKoxN89xlAEMOM3X6i9dQSTRmZEEFCrjQ3f7wHjhI2dVL4Z110N6bC8Ov9s
 qsU9K9voAu8+gKknI7pXaoH+O78yDVRy16/91Fwc2VqB0zn27i+Jx9fwWkaTWmr7/WHYSnhgIO0
 2z/JjpfsnK99EdlD2Wt5GLs93x4woOxHMwfuS3+5iV565QDC+MUJ/SUxiM0zBE2RS6kPwz9iR/Y
 NFufztgWYj2XlttVwOBGnHvad0j56O+MRxk0feX1N2oAABJ1iyAi4YzoHDlvI/VpETt7H34PsfD
 kHp0Jdm5J9Ns4+tTxEVqSr5RsVWLWaxqSiVB2owKQpu3yY6x9RvDk4U/r2cSk8tTVydwC58gjWs
 3a5XQYEBwFGBj05UBIg==
X-Proofpoint-ORIG-GUID: kjfuWlXi5qERNYc4puHOP8-tF3wagA7Y
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b198c5f cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=64-jBHeFNbSwsrqMnDgA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NCBTYWx0ZWRfX3TFVJfeo57tk
 /6DmJ8jMvUu844DLgNcRLH6KCXqS0S9E7gS7f+U2CtoSjj9EZzaiJBCUXcUCjWWMtjc1NuaDU3I
 8fu4e5Tx9Vp7ALeG2dEx3HVXnKjDN4Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090064

QDU1000 and related Qualcomm SoCs include a dedicated I2C target
controller that operates exclusively in target mode. It is a distinct
IP from the Qualcomm I2C master controllers (GENI, QUP) with a
different register interface, so it requires its own binding.

Document the MMIO region, interrupt, XO and AHB clocks, interconnect
path, and optional pinctrl states for the controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 .../bindings/i2c/qcom,qdu1000-i2c-target.yaml      | 75 ++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml b/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
new file mode 100644
index 000000000000..9a6b08f0ab0e
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/qcom,qdu1000-i2c-target.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm I2C Target Controller
+
+maintainers:
+  - Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
+  - Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+
+description:
+  Dedicated hardware IP found on Qualcomm SoCs that operates exclusively
+  as an I2C target (slave) device on the bus. Supports FIFO (PIO) mode
+  for data transfer.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qdu1000-i2c-target
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: XO reference clock
+      - description: AHB bus clock
+
+  clock-names:
+    items:
+      - const: xo
+      - const: ahb
+
+  interconnects:
+    maxItems: 1
+
+  pinctrl-0: true
+  pinctrl-1: true
+
+  pinctrl-names:
+    minItems: 1
+    items:
+      - const: default
+      - const: sleep
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - interconnects
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/qcom,qdu1000-gcc.h>
+    #include <dt-bindings/interconnect/qcom,qdu1000-rpmh.h>
+
+    i2c@88ca000 {
+        compatible = "qcom,qdu1000-i2c-target";
+        reg = <0x88ca000 0x64>;
+        clocks = <&gcc GCC_SM_BUS_XO_CLK>, <&gcc GCC_SM_BUS_AHB_CLK>;
+        clock-names = "xo", "ahb";
+        interrupts = <GIC_SPI 358 IRQ_TYPE_LEVEL_HIGH>;
+        interconnects = <&gem_noc MASTER_APPSS_PROC 0 &config_noc SLAVE_SMBUS_CFG 0>;
+    };
+...

-- 
2.34.1

