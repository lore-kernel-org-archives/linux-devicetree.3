Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966240;
	b=OqGfV/tfwFbjxj0KAsgMte1oKN3pUsoaUt91tMcvnt1ahEjk9e1/A2afTiAGy2L5PWJ7
	 ovrrneiL+T2AcUhwPFRhUAWpqx6utyrvJ5ZZ+SEaX/GXIiMrJq8VYwzoJtEXbQKm1Jeox
	 dJBZ/LikPlSvOowLaxBbuLtF5iw4xoWZj1LceJfHF9F0GpxaI0nGJz5+aqeS33koMpv3q
	 mjLkmhzRC9Ks9o4DgtfJxb3Os3Sj9SCNm9gSj0W/18orwg8PC0EBwAYjjDWc35KCPKlfD
	 jVtJvSVBBXcpShqTsoqAmfQCYiCrefd722++PxHFcBYZxFYlhkEB7roFCREboFarJBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sp3MH6EWDXtq0y348Q1szVbo21pHW5gDQKayfaSIs1o=;
	b=UvEP/rByik+9HdFefbsdT/I8CbcJs44wiFOosM/6Moa84w7aRCEWX+2naIvn+F99etQi
	 TDo2x7h6Yxs5Qd8zSk2Gr5QvxwZN5wiorwPCxu4O3vJ4A7xqHddCt1Tt2HIkXUWaiVfIn
	 50NMr7ALhvwB05AvKpAxDSKe4tLYDMERCTupdq7KTDTdqT30htUCPQYQhfKTUBLOjFGVV
	 Mq9jMBuWjDZ+tBdAgc9b9cyA4g/giJN17x5/20M4lPRdLnegIGEIl7AZbS8jg0xouJDcJ
	 9ExzJ34flQo/ClvYXNMu/3VPJ6Yhz3DrX7KD1uw2P/8wZkjxUCYyeT4wIB74ev5XeZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L73b13mW;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AC6606A682
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 19:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08AC6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L73b13mW
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1312254a12.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797966238; x=1798571038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sp3MH6EWDXtq0y348Q1szVbo21pHW5gDQKayfaSIs1o=;
        b=L73b13mWDNYoABGEtmOMoLkvriYHnVeA0/OB1DNOrm9UjbuzeO1LnghbLquNQS2DRc
         5nu4OGhe8RE/erYtNSuTzbX2A45S2bOMSPvdvSflJp+tH8bUVHo76BXPRgQrTQVcToMj
         HdCnjZRji8V9jWBODbwSycuIdhIC2qnXPmuP6xL1BDdyr4Lai30d7PpWwu+aJqcmQcRo
         2d/zZpd9X+kxINclxcS4B+sBi6FXBeXs6W7uAEOfLymjysVQ464NR5BJG9PrHcT8oKMf
         lzvkaQD7FTOhDe6U5vJr2jXPJhuKRVUPqswmdwcpGD8Hc/UBzTcWkW2ErIdErmv7rN7B
         FbNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966238; x=1798571038;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sp3MH6EWDXtq0y348Q1szVbo21pHW5gDQKayfaSIs1o=;
        b=U4iKyB7iBy8KnxJiQdmvtzkndiXrTaThk1a1eXXi37lVJzLjK8Yd/uyX+HnjSIbWk4
         7MMyo3leRqyr3nwuw1cDVHDEZ6B85a13EdyNnLbnJA+6aSKgC7A2XQP/slkTibRcIajV
         8pMsBE+EwwwYkmqNReW5/t1yMOFAfQdJYVE3lDGo7Houxot9XEDomCAIkPEjiwSiJC2D
         FfR4wn9m4k3rMUt2UOtE+K9fhLnstw7TI7+mToJNmfY5OqfvxLoTvy/HacOUgiH+FlKI
         9Doq/Qfmh1yL/x0Splkcqi0vOFXsHKMY7GhJRYbhNSacf+Gxe3YW6m0oDzqqoXFTsKvk
         5LTA==
X-Forwarded-Encrypted: i=1; AL+hErG5xkBZj2xg97VXu76E9HtEc5yZnu/HiQVTSCIj/qXK0LUgVhZbq4je4mCh4aRP7Ib69T2ciuHGCT2R@vger.kernel.org
X-Gm-Message-State: AB4q+uEr2AeN79IYW4bqF80u55i7sYXZ3AVB65ZHYa6/mIiX3+zexvhP
	xIK1+d43rMniTrgSiqhGqs2d1o4lDNYy7lBjbBAJY4tSryvDBkPucozp8hfXlVEQnw==
