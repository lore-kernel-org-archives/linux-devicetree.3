Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016332;
	b=w3ib8uUfisgHRcdp8LPiEufXw2Ci/ZAMwUpygtAFxHOp1eRSp3bveo5nrH9H/PvrLp7D
	 forp281kB7E2r6Gzx1WeqgG+BvHwqjWR9URZglZYsvlfq3wsvB9WSBo/EgVcbe8M3uNnH
	 0PdPbvK8FTMqEF/KP+clHXu5FY95PuHAphcBhoiP5eMDiawfE4fjvWcN0fl228NYhroXy
	 7r8CtBeM67NNz/Zax04fUkpgErj6h/KB/s3K87+OhiStUp0IKWxxDbWWxrDOGmhTVcFlw
	 cr8DLpjOQHqGmlQX3iVNs45L6SxK9Qx/Yxr29MzFs+cxCEfzxwKiJcc7hHNYvn5WHYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oVLM3hliGysrjEm0UO0d5Lyr7s3m2M5QR2uv4+YCobg=;
	b=N9MtYF6up0X4dprdL5NkD1ASypbxqF+7flJDdaQSp57SZE+VyZ6xNlPCCdZkfbk7OTbh
	 DJEISag+jL9q7+Br1pPgVxvYWeBbL2B7hmabOgHKHT5u+c8yWCmqHog7+FcXgj64nXlWb
	 DEMuCqpTMGnYmPXKSEeN/w//21urIAJnBvc6mn9U83Wa915YvlNJKUxhyOhz6H6iw9zRR
	 dwkxMtB6hOWyqws8PTP+Eci0hZcaMgnMyqkaVkLsI/8/y29qgCZZv1QKv6MLKDY+cmxTO
	 X2IxCCpDB1nYUq7pwiwImXeFOsMk3i2vHh3eyRplBni+nEG18nTBaWngs65y/UjQgew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QAbPKWe/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzefg9je;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2487E606A339
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2487E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QAbPKWe/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzefg9je
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pFCT1020234
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:58:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oVLM3hliGysrjEm0UO0d5Lyr7s3m2M5QR2uv4+YCobg=; b=QAbPKWe/6JoeYGDp
	u2YldB5RyqiGT8BZY0hutQONKw0YHqTeN4vYbR95AQ0RTGUf7eBzKcMz6nZdz5E/
	mbKAjOS/kAJW4EV6q5D9p3vexqnzHzJ7+xhiRtM3bcTFbRDnRwCDRJl87hQXivxj
	EjyVMsQ3zvZ37bN/IwTnT3KxZE+sN1shbhza1dG3MN2IyHvQpBM6RZ1LSiyxQNcb
	ilV3ZeZBFcAhHxmUbRcldfE3Wgq+qLNOG9WTudqoNpyBiyoBfIE1v8Uo7yVO84rH
	/cT7PP6+guHWYg4y3oUE01n06ALbr5zJqe6r4o+VqkvWq7YvKHjSw+02rasxsTWX
	8Y8ScA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rjtf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:58:50 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f72c98ec39so17355035ad.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016330; x=1798621130; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oVLM3hliGysrjEm0UO0d5Lyr7s3m2M5QR2uv4+YCobg=;
        b=dzefg9jeE80XHO0A6SKh10kNu/xMcb50EzfQ4tKtK4AWZGmI3sSip7rwbHP1JFr5/a
         /3lsfZc8F742vcxveBYhWuiqWByUnde4v0+7A6RvSfpbCThuKyADyE5QOJzp0vB5GGPq
         o8oP/vwF7M92DGPP2f85rT1mFoxiXHEzeXsx1c+xN20yPdRKYCdNRleyj+pADGUmf8dN
         KdXQ3KwqJ31YzUT9SwfvQZf5008i7xt2uIwRuWpBM0s8rlZMpBhRDL0gwF5yxvjL3FoK
         6UOlYzC52OZP58scilKMAsoF20mfcu+3GFWQiVPvf2QzLqgOEpt9V8Em9R4/O3W7fNyW
         QFIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016330; x=1798621130;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVLM3hliGysrjEm0UO0d5Lyr7s3m2M5QR2uv4+YCobg=;
        b=YPQ5zWXuYtQ5B8e0zQzqKcsdpthN4PeGkixSjDnbzH8363i6ShwsrUWqqZfHaIp0gt
         Iqozs3vsvsqiYHf5JQM2zRxUS0nyraGTtwjRLm3DzkxdO31PpwIlmkK7SFcDaWRgBkAH
         2cYlcPKjRj7HtINAFAc/gk+2l3qOg+IdwZlI1n1EXIQwOR/9zjFA7juxK2mLU9yFtn3K
         J6xEe0lEMMNxV4tY+hc4e4LhJkW3LrhsxMVPNBgybPBItjFTZDxIQpQj8fY1otu5zZYC
         CH6WWHn7zb4OibsAeeuxW4rF3cmAkJmaXuTNn+gDM18ro3JE1aF3k3bWYtrnTQ/JBK2L
         sZ5A==
