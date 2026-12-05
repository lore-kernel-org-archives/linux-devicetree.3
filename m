Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491364;
	b=eOGG9R2IJnjEv7RpeiFwbsUghnrP8Tu8tvqiqZHdEKvWmKMIQCz/mf9QSyEBjPa13F5Y
	 EHlFLh1SqAZWVV+7s2DKEQafjTZ0TYbj+JVv6+VfGNpe1f1guM++gFCxpKikol7MwDnGL
	 /gOeXIZj4vYZl7YQMQAuzwm+in01HuyB4j6g/p39nNSobuIfUbDPbr+GqvwLYdHdEXwJJ
	 lBzw35uHVGkIC/WpriShxdQ0BvFDitYGfFdXbZaFaWUwJCYVBoQgb2hhYY2YVeDEdF29G
	 hTrHMAv6jJFjEHC9IuyiQpdzpWbsjl3l0dnvCzvlcUlLeYCxuXY3THsN9SdcgQuJg4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
	b=GDo/m9Sv9wvocqfV02xI5mLyCRoGUbyJ0qP54uFBrFgHUwgg2WrlVVOG2ND+hGyCOqZK
	 G6C0vOBs0/B0K7AhofFsUPSNL9WurWR8K0gCnpvoS9tNym7tJ46PKNL3m7b2DAjknWRwR
	 6jlR1k0/6iXapKCgY+i3EIWbBVT1aOd7e79c01X1EEEa0++MGMEXs0E0jNZ3NQnSj6FbR
	 8xcs5VRjDketuPwHNF6Sdu9g797Sb87dyJBnz1TpxYu+tp4xDJ8Ec2nRpHvUsHUdkqz5T
	 d/XDSiJxTSGi5ln0dS4Loz2u70ntd7HYdYJp1sUpD48oQVF0Zca/NOLOZHD3/ncNKAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRS+sbXy;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAB1606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAB1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRS+sbXy
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so1316967a91.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491363; x=1797096163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
        b=QRS+sbXymoifG2y8AufidqRiW244bZFmjvFnA//AhNussbxLLG5PVDs1BUUH8B7EP+
         P94XrTHuLI0pNGRdgGqzvyjQt/lX/LeEEwWDqmt+yqqNZFR7xNrang0Ow3RlfE0/F9uQ
         qlh5N3Qkj0avPmhLc9mR4hjhdz/S4X7+Uabrq4UKbvIgbDdZKBmKlJYqXUFgSNFyh/fP
         O52TppBzBC/W8oaowkd7VIqTIMajpI7c/glGtsWxMup2pv08dcRtv8vvSVrEUkNHm/Ix
         Gnj6fcHBuSs/LEPudgCJ8NhXZYd5tMwFvvFgn7tE2OH9fEa9B7w9QuRzFHf971SUiNlw
         hPfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491363; x=1797096163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
        b=CABuw7ULDCRxsChDBJxxlSaIdSi9igCtsghLqwdFXXYHca2qUfqc2tzsx6qxxZbubp
         FJzZ70QjyClsFWjNunlqPL4R1t8cCePDZ7MP+jMoFksDf1VFKW1NWwujdsqBV2808TuW
         6EW0VFlgMorICMJ8zwh6hF0ijbL5vqQpujhfscesEh2futlyw3wnSUyw4SYQoSrqkxGg
         /JmD3Rjz7/f9KP68536zhDlhx/+riY34RRnVSozTxLAc6sTHv/n29iiJ65ruDYHxbVnk
         OCAOwda56ax/RuVAhVCU20y7mfAd9LOe+/Fs5KbimQ9stKJAFM0zWuqeo8Wd+ivN3Yg8
         khTQ==
X-Forwarded-Encrypted: i=1; AL+hErFamm9fKzwkqkteaJPrq50kCQf2+y8rw5OiqOe5RTNG06cc1LH+RGQkfUMKr7KRMnPirVyXrQ9ltji+@vger.kernel.org
X-Gm-Message-State: AB4q+uHgcVuVaWajSg6+GV6YEmBI8200SuXRwObKwE4t7IeA4qk0Fe/u
	Hndus0Rx8Juf5HrzfPwZLyIxkQ46njcl7Z6COSLD+Fkly/rjk1e8K8se
