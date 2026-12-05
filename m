Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491401;
	b=JE9zefAoLNLUwoEtRRswTXdR3AAJ6RHa1RTBDMSsMX6qm15om0jR7mYSUYj4f5Og5r5U
	 S21JITeHtwojlJ4aCAB4j9DNRXhix5ify5dvWa6uALThIMqZa4wp8mI/zfwUV9JLCYqf5
	 t+80bEGaDwmV83+b7miihbyvbKtkEKYfEOCUYLlrRcSbN+LwI9kF4irkrgAKed4pDJ6Bh
	 NhUwGrZ2lxYQRzR4P6ezssy0KSnE+//Ss/rFekcKtL5y8pMGqyPnvVgIvQkMJ+/CMV7fp
	 dB1zgg9oYBzjt3+pRD8CnghDSFIm+8ez6aMweOn4F2ZJMJEkqs2azh/MPcO3VLg0L8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
	b=RToFXt9qnJj4vR8d+0h7YOfl41SEE6lz3jyJtbxXk7XhO/hgqRSnMMnbrn7QqYAccaB5
	 5IjXeLfpYW8zxGbRwawTvty5aFIz+rQaB8Am7OdiBDG7IgelF6WbjOSRsA8C6HmJbn7n5
	 DTRb2H5Bi6hgtO7V9F1ITqdgy0ZkKjfrLlUzUimnVKwuNjIqjWGXwdefxUE1JnIw+BHmQ
	 qNkCRKFNJ7TrKyc937BQBJbGxrtXVwE8N+esgd6tsajsjc/QbLhT4WRGkt4aPCVESCTVq
	 qt4ucfPNPs0sLOVt1ylnlMxFKkSw+sI8AXweTEy3hd4kaogR5TPWxKYXrihim86bBJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m52OVagw;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57EC606A33A
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D57EC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m52OVagw
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso1124952a91.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491400; x=1797096200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
        b=m52OVagwna9HCw5uX/QtxkMDf46ov5OoZ0bsU/W2VenAmy4Xbk2GxRVJZejDJhX/Bx
         jACclhbDj4nbSnu2YqmCD1/UeIH74IW8GU87v8izFx24XBDaJyCF7wJPpwcghFBIr87S
         IO9tf/cxnnEjtAhxYGLwyvnEsB0x0JJXnE2Pyt8K/kHREh1K6ndltiZgTZy2Gcodh8Ai
         Fsc5phmFFNA6YrZqDflV5BLyAuvdV2/rY+K4cVUej3tAqrNZDhusl1NUKz8X3wN1pQjG
         pJViC2/Z7EOHVg/454HCOO2jeqgzhBFydZwQKQcfNvk3Ww3OL6/X8eMr0JFJGNvlYqGM
         xnIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491400; x=1797096200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
        b=RWleik/C2lXDap1FUHQdWbqdpbP3zHEmqpCEBcYqyh8FX7m3SfuFSuyQm9hWE4K1CJ
         uBHOOCd+6zIrskRRsXE0pnhTeQCSFThB0L00HbHvPb3fBzA9FgBhvo5k5YRysPDS3dfa
         xax0KLhnzW55Fug2o3ztDwfQhyP3P0sNSdZE/x2LAvaAQQmRhirbQxbY5mT41NzNiM3Y
         Csvun2KKSmNqFv9FopzbOPJ3kqIHx/JdizptjegQdnvpDFyRKjSLKe4kNcW9nqK/SBZr
         mzFCI8h3Ozz6s7QHZ6rQeBmn2NpTC7F8tzSVYYo0TMEBhmvC7JH1FHU+FKgqIwZTUqpB
         YMmQ==
X-Forwarded-Encrypted: i=1; AL+hErHB9O624q/cuYjhh9YZQvj5K4YCq7Nj/kh2x32B4qrFb4YlJ/KxQHx84hE8INNE1I4mh4A/4opwc/dw@vger.kernel.org
X-Gm-Message-State: AB4q+uG68EWRrM6JCwykfG9FyNP+mDYJO/DknQcu/gox/33MPxa3zyhJ
	eMZTDqOfFqbqqYwsMGjyndoPGwKkDtzpd1P/kTiZRAi66k/7IXNk+Lg5
X-Gm-Gg: AZFdTZdeahtt4g51FSrJVcCVpGj1JZQJi0sfeXIFVD55OMypgeCzs6jpmnTLMiyW23b
	i2y+vgV3wESov6YvvNDwVhn2pL5s7TJMHmC3UR2eWcKtucdIJuDQciRaccKcFhWbfJhq4MUUJ+Y
	okW4mrYc3oY5xQkyLwsRMutAZLmvRxhb7DXazEneRpm/spqa8jkJvnIVl4hY2NOu4tonPZtcGnB
	bFlVz9GRyC/o4vRCALDIMB7l3dhiS9WSuVLjSZRSHS88/6ERBq0tZrl7NqfjTHWpiU19PY/5UCy
	BPiMexB32+U8DB7pfMQRZbjdKXq4XjTcwGNdEplqCkkEDHL2S/4/MbxQe0EReAF3FWBNnCpF6O4
	0nMl2AlqyJfoLMAzEEL4ufXbHq2sn/6m41Z3eqWCJomuynz2dkSAHlt1cJqU2qSXJav59oo6Tn3
	aM5GfNwv99eu9b0PeWCZsCz/OFPbkRcb066hMGspcoLbO/Ire0RDPyniOIthMKLYNIRpurG2dFt
	zMEPaWwz2alt9VdPODq02cL7ATqT/rfNVU2/m8tliQPRyV9FEEhQQX1Xe1ACu+7FPaDQDb04OAR
	Oo4ZPZMyWYy5bmOSMwFYhOAu0h8Qr7Gzppi96VbUd6pLgJbkl78K1XjBlN4H0ScytrPsTQuVhOM
	1EMEMI+xmaiqBrrI3ZkD7AlVWZ7Z6wxsh350jIXre+0BeLIg8o9DNU2Zy0DZ7BMQlWbI=
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr5361194a91.18.1796491400206;
        Sat, 05 Dec 2026 09:23:20 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:19 -0800 (PST)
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
Subject: [PATCH net-next 12/13] dt-bindings: net: mediatek,net: add ralink,rt3050-eth
Date: Sun,  6 Dec 2026 01:21:51 +0800
Message-ID: <20261205172152.3142989-13-hjf3108@gmail.com>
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

RT3050, RT3052, RT3350 and RT3352 have the RT3883 frame engine with a
single GMAC, which is wired to the embedded switch. Like RT3883, it has
a single interrupt, clock and reset, and no ethsys syscon or WED.

Add ralink,rt3050-eth.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/devicetree/bindings/net/mediatek,net.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 97eb4229de..ff228da558 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -26,6 +26,7 @@ properties:
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
       - ralink,rt2880-eth
+      - ralink,rt3050-eth
       - ralink,rt3883-eth
       - ralink,rt5350-eth
 
@@ -448,6 +449,7 @@ allOf:
           contains:
             enum:
               - ralink,rt2880-eth
+              - ralink,rt3050-eth
               - ralink,rt3883-eth
     then:
       properties:
@@ -479,6 +481,7 @@ allOf:
           contains:
             enum:
               - ralink,rt2880-eth
+              - ralink,rt3050-eth
               - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
-- 
2.53.0

