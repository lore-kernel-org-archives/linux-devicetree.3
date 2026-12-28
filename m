Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468519;
	b=t9LkK6dF1kByNLG8vcmvv4Yyg72H1Jsjc83J5MIqbxNx7cVPFOSO9kH0SRXi6niHu7zP
	 UleB0wdXu9CdOQACrWT8yKXBSfcQ5H1Da32Hs97zb3Fo7MXkHOTaXTAti2q4EaQShDomh
	 fkhdUlMqgGCyno7wh8RrmmaAU7ebbaRf323r8PUcAI2IgC8M/iBvTAL4IacdLOG0f5trI
	 NiyM/evCg7+LKqcMK2ruNx49s1W6378ttdukBK4vQ2R5B0OCZGqh98E/6c6+c8rfGJC6Q
	 CE5tSrW4iVMvuh0KEHPOoCQW8HJzzRlYAd5O8YTnwemkMjreqJ2VA9iQUpKQMSasz2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i74iYvy3n7tigCKoZQTiH5NhZ1XPfDZhKxg/FungeL0=;
	b=CKIGdaHB+RHsUsrRAIXgjaRDnQI+/gAXGt6QqQFIuHP7JaNPnXvqGeBh3/CeFtcidDYI
	 HFJejSSOPEbbVBvirA7b+ea9xzske2QN33nRLXQSxbGnvwYJasPKTtOXs2qwS5oJ1htVB
	 EE0ayjZ3f/3ad8YzpdnjS0qin2Sqn0xXXBNyqwaC7jP6UaRJjXGiZZdfx+Pqy4YKsCfVd
	 MbvamWbZ1yQRfv8JoXB8QarIzz2vGZdqF2QaS3vGrcN0VlcbX4gTbUq6BggLjyOgDviWy
	 KMLsu/1Xdy6WD4ssXedDnW53lP1jtE5bm73dnio4NjJsoodRe67E/zwAmlZiTqD3WFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qnuSbmg3;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464A4606A690
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 464A4606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qnuSbmg3
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c530a7692bcso621178166b.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798468518; x=1799073318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i74iYvy3n7tigCKoZQTiH5NhZ1XPfDZhKxg/FungeL0=;
        b=qnuSbmg3shUvXLNGWCrc58BEMOX17n8MXLXfxcABwfaH3dgEQ2qJgkisQZ8EvI4Ir3
         dHZPgFN4nW/mkqcqFtS8qmcP/hraMJL4er08LK+E0ZPLZr26jsvl65AAJZBvpWkNd25a
         GlEHBv1AdiFc5Fosr6Kr07XyY3Gd9oxjJyzrrc95I/zv+MPeooBWQJt89f8OMfFAWJF+
         P0vW3HaqfjywTncQJEnNt1UfewvB3bFBkqbM3POAV+qe0Cys8oYdXdf3S+ipZ2UIYSxF
         K37mVbwFhm6+xwFGJ/2Y80MO6F4PXCs1lNBpZrL9QKEDxKZc2Y1wPKe3d5q71MxpCQXD
         m0sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468518; x=1799073318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i74iYvy3n7tigCKoZQTiH5NhZ1XPfDZhKxg/FungeL0=;
        b=Bv9QY/YzMj+JmLcLddW1ecC3p7Rbj2RAsEBFDoZA0EnQXA48L5SZwbJyldPh0Ilogo
         owMhOK03kicL7A8D9zdsdSS9On0kRJXPNtrucRS0j2IL6An4Hox8gXhwPKMRoqE6WGhx
         IYIS/rZvdoCUlMCPEtkfH+etqajRtjgHqJgtK3K9PGvMikePifaaX4HKueVOF1i6+j6/
         3zQHKSgT0ffHFSRYUmpiqFOX0DBke/ERpgHG9D87NNDAS42uRFxftL78LOeAulSadcpL
         zpZVpmasbuSsNLm9FJB5/2KEMsW/f1R/8CQ5XKN4k5vDOuPUXDsCtKWsQpkSsfBzbFwa
         bfXA==