X-Gm-Gg: AZFdTZcAJruaqk1ymAtpCSSr9g5noBmrS2VHyvpLV3/kNDuQXQa3QyYLW2/sOgb6yjx
	NVzaXxsSRpCeORazNkX12kab8xjalI1KkGInW0Or2UvAZyY07mMk87KjDxwAQgIeNwRuYxyy/jj
	+E5TQtAPw83mYy6dDC/Aez68Y1mHnOazx1p8WisLwjJRMhBEzMBgOIN8gehIuYtOPuHAlGBcBpp
	aouRcNKa++WNMlEpAqs8h/ckhmDbbX1m0jo7Ur0OtIHWfShvQ7qoAkWEa6MGPnvt+i9m6AKvcZj
	OOqQbgRuuVw0L7D2PXtetlxrwUxtkC1Y8BvZqsc6rSUqeZrKms4nk5ZT88NsIZG4rnAz7ckzWXH
	Sc9AJzm/G9INyGJqUakXo2B2XY5qJVvmjOXSTVzh2b0hlv9cQhC2E31HqOOeLQXudsl/9KDKxP6
	xTgHQW3ZhEkp72VWEEjOd2jaZ0qmBQoE5eMmCiIZZP+9+M2eSJNnQWxmNaJvkMRgMsB69yKUYlp
	Ah8z2LNCFamJ28PsYoNz0B2Oc5teRD+o++r+1XqentLs0IUUeeRM67myOpnMos6VmblveZ2hsIo
	UH4j+CvthM6ESbEM49p1CFuTAHH5p2xE5zcx54ReNrq6b7Zh5x3pUrmGfNAfIiViXOB2P0OEp1o
	txaXBkZUg5jvCBT5TZXG2CNyTrp7bdWSr+RWlrQ7a1RphTx+azZ8eKQcv4JXRBJZ7bjyJ7/68Un
	Cl6RfSo8BLrUaVvsfl33gQm0VjG9vgmtRik6vvfENH56DRl3TGKfVss+MnfGeGq/pmmGqcl6bux
	DRZxeu5OiK4O6NKZ6mP6RXvojr9+WM9A3DgW6q8dNinGnDI3Rh+z3OKD6CCAWAfeoeKcC9AoQ8e
	NFuEWNqXFfsh8/9iujkys3hivoSz2YSi
X-Received: by 2002:a05:6402:2747:b0:6d2:95aa:b92 with SMTP id 4fb4d7f45d1cf-6d2fa0cb51dmr1787104a12.0.1797966238486;
        Tue, 22 Dec 2026 11:03:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d38d442503sm612168a12.17.2026.12.22.11.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:03:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Robert Marko <robert.marko@sartura.hr>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] dt-bindings: net: qcom,qca807x: fix the tx-drive-strength type
Date: Tue, 22 Dec 2026 20:03:55 +0100
Message-ID: <20261222190355.3200152-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

dt-schema defines every property with the -milliwatt suffix as a
uint32-array. The uint32 reference in this binding contradicts that, and
dtbs_check rejects every PHY package that sets the property, for example
on the 8devices Jalapeno and the other IPQ4019 boards:

  ethernet-phy-package@0 (qcom,qca8075-package):
  qcom,tx-drive-strength-milliwatt: 300 is not of type 'array'

Drop the reference, the type comes from the suffix.

Fixes: dd87eaa13787 ("dt-bindings: net: Document Qcom QCA807x PHY package")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
dtbs_check on qcom-ipq4018-jalapeno.dtb and qcom-ipq4019-ap.dk04.1-c1.dtb
reports the property once each without this patch and not at all with it.

I used Claude (Anthropic) to help write these patches.

 Documentation/devicetree/bindings/net/qcom,qca807x.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,qca807x.yaml b/Documentation/devicetree/bindings/net/qcom,qca807x.yaml
index 7290024024f52..7d96c7c05f539 100644
--- a/Documentation/devicetree/bindings/net/qcom,qca807x.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,qca807x.yaml
@@ -59,7 +59,6 @@ properties:
 
   qcom,tx-drive-strength-milliwatt:
     description: set the TX Amplifier value in mv.
-    $ref: /schemas/types.yaml#/definitions/uint32
     enum: [140, 160, 180, 200, 220,
            240, 260, 280, 300, 320,
            400, 500, 600]

base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.53.0

