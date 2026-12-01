Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083225;
	b=KQDUZK/S6eHhqEIGVM1ogf33mbxoylqbhlQaOW2mXsccoubfkJoFUIl08POB2Ajjaggy
	 3tyCbW5kQUVP9GLJKEZNVPALx39F6eEpM1I+SOPvKwyy1nk3Y/o20oMl91FcIZEgaeT03
	 p0kaQNKOO07VSgdqtkgkqM+gwQAxsq31rMxL60vhnEJfMJoyE1UNjdEqQpqztk1poqKmq
	 vQR/ZHXWl/vDpNOBMUoJXxMWXHRyp26zY86QQ2fzvcxi4KB+trv4cSqss4VH9IKjwYW15
	 BAeNPbqulzTjoJRxYyWUp2vIUnRwBWJXujTWx17jrkU1Bsm9e+v4CnzB8HGdL0lggWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y+MAKsZr60+prZqfFWCiEEpb7+zhU2afC8WbZLetcmw=;
	b=xhWUjFaaE6gmmfsb6lXgrrwt0gdhPdIKKCLCdLmLrjX3+4TkXMlH2PtoIsQ/MdignoTf
	 dj+6gaVugaIFE6yjW3w9JNWeS2alC0zNO1pXtulgp63gU7scmz1NoJFvK7sMVuGo6DTdn
	 0JQVxc4bGbyx+Pn5dfgHI2ozlk08WqOEbu7uhIu+eLF72VlRaGCCQfTPsrMARnduQAz3M
	 AWPxkdPN02VgW/4S8Ul3CDVDV1+Ci0XFcbZ7gojSY2d/ZeZ/C4D5LJckh8p2t+yJ/03s8
	 W4KVc05pDJSdzsMznGMPreXZBdCHitCFRSjbqnSifi0k/O38d6k/Zm8UiyLkmLbdl8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=azXS0orM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gS3G0cIz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC698606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 00:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC698606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=azXS0orM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gS3G0cIz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKqLGg3382000
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 00:00:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y+MAKsZr60+prZqfFWCiEEpb7+zhU2afC8WbZLetcmw=; b=azXS0orM/gRmxXZX
	5QBsGHJwNhQxnsXcr/shsp/lNS5/LHR26Mw5aiO5Rq3as4dKMNbsXfpwkftBhACK
	xd9MFvjrE8Hr2Pd5UH/XmvZsn9tuL6GKrf2ZJpnaojsciMMu4ZE2TS7qZHkz20fj
	LIdvBGyNn8RDzpEOVcYlfCd6kUGo6vNWVROy0te25Jz3R17gkDoaz4KbOj7F0vX+
	ofbyhiho2P/8rheRi1RYH2DN1DOL5zeQJkvfx7j1I9Th9Est8gKKZ/eWqrGnHyMO
	5h2Jum6KHl5IjH+cjJTJSDIt3QfOlZ2bzPEpwkJ8y0LNHjvKeVNXbiwNZptKMPV4
	3x2Qeg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793k649-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:00:23 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869c59c491so761397eec.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 16:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796083222; x=1796688022; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+MAKsZr60+prZqfFWCiEEpb7+zhU2afC8WbZLetcmw=;
        b=gS3G0cIz9uT0agpqV9c3jAxQUqEOEjIgr5n4XfJccYrbGz7TAhKfT6CMUenwaVCVKh
         FO9IoJpdvf7Bwqju9/g0XC5iJvvV3L4zL0ZwTpB6Uz77rdzBgdiJBb7JCnJ2+6/ihXWo
         Jpe2kC2YNsKa1BLPY0xR5+BOyZWnBuP0IC/WyU+7qysJxgPMn9TCGl1pMBIIFuCnmmI4
         fP3FNZ96KEwvHSs+sJePVqoaRJjXidjbb3JE8UABRzyoP2RN9/YHm0lNQypnf5qB9L4m
         y/nGHUOrLfRIgPSBCRNVw01XJhYiKH/b5y9knDLfR717zSq2HDI33GTgFHk1u1xXURQN
         4vhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083222; x=1796688022;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+MAKsZr60+prZqfFWCiEEpb7+zhU2afC8WbZLetcmw=;
        b=OGjNbRafQwHUs2WXo+uv5n6ivoz/7lpGRiY+XIff4ebcVJ3WstcNi53njszjkyYxyf
         0h3m7tdkx/TfhJciBRQ6zsiK8dv+/nsTkFBnahxCFXZ3eT2a1FCnJxFXM/BdtqDpOuI3
         5AtrPRi7GkMVK8bvTVJJ659vC7bmBHUS/OTQfZvgPBSh9c8dKXw7NWLtTNp/xbUHqaPS
         IqqKZfum884+0y9IVIEdNWD687lw7JlxFtosVU34ImiuiCXXRJZNt6feYNpBbVx2S36w
         xPGE3isYdUBTIhtDGd3dBuW5xe0U1lwVAUMu93HIN9lEIiEikcBJE69Wi0JI1ZSGP3m8
         wJeQ==