X-Forwarded-Encrypted: i=1; AL+hErHv5ANh9G15QZR9HXuinwnNT6I1IbQuOCz5ECNuR6ZFejHEW7EzCr9Pt+B25A4895gJnzWCtmEmOyBB@vger.kernel.org
X-Gm-Message-State: AB4q+uH2m7DwZJvChL1K+UybHqmEG2G7NjdApeCuYOLOmltGdLWWCk+l
	J2NANzDdpXkkC1GLKkUX0Jm2SSUMyxYcV2ejFvHBsKBI7/EnmCG0MzCeOW0sICWzrA==
X-Gm-Gg: AZFdTZfOg9/FuPA3sXxlWZx+65dh1yYrNcfO8msXNkzflLlEgMrLoeK1fHVqONu8dYV
	e9mFxRs4bvD8S+ybOIeeVow+qZGl5jjoacbLogJTFdOKKbwYWTCxUs34Vo98NpzrpAVyL+/qsDR
	XFb18MIXmM4p2TTDg8su/aX9VIEXF0QO3gMbHM0GiXVzlrFOTVaV51livw4m/5y+LjimpzCanW/
	wYUx3KxbW17bgqfntsJ0Yiu56cj6GMIHO7wLw/nWITFdVbJ9SnwnIl1iqPfocFRuMNfKKIIAK4/
	/JrVRdXxhRcUoA8Z93IB2dDvLFrfr4eslcnVcu8zfGKr4XHsQXdqfZ4+Q0+Q1bKliffpRZfjtVS
	lbkFgqDHecAks3uFCa6gwxoowT23+zafwXIyEpENg11I6Vot3Z/g1QtVul6dt6SipXWoiIk44YC
	DVxabW7bPD8dOld8qta1a/ysrWDqnVn4ase8tpSBzStHB4DFlmUNOByAtlcBF1k6M0biX1mKK7j
	LuEnE2AqyhfJQtBEDj6GGTp6SMH7RP15wOPnHQeXy3wD7nTJS7R5OnNboxKnklTh54Y+Cs7XX+h
	TPLF+3H/T3qfN3E5/Pbrp+OhVWHpi8dscyAjGCnlCTDHcecY5GPAtY4gwvoD+RiJpaI+DHbW/3n
	iBn1hl4QIouNpe3IFzOBp3dSpDd2hzv+HZvFwBAFbZ5MvxLAoLfo7nuT60FtFYFiP/SGXWSn+bk
	QUNDeM46pCqsidVNfq01bDpsUB09gvygsjeTwQtudxE8q6wdW3uBBy1wkKUQHTNOgEq8xriWqbg
	Ly/C59OX8RU95a/3G2zQRYnK0RNgKqUKZdbG/FdGifAuVCB0NHEJvy3dK3vQeEY2RXKpktjx6Xk
	cjaRNJPstJe8s5W4eL6R3wJhZzhJeo214qpulRrveguhYL2EupuA8pTCS2CJJdc6
X-Received: by 2002:a17:907:2d08:b0:c55:8c17:378c with SMTP id a640c23a62f3a-c59ea811475mr1126891166b.20.1798468517679;
        Mon, 28 Dec 2026 06:35:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbe8asm774592266b.13.2026.12.28.06.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:35:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: leds: lp55xx: allow chan-name in a multi-led
Date: Mon, 28 Dec 2026 15:35:16 +0100
Message-ID: <183ee9a2e82c6dd35a7cab3fdfa045e6d636b143.1798035621.git.julius@bairaktaris.de>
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

The driver reads chan-name from the channels of a multi-led too and names
the multicolor LED after it. Without the property the LED is called
<label>:channel<n>, with the name of the I2C device in place of a missing
label. The binding knows chan-name only for a single LED, so dtbs_check
rejects a board that names its multicolor LEDs.

Allow it in the channels of a multi-led.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    OpenWrt's device tree of the Zyxel NBG7815 names its nine multicolor LEDs
    this way.
    
    I used Claude (Anthropic) to help write these patches.

 Documentation/devicetree/bindings/leds/leds-lp55xx.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml b/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
index 67637efac3783..0a447badba635 100644
--- a/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
+++ b/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
@@ -112,6 +112,10 @@ patternProperties:
           reg:
             maximum: 8
 
+          chan-name:
+            $ref: /schemas/types.yaml#/definitions/string
+            description: name of channel
+
         required:
           - reg
 

base-commit: 811324a0480318c72c662f66b2f895998ded4be7
-- 
2.53.0

