Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621845;
	b=QvNWSIeCyr2z8Xp9oWRF0G0hjUIlNHdyyDH2V/DyO68/iZjdH1bBb0ZGp2xeXjGjw7HM
	 dI70wTIEm2tT+fsD9SIjyuSGqKLry2acwLxGbd35WfWGnKJ5FK4bT9HMfm1TfO348uOfs
	 axChiAlf5YB3exyNJfqyFZnNOMJXGq7K6x4U5z/FYKYZv3KWIi5j4enJhmeyWwWQtIdGx
	 V2F61tPo+agoeXjszefn2vMG1Ro1ctjjBk8LpKFTqEnZsFtsXQHhNhRyj7moiShMAen+r
	 gzFaWA9MElP/M7IJtJ752+Vhnh6+WFVn5DW3TOayHdWQ7N26ApEPdxQY2hHVdz0KCww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=;
	b=eL0A2xGn6QXw9sEGagPdvvzcB3u5fBbfnho7lmxDcBgS76xI7Lkop9y4F8GIavOH5ue1
	 PdkyFLnbbxcKKWF0GdFGi+6JEkJzJ0IeIvLjkrdVOMzsXZbLRM3HY4roXRKEnFiVP0H6m
	 TK/PTEOJh2nKu5i2v+P4Kmq+WXsg6iLPw36VeQHgagG6vFPpFi/NEgR3cyfgW891WFpph
	 yrxSPL08UnW/lnhtPN8PADJhoZ5sK9e5MCyPcC8dF4xES4wOn4vAZ+LtS1XBNYV3cjSsw
	 SJGA3J2oD3FKI9oFkJfy/yGGtoQlXLe2YcesYWNn42zrCIYQsgHMsiHHYlloBzQ9U0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHHiaveA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XOB3mUpw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D425D606A688
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D425D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHHiaveA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XOB3mUpw
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aqvK2544257
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:10:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=; b=DHHiaveAJrlvxf4D
	vv96ZOQbr1+76HTO/9HEx4OGDL8BvuRSiZag1bqGIVCIl5MC7xM9k5AnCWI838lv
	BN4tHEQVENQ8PYMSOjJgN8Ilp3hPYvZjpgFa2x7wiRylDib7uvlcT9QsoaVdtmxP
	A5BiILf2JAe71C7UmyQ1L6xQJFPgvas60QFL7wNVmCHJZdQk8yQHjrgWupI3z16h
	Rxpi0SiZgUvgdMypTXghnnX99SLCecRstZVcXmzbBHzuIUGhWnPMch5XKl3172jc
	TuA2vLg19xtDEFPkNrnWuSAy8RZcRpZepJjgybPeDT+61TUCabY3rjZDzDZ7BcT8
	/BkWSg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9xb0be-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:10:43 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f731a544d6so102037765ad.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621843; x=1799226643; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=;
        b=XOB3mUpwSzT4riTBbws1TEiM02ynZlqvlSPBl0BqLcG++KhjLKLbLbcumDsrzcSjvR
         ct7X06dbQPYqbic+i2bBWBvyjJczktjPsRexaIh6n1tFdtNNH5cwQiQW4DchrP+fKTK1
         qNBj17fuveSlnqEfBJnNPeVKxM+fpasix47r6ifLM1uIaq4MnYkDGVzXQtNsQb9R2Xwm
         OkkLeYUkvxpnhCA0Ui+dJcguc4zQkpY+3yDXnsBzcwdE7TEXm+nZPAzNTY4Q0BXrR5Zh
         41LeWw7CdvJ6EkCq0iFzOp+uVbb9rwtJJqlRRPZMjn+aQizerEkVB1seG9PMxD9s8Bx8
         6JHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621843; x=1799226643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=;
        b=A8Dpcdt+IA4zMfr0ErFUv/mbCujFNhCIKkyuE8GihBpUTOjKVdyyhwguDN6NCR1IRX
         ujmeoyqDyQN5hWhatfZHie30eMsnf+dgjM8QP+9/5YtXtjIU4VKhtWqMYTx1fhVf+9sJ
         41i/ryhN+luTbjPuIwRoxYKBTpwrAe9aCGEPE2bmcGjsEXgQNhlPpIXGAwIA2zlMbcwE
         6eIuXGvFBPabBiCEu4abT5Ga46GDi1DHizUgOjvS1quro76tZo81DcUFdsV+c2twHExq
         zG2vDOZEab/Mr6Niy2TNy1+CU2M+h4787ZB+0m7QCc/LsNYpdrgibkpmRtHAOgUAJhVe
         Wjbg==
X-Forwarded-Encrypted: i=1; AL+hErFiEHPsFbpIqlKSKEEwd8RcQy1Cfp9pYnOwA2pJXwhTtMht0zDihxUWS1VGLDCCbAuysBOSJfbvi+qc@vger.kernel.org
X-Gm-Message-State: AB4q+uEbTsFLO17INq3R0dHkhcsEpdKGGFmtbPYCKb4Sj0jEx/Wna/oN
	w0ecrPDPtrCibPfLvVPKtxK0+oCRs3vPlyv7RMpqnQ8gRUQA4JJ2QoL51YGZDv1XRXeg0fZIcIQ
	0ElMMDBvVYLEvjK5TP8Qsm7bk5ODrvsu4hJmsWwtQzTUTj6AJvslng3wwCf/IcDAY
