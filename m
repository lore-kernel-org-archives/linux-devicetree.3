Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399782;
	b=oBC5uzHqisnwZbre8bYg1/RQKFQHKfds1zupXSwWy1XChnzGvOre4r3Tb6d8lGITDOT7
	 JbnUbzcKXPZsWdiVk654S+Fg170Cj7Pqr8G/pVQAp4aR4XQ+9EUPVyxXJ2xJ1UBnDUMEI
	 vD2rjsBYhODDK4QCyb8mrK1H8jFgHznsySPpzbtY7rE3JvUpUfsrvqSAOUamHb5spAYC0
	 3D3JsUZnbcql7jNhHVZrRaVZGJNgioJlHkgBiIB2zUCz2okxmrAv9WoJW5SftaSHA0P3O
	 64Pw1wpAIfXbx77+Pk1fThwXYC/yrVJWhn8XD/c+WZHbJEIWt6CcRNAsRRrccGYoKQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399782;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aeWlxbsKr21ftxwOdKGl0cwPyEEWCLJX3/vKq37FZpc=;
	b=JauXUZpnkNX21j1JMkMqkTiRR0huGsaeHgz/944PyKRxf6wET4Fw3LrbB+8dIlQT0JBo
	 0LVs0VW5AK+iICGLXYwu5bG8qI9Gyq/FIdxTT7vgEcMkEQ+KXTw5Zygswyh9S0GlbFE4X
	 oYQKPi+EyzgkCxSNkeuakH49etuhM5vzry24HYdRh9Mhfc0HizOvJWpqFYU6g/McVKMIX
	 vwgEloapQg5F6BuB6kGbO58J8lkH51/yljgBnCj/GTb/nQcj1axR3cHoUbhaZ7lVroTUx
	 U7r1cR40yo/jdOEmAZ7J/2rr1hrLmH0yistZ1jtQNckRkWRtOQT1vLO6eD6U/+r4IHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+c9uzOx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fK5lLwBx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EBE606A327
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32EBE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+c9uzOx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fK5lLwBx
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bBwT056167
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aeWlxbsKr21ftxwOdKGl0cwPyEEWCLJX3/vKq37FZpc=; b=o+c9uzOxuaQCIuE6
	eO9Oc5foSO0Nzrh4egog9pdcRphHFTAU/uDIcEA+OcebHgXND37G1IBRgI2FfcQl
	EJmHD7XbhOfLHbDxxhZxoH8m5QLd/J0zYRkbj4s/ZATTVhbgSXjoZ3RJ45AFBCBN
	hFE5MrI71ARbqZL/3pGm+34MNMOJqN5PZOmpLEL3OGfpI9JEuCtETg9yzvmwQ6Lm
	mFukZXgROsXL0QNegYZ8zh+kLb/WsLdSmErYLkfMuj1Fvr6sHCd2O+3AZvqk3RmA
	7+XXi6NFqWUlKO1jADEAmIpOD+T58jrn3zUGXWKXWMj1l2TspCy0qqgVWpA4cxlf
	G+auMg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp59xcx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:43:01 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso1219985b3a.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 21:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797399781; x=1798004581; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aeWlxbsKr21ftxwOdKGl0cwPyEEWCLJX3/vKq37FZpc=;
        b=fK5lLwBxgLFC7ZrXFnzSyFnrkx7wSTM/Y03AWzG37UpqeRV803ROqOa6sSfwso8BXX
         NJ+fkyL2rngS2n9YptsZje6nupY368jN/pKAbifhJC8z6rP22Syq2TNPwjAWSm1snoab
         Ph8fQ1uZODyERnoqJUwcFzGa3J6bgSRUlFAxt/E5wY0JaTNXSOpJAk99Iop8tb8zZ0Xw
         2R/wWNR+jrzOq79/T7zGL4ED/GvnJlUnsbztMWKiPi3LJ+MM/XjruhEyEWwNU5CvlhHi
         N7ZCPDXjmIe/w+6WkLa2KbmiiaW2aLu0FHBum+nzgfVwhZB7C7+qokS+UwApiUt5pYQp
         k3GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399781; x=1798004581;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aeWlxbsKr21ftxwOdKGl0cwPyEEWCLJX3/vKq37FZpc=;
        b=g4JvU4NB7YCClGFPWULul1Kml09hvvkEt0GIS5h4F5StlEjG71GIb0fKuBFZH1InVY
         116LFkmLKl6DAmnjNhX3/qsd/6Ir9iTW4Mw6obXeiV1iFUr0joWZyqOECz5D13Wr54NJ
         bBAPz6THnAtGtREmD4tFQ8BFK/OWArAlLPGLSnWOlKrjyBN2alEmsGD6sBeGlQY2AYCC
         4SgjxsF/xlP/x63EpvGSMihr+vi1W3VIZFXXBEuMfIPCvSjVUs11IS0ail8FLEpxD1kO
         QC5/es/yqQhtTQiDJByUiD21/Tl9M8Li48vq3inZzNKIOZXfqjPic69vBIptgSTsUZJp
         t+EA==
