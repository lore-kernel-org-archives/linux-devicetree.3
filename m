Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528763;
	b=Tp1/JJyNnAB5zCGRBU3129KwijdRRRHU8N3eEfyL9ZZCru1eZeMwPlvbt5XLU8Uv/Wpn
	 E81byFkHC/64poe+SgTpfH57sKyNvP3LhG5vhZibOXV11mzz2T4TvEJFdgQCWKX0Ai4Z0
	 QW0BXyrTEQ0iPE/W6LBiN2g7Fhp4V9mzg4KfC1xbfLc2GfbWM2QyxlvADmNvBU/86oPvN
	 JStvMkWc7GAGr1HkqdK6LH3kmCMBa0WPxve8bgWMS6iCqYYpA1IOInLbummwC460lMKVz
	 eWVfn3LGNBe/TA4+rZ6TANu73w6AK9C0qmnK9s0Oe+IK0TIHqNYtNB6yY1CYZ+itkbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
	b=XYDdjjqgbzYfhEu6fB9SP0eupeRdBbeqNqxy59AuxNxmW0ATmPENSLVLLcN65ooH4Alb
	 mCuHLNe9PpmKog1cOcZiMo528vEnWQwGQdft73Tgc1yt40WyHnbtY6/AhT227hARzEn6L
	 8v1IQDDaNH38mvHP0ecEuv6dRbQiXSTedof2g/c+8bTWjnkMVcOWFuYmxMDcrN2ES2nyt
	 USV7igX7fh9a2oDrxiXFHnLL55PhOXBREbOpJKx+J5iV5/cAgKANm6rDTBk2k7CF9Jc3S
	 S7+3ZiJ57o54M1h91Q68FSldXs2Rb5+wbPwsLT+uypVfNcEWypfVcX2L+J9MAbc8XLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8rBKg5H;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57DA606A332
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 03:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57DA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8rBKg5H
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso5210023c88.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 19:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528762; x=1797133562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=W8rBKg5HqBB9qFLinMkj+Pwd+9wWIWds+DIz1XCinXw7ajVTStl5Uh1Wac4ZggFuu0
         Gb4eMkjH0WzOAX+te/VPv8O/QgYe6S3ActusZjeqO8BkekAXr1WlpR4W/ragb3d7AzQT
         bglp2gdBGo8a4NV6tlOm+JpT7jfDKQNq4RTyqXEpnrs5/TwMSiqzibrH0suuu9UpUPfr
         Sd5wTVl1HLRsE/V7xDy0qoro2LD/JCdVxkkJBNyRtiaFeqgQ7QeAXWD7TNl6ymtz2pOr
         +f0qG2qsx671TCpNK+RDHPFB1k1GTXKcOvV1v9L0WbitRZcJheVYPcJk5UhhrxyZmcvM
         cy8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528762; x=1797133562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=kQluM93KdFzXFX6gj63nbc/bjmk8PkXzXE10nUKEVSeilY1e+W7exwizvQbXeWau1m
         zW1Rrr4eazFCSr84zQ+4NWfvPKaPjCu/a3UbFN4Bmbu5ECdJ3S0PNvfRHbyJp9QrAUvz
         fv9eIkw4RrOAjcYOBFvaWRLhVYnZeJHlr/y7bg6gvg6cetAZvLbB/LWaMPhJVEwGH9jn
         Xg5yyTXd+nXMKvnD3j+hXGW3g14HFillJP2gJXIfd7/s1ylNcDVwwhcnRuJ5N6WU1N8I
         bj6ltIeu576Es6xk2vMGjGbAuP7iYGlwCaQX3ZxjiS9uqhBJEnuIvRAqCMQ4nJLwiKt1
         CUqg==
X-Gm-Message-State: APuU4Z8reZHWknt+T/Klor9+BNl747u/Z1ZGAVKXjZzCT9q5Cqx4GeJR
	G32up0HHEqSRIuRT1Miyqj8XWzYn6D1NeIIA7mQx4nNgBUJBAUGisCGxoZ79PHOW
X-Gm-Gg: AZFdTZeGHSHJAX5xpmF3ED25/sBD3OdSXoOBjZXPmi6FTyNbzscxgIlMhH+OO4PvW3S
	S/VSllHEZJ7zQAEDGr/KzU7ZyVMmfhigUfh3SkmkNCy29ptH4fDxcZinG4oDLvLwa1rc1kX3Fxo
	/uR/PuFBX8x4da99OpTnqUDF+W3Q0VGwxRFaqq6SSypO4JWHSRVqEeMCfyxgqgh0hsA7chEp/aM
	e7IL7TuPYdWK8HzEmKtZ85OdUQG3cHTC/PcxrIwrGJmJy8zqL4bFOaKHdpgHWuXOo4B5+kUf1/w
	XcYj5sHCPdJvzbql0alLXAjDptfH+ajJLM1yQ2McjRi6AT3rXnK0ZsJOimXkB91K8dkFWXCM41m
	fJoEbM35oENDRQMg+0RB43Rlf4l4wOlSaAqyZkm/mSqJL1rUa3waURlzilrkTWiM+wHLdmcqcfG
	9G9E2tnSGxGhbu9bW06pwLdBZjUu7KehexjW2+nA4lZHUEfrOo3CYGtrqQYEHk4AdO7lIvJ16o4
	ZzMzXWA+Mq7oM4UQNJccL2QpB384zHfdf9oHTz1JgOvTjciTAx69duZIMGBvZszIwGDaLBxBS19
	bOfVDl9kVfS3eJ/O6aGKBx/cHfD1RmRe0tfO7r4=
X-Received: by 2002:a05:7022:f50f:b0:1b5:bdf2:e1b1 with SMTP id a92af1059eb24-1b5d70e8badmr6141574c88.22.1796528761585;
        Sat, 05 Dec 2026 19:46:01 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:46:01 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Sun,  6 Dec 2026 11:45:44 +0800
Message-ID: <20261206034545.183825-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206034545.183825-1-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi
