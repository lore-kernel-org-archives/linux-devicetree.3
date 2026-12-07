Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641135;
	b=eqBJ9TkTwOrCP5w+90LL6kyzmN0160jWHf5cWORK2JVnW0pxMhtBwOyfMn0N3nI1UCYr
	 d7Hv5iaTGV84+9Q/x82wK4Kf++6EghjX7X4LZBNI2K4vNfVcqLWQbCEYcTwXCbFMEP8I7
	 bgoiThS9yuadZCH/ySFDWy+6JbdQW51hQY+uJ51Vy7LwQ62xuq86BJYoccCk9OVa55ZRB
	 Mdl2/nQ/Hej2rI31a6ZmQpgTM7C22xi+/6hQDwa5Gl0EsEoudYG9ANXGMcAi3rOslHbtI
	 ujpdTCfPVkD3lhVmGdxphRDoN0NW9wldesRobxyIrkb7srPwdjmT56k1BujsnQDi0OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641135;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oWwLQGs/NKbmn1iDvlvGZXgylIcrfulxS6PoJIE8jUA=;
	b=DqcVitB4Vwi9avDcNxgO4bGdWHkyn4uuDGI5whgVy77GKap8eGPkM8US3hKz+g9ytcbj
	 i4Q/mS7MOKkQLJrgKojsmJn7psNsB6KoazXvJI80k8gBz3NE8MfsLvCFT+fEwJzcTEVWk
	 leNF9xkdT71sIioMNN53d1Yg5UxI8LlGFy2qRvJwiMUGGWNrXQcpcXkPLljFiwQUW9CJJ
	 jfK1qHMVJS5rzVALQnXIW3XpW0RzjoPGN5wIUNTqY5O/MmTzORlqJX3MJNyU4MZe7r7kV
	 6CcksLE81Qhuz8zTN5m79UnJ0Xshv25hh9zLrLP4a/t8s+tL46gfjmQFd8NBRJEhZVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=euLGEKX6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jm+wH033;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA5E606A339
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AA5E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=euLGEKX6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jm+wH033
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsDVf2889255
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:58:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oWwLQGs/NKbmn1iDvlvGZXgylIcrfulxS6PoJIE8jUA=; b=euLGEKX6dcKqy5Hs
	KYIerAJsld9OSLc2bAeSa5AQ50SolK7FbhliE2r5Z655k3De9hP+AJZ/T2TZXvAf
	0OgtZxfu9mG7iMxbqkfWCkNRzd+49+fM+yp7zyltcdvMPK8tsVKabvpqDQPrHzP2
	c7uG0ltmkhUx/dsSaMgKAbuaWNDVyPH5coKhUtMjCvZPHHLQyExCy4D9uyCDp/3V
	ZDxOSAkd2QkGxx2f3Z70YkJkWGCaKkc7uxAbJXwjjtI2tH8kczfMK4wX+VpBhkHJ
	ekzrnvjT9ZKToGUvZKgtLzQ2T8PYCPtzS9k+JGdUA03slTJIS1yjhDFDcDONHVQl
	rIe6WQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf400he-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:58:53 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so1966613a12.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641133; x=1797245933; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWwLQGs/NKbmn1iDvlvGZXgylIcrfulxS6PoJIE8jUA=;
        b=Jm+wH033vZS2ny2kZdAMrbZ5tjq7MelYwp3g1pweilCG7VMHJWW8DmQUYFidnwhxMa
         o9StTxKB6vvcSky5HTLfuYOhCpAbVBhdQIzXkQRvbPV+X2CFcjKJixfsA5CQIiplwOTH
         Vfin5dTKfw3lGLoaXpa1bfBo5nxNeh9xYX7yE7lVfPTGb9D+stM24bzqWBB7jQQqBI6S
         GwoIosqvkPP70PUHJq00ubxhMV0BhU59injDhACezUOa5v5VWGEinE++DzhYxkP+Q51b
         T861jTtpIZ0nks7MBm59y1G5mm5cmIBT3tkkYPX4Yxw5CaBS9jTwYKTrK6wVzgJjXanL
         20HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641133; x=1797245933;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oWwLQGs/NKbmn1iDvlvGZXgylIcrfulxS6PoJIE8jUA=;
        b=VWZa7PB5Rex/KF5uggGLYaEifh3cUDouFsWhVYhwotnrLM6OnNK+FiGfy3KyXoowHQ
         9tvvD5i96+yVd9SZz7+3nfbllGePXy6EAl7bfxJpUfxWjUqSIICnoF7cQMosu+ByQDTC
         UtrR43t2vy2vUOUE4sXzdlbHWDLiQnkirplkXgEvax9KsiMY8kYgiDLp6REr9ikilks4
         cUb8ETRoHUZ5r41E7il2jMOTlGqhotTiAB9GaaUV1hEwqOd4b7PsW6c9R+SsFTh7uzKy
         TNU6lX5qZwzT8TZibyJYPGYiIRP7Mnd5+1XhaiMEV/+wyPcW6vBb99KSbTCq5CzsyaTC
         574g==
