Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839628;
	b=V5Fgc64bZ1gN1Av2uK2jSSEXPzZD+Xut8+xjHMMKL+lVfSRWB6PV+ZVFMbWDeT19aTS1
	 VuXEaeO4WvQ/wMpR9j9b55udtmTDJcjGWe2Chwat8giaDGZ51vd9BAzCD363jkcB08xSo
	 OVoLfNWX7ADH9wn9QrNU9kAjg3y4emIHuDkKQticb2wy4UT5H3occdQr/pa5VUGQs+P0N
	 xSy0R+hR7/FM6RYuZgKlZD4anqZzZkvH4Ph0hIv/r1X3DFH8N8FrB1kQO/qiLeGhBlFe1
	 V5xK/XgBl+dQ6TvOmtPxfM/5Y0x1mwiBa0d8sNn7oQH1sqryAnmjmrZSG12yCkfrtxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
	b=BLGrO4vAs4Et6f6SUux/c4HxrBhCcGIsW0q2bFdb6ccPq8PIRyMxeLLLsHZtY4fcvLLb
	 By9FXrc4ZR3pz81TVBEjPYM7lUPM1yuhLqTpvH40OHF0YCcqciXdbkjmnPrg4VCC8sZId
	 S8tKm5PvkwG9hoGt/NnKqtyyb0P219fJOrWWBM0XyqehPoBIzCRRraNAy1cCEI6jr8nm1
	 /VMYHAeXrY1FZcLwO1KtuvJzoxzdDO0cg6czhJ4oci7pHBnzvP6//HNRIaDmh93h75MOP
	 CgDUhcmbPNqBdMthQyJQr24XqP/jUe8q35Jb5ib65vdmZh77Y5h39zAeOyeZY9QRXVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NsYBQUtU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N0Ks1GNz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C3F606BD6F
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C3F606BD6F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NsYBQUtU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N0Ks1GNz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p7pB1846744
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=; b=NsYBQUtU2K7lvDrx
	MDJi2Z93AdaQKF8kaWK+vFj2sZ6f2mZjOIgciaL88IbgS93wu1xg/e0TUOwh/TOc
	cdxjF10C8dAZ3MP8TlP+m6WpNOa5M7CXOeIQYG9ynNf1BwIPw89PTrFuAGg9TXK2
	m/mPzyrJKlKrTntARHNeZXbo/AR3eA9DsZ764/a6BQOEtFEpsxIsKGWAIexaJ3bR
	0vc0rzZeTssik8j2T4xNdEoXXnyFjtoYOhwOZ/OlQdqF+iRN3nAQ+rhj/7YHfVT/
	l7/pKeW53HP3kv4ffbVX6t02TtFPTxXcTp+Po/GvXj7hMXbMjXozPDF9kA56qO0F
	L+7hwA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j87c9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:53:46 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so4077583a91.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839626; x=1798444426; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=N0Ks1GNzZGoGw6V2XH7/fkl/Agc2wEBi99u0K58hr32IYtgMsZxuawyX/Ke7JlAmqe
         UUBoS5LBYD7rc65UZTpeAQzfNmbTHke2QbB2b54xRJdxvCrDBntQy17kfSju1oHMNrwx
         W3yO5/+2fJC1whXJNRyfcv63/ONBEz7wGr1+sdrUM8HfRr+/BaZCgyy+od1gpI+rfEJ3
         977eY4i+hLJJm3vI7cYlSCuHKcuDt7rX3aNIjuojejauFkz5fkP2pB1HWuDn8woRwZZO
         3MWh5zQG2woTgodwQKG75AnfHeDMubc6jUoCRrghLxmIuLXO/kbssC+vgPW7Wl1jXbr0
         vjTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839626; x=1798444426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=EzGRjz7R8FeNi179YGnI3btJ3HmteC/T0mfIFZc1Q3TvQ8NOZrP9g2yS6bMo6fGeVu
         gWplmt61sH+uZn8C4J1ikSul+U5xdjxZeRxKAaeK6cuhKuf9v0UMptRIPWh6vGGgF9aZ
         v7Qs3ZMpZ+ein9PMyaA84+vKzzpNnSlbL+aLyAlAUYPqTyz3rL9ivKNhUTKYW0ZNWOfH
         OauV+El8WArFEs2ZrcXiHg+Zl3H51E7keU1LBPVndNvn2IZE2ay23MsWjN0HebKa+ESu
         BBp/ZA8mOvMPilw+m79rPtkmv057ZRtZAa5tqMYmFOGv/gQVBwS0Y3t+qRwceJy82ZWy
         kJjw==
