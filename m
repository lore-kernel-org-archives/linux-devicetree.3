Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572206;
	b=3Rp0xYcbbocvInmpwYXerYUEzQqGj45pCjaAm5DAkVz07YLuZ9KlHVqz62X7rjnKL0kx
	 BbDrUMvbd0MZFG2AosnAmQn1XF8qYCwjVpLPjikkEfLPvO1pw9ceNRcz7i2wc0oh6jhH+
	 irQHiXAGsleAOQc8nTpbbpgGcPu00f278QVJTOeHq6vZ6Ie0Yyk9G1SC5jmg7VWOO+xN5
	 R1cW/eOcSxmbCpVWP5HFYdICcpp1fY24e2+RUQns+Q/CRtgyuhZQw9Cv8/jM8Q2DLmY3g
	 6DXpwQrolUkT5ZD/jfHvgVBX2uwjXYQX9yD8Qw3G4P4NHeiPZcyqIlkXmzXFzVGhZmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CbV2M53CVuZf2MVHAUINNCnXALaRr9exW6QzF1UG2rE=;
	b=sjQrEZ94KxwfUDpjeQ9YYocgYO2TOiygJH4kj0TEYP34+PENRMl1SbJCUYzWgNKIHnNN
	 NvOfmbMxBub8TYtNoiF2YOJqgONe4Rbx20S2Ocw5f/ywFxCRxAolnCvC4EOR/q0Fj/J3A
	 sMCFp/0sC03e54W01cjvUZQthXK3K724GPwi4l3jgjiIYOalDy4nWkPBKCIlfa9dd4eGd
	 cuDs9tbOOSLqF3RjoUNlQc6zNcyZpX3ubhQZ87N5BtbWhsdpA6uprRyxPYdeqLsw6xNLe
	 zirQ0YWaICNi3ml2Rs9NW74RCZQCgvrsWnG8k4tQ/PYkmbs4Vmmih04uVpZyd5P10vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSMzq3ZS;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA46606A6A6
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 19:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA46606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSMzq3ZS
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-486f013db83so2168821fac.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572205; x=1799177005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CbV2M53CVuZf2MVHAUINNCnXALaRr9exW6QzF1UG2rE=;
        b=kSMzq3ZSIxAL0nGQI1cWEGlkiW4iqUTS+1zgV/wVGciPc0etrcuds3L19+lRO908qt
         Tv+Aoy3F9e3C2/IRab9HtEIvqBdB9SJOYeuFdwTH+xQlb9MkQ2WDhLOhrXpjSnGT1g1B
         SBcG5EpDCts2M7nvEYS2T77D4y2ccz95urhQVZm22oCPKgtEishR8lyW/mD0xQCXYEjl
         EyVIiEBHad074P+6WYfSyLvdNeCyz3tgLjAk4S8rwnhK0Niog7iGdueitOeA5o5q7y3w
         t0lgbB8ZC+8hoaQ/LMhZd61Woq2d0AmfAeYArRBDcGfW/2fasuCIxh1UwFnUenFCwND4
         Pvtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572205; x=1799177005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CbV2M53CVuZf2MVHAUINNCnXALaRr9exW6QzF1UG2rE=;
        b=ecWauVGoAJ4LJ5MelRZQaCaO417hYOFgxkcquTn+BKL6mX7kzwQaNZp+wlDsQjsEyZ
         uLrPlKpi60DgfPEfnIpjOOEfy2gK45uznFS9BJKGGTzDWoMJWKvQOiDvQn3hNEOO8GCr
         dhZJjMdACRu0mcBoGP5EKI/bBJZo+KD3o3f5IJeHlYZXw+ihCU8feWLeA85AyeBc+cMR
         o0HHJf5YImtJAkeJ/XCl5mKjVCY6ps+eBH1KYrTJ1PJFdvA6alixD6ijivn6Mm6taFPA
         hvIUQqdCWpMpLrSJIIKP60IPvkxIva7yzFGt1zAtnoiAPOw8seb3Xy3G6NwSzSQqx8o4
         Oasg==