X-Forwarded-Encrypted: i=1; AL+hErGhHOAtbYHqXnypj1J43+/IKFMEmUvsHmfxXIXDBKIX9Flpq6Bb7zQGrY8w3DIpVKV79AOSbNN+VCWM@vger.kernel.org
X-Gm-Message-State: AB4q+uGO1Avgs0goTZiiHQK57PhqyV6PVX5KRKYvkTBz3OcyRaT4XzsA
	EgwxqTvpHvF/7jyyYDAODQDGbx/QcnpqBKgEZMCZm/cOSe5amdOgEM0nQCt/3lBT+54ljjUZX4X
	fivJ8qCceadPiQpdAW8eYdu3eVdHzbRS7gttCzA5YLTbF4OHxyEXG9nUW77URZN94
X-Gm-Gg: AZFdTZftiyL6Ie10vN2ctz3atRuZsxvkJGGRVdDUen1lHK+rUPtyu7yY3LH9tjC3Ore
	DnHlZf6TuLGI7fLfffVLWLyYjZ7LAkR9FV+R6iMUbE9cQBR/ez2RXv3A788yuk0LCYDLJiQRZ5q
	NpRAxePY76qjoM+vQR6Jo+VCv98/UAA1dyJly7O9Z4uteY3yKo+xd/iPPLwV+uuDXw6t3s+XlH8
	15S/c9Yhvoxqx+TZCBN+3jvq9Me5duY1yBSFk6jrPn7APZnCvaGF6NS2W52/fXPLg+fDV40vXmD
	23ThWGStMY7cyqx+idkhGX/5Z8xaM07TAVZA7Hec2uF87LZA5ysccs7MnSEUTjdnRIzcMDAOxOZ
	PWHVmUSDIsmd3XF/JQez5bwQ2S5cv3Bdp9yIis50YSMDuvSIyjDX9MQRAw4ynbh7QKEO//+H5wg
	1wsA4BtyNL1A6VcJ18hdBZvdPIkuICAAbX+OnGK4PYaAdfAIZC+Q==
X-Received: by 2002:a17:902:d58a:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f77236eebemr42648285ad.45.1798016329853;
        Wed, 23 Dec 2026 00:58:49 -0800 (PST)
X-Received: by 2002:a17:902:d58a:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f77236eebemr42648125ad.45.1798016329275;
        Wed, 23 Dec 2026 00:58:49 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:58:48 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:02 +0800
Subject: [PATCH 1/9] dt-bindings: sram: qcom,imem: Add dump-table-sram
 subnode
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
Message-Id: <20261223-memory_dump-v1-1-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=4478;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=gu6hCqzS07rC5uTZpadZ5wF2VFqb4Y8gKU23T276nHE=;
 b=wHb4L5iUDE5MumpT+yJB5AJT7YP6uvxhxrDuRpFjUSHy4mvH7WvYmQo+TzjfWilm3QBFQ1kt9
 ek/XbUifdysCFyZn8CeUd7IJPUAj3tsKsZLXs9et/TjsR8mgq7cGrM8
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-ORIG-GUID: 5z83tHMo1qaBuUeqAxVkrkP2BPnXcfoC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX8I3MqAzfjAMP
 S5CTScQ+K0+Pnteqc8tUc+M7/MWmhGTKuQqh2166nzfy7Z600c9tyFQhI9y0Iu9Tnc30l1xNutJ
 g0GKUJtetl8U8Rwj3kQBnmt3ja9kIPc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX+56CZTBO60yv
 GUloxHhZglXB1el9V7OoRHtHu2LfOPb3TLP1/TflNVBevr/t06oG6jOo1r/D6oreAYtNwy+2gMb
 z7y/M9MWIAx/4VmeTHx8twVol4NeP6NxzH+y6BcFE8Dv25iBWt56k/7fB1RdWMljCAHz7A1z7W/
 RAXxV+wHyoa8oCxg6og0qiLKToVKsYTZzq9B5OE1QHSofl17RvONDm4rwDBXnXxuE2IEeneTxhV
 V7xMABy/WYEPNxS85VSX2N2BGAKMAh/AUdKfuOAz3AbrtdRJALLPNKZAvM1FnXwFn2Dl4e/AQCK
 92I9qHCbv768H4A5Gm40b6jPPdBhkKmREMqCckz3boIU9n85DmiqLJiF1gWtuPlMUacb4K9vy0t
 ZK9phS3VckblEio+gtkT9ecM2tOrc0SqRe4oN6ij5yNtHyqzVmgCkTY7yuFygZDVILXitB055am
 S8yXIm3aEvjJXHfUJjw==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b8d4b cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=196c7ihjzv_Z-bOiH08A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: 5z83tHMo1qaBuUeqAxVkrkP2BPnXcfoC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033

