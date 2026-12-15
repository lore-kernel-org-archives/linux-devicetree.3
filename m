Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347678;
	b=q3NVzhFGiorvFLQClKidpRkqA4oBmmSdrUT7M4IoG/zuuTNl1LhKe55oy0gf4jTn/isZ
	 44Cdh3LVnt6wbHj6GuIY4dw5ryGUJZEiQwLTJZFWf8ksLwRo1isi0efdQlvNZJeGPFM10
	 PaMYhqKOHclKxzSkAgu1f7olLZoSNWuJyxXxDp36LAp40wWdKEO4SRwoAo4vn3Kp2gU7/
	 2nufcN6PONT9g3jugwhKnX0pnvXn0Gv11uR9a1MjgkVPKP861SdjJNSsai5dbNmAUNCwr
	 PJl+Evv6Upoo+84GvwtF7RENf3vmwuPX4rMOrCCiWaSN0q8UkHKcXIHmtEDWQcCvnEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JbxJLetVpAdhx+X1rRY2jwOKw1LOwobhjMsUb8okSPk=;
	b=d57hi4jTttfJfa4kq0bhqEIquCRFVyZYUvLyM9fv+t8eb/GAZeV/HTOKhI+PLJJhd1Cf
	 IujViXf/4uOhimXpuHnWVcNVYjsg+cOrUjtt2FedGyFwNF5HCXioMYExwGnL5nAHkeN8M
	 2JICoAzIhM4eCU9CqJ4PLqtSWcgOwkbY2VKAYC1qUQAmhylJYEM+YIzJazAn0yjrExui/
	 26B5ANa3e0PaYP+o5k1cwvVmeZdh4ebIt0r9SxAKbJR7UoMTcud/9eTwWCs15N++fsoyQ
	 sTZDOdiRkNRuUaVDsBH12sXcHQ1h9s4fhTsglD9HIqUFeZI+wJo+H6H/KWWqEhMUV9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lUsbZ2Vb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JDdZhACo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9093606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9093606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lUsbZ2Vb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JDdZhACo
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1pjg469230
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:14:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JbxJLetVpAdhx+X1rRY2jwOKw1LOwobhjMsUb8okSPk=; b=lUsbZ2Vb/E737+6H
	u27mLhBWBc6JfjY8GhBq81HWPjcPXDloXKZbaD7SD3Lqi8Nabz89PFyUoSRjIhoD
	YJRuFw47deqDI4oCq+hGzdMbJFZcG+RhWJHJ9QLNwa1X+sPNr5c5XK95pDQoJOZX
	MOijb5bICsNYI9bIojdEEORHGt0fAbdymON+onDJvy3/Ed/Qyp8SN09ok4RXWamn
	qh3V2dHN3YpgLqszcfd6zM0tEAjl9COuIc6AGR95985nrth0VSsRtsMUv6DZaRAX
	wT2qRafDKq2wntQp6iRW0OqxHmAkpTw+9G9UNyXTj9jhFe0Vr7S8NB+RY7yfex/x
	3IDIxw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt1uq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:14:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f033dc37cfso10301245ad.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347676; x=1797952476; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JbxJLetVpAdhx+X1rRY2jwOKw1LOwobhjMsUb8okSPk=;
        b=JDdZhACo+NQYzhV9sWNcY1bRcORk0MqloBj+Ult40SVvmog95Kc5SBLzG4zA/Jn/EH
         EL7oINWFdRy93voLyF5Cr8BUQL8O+npbHAgXNyQV4yc8URSuwFf9Hygr7ZGzXNDPCDZh
         02OQWmfkTZI3q/utQWClGKBgLYtMZDH43g6IUany7rWQpvp96KPRTD+74F0xd7Y9scCV
         li1VfWaWl9CxXTBE8gaZwtDWDY9NAlosH7EXy2Uo142RhnP36eNLk7ot0cGb6TseJ0o5
         CObNUps/hZk7pJ35F31jLLnAWqKG6wCryaNctu4bOpJUjg7CJgc0pZbhtT2XVDXXLi85
         ba0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347676; x=1797952476;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbxJLetVpAdhx+X1rRY2jwOKw1LOwobhjMsUb8okSPk=;
        b=oP8kHR6XlTIZukpe/wS8SMt2QASIMu1NN0xPTv5MOC7W4Rj8PnYrgkC8dZc7ausDdv
         /0nQhnmAotvb8We6sG5dTOwoKhdxHXoDjbRXOFh/xYZAAUTlORrxO1eq9J8YW8Rd4EMn
         m90/PNmQMc8wf7C5Gv7XzJL5swlalKbJ3U8oPUWG3xloFaNTX5fzV70uaDUd6o1oJdyj
         hSK10znOdkLBMqal/2UQKDLy/khnBZuchDqIMJKGTusq+meKoyOzpKdi/XOB8eGXp4Y5
         BwMsi1Lpo103TxHvrxvQFv6rSlK9n5nLkwlgczz3MoAvycMxKJKmooVdBfkmlSSa4uDW
         xFNg==