X-Gm-Message-State: AB4q+uH0mGNzswXtlsWkfvLV6xqu0eAsnmOTwbYqSkrJ3evL+MthFGay
	we24Wq7m0pBAWsrjQaCJ0B3AyhYnyseqy+yRLCe7nDZTlxyPcmlafibmVIW+ZZuzOOrXbVLLEbq
	5ucIosl/bwYZeqfCQTRQvT8ofEzDJv/v69/sSUKA7vIlXwbdr7pxQHN+SaucNyAgA
X-Gm-Gg: AZFdTZe9RfAGeMKqGUyGjIHESggPR0g5G8mYDSuXznDlnUI0SDVfqqJLto4e1CRoqvA
	k7T0VmYT3IOk0XLwZKqDRgwY6GoclyL4mg40XFatqz7b36ZaZnxPfUd+cyphdRFB84+p2wvQ4IA
	dc6XFPenBjepz2px2jMPOR+peIFZNwGEA8PfxUN/PAnjiFm875RkLexGYCFq1nosfohPBNMhWmk
	JbHb0irK+P6GnBd7p2V8g+t890lSl9QY+2SEV7jH1OHwCo+9vpZVrBvBfSwvCNLNNN8yJ0yhKXn
	rO4R+F3zsJQw+IYFg3tYif1oCdP6d0GMQ6KxeCJgdgxf3UWH0h7xyxGRiMI6T0TQUuy22e1FAwZ
	lc1taaTOcAYNLurIod4urxPOagv7ErUNxj3TJBmRYQHL/I+AjljkuFpe+J/iVv256zCFbEWcrQj
	KXsk6kl3VoJ2DHmTU7iOYmYSQ/ymeQ7JK5
X-Received: by 2002:a17:90b:2e48:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b7e57fbabamr4320657a91.29.1796641132697;
        Mon, 07 Dec 2026 02:58:52 -0800 (PST)
X-Received: by 2002:a17:90b:2e48:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b7e57fbabamr4320638a91.29.1796641132188;
        Mon, 07 Dec 2026 02:58:52 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21914978a91.12.2026.12.07.02.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:58:51 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:58:38 +0800