X-Forwarded-Encrypted: i=1; AL+hErEwmK58TkdFZcsy6DtBiLe68ngiraVjxBOXf7c/OBI2XLSeFE+cDuQ97ybF2sVJRXCmpHFaR52z6MH6@vger.kernel.org
X-Gm-Message-State: APuU4Z/uNXiec+OEFKk8GMEYkfUe52/khfu92nG813YuzpRXpThsTTRs
	LmpiCAVSirSQhBDnJBgon4gDC2s6oGtigE5WDCML1wGOuOG17+V+5MC1RAEsTaZjO5EOdyRM+Xw
	3lQp6+vQltAImhuxJpT0PSHobdXPb1XOTQoTVd6F8A3z4XUWGxS8oWYdBhMhKgCob
X-Gm-Gg: AZFdTZduV4+EwCfdARLYJvdE63W0QdCiQjKJwVzE6Dl0/fhiF0w5nw5kkVwShT8ElbR
	WxiZq76SpJGvceC69UjBxxp2WxEL+ukvepyhSc9xXzIudnmmyvu1yV0j/FpkxJ5BkxP33Ght/+c
	/ASfZx+A6XsUw2Ey5BER5JTJnPaw6JFpKK3t1LdLkv9OcTBM7muy7lbHyT9CzLU1rQiys4QYA1H
	gHNsFgkC+7//Eo5Pw7hDbtxdXwFNPpDtFTPjfs9sqeCgCaZOJQitBQNs1bLPIRIhKk2qMu5aKkN
	An7Kzvo5zyb/HHiGqC+IWKGrYYp6PFtCTh+DFWBOvlxh/PeZACiNvJZZlVmtgKP97c2Nj6F90Dx
	x3zNysyF693D1KE49x0pBAbiHUYW7ppwV+/3JUaDgMmxwElLwCpt2pf/en21Q6yNmvAyt9ODeKL
	v5bQPKm6iDcp0dahy/SGyH2JDEA5u0T1nLaQ==
X-Received: by 2002:a05:693c:829b:10b0:386:c3c4:b914 with SMTP id 5a478bee46e88-386c3c4ba54mr37176257eec.0.1796083221820;
        Mon, 30 Nov 2026 16:00:21 -0800 (PST)
X-Received: by 2002:a05:693c:829b:10b0:386:c3c4:b914 with SMTP id 5a478bee46e88-386c3c4ba54mr37176071eec.0.1796083220651;
        Mon, 30 Nov 2026 16:00:20 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm94064373eec.20.2026.11.30.16.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:00:20 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:00:16 -0800
Subject: [PATCH v3 1/3] dt-bindings: media: qcom,mahua-iris: Add Mahua
 video codec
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
Message-Id: <20261130-mahua_iris_enable-v3-1-311fdb15a11e@oss.qualcomm.com>
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
In-Reply-To: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796083218; l=6361;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=Fc8skBo7z7hLivpSawfUjpXsn2XbQN/qt2VC9DVAmnU=;
 b=+7LikDwNEYL6Dhg7Mze6dGnnujJr2D9qljRawgDZ53tSX3KsKatovLS9JswoUE2mWbUfOqX59
 bVfta25hOhEBMf5NRC6vY9NVyfHQNSrDxlgq8EOcVu6qjLOYZocEXbO
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfX9XQ6q7ZfG0IR
 syZ+n7rRut+LdhjndgcwwWRqMF3ZvU9nC9hok1VAlqSXevqG1W6GFB4DXhBgKWU7VO2+Bkwjgs0
 2ALhad8xSDMpu2ibdkejimF3FvAOy9U=
X-Proofpoint-ORIG-GUID: -gY9t3lU7gmgotPa_hZfT-DSxncgLSWp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfXxfen8KIrub0V
 LGG3sGkzAbjHKkwidbrLX09rJzURFou2L5ZY43r9bKQpPj/QBWUm5joXD3E1H9/k1Zda5flWANH
 8+N+lTpn1lry+4YNFTKCXBucF74hI/9K17XKXpbLEDZZ3vPaBhI/KbiW3E+Pxx1PZVqjpXCo8Ex
 PCGr25e8B7fNBByeYf0JZDtXFaO79Bec9oMwE3yYHlKoyhMs/EUXiRjiNh5WgLeZAw1516gIild
 caihCar8s/Hc1TMzUrbXH7MzYHG7NcVeoHGmh15v0DNgBGkUyxxvVWISnGGDSGOTUMqlD8h6htO
 9KjR6ZZ1DhkuJozWmRwvybOe9A2KvjS579qvAc8Gv1xesDj54/uQtpEi9akMWpOyChz3snatxMy
 PRHDzAtQauko/WdWFUg9I1l/G+w6JG7+61+B0qTQUvgZvzq6wyB3+09v9XSlw1RalNAKP+hOSbw
 xaRKqQsfViJIjyc88yQ==
X-Proofpoint-GUID: -gY9t3lU7gmgotPa_hZfT-DSxncgLSWp
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e0e17 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ZjsRUOjYzCQhN9IHvjYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300095

