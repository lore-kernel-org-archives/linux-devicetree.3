Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491369;
	b=4rxywNL/gZ4YjbiWJZ8karj7BJavPJRves4ndnuZqHu/KkENNjYoyGUMtEy7EL1Nq37g
	 7BJM6j7gvc1hRSthQnL61sHbuwXoaTmqtWdT1eUuGAfqpIf9KmXKrm52PsEK3yHyVhUaa
	 5eImifWEmBGq5B1UaClEWfPUY5aRsdNKLwBy5+l5wBYPXn6wlWDG2vEUVrHGe7id82lWk
	 K+nBEF0LSwitt4MuhPmgoWNSV4TjMk9XEF9ZfyH1NltVUtXwPGmDvHokXUSuQs8fK3FaU
	 g3XyUyOph1Ijg8fhoicT7WJWAxqpuok729UlqaKPw6sYhZz9sJV8ORm3ki6bdKDBTcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7j8baFEx/ZAqTtUcAigR5Wg2gPu2iILMOfrxN8yJSpc=;
	b=PgHm5L1qpvIpdY9k4IMbWHVbwUk7qeYQo6/46zwRV9d6ymusv39P6fD40VK66JX0O3K8
	 AIZXUAU7LFlWAO1rXGki4D0JziGVc8zAKS4u+yTJbb9gO1f/rR2qtJc0IQkYD/wejLK6b
	 EyYZ/9HVhtS9kg2mqLl+ydAIByKCUpOyLn72SRlkXsGjmBsmJHx8hoo2CJ/+4H6oA/rzh
	 sL99v5Kmf58RFIoFn8/ryA0W2oOAOVDZ+b/ds6T7IFWJK5/O1B7Svh6wHyCuyPvsbUU5S
	 e+SMepcQoekLa/+rK13NzrOsxuqBQAzHsCC3a5aeWwlAhNGWgyoGX56UozNnvclkxNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6cj6hqh;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E677606A32F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E677606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6cj6hqh
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1373130a91.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491368; x=1797096168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7j8baFEx/ZAqTtUcAigR5Wg2gPu2iILMOfrxN8yJSpc=;
        b=x6cj6hqhSSESoUkcXmDC7cDEr+I7XYKjjp8tAn3GJukB5bZ6jYu3oC3baCctz/U2tf
         tO8CDnM3AcnkyAM+2s3KhVWFRJekvcriIXWHFiEt2UWyoNAG61mKDhjL2tOITHIku4bZ
         Mo4j1J49kTgOHKuqyRxOvaWHg+8aUrsjNvDTFcNw9gF8kpYaT3NQufHV1WVL6ZnyQqJL
         YhEgCYpltMSLWpMLh9iUSuFc+PhlCffhTTRZv9MwO6/bCCMAyZPWLUFpu1gIEZMWNcE0
         2Wx2QxBgBWDM+MrwDOFCAnP1R/4j3D+Dzffs3xsRE16nj96449cKNCFVeK8QOcCcFste
         hYtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491368; x=1797096168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7j8baFEx/ZAqTtUcAigR5Wg2gPu2iILMOfrxN8yJSpc=;
        b=LwR4lbVKgLiWUhOkHKDPcc+f5DLMZc3OqzKlWp84eAnX3voUYAyBHn9ekhj/mv5SGy
         X80f4F9sCG01LgjLJlRF0jP8xQ+ej8qP1JIia5JifNyaVlyCA/rut0Kjdlx7wjQXckHG
         E444fHlL3kmqweYTJQu7kpzJK7hoFfB7RagakZc1WqiSJtMCIywQRlV5Z86M7IzuOCyZ
         3x9sIJiG+S6lvRWtRjhc52jV86sfFB69a2N2fWjf6l2QAC6+V9vpK8fCFFbhgI4362YF
         pTbl5REaNcMGrYHj/tX1Y7pnvUPWjHaW11fLBKWSnnsprOi+j7P8rOK2wAsLU6ytZ9v3
         +34g==