X-Gm-Message-State: AB4q+uFrFHxHbuy10Vve9J9qg4grWjzBpQNTbTJgOZxmehbcdahojvay
	heMalegBwkLIG3nasN7h28BYcvJ1dEASWpHM2+CmGDgJE7KbSPAGEorjAvnxGr6u55A3TR1+D7v
	EwOVTIhWeX0BB55fRoMMtrpiDoGAatqSJw7hLsbYIMjxoA5laMZ9aSZN7RrXPsGoO
X-Gm-Gg: AZFdTZcoiQWudzLYdBaHrvxBDCcMupVSn3ZY4o2oiU1U3AElP05GrIRNXknO9IFUqS0
	svO0eLJfv8lLOyUR4Mi+lX0vB6yM0XgA+d1R/dP/cgkzs3i1J5txJixoXmArGnQbi1xokbvCeUA
	ieFajct05O3HNX8EygSiqIRhRH4vJbiQSWcLdn8i6qPrHfxN7WZYeMqzkNiViSf2tSSWH5/o13b
	7S8CcmJsvetZgu6+mKWKVqBZ1WI900yXGbcs+/vz7lm6rKaPJhmJNaoRkwnPo5Ab+MSSTDhLyK0
	wEP+KxdkvYuhRncXT5HMByBgJ+x9PzRyefULW7K9YFRVLjUJZrL4bIN/vnjmqHqBwcjoUt2PSCQ
	zB1eZQRgI9ltciR5xLOBVfTfcRIzcKBqZHw41uhkjDtg+1uveTCwsKBMJ1beDsyMKjydRPBXGyO
	msygFN7UulQ5GDQlfB
X-Received: by 2002:a05:6a00:9503:b0:8df:f722:c19a with SMTP id d2e1a72fcca58-8f0a360f9b7mr1119767b3a.52.1797399780417;
        Tue, 15 Dec 2026 21:43:00 -0800 (PST)
X-Received: by 2002:a05:6a00:9503:b0:8df:f722:c19a with SMTP id d2e1a72fcca58-8f0a360f9b7mr1119744b3a.52.1797399779851;
        Tue, 15 Dec 2026 21:42:59 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1aede0sm3924415b3a.35.2026.12.15.21.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:42:59 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:42:44 +0800