X-Gm-Gg: AZFdTZcnB2OAQEwcSJ3iMMmh+i2gon4kKawR8keigJ9D0ZoWAwyeUWWRjrKjFhwZC8K
	gJV4iCH52LZXGzJFudPmK14/INUDzA6+U3FWCGrHVv7Du0M3bF7AUFW700oYEOhHDfMPO4HBcD0
	moXmLKRL46hhRZvCbJcc4OnHmjZC93h9fGJy0MyAHsQzDWmrbDTIp4KLb8gXiLCa1WeiMrUCEAC
	HD5NRf2ServUjwP8KTm7QeTTMey8xHTnBe7d+c+bgAvHT4A6ab59FsKvxlP/IVYcBBMK7W6fg/s
	xh7av1PxEz9p+K8E0wjyOd19sW3HDeXnb1qr0whCZCLy1RsC9PfBm8rYVUw28/F2Fd9pBXbolvx
	/CSb+GXY24w+8v1grvcXcQ1cjyGhdk85XeIwl9YeYm5lw2ysxJVTeNHvTWWdY7+kbiZ1sr1bse2
	T/E1bCDtJXOWnpMA==
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr198983595ad.25.1798621842565;
        Wed, 30 Dec 2026 01:10:42 -0800 (PST)
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr198983375ad.25.1798621842081;
        Wed, 30 Dec 2026 01:10:42 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:41 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:50 +0530
Subject: [PATCH v11 8/8] dt-bindings: mfd: pm8008: Make vdd-l1-l2-supply
 conditional on LDO1/LDO2 use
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-pm8010_i2c_support-v11-8-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=1773;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=a+LTtyeHxzLQcstmJb8PImPYOrNd+n2OFHLt266S8Vc=;
 b=54H3Xx5VfDvyOry9uRcVfNEl0PBv4rmwqd2rlsX6lyKM2jm9Bp5wzMq6FLDWIx6XFo7AodaFY
 tthP8Hu0FJuD46ZJkNZzjaM9uPGnUOaoTciAayS78M6wl2CsLxT15tl
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: Y-3dh9bUcKM1zWt_6mntF7QV6Oe9j8ms
X-Proofpoint-ORIG-GUID: Y-3dh9bUcKM1zWt_6mntF7QV6Oe9j8ms
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX0TNGNZ270MdO
 zom6mb/jBt1E4nbaJ1EOc8bVfIWf9NHpF9qs3NIw1L56vSU2f9oJvAt1iUYqet1HAHHeC+gFKEK
 5/VFALgMvBazGnUWKhoW9v/uHB8kFQHBcss8CJtzlUu7HbEZcgKIYcZ0O00iSqnIZlJ/osVtHXj
 veJijPBbsuQPSlGMjjTLl/bCo9urtzSlF8ZasbCdTgKYhSiAatQuHh6RVmLegn+dKdtGZiE04MT
 oWdTbr82nOuvajjY0VgGZMNnBYFoSNCV1SEoRZpLZrNht2kv+kECnC1AsdcnvK6t0wlLRhoTRHm
 DcngPp0yuef8PJwkE6r3d/H05NKHiNnYi4xE9qafjQpROir4twFRaqIz8rsp42kvHaxuwBf+5G4
 iTy46qnnzZMr3Gak4gGoFTIPiug1Zb2X19kSuLeVAoWsnh8u/9v6zOVWMEapKarLoj1qLhrjB9h
 Lqk2P4BnGkrI94PVdug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX0dp07vAfkwIo
 /ao71MDCOXnADFUBw8FMN65bt3pTqUI+xON//mVrL6o2UQpd1PHUstSTZGh7i0BoRGpO0qIoTs2
 LUbgLOdClYq6NFYja9RXEse82v7ABZg=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b34ca93 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Ob_ApYZQ64-Ihhx3Js4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

Some PM8010 designs don't use LDO1/LDO2 at all and tie VIN_1_2 to
ground instead of to a real rail, so there's nothing sensible to put
in vdd-l1-l2-supply. Right now it's in the top-level required: list
unconditionally, so dtbs_check rejects a node that correctly leaves
it out.

Only require vdd-l1-l2-supply when the regulators node actually
declares ldo1 or ldo2. Boards that use neither can now omit both the
LDO nodes and the supply; boards that use either still have to supply
it, so all existing in-tree users keep passing dtbs_check unchanged.

Suggested-by: Loïc Minier <loic.minier@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 4354cf8843ed..4d424784e2b3 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
   - vdd-l6-supply
@@ -149,6 +148,20 @@ allOf:
         interrupts: false
         "#interrupt-cells": false
 
+  - if:
+      properties:
+        regulators:
+          anyOf:
+            - required:
+                - ldo1
+            - required:
+                - ldo2
+      required:
+        - regulators
+    then:
+      required:
+        - vdd-l1-l2-supply
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