X-Forwarded-Encrypted: i=1; AL+hErFjI64Lcf6XrWGDLtVwboi+bgWqerF2Q8qwDyl1wHgZ6Lz/nvyDptkkyYWXJt0ysz8m02LO1SZgd6St@vger.kernel.org
X-Gm-Message-State: AB4q+uF9f81+OE1RbutmOGyuvZNCGj6f+d8vBDsoI/ud5EbpC8/qtv3K
	lM1eBbeDF+5YfVsV6cdx5B8ERPZB1U6WWcJN1Ij5/dL703blcTfiRcCFbeN3KZmSMhE22NcRRPW
	sBbCIM/RYdVqXl4Xiej/2tuWh3KjCkbouiaWl4fIKD4cQrWCcGgQKSyBwHV2yXL0l6k+kaNMwtG
	E=
X-Gm-Gg: AZFdTZcacatQ0bouB6mKpIskgEJ9PvyQ5U0ovYKERkuxgORRnzRE3bbt1YahEH7wZUc
	c5tXz9ac6t8Yc4K7TdDViktnGNpINCv7kHVc21lbumw8ZIj91lrA2ri5E6RJkzdydnTUW8MPQwK
	Zf8Sfx3uWLHQr3JwWaWZbIeV081jXSL54CzxUuFsMJ9Xje3OHXfHI0htpmTy3mToneuys4GlBIP
	anBNES+5rNyItgYG7F3c6v5i63DWAiFduSgd2ekCcpDhBJUodPdJXmNLDrhcto8ZHR7DNzWTbvo
	RZLj9UjTj8279eF6MvNpSqFXrTiu8MWwaHX3/Itb1LBZN6Hxo8ZAR87BZUBbA5KqB6V3BGvOj/B
	phf/OiqkvJ6+TOgU91WZLZCqRCFzxbRTIvkhPTz4WtLcWMEM2iBfaw9MTJoiZHiUwp3BWNhFp5O
	it+S0HJAeKAnGOBANa
X-Received: by 2002:a17:90a:c110:b0:3b9:bcc3:aa6a with SMTP id 98e67ed59e1d1-3b9bcc3ab48mr4153388a91.66.1797839626114;
        Sun, 20 Dec 2026 23:53:46 -0800 (PST)
X-Received: by 2002:a17:90a:c110:b0:3b9:bcc3:aa6a with SMTP id 98e67ed59e1d1-3b9bcc3ab48mr4153369a91.66.1797839625629;
        Sun, 20 Dec 2026 23:53:45 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm10137486a91.16.2026.12.20.23.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:45 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:53:14 +0800