X-Forwarded-Encrypted: i=1; AL+hErHbJTLVw/afZ1BQZS948uL7M+R3XJJvld0wFZ6/pNzoImS5MLf8kFmCwlnircT9o1FYES7wgefxL2CG@vger.kernel.org
X-Gm-Message-State: AB4q+uFnwG0jSp2JD50yFyCzv6UhYTlX4eT34P6+L4zRBrMgjKa3l4dq
	XVsLRPikHn8N7djwXZKQ7dQrm0Z+DKxm8FR6/Cq4U0FTgWxbhvOCCQPH
X-Gm-Gg: AZFdTZeZO3YDXZHTXJ8pnAd5aAz14qpir+eIHPYaYch7KVHR94F9zHHf8NqwYg3HLEm
	hPySsbWgea7FHL7nAHC+ShU9WADcEjuPeaAxB8E5tuVA8QiMEyJGve09T1JfCW+DavsiLhPacQS
	ex13joLgqUC0t/ilUP/FiyN2FTfIptifAx5kGd4oc1pw3h55FTtwzn59wCJ5ZFnSiI9/fSBlSji
	CQP80zKPov0YYRV2brEkbNI/BSYn1ewQtVF4umaX0ksvFrPCNsbmqFyDdw3dcps5/Jz1Rx33hp2
	2w+LzDOw2LdiSkVeJUMzYRx0iVS7LRXZxJpm13g7cXZg8AnWv0GV91HEMy7yHj6npeKS+wuozB4
	OyrKGv+H3wMvBL9G/jhk+m+ZtdBz4AZZgph+4Ow2hsUsD3jILH88pPDfPgpIDj8GzSxR9SoV6b6
	cUcVBcNDZwnlJwQDNIZX+vwk3ahQwu+/mjkwFs/WwllRuTDYM8VHA+LD2vK6J8ComlmqIJJNFj4
	IbMwZz6rInEJhEQwHxeQ7Py1kBfp5EMQUH9TQsILfuvV37OkAXaI88Kwl8Q0OHjRilBF57bm0T9
	8WnvWCQjIdxTnd/gcKDntAm/H7+1cJuhR9RSuQbSacUwRD23HwSOw5iiBf/6bT3nHYTLr91gwPT
	h9sJC0/RVCLjnK1vn2NgbAgtxLOBVbe0S8uIx5NGT
X-Received: by 2002:a05:6808:4f5f:b0:588:2177:92a8 with SMTP id 5614622812f47-5899dec1088mr19377698b6e.37.1798572204980;
        Tue, 29 Dec 2026 11:23:24 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:24 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org,
	bod@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	mchehab@kernel.org,
	vladimir.zapolskiy@linaro.org,
	loic.poulain@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	James Reilly <jreilly1821@gmail.com>
Subject: [PATCH 1/2] media: dt-bindings: qcom,sc8280xp-camss: Allow required-opps
Date: Tue, 29 Dec 2026 19:23:19 +0000
Message-ID: <20261229192320.30-2-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229192320.30-1-jreilly1821@gmail.com>
References: <20261229192320.30-1-jreilly1821@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The CAMSS power domains need a minimum performance level to be usable.
Allow required-opps, with one entry for each of the five power domains,
so that the level can be described.

This patch was written with an AI assistant (OpenCode with Claude Sonnet
5.6).

Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
 .../devicetree/bindings/media/qcom,sc8280xp-camss.yaml         | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
index 354130aba9fc..b52878ac9773 100644
--- a/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
@@ -117,6 +117,9 @@ properties:
       - const: ife3
       - const: top
 
+  required-opps:
+    maxItems: 5
+
   ports:
     $ref: /schemas/graph.yaml#/properties/ports
 
-- 
2.56.0