Subject: [PATCH v7 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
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
Message-Id: <20261216-nvmem-byte-mask-for-split-macaddr-v7-1-4dfa1b4e15d3@oss.qualcomm.com>
References: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
In-Reply-To: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        loic.poulain@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        mohd.anwar@oss.qualcomm.com
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797399772; l=5277;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=lvg/XvVimby351UnM4u8Wn4UV/VJxSm6Fonfi7V9VyU=;
 b=cfcLhBSZmE8FXuvLJWqPkS7LIf2GqYxAbRV8/tWnFYGBtGaTAg+LCKTAt5KtZ6dbfGBU8JRBd
 HM6DQK8+XvzArUs6Oq5i7Pn5U54ziKWgEBIKoTKKNLSTH3q8D8lAnDs
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMiBTYWx0ZWRfXweRmobQYipKK
 mxpOjBpDrfrq3KRg7NtqZE1BQ9Q1WEnJ/Lb0fIPrHRZQXJOMMh5OXezr8fmwDNOYl8rA50uEA63
 bnaUT60BALRJlM81N9i/keDTiomNu5M=
X-Proofpoint-GUID: ToMipEdvxe9KRw7DKRk29jIjf9jxKETZ
X-Proofpoint-ORIG-GUID: ToMipEdvxe9KRw7DKRk29jIjf9jxKETZ
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2224e5 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=pPdH3-osudoqJMaQR9wA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMiBTYWx0ZWRfX4yQd7sZsRxZf
 l6n7udm571jqYkVwlG01Lx4dhXBrjAVtp88f/5ABdTfz9seYIa0ndfCTkYT6ArdHcHZGCco/gme
 wry3xVcGhtAfpl4LPHFzmwk7SKeex/Nj1UzmYLEZZZkFH89+iLkWJhFb//xJ5nLDTozmtzyn95r
 QDHlGZq3MF7TplWuKqjwClvSzCJVu32UynbRT4H3Sgx/TRr5BA9lYFwKbE+SPTLhzwGWUOLYr7f
 lIys4m20tApz5CAqktYcvVDUdIPX+kUhvXp0UUNYe0V5OhV9woGg5xma4TqCRf7ib8k2h0/ybON
 SFulkYk1w9CO1Xr8LKypAFJlxrottTnfkLvHllAsyg0j8la6GA8bIyCuqtdlC4sfTm02/PhhUgZ
 D+Fb0Ygufi7PQiCp4y0fNq1wVkPFbReZiISqvGezKWleLG89y5p7aTL+ahxAbNdwNMp1EpgUKVI
 493fZyz2wRuZ5q+OQaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160022

Add a device tree binding for the Qualcomm EUI-48 address NVMEM layout
driver. The layout handles cells whose physical bytes in QFPROM may not
be contiguous.

Each cell node specifies the physical offset and size via reg. An
optional qcom,byte-mask property selects which physical bytes contribute
to the 6-byte output address; selected bytes are compacted in ascending
bit-index order. Without qcom,byte-mask the cell is read as a plain
contiguous block.

Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
the layout and its compatible is referenced in the binding example.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../bindings/nvmem/layouts/nvmem-layout.yaml       |  1 +
 .../bindings/nvmem/layouts/qcom,eui-48-addr.yaml   | 98 ++++++++++++++++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
 3 files changed, 100 insertions(+)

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
index 000000000000..fe5cb0a3bafe
--- /dev/null
+++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml
@@ -0,0 +1,98 @@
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
+  from Qualcomm QFPROM. Each cell node declares the physical offset via reg.
+  An optional qcom,byte-mask property selects which physical bytes contribute
+  to the 6-byte output address; selected bytes are compacted in ascending
+  bit-index order and unset positions are zero-filled. Without qcom,byte-mask,
+  reg[1] contiguous bytes are read and the remaining output bytes are
+  zero-filled.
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
+  "^[a-z][a-z0-9-]*@[a-f0-9]+(,[0-7])?$":
+    type: object
+    description: EUI-48 address cell
+
+    properties:
+      reg:
+        maxItems: 1
+        description:
+          Physical span within the NVMEM device as <offset size>. When
+          qcom,byte-mask is present, the highest set bit index in
+          qcom,byte-mask must be less than size. When qcom,byte-mask is
+          absent, size must be between 1 and ETH_ALEN (6) inclusive.
+
+      qcom,byte-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 1
+        description:
+          Bitmask selecting which physical bytes within the reg span
+          contribute to the 6-byte output address. Bit i set means
+          byte i of the span is included; selected bytes are compacted in
+          ascending bit-index order and remaining output bytes are
+          zero-filled. The number of set bits must not exceed 6. When
+          absent, reg[1] contiguous bytes are read and the remaining
+          output bytes are zero-filled.
+
+    required:
+      - reg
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