X-Forwarded-Encrypted: i=1; AL+hErFaGeho6jl0rUqs/QEH7WDPT92EUk2rCbQWJv8yRib/D79zvfVWCSa7Hk7UjDGxqagt5QJ1rBFU7ZvT@vger.kernel.org
X-Gm-Message-State: AB4q+uGe0hnc/biETXNZlay/YbUQ+rxxHz62kUaVw7FyeQpK5w5gyvQC
	V4C9gRzWn3iAHSTro+iGtd7Tyczn06JTxQ5JA2c+OhAItf8S0zcYsNviSzBPoH/GvA2xxevRtbJ
	CZk9ipTPj+UiUiAcQeiRwQLx/Qj0u4LHMcvJNJBtXNquprm3rbYqNMEkzLM0rp+Hz
X-Gm-Gg: AZFdTZfe+cYG3cI2jyUjFn6uEglT7otNYqroPbMOph7sEz48oqQjR1eX2PqPslGtKja
	H0EZnM4Ud0s0HezVE2Y5v8ChYd11KByHjKF4Wtrvhei7zX4eqm5QRn569fp37FFQEvUlLXBma+Z
	hWb7UVs0cMPXscdR7FXBCr5R8+9gDndhm18coJkzXzI8I+GUCuY3aK4GQfbb7jOGPBqKrPFRN3U
	ikrFxLvPT30EzuAwInDyC9Fmj2QMpv2Hco/wuTWcYKscILDDd3n7blysgNgP0RY4ByvmhLz6bb/
	sBd7hDxrXCUCeOrUU4YbVGWIKgAgz/7GG1Bq54GRpSZqJCe1KCMe3aGbxjyOnbNNmqj1chqKEFt
	mLaWjHGVwoeA6a2SljHc9m5REwG3kP0VJw/sEdXFB/GtfWlLMFZxYdCbb+B/DYCffjhFxlTN3v1
	7S4eaZ+12o
X-Received: by 2002:a17:902:da8c:b0:2e8:3d48:4d80 with SMTP id d9443c01a7336-2f5047b6a7dmr25007205ad.45.1797347675606;
        Tue, 15 Dec 2026 07:14:35 -0800 (PST)
X-Received: by 2002:a17:902:da8c:b0:2e8:3d48:4d80 with SMTP id d9443c01a7336-2f5047b6a7dmr25006635ad.45.1797347675001;
        Tue, 15 Dec 2026 07:14:35 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm23329355ad.13.2026.12.15.07.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:14:34 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:43:57 +0530
Subject: [PATCH v6 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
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
Message-Id: <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
In-Reply-To: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347664; l=4331;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=dd5WqPYGOacRHS/C/jUaN1vaL66nq4V1R13FelMwRqo=;
 b=uDWysegz0Jkna8QMt8JjYSMSoXdpbCEquXcgnTxn09M1y8Mg8CbVsnyHmQbIn/0iz6pDN7F9y
 r/ps6fl9F1MA6gbsdsWcBfWuALK0zlt1X0R8L5Hr4/T3/pbfVxImHns
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-GUID: NyPlOkel_kVj73D8TkvNUfaI9KZPwYAe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+GaYBpUmzdrE
 FUW0x3lyr8pAcuG+8Oac7fxvGsn5tDLZb2F4uR0aBzt+/84SoYWj8Y0X2ocMZA1tVXEyHswXJ/2
 v94AKJ55CZMcJ6FEgrv57KAHmamXQQY=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21595c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=fCl0h3FBMmny1odEQuoA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX85lTTbR7+Z8B
 URbc1s8veBPGP7XO8jXZ3zGnzm6MR3k1fUjxNBw4obqvOhMK334A4G73KA5bcEKWUWW+DwUparu
 EFOr9+oq195eTQ5skLPZEDbzWQZ+UQy//5bk0HFfJxbBHqkfEchSWfLktFsSvePz7oUP0Rnx5gQ
 SHhPGygOSbHLhng1VTU5wwMSE46B+ce7iie97MDa09flFAHGrOgYBBs6uRbeqyV8nR/eR3BcZlh
 q/A360vXFJjeIKb8bdJBujPyOwJkhg0ZKZRna2ZRnbpqAEn2lDa6iRLrAEzG9ErKVY2WR56x76B
 JNGYZlN3vC0clzLzMl4NlbGJAWXpv67DaKdoGARisDtut0ccs7kKVsFlfav8WCcLubDCEdIPkzC
 Z+Kq68UnfG6ai7Od9urorBRK8pqkdUg6OWAS6MgXPO+uDQDZw3+1ZnixdxPaoEQhGC+Pi2oB99Q
 35MIRiX0LA535PN+NiA==
X-Proofpoint-ORIG-GUID: NyPlOkel_kVj73D8TkvNUfaI9KZPwYAe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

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
Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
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

