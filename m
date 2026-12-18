Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568013;
	b=C1QyUAVKBVy3SQTZanIxCMtmdW9fvPC0X9Fy7bZniYJbwt5sBrSIMGy3OtVvz270PIyw
	 TtR3X8S/qJtFdEry6R2+zhlSx53kvHT9JsC96/hmamYJuuynosePNb3+CMJBasynmTibi
	 +kyZOx6Qpf57TbFmTxXPIcxEkFUyHXEOUzfFWGKiNYEHNgp9LrSOCJBcQOVIFxlrLYzT9
	 uP3UabSOdobffiYjYfiema4345rTb72hQEXhpnxhPHjs7KM6oHPyWuV1J53P/2nTNTX+J
	 4XAeBpYRp8xrCQC6oaL47TFnw4tMykARXmfqz5LLWdyhaYRlgYV0FCwMRkOHqYwQEbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568013;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sexnTJNnWeMDAlVUOsC8kAFWuZ9RgF+BH5LDONygfTc=;
	b=vPi0JB3DEeYJmWO+XCLQDAwQXwfWcxvyeFdBO6k5jVYnfPqjD6AFy2rl6AE4GwvVMfgU
	 k/6BvfFm09OU60UYVgj2ppPQu3oVonqwBZryA4XcDWmo4o+GRt1+PNSay0dHjAuEhkt7V
	 Oq2jC/bHQ7+BclBf/qM29AhYhvpaaGHwFKW9/HFOfMvBVXez0K0xfeZYvnZlVEIlPgJ1s
	 xZnu8mQcQXjrLC1WEkFEvahOdTYRDibjKpxnHecjS9Caq0N6y10UZNU8uX4ZrrHvjEJnf
	 TiVGDKbHs/Y8ELuF8g1E4ctYjzyYzcVM+Nokcf9kVjS6zA2YWFv5H+ksPqwBSiLlMsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d5S8kGJH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K61L1jYv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F72C606A334
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F72C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d5S8kGJH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K61L1jYv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bLFR1483478
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:26:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sexnTJNnWeMDAlVUOsC8kAFWuZ9RgF+BH5LDONygfTc=; b=d5S8kGJHgxG3Oou/
	K1pbiROdUxN4R6k8UzCpkQY5ldMh+kAS+6xO5V35RU3QTNQNvyouLfz1cGX4blvb
	Tpqa3RLOgW37BPoRSv0pNE/jI//h3T4WVD0yHhS5YEsIe1nqUHvSCRfwlS5eaFYp
	gTglD2FJ2jrUtB7g5R/n1goB8n1XHN25IFZ48Da9ng0xLeIBJ6yEq+2Q5yIkIZOC
	+pDNhWwdEc/ToYbWqVX7uVMRPzo7iF+K0S/sFuFmQtXrovE7gXpBm0FEYVAvx1cx
	hdOrUPq0+BKw8/O4ZodCHbN1KoPDTKZ2X8hlnJKGHp/ceOp/y9eday2y+QRG6S+s
	eiXJ9g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a9qtw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:26:51 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so222882b3a.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797568010; x=1798172810; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sexnTJNnWeMDAlVUOsC8kAFWuZ9RgF+BH5LDONygfTc=;
        b=K61L1jYv7I6drjODE3Wyto208yHZQbOW1SOvbk5yb8iXg7XKxxORJXnB34k92DPGtV
         acV/wMWcpQK4INhqXraQYJh10mWaJD6kOJQSf8Nn77hyaPFNIgOCukiUUMuAnPiN+sON
         vf4EDtvGa3W0yjWnmvUaIRMIhtvFJ/tp47pmZf9TZ/vTrWcNdVTpbse+03EZb3NkiKER
         9DHOijJz8CHTf2hDdk6iTMU5oBHiG+6ZXo9M9MRKI7ex8w86T/LGSqgCl6p2ZJQzhNCQ
         xClTvebB3/t/7XSdu89AwcBhG/GBXq0Bt1CXM9VraqgoKXNQ7DcYo+7Wr/FiN9wzPUkY
         sGpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568010; x=1798172810;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sexnTJNnWeMDAlVUOsC8kAFWuZ9RgF+BH5LDONygfTc=;
        b=P4/a2x0C3juCDgNAnm2kmBzRAOFfdYu7KGbMkpzRQcdzLYD9hZCD5PzbimGGLwj4ff
         9rAkuvdR0SY9WtxgG1gDqiQ4v5CeLpKpzf9g1v9v3bCxYZp1VEKXOBXyx7Q3Yq3DXR4Q
         xRs1jFNydwuWLj0MTmUn+rPTo8yENYuldjYfqkJWO9etAlq0SAVtoYlopCr8Lp/ZMNSu
         EVjB68hSbnmMakjNPJFcynMptf8hXybXdxUJ3rZGKe9Whwnpg6PXqAfUmtywJtVBUR9V
         r3+9BepAKQlyF9hTOttWqoeSKQpLXwNLwATKgqcMtvsnaGSd7QKRAM8wOwuQFJDTS6xX
         MTtw==