X-Forwarded-Encrypted: i=1; AL+hErHvAte0YOGAhSMMf4bbhCWK9gcUNZTUxE6cs4J31WF99+RvoxsjYVyFYeUahacaFZ2VnmoOY/WAHGks@vger.kernel.org
X-Gm-Message-State: AB4q+uH5G19yOOP0kx6gi8A9e2gmc9c+jJ6hfpWHSU49+LqW/GHEmiP3
	c/oq/btiscL6JdCdR7pX23avVotwW4TqKe8vnmakc1A0D96d4qAQo6Kd
X-Gm-Gg: AZFdTZc3fymaB47Mph/8W9/v2Y4N/Wm04YsjgEFA0TpSVxZLzaxTHwwcf8VBtBWMitp
	A3bXs2+ey0YLDsagOuErErxHn40//QpE11G1vXCiI+iJvyZN1dC2JRqd5CydvFsQaKdMokkAkbP
	2gFMRiO52D+iqFy2Pm9crm4X7MQNB1jQWwLCqOiRd2ChYj05CMkVOf4+K0OOsxfhXOyrfE4wv7C
	BA6g2mFAvcnjwb13bkB0wuLPeH8v7OPcNDSG8XdIeQR3CKPW4U0wupClExz2h+V5BCLjUBBGJmW
	LeVvazMb6VqzEo2MhvKotJqvD+dsqUUYbzhkybtjm6XhlJHglN13klO2G0lkTnAR0k25EwLBrIc
	S1OV2dt2nuV3hW8PYitGfmLXAMpaeqtLNpS1EVcGu0b2h3ikY8irIE1VI8SHxn1C7cIdt6n9mSB
	pC4QGN1BkpDMAktDV0cjSgEpvwH7uxFyjNNrssPtrL+LrVnICJnIrkvvwv4CzIHycAzDLWXrax/
	8X3KBbjxXvGS27yCZzTqWwqLyQwG/2aD1amvCS8SgYNg9uhf4I3jtPIvUNRNMk+e+XfuWBnEMag
	BFL9BIoiSVl1Jv1jhrXbwHON6q91irvQfl5cNVdPg1O1+eD8ujvOKJ7QwYiA7iainOaTGOtW1Jd
	UvHDH8iDLMqxKZnf8Mf8xndMGh+vxkLwvDngAoNevQOAq
X-Received: by 2002:a17:90b:4a06:b0:3b4:d22:8601 with SMTP id 98e67ed59e1d1-3b5e063ed41mr5536825a91.23.1796491368537;
        Sat, 05 Dec 2026 09:22:48 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:48 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 06/13] dt-bindings: net: mediatek,net: add ralink,rt3883-eth
Date: Sun,  6 Dec 2026 01:21:45 +0800
Message-ID: <20261205172152.3142989-7-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

The RT3883 frame engine is the older Ralink one. It has a single
interrupt, clock and reset, and like the rt5350 one, no ethsys syscon
and no WED.

Add ralink,rt3883-eth to the Ralink compatibles, with these limits.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index a7291852bf..5c3ec3b3a4 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -25,6 +25,7 @@ properties:
       - mediatek,mt7981-eth
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
+      - ralink,rt3883-eth
       - ralink,rt5350-eth
 
   reg:
@@ -440,11 +441,41 @@ allOf:
         mediatek,wed:
           minItems: 2
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: ralink,rt3883-eth
+    then:
+      properties:
+        interrupts:
+          maxItems: 1
+
+        interrupt-names:
+          maxItems: 1
+
+        clocks:
+          maxItems: 1
+
+        clock-names:
+          items:
+            - const: fe
+
+        resets:
+          maxItems: 1
+
+        reset-names:
+          maxItems: 1
+
+      required:
+        - resets
+
   - if:
       properties:
         compatible:
           contains:
             enum:
+              - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
       properties:
-- 
2.53.0

