Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985031;
	b=MVBLq4d5y1fXu0XnnJ+aaP+0ZffjWV/Y3y1u9JOAQBq3Yki4uD3gF//DZdxKNRuIgfVb
	 27EFuLT22UhCkKxKyZLsKkv2607f2QfXWoXgEh5/+ldVzbNHAxFouzN7qmpZq4TSClaIL
	 IdIyga/bzzDKd9USh4efSUaFs42K4/qxvnJyQEuXqA/djM5hXf8RsbAe24z4U6NVJi52f
	 tX/OA7lHGxkayM3T5HID7O5bWXkGC6p0jW62P5dQY2YJ3xCvNxVR3iuu1kc4gBMC6Byhr
	 zS/AEkVoA/yuupUVU2KOmIvaffwp0X7WPL/IwTD+yscDWKKPlVtQWMVhEbxBB4fw14A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3iuZo7Z4pWe3s5hKNE9om60Hgfk9YJD/8EdcDmY5c8Y=;
	b=s1eXo/RMJTy+2Rl9rX74Vv+WNS+Rs4tIcaPxxaa9Y9/jnSpf5UOT+Ic+D9If3TRGdirk
	 Cd4WnGHpixvI4jtCHXp5x5AfP23a/znykAarAvlkON+1lW/ebRGHA1TwGAmkum709GLO0
	 rgRgJfSjB8p/e8b2c0iiJ2JVG+zgsSvPCVR/qkvfK+sTmT9ElnN27SGT2KHwpHzInbhJw
	 F08rVNm1CwdxwcmZxBf8sg6K+FOmClvTbXz2XmpRcKdlYrYCEk5DHn2sdkr8AdAjrqAlz
	 hyYsKlx1hRMIcEfpJZe3d6qXPBqtSJetLKMaes4sOxsi1ErbeQfFQekUceIlX26J2aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cCmGDT8;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94567606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94567606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cCmGDT8
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so546837b3a.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985031; x=1797589831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iuZo7Z4pWe3s5hKNE9om60Hgfk9YJD/8EdcDmY5c8Y=;
        b=0cCmGDT8TDpRSQPk0TVjemUjgMs9QnyF6yyaJZa/axOnxG5DVoPg38Xl/joYayTy1X
         QxEjCaNw2RV/77w7DzyOMpH/BB7DasjIfNfceh9SbSKFwZNpsLc6IStjPv3Szs2+cYVh
         JovEPItI60KoZrfsiiN4sEG0IwQuAGLW9kqIVEwlkvKiITcwr+FWmdRbvMkHn6jUw5lB
         iEQ+o7MznllDTvpCxBJRdYNtEXFNXBEXN/wwMPRIaB+vT9QpLvJiSxsAzfHQQQCkHbJ7
         MflK/1cgY093UoebJqnnVjbIYzv9Cz/Tc1yr7JjzkWg5GNopL/GrdUsLl6Vf1lgFpC+W
         R17Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985031; x=1797589831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iuZo7Z4pWe3s5hKNE9om60Hgfk9YJD/8EdcDmY5c8Y=;
        b=klhmNFVO1YSORwRReC5WAemKaqVneTQQZ6k2t009mE4+XTgtaaWTFO4j6/Es/yVbV7
         LWwv04VRYUM0nyoYecI0XAjNPnykGNvCCBKUlRfOPNWdH9qGyDrsdNqrw903V2vhE3AK
         /Lk+m1f+UFvPi1YZND7EUDOLfw+BiMaaBkH94H+i9Yww5e67sQcXalo7YADvUAUm2pXW
         3Gu8Q1a0G0SBaK4tOHKszZdIdOll9pfI0OugPErBzPBC+/jcoknZgoqN5ODoPv58ly4V
         Ia+mVooWKBsjh0CyKDRsKHvvGPY3eHgm8zm0gQXa5mH0iwjm5+Rk3S/VtnEB0rOgliPk
         40LQ==
X-Gm-Message-State: AB4q+uF5w2sbX6He3BCkw9F41h9xcfOEBu3NBNbVvL2Cfq0ntmYQ/Bsv
	j6C8EOR3XRbvtjLKp0+xf0iftsA/FnG6D3JL876QXosRc0vPrgZIWTIt
X-Gm-Gg: AZFdTZei2e6IJl4RvpbElXlXfinURIl7/LrVSKej4NdCAl7GqAMjLnqewd4zzyJHBb5
	cbGHnIBhniKU6RzawqGmQWvX3U73vOnmK8tpsHYYC0hR0U//qg/q4MpTsdKEPCcvWZNQzkUafqS
	Q8wUkN9QaxKdXPyaby9vdO2SGYzcM16PaSppb5gMbe6tmTHl6eY8tAj/R1HnBapey8GCPFTtGvD
	6vP6VKZI+uKDrUqauAn/tgk8VrBc6mRI+x85YcVRF/UJd1v44VPJI79U331swvKs2+p9snQ1W97
	jARu6nMJ0Urwrz7d2ySGmVLjcaLWyDguhzb5gjRCouRRs+vlwdmCVVRE02ayGW+blAYV7dLVJ5z
	xC4qwBtoGNr3k8aw03z6LyzeqLGzWzal9Ee/NB5O19U/gCbhICGq7mixAuIvZqchPGTnnW6VQ9t
	4B2IX3bNlT+M5sgXHCDAJyJHJ85X/y5Ll/ZVy9JTyCJvCJuZbyrPPlnHetpoWKwXfStyWC+raVe
	5WLSJ3OWJ/9RzhNiWP7hOPUOmnMyR8yxtgsbuHKm2J5vzG84egTic6oObUx0g5IcPu3lCl4Q+dY
	SpOy0q01C8PAlcCnh/TOAeisWxsPsIr2B0K6P9FocyVbhUEWARlb1eI8BhJxaScrGJYLqU9ixGe
	hEgzTBanYY9YJSOw947T8uj0/
X-Received: by 2002:a17:90b:2e04:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b8ba85a7fbmr1874483a91.54.1796985030797;
        Fri, 11 Dec 2026 02:30:30 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm1953004a91.3.2026.12.11.02.30.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:30:30 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>
Subject: [PATCH 1/2] dt-bindings: arm: aspeed: add Facebook Baliisland BMC
Date: Fri, 11 Dec 2026 18:28:20 +0800
Message-ID: <20261211102821.1874867-2-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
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

Add compatible string for Facebook Baliisland BMC based on AST2600.

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index dd7996960de3..0a5df81f4abe 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -84,6 +84,7 @@ properties:
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
+              - facebook,baliisland-bmc
               - facebook,bletchley-bmc
               - facebook,catalina-bmc
               - facebook,clemente-bmc
-- 
2.43.0