After a crash that ends in a warm reset, the Qualcomm firmware
locates the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size. Their offsets
depend on the SoC's SRAM layout.

Add a qcom,dump-table binding describing these two locations as the
"reg" entries (table base address, then total size), and allow it as
a dump-table-sram@<offset> subnode of qcom,imem.

The firmware parses dump table entries in one of two layouts, 48 or
56 bytes per entry, depending on the SoC. Express this with a generic
fallback compatible, qcom,dump-table-48 or qcom,dump-table-56, behind
the SoC-specific one.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,dump-table.yaml         | 66 ++++++++++++++++++++++
 .../devicetree/bindings/sram/qcom,imem.yaml        | 13 +++++
 2 files changed, 79 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml
new file mode 100644
index 000000000000..78d8a4ceffd0
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,dump-table.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm dump table IMEM region
+
+maintainers:
+  - Jie Gan <jie.gan@oss.qualcomm.com>
+  - Yushan Li <yushan.li@oss.qualcomm.com>
+
+description:
+  Region in Qualcomm IMEM used to expose the location of the dump table and
+  its total size to firmware after a crash. The fallback compatible tells
+  which entry layout the firmware parses, 48 or 56 bytes per entry.
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - enum:
+              - qcom,eliza-dump-table
+              - qcom,hamoa-dump-table
+              - qcom,kaanapali-dump-table
+              - qcom,kodiak-dump-table
+              - qcom,lemans-dump-table
+              - qcom,monaco-dump-table
+              - qcom,shikra-dump-table
+              - qcom,sm8750-dump-table
+              - qcom,talos-dump-table
+          - const: qcom,dump-table-48
+      - items:
+          - enum:
+              - qcom,glymur-dump-table
+              - qcom,nord-dump-table
+          - const: qcom,dump-table-56
+
+  reg:
+    items:
+      - description: IMEM location used to publish the dump table base address.
+      - description: IMEM location used to publish the total dump table size.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    sram@146d8000 {
+        compatible = "qcom,sa8775p-imem", "syscon", "simple-mfd";
+        reg = <0x146d8000 0x1000>;
+        ranges = <0 0x146d8000 0x1000>;
+
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        dump-table-sram@10 {
+            compatible = "qcom,lemans-dump-table",
+                         "qcom,dump-table-48";
+            reg = <0x10 0x8>,
+                  <0x734 0x8>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/sram/qcom,imem.yaml b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
index 2f120376a8f4..537dec2ef8e0 100644
--- a/Documentation/devicetree/bindings/sram/qcom,imem.yaml
+++ b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
@@ -66,6 +66,12 @@ properties:
     $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
 
 patternProperties:
+  "^dump-table-sram@[0-9a-f]+$":
+    $ref: /schemas/soc/qcom/qcom,dump-table.yaml#
+    description:
+      Region used to expose the Qualcomm dump table location
+      and total dump table size to firmware after a crash.
+
   "^minidump-sram@[0-9a-f]+$":
     type: object
     description:
@@ -140,6 +146,13 @@ examples:
             #address-cells = <1>;
             #size-cells = <1>;
 
+            dump-table-sram@10 {
+                compatible = "qcom,lemans-dump-table",
+                             "qcom,dump-table-48";
+                reg = <0x10 0x8>,
+                      <0x734 0x8>;
+            };
+
             pil-reloc@94c {
                 compatible = "qcom,pil-reloc-info";
                 reg = <0x94c 0xc8>;

-- 
2.43.0