Subject: [PATCH v6 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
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
Message-Id: <20261207-nvmem-byte-mask-for-split-macaddr-v6-1-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796641126; l=5071;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=kfvdiLMKFgQaNX0kkn4KlepghpjDh9fipVjYAhTdvjM=;
 b=ywY+tT8IyKQBxaVSh2Bso7SvY3XFeknQnvQKSOIuheugoCQCyBgKduDHgh0kUlXjidbgp1Vuj
 CyFvHGiFnd7AOFD4AFDngDcd+IKbPfj5VCEIHq8muFgjoFkEkckashK
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-ORIG-GUID: FpjrEur3wyk0OgwC5VeXsNIcthZa_3Y8
X-Proofpoint-GUID: FpjrEur3wyk0OgwC5VeXsNIcthZa_3Y8
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16916d cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=MMB8tABw5GYY5NK98d4A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX6R3SKjB196Qe
 9c9PpJF/R/npYPJH1kxAN2vtM2MUTy++/s8/OcDPspRYXksgt4CvwxHq7TBZcM7OS0bV5Ie9IEb
 5Cpa3jD+mS3moGq1j9cuRg+jq4XB8x0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX3sj3J/6YFed3
 EOpWtLRyMSDklLADHJBnoQGkxIxw3fpUwJc8DlHEup4i8WikiN9L35bTUxrN32TyehQEFGQMaeo
 Imt0Ms77CkzSd2/8DmWa+riy++PwqRNxghEEZzYMqF8QOxM6fXOo4i0IS4ca0Kn3y9jFUNn7yJ+
 EnJtBXdNLpJX1VYzs4K/40//lVQAtpfTYwMuhwIXCEKAyrqLBEVQAk8pEyXnZN4IIA8tITg0ZDw
 6rAb/afu485borAfenOrFnSfKPtZvKFMDna3yzmgdbKX8lXiB7HmZM9b7v7KhP09/HB9Vpg69Ny
 T6t+3FXwPr6lA7890gxRu3fJSl55pe+L834mnUzFw8TXFDNL5BekYnbGfeAWi9EPcRDM84n3KZn
 oEV/Z5KzT3zdTzEW3YW1ODcCBHrhZwR9D4+kM+3IY8rffir2RYqnamPgSUXzo8fOgObjzi+hiyX
 FXbkZWcY+bQpcF2n0Dg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070033

Add a device tree binding for the Qualcomm eFuse Ethernet MAC address
NVMEM layout driver. The layout handles cells whose bytes in the QFPROM
may not be contiguous.

Each cell node specifies the physical eFuse offset and size via reg.
An optional byte-mask property selects which physical bytes contribute
to the 6-byte output MAC address; selected bytes are compacted in
ascending bit-index order. Without byte-mask the cell is read as a
plain contiguous 6-byte block.

Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
the layout and its compatible is referenced in the binding example.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../bindings/nvmem/layouts/nvmem-layout.yaml       |  1 +
 .../bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml | 93 ++++++++++++++++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
 3 files changed, 95 insertions(+)

diff --git a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
index 382507060651..1d1c219d77e6 100644
--- a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
+++ b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
@@ -21,6 +21,7 @@ oneOf:
   - $ref: fixed-layout.yaml
   - $ref: kontron,sl28-vpd.yaml
   - $ref: onie,tlv-layout.yaml
+  - $ref: qcom,efuse-eth-mac.yaml
   - $ref: u-boot,env.yaml
 
 properties:
diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml
new file mode 100644
index 000000000000..5c87b2ebd630
--- /dev/null
+++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml
@@ -0,0 +1,93 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/nvmem/layouts/qcom,efuse-eth-mac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Ethernet MAC address NVMEM layout
+
+maintainers:
+  - Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+
+description:
+  Layout for reading Ethernet MAC addresses from Qualcomm eFuse (QFPROM).
+  Each cell node declares the physical eFuse offset via reg. An optional
+  byte-mask property selects which physical bytes contribute to the 6-byte
+  output MAC; selected bytes are compacted in ascending bit-index order and
+  unset positions are zero-filled. Without byte-mask the cell is read as a
+  plain contiguous 6-byte block.
+
+select: false
+
+properties:
+  compatible:
+    const: qcom,efuse-eth-mac
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+patternProperties:
+  "^eth[0-9]+-mac@[0-9]+$":
+    type: object
+    description: Ethernet MAC address cell
+
+    properties:
+      reg:
+        maxItems: 1
+        description:
+          Physical span within the NVMEM device as <offset size>. The
+          size declares the byte range from which MAC bytes are selected;
+          the highest set bit index in qcom,byte-mask must not exceed size.
+
+      qcom,byte-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 1
+        description:
+          Bitmask selecting which physical bytes within the reg span
+          contribute to the 6-byte output MAC address. Bit i set means
+          byte i of the span is included; selected bytes are compacted in
+          ascending bit-index order and remaining output bytes are
+          zero-filled. The number of set bits must not exceed 6. Absent 
+          when all 6 bytes are contiguous.
+
+    required:
+      - reg
+
+    additionalProperties: false
+
+required:
+  - compatible
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        efuse@360d4320 {
+            compatible = "qcom,nord-qfprom", "qcom,qfprom";
+            reg = <0x0 0x360d4320 0x0 0x8>;
+
+            nvmem-layout {
+                compatible = "qcom,efuse-eth-mac";
+                #address-cells = <1>;
+                #size-cells = <1>;
+
+                eth0-mac@1 {
+                    reg = <0x0 0x6>;
+                };
+
+                eth1-mac@2 {
+                    reg = <0x0 0x7>;
+                    qcom,byte-mask = <0x5f>;
+                };
+            };
+        };
+    };
+
+...
diff --git a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
index 566304ed4c78..d7f48d4ed1ba 100644
--- a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
+++ b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
@@ -42,6 +42,7 @@ properties:
           - qcom,msm8976-qfprom
           - qcom,msm8996-qfprom
           - qcom,msm8998-qfprom
+          - qcom,nord-qfprom
           - qcom,qcm2290-qfprom
           - qcom,qcs404-qfprom
           - qcom,qcs615-qfprom

-- 
2.34.1