X-Gm-Message-State: AB4q+uGbIrgH1wZfyK67lOc/jh0bE9tbAQ0PyK7+ah+zthtQSdGGPTA7
	5UUS9WkTr+W2fQeUIGypw7GywIxEmG8v1/IIeSeED9BIopZklqIIu4vmwu+6s5LC9LFBCqgZkBx
	6mgh3ROqwA+kt37VKVWdLMbRgJe1I48iWbpoHqs2YSZcreW6D+5aic/TNqIA+5wOC
X-Gm-Gg: AZFdTZdZ7fzyROREleqaSeq3xzlB8RqFn+lo/uEHzlRCNdqR/D5qKUzwGV0OAoBNGoL
	mtKWDEgMOlh/uLup11YC0uzQjilxlTPZm4ZS/1TvYLKEz3SP1d5v6Z0ZnHAPk+o169ED0O5d7yx
	SjP/tWkS1e9ZIMWEyrWwMrM8HVglHja7X4f+x+TN5PMXM944WsEPL2FYTaFS9h1Zfc1s1LfUh7+
	PREh20pEkhM3DQPfP3Rj4DUvgoTtN9zJRc542HbSKzx2C90ndaUOyDFLs6Vwetc3vR7i3nX7+cn
	IwNMYdZI7dSvzUsATcN1lgy4ASah8QnRjlskgsE+kulmk75mX6VUA1sUQUu9Q63No4mdauSaD3Y
	l0hnPvxqrt74MZU2GiXsCU9cRcnCZHLGSRUfTf2JGKE8E6cY976w0fhr1fC8mvpsoZ6lYlzjL3f
	DcALHbstUgLeqWXBzG
X-Received: by 2002:a17:90a:e18e:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b96fe5f1eemr3066343a91.18.1797568010229;
        Thu, 17 Dec 2026 20:26:50 -0800 (PST)
X-Received: by 2002:a17:90a:e18e:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b96fe5f1eemr3066320a91.18.1797568009669;
        Thu, 17 Dec 2026 20:26:49 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm7249657a12.10.2026.12.17.20.26.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:26:49 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:26:39 +0800