Add a devicetree binding for the Iris3.9 video encoder and decoder block
found on the Qualcomm Mahua SoC. This is a single core derivative,
leveraging most of Glymur data with the clks, resets present only
for vcodec0 core.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 .../devicetree/bindings/media/qcom,mahua-iris.yaml | 200 +++++++++++++++++++++
 1 file changed, 200 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..5a96fd4ea08422daf3eb0fa832a75a4994e86ffa
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
@@ -0,0 +1,200 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,mahua-iris.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Mahua SoC Iris video encoder and decoder
+
+maintainers:
+  - Vikash Garodia <vikash.garodia@oss.qualcomm.com>
+
+description:
+  The Iris video processing unit on Qualcomm Mahua SoC is a video encode and
+  decode accelerator.
+
+properties:
+  compatible:
+    const: qcom,mahua-iris
+
+  clocks:
+    maxItems: 6
+
+  clock-names:
+    items:
+      - const: core_iface
+      - const: core
+      - const: vcodec0_core
+      - const: vcodec0_iface
+      - const: core_freerun
+      - const: vcodec0_core_freerun
+
+  dma-coherent: true
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: cpu-cfg
+      - const: video-mem
+
+  non-pixel:
+    type: object
+    properties:
+      iommus:
+        maxItems: 3
+
+  operating-points-v2: true
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 4
+
+  power-domain-names:
+    items:
+      - const: venus
+      - const: vcodec0
+      - const: mxc
+      - const: mmcx
+
+  resets:
+    maxItems: 4
+
+  reset-names:
+    items:
+      - const: core_bus
+      - const: vcodec0_bus
+      - const: core
+      - const: vcodec0_core
+
+required:
+  - clocks
+  - clock-names
+  - compatible
+  - dma-coherent
+  - interconnects
+  - interconnect-names
+  - power-domains
+  - power-domain-names
+  - resets
+  - reset-names
+
+allOf:
+  - $ref: qcom,venus-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    video-codec@aa00000 {
+        compatible = "qcom,mahua-iris";
+        reg = <0x0aa00000 0xf0000>;
+
+        clocks = <&gcc_video_axi0c_clk>,
+                 <&videocc_mvs0c_clk>,
+                 <&videocc_mvs0_clk>,
+                 <&gcc_video_axi0_clk>,
+                 <&videocc_mvs0c_freerun_clk>,
+                 <&videocc_mvs0_freerun_clk>;
+        clock-names = "core_iface",
+                      "core",
+                      "vcodec0_core",
+                      "vcodec0_iface",
+                      "core_freerun",
+                      "vcodec0_core_freerun";
+
+        dma-coherent;
+
+        interconnects = <&hsc_noc_master_appss_proc &config_noc_slave_venus_cfg>,
+                        <&mmss_noc_master_video &mc_virt_slave_ebi1>;
+        interconnect-names = "cpu-cfg",
+                             "video-mem";
+
+        interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
+
+        memory-region = <&video_mem>;
+
+        operating-points-v2 = <&iris_opp_table>;
+
+        power-domains = <&videocc_mvs0c_gdsc>,
+                        <&videocc_mvs0_gdsc>,
+                        <&rpmhpd RPMHPD_MXC>,
+                        <&rpmhpd RPMHPD_MMCX>;
+        power-domain-names = "venus",
+                             "vcodec0",
+                             "mxc",
+                             "mmcx";
+
+        resets = <&gcc_video_axi0c_clk_ares>,
+                 <&gcc_video_axi0_clk_ares>,
+                 <&videocc_mvs0c_freerun_clk_ares>,
+                 <&videocc_mvs0_freerun_clk_ares>;
+        reset-names = "core_bus",
+                      "vcodec0_bus",
+                      "core",
+                      "vcodec0_core";
+
+        #address-cells = <1>;
+        #size-cells = <1>;
+        dma-ranges = <0x0 0x0 0xffe00000>;
+
+        non-pixel {
+            iommus = <&apps_smmu 0x1940 0x0000>,
+                     <&apps_smmu 0x1944 0x0000>,
+                     <&apps_smmu 0x19e0 0x0000>;
+            iommu-ranges = <0x25800000 0xda600000>;
+        };
+
+        pixel {
+            iommus = <&apps_smmu 0x1943 0x0000>;
+        };
+
+        video-firmware {
+            iommus = <&apps_smmu 0x19e2 0x0000>;
+        };
+
+        iris_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-240000000 {
+                opp-hz = /bits/ 64 <240000000 360000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-338000000 {
+                opp-hz = /bits/ 64 <338000000 507000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_svs>;
+            };
+
+            opp-366000000 {
+                opp-hz = /bits/ 64 <366000000 549000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-444000000 {
+                opp-hz = /bits/ 64 <444000000 666000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_nom>;
+            };
+
+            opp-533333334 {
+                opp-hz = /bits/ 64 <533333334 800000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_turbo>;
+            };
+
+            opp-655000000 {
+                opp-hz = /bits/ 64 <655000000 982000000>;
+                required-opps = <&rpmhpd_opp_nom>,
+                                <&rpmhpd_opp_turbo_l1>;
+            };
+        };
+    };

-- 
2.34.1