Subject: [PATCH v2 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add
 SA8797P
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
Message-Id: <20261221-qcom-sgmii-scmi-sa8797p-v2-1-f018169fd1ae@oss.qualcomm.com>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839616; l=2777;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=I7z4nhoMv+PMqYh63j5xRxc9prI2qZHg9jnmw0aYa3U=;
 b=6J4z2XdvGpWZuWB5MCgBbv2YLKHc4SuVDPHIwwHXJVWpeUIAjZESIUj4WS4M/HzjGQG/VG754
 udvL2gIrRwWCk3fO+Ksop6W3GToluuaxzFASZFkPHQyZpG5r32Czgmx
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX+b/ik5GcUBD9
 tuiBOxbYvUOFY2K9YF9ZyTNJUWKRhixB+h7YdVAkrDn9y00wKEwPMXjZAAv/0rQhT0LRriMG6tZ
 UcUD8mY+Sn5qYlisWV/m5uPUCQZpjNw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX/L5AISgGu+UT
 XxFDJZBTvtBvWnlLJXK/OugY11drrel+1kZTBnUSt/AdSRxd1U+uSOM7qKzo6LWxRFDaCPyh+mU
 aTelDyJc9A4xB7F+A4I8ou7XxnE5YocK/603XXQx+lS59Ve1pxJouqKBaqqdZN6vudEkhpWMttC
 /YfChzfp1bcUBqj6A4LvkkJqIvUrhyKvWBQdndVoXfIFlYez9KgQWYTS3THo52nJbJYP7t5agEf
 A//CfULxNsjiwoYYcjPSDHGkBngpccAAwbXctqus9RNt2XMw/qJ4v/RGXspp9xg9+iUB9LkBjIR
 mjOurqVwChfJZoUoJ1e+HA+UeRR3yi3Ge+oA+FhlXvAOpBL6SQ9AiHN77yRIPpUnpKLuqxKCBGi
 520LmAMeDcWqh8VmNSGOOYkQIxPndRP1q+RXKthYqKQoniCrtwDMxKcNB+ROvMk1pBmnzRckIO+
 idFwcu8NSZdg8raaTOA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28db0a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=cEEe8-twDia8o9xtgNsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: uxOeMIfzrPh7FKKh9TLD68MdaEiHFoNG
X-Proofpoint-GUID: uxOeMIfzrPh7FKKh9TLD68MdaEiHFoNG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210022

SA8797P has a firmware-managed SerDes PHY like SA8255P, but it supports
different interface modes and its firmware exposes two performance
domains: one used only by 5GBASE-R and one used by the other modes. It
is not compatible with SA8255P, so add a separate compatible.

Add the SA8797P compatible to the existing binding. Require both
domains and their names on SA8797P, and keep a single unnamed domain
on SA8255P.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml | 45 ++++++++++++++++++++--
 1 file changed, 42 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
index 4cbf1c271440..e98a959f8676 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
@@ -11,18 +11,30 @@ maintainers:
 
 description:
   The SerDes PHY sits between the MAC and the external PHY and provides
-  separate Rx Tx lines.
+  separate Rx Tx lines. On SA8797P the SerDes has two performance domains,
+  one used only by 5GBASE-R and one used by every other interface mode.
 
 properties:
   compatible:
-    const: qcom,sa8255p-dwmac-sgmii-phy
+    enum:
+      - qcom,sa8255p-dwmac-sgmii-phy
+      - qcom,sa8797p-dwmac-sgmii-phy
 
   reg:
     items:
       - description: serdes
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: SerDes performance domain, used by all interface modes
+          except 5GBASE-R
+      - description: 5G SerDes performance domain, used by 5GBASE-R
+
+  power-domain-names:
+    items:
+      - const: serdes
+      - const: serdes-5g
 
   "#phy-cells":
     const: 0
@@ -33,6 +45,24 @@ required:
   - "#phy-cells"
   - power-domains
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sa8797p-dwmac-sgmii-phy
+    then:
+      properties:
+        power-domains:
+          minItems: 2
+      required:
+        - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
 additionalProperties: false
 
 examples:
@@ -43,3 +73,12 @@ examples:
         #phy-cells = <0>;
         power-domains = <&scmi7_dvfs 0>;
     };
+
+  - |
+    phy@88f8000 {
+        compatible = "qcom,sa8797p-dwmac-sgmii-phy";
+        reg = <0x088f8000 0xe10>;
+        #phy-cells = <0>;
+        power-domains = <&scmi_perf 0>, <&scmi_perf 1>;
+        power-domain-names = "serdes", "serdes-5g";
+    };

-- 
2.34.1