Subject: [PATCH v9 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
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
Message-Id: <20261218-nvmem-byte-mask-for-split-macaddr-v9-1-9529640df916@oss.qualcomm.com>
References: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
In-Reply-To: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797568002; l=5476;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=2EefmXxztfvL4u2kcepl1wNDHG3vkTlPsgfcgifljnY=;
 b=Bud9Ov8Yxi3DPPzPqeUk0g00gnXEN9YqiWSJHMD9OZu2C2lXxYTg+4NnIS52hkxu4CjoDzFAD
 wbfaHbNyafbDzoDTpGnvC/I9aNCfBMwzrnorEUKtOjK+cW6P5miXxwb
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24b60b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=6T8hz53LE_q_IhsTe7wA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX8vwgjAhKxdq7
 MS54weUDzViwVXjrkPP/5exRjPJTLzbdUK4JO/xoxU3qWVJBEpveqYeqOL+JiVgjn0/fFPMBqxi
 7xV6V6AWkONJgpl0ciqZ1aGiAT+qjFU=
X-Proofpoint-GUID: wRVGB34w5M6vt5VdH2uXzgH79dM5mpBP
X-Proofpoint-ORIG-GUID: wRVGB34w5M6vt5VdH2uXzgH79dM5mpBP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfXxCoQbjXOetU2
 NE9MJAZId39XUOm4AeNKRJsVEoQUJgcVOBhVNfFXWDiMBl8qX7CYkNE3o7OJtGt43yMudOItsSs
 qk5WHXsFUC4XQKnxdWqWAZu6jCCwLgz209KAnKiFjgOxxrCR5bSvipleRnj11it4wJxjHlp0JEA
 96JEhMS/WtvCOz1XorgjXli7TxSiCQnLox541XTllU8S8Cc/qJWpk+TxOJXyz8vObbZZmqhbsTk
 +V1gIwNrYTaOC9MDUlDJVqY1tI9blcAAHQmZmcTBYNAWWoNlZPNY9yszca3siPQaOy4yIA9zcLZ
 vnmYRyIVKwJdmMy9IifJQ3n1Eo0cK7lc6pNX+vCyJq/D1DWPNczjQbYANIviGMx4lI6mR+FQmXs
 THpr8/TSpLUZhzjwBdRaVBmS/TmQXpCdD6hbslSUApMibDe6H4MgvzUTGYxStRy3ratdtI6/dim
 RxO+pZ+8VfbEs4pi5zg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180017

Add a device tree binding for the Qualcomm EUI-48 address NVMEM layout
driver. The layout handles cells whose physical bytes in QFPROM may not
be contiguous. Each cell node specifies the physical span via reg and
must carry qcom,byte-mask to select which bytes within that span
contribute to the 6-byte output address; selected bytes are compacted
in ascending bit-index order. The bits property is incompatible with
qcom,byte-mask and must not be set on layout cells.

Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
the layout and its compatible is referenced in the binding example.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../bindings/nvmem/layouts/nvmem-layout.yaml       |   1 +
 .../bindings/nvmem/layouts/qcom,eui-48-addr.yaml   | 101 +++++++++++++++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |   1 +
 3 files changed, 103 insertions(+)

diff --git a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
index 382507060651..66ebda995c58 100644
--- a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
+++ b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
@@ -21,6 +21,7 @@ oneOf:
   - $ref: fixed-layout.yaml
   - $ref: kontron,sl28-vpd.yaml
   - $ref: onie,tlv-layout.yaml
+  - $ref: qcom,eui-48-addr.yaml
   - $ref: u-boot,env.yaml
 
 properties:
diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml
new file mode 100644
index 000000000000..b353ebc54485
--- /dev/null
+++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml
@@ -0,0 +1,101 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/nvmem/layouts/qcom,eui-48-addr.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm EUI-48 address NVMEM layout
+
+maintainers:
+  - Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+
+description:
+  Layout for reading 6-byte EUI-48 addresses (Ethernet, Wi-Fi, Bluetooth)
+  from Qualcomm QFPROM. Every cell node under this layout must carry
+  qcom,byte-mask which selects which physical bytes within the eFuse span
+  contribute to the 6-byte output address; selected bytes are compacted in
+  ascending bit-index order and remaining output positions are zero-filled.
+  Even cells whose bytes are contiguous must set qcom,byte-mask explicitly
+  (e.g. <0x3f> to select all six bytes in order).
+
+select: false
+
+properties:
+  compatible:
+    const: qcom,eui-48-addr
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+patternProperties:
+  "^[a-z][a-z0-9-]*@[a-f0-9]+(,[0-9]+)?$":
+    type: object
+    description:
+      EUI-48 address cell. The unit-address is <offset-hex> or
+      <offset-hex>,<index> where the optional index (0-based decimal)
+      disambiguates multiple cells that share the same base offset.
+      The node name (the part before '@') must be unique among all sibling
+      cells; it is used directly as the NVMEM cell identifier by consumers.
+
+    properties:
+      reg:
+        maxItems: 1
+        description:
+          Physical span within the NVMEM device as <offset size>. The highest
+          set bit index in qcom,byte-mask must be less than size.
+
+      qcom,byte-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 1
+        description:
+          Bitmask selecting which physical bytes within the reg span
+          contribute to the 6-byte output address. Bit i set means
+          byte i of the span is included; selected bytes are compacted in
+          ascending bit-index order and remaining output bytes are
+          zero-filled. The number of set bits must not exceed 6.
+
+    required:
+      - reg
+      - qcom,byte-mask
+
+    additionalProperties: false
+
+required:
+  - compatible
+  - "#address-cells"
+  - "#size-cells"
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
+                compatible = "qcom,eui-48-addr";
+                #address-cells = <1>;
+                #size-cells = <1>;
+
+                eth0-mac@0,0 {
+                    reg = <0x0 0x6>;
+                    qcom,byte-mask = <0x3f>;
+                };
+
+                eth1-mac@0,1 {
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