X-Gm-Gg: AZFdTZcSxSTIttwEyh0zAtS+hRYhKuQopeXapl4bFxpYNFdHxuEX6GnjPkCtzl7Tlpt
	Q5VbxKHQsIUtSuKLSrQY0fnLH1Zvp+M0iY7hRrRmFcj8aVaYNCKsN9y/RY20NfmkqP9+EI5RB54
	d/FPcY69n1h6iIkCL92i0jintHE1gbq1kHoBBYfsmo6k/gHZ//krU8AypyKObKctT013Be/2OH/
	w1zG+xPOLJnjDua6tJe4xrYGsuoaYYMpsgN+Gf2si2ISvjyLbCqdxdpeq0wFfhCzyTCOmGJ83hi
	IHWeDkbnPADpBxjT147RFCFwpvfpCYjKsbpvJyg6ynGPd1IxzHoO/5E2MMsbpVykLSSkxguc8pM
	f6S55KqoAypb6vL0dXXLDvGL3dxaeA4A+E61sIBPPVma8FzSEd/ElA3pz66J2JyZX98n1L3INKF
	B5waeKp5AHatcID73GXOSQnetiqdMXaoLnxLYfXkx8heWvyEbKZB9er+ZzV9b1wH89B5VJ3s3va
	SqesNaTbEAMCDWxygAIhmwHNofa1pHYMXBbiUwL6bcZtEo0tB8WAtEkoXYenlJPy7PPWK5Iv0kn
	spILFnMBnjEswHAjNnaAiOjcUPNY1Hw+K2aBu+DP8x8CWaIt2QB3NeGv2DGxps8f9UvbpeYAV4o
	i2ZMvgynaRnIthz7h088yThXXyg9kLuAJMsMPrJYdWcKE
X-Received: by 2002:a17:90a:e18d:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3b5e0653237mr5283185a91.18.1796491363304;
        Sat, 05 Dec 2026 09:22:43 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:43 -0800 (PST)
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
Subject: [PATCH net-next 05/13] dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints
Date: Sun,  6 Dec 2026 01:21:44 +0800
Message-ID: <20261205172152.3142989-6-hjf3108@gmail.com>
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

RT5350/MT7628, under ralink,rt5350-eth, have no ethsys syscon and no
WED, and fewer clocks and resets. The binding still requires
mediatek,ethsys and at least two clocks and three resets, and allows
mediatek,wed.

Only require these for the MediaTek SoCs, and disallow mediatek,ethsys
and mediatek,wed for ralink,rt5350-eth.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 6bbd83c6aa..a7291852bf 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -31,11 +31,11 @@ properties:
     maxItems: 1
 
   clocks:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   clock-names:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   interrupts:
@@ -58,9 +58,11 @@ properties:
     maxItems: 1
 
   resets:
+    minItems: 1
     maxItems: 3
 
   reset-names:
+    minItems: 1
     items:
       - const: fe
       - const: gmac
@@ -442,12 +444,30 @@ allOf:
       properties:
         compatible:
           contains:
-            const: ralink,rt5350-eth
+            enum:
+              - ralink,rt5350-eth
     then:
       properties:
-        mediatek,wed:
+        mediatek,ethsys: false
+
+        mediatek,wed: false
+    else:
+      properties:
+        clocks:
           minItems: 2
 
+        clock-names:
+          minItems: 2
+
+        resets:
+          minItems: 3
+
+        reset-names:
+          minItems: 3
+
+      required:
+        - mediatek,ethsys
+
 patternProperties:
   "^mac@[0-2]$":
     type: object
@@ -473,7 +493,6 @@ required:
   - interrupts
   - clocks
   - clock-names
-  - mediatek,ethsys
 
 unevaluatedProperties: false
 
-- 
2.53.0

