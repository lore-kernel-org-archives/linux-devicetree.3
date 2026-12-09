Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803596;
	b=PgAHaWegnLtIVXMU7i0SgTa5YlVMfB1KH1DQ70Ny1Sa3JsYdwytt9AHBB4zh8pKcgu9r
	 3PjpayTsHoBu2hr3MX7fBmpN/o6mbBR8M+mLVzmZvc1JCbXoFAP7UcOHKb48laAqLpzJs
	 INtSvkvU726oiY8nVSz+P7HOif5jBt1WNq8r6RkUb1vbbpGEwrRQkFrdwM/uOYoLQhY7c
	 oMbKMRHF6L3qa/HIUkNb5MgkNXtNZxagAC4jM816uZS872CmqolDAg1EfYjycmZucHEGJ
	 Pz4PKv9cgBmnLreHLv4fzkUho7/o5oUNLbKFQROsCUyRaQ9bGxX4LRcIUR4AWt2Cq3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=;
	b=gsHGIUxEibIb8SgiDneFN/RkbcKQDu1IdBzM8dBUHrE+ffheRZKC2O4bF6M9aDyir4os
	 Mp7A043+4bN6bVftiY/CeK+rvpA6JzwmPjCoAmRxvp6cUVjHlWRXyaC+xgy7f1p6U39tl
	 /eOUz1R9QcLz/if7JKJx3r5BqFU5mK/JoxZ5O5EDvPpb7PnNRf89iWLer5YZrj1vR7U2J
	 ryCgFV1gUQdfMlqiGjllhPrBWEFMBjOjLQ9eCjU6oWNeRN08sshLkbsr1xMKTWiv2K4ir
	 zj9L6LQNOVjqayBmiD147fvj06xZFMTXxpEkYjGTbCUaLI8MR6K2S6Q9yYHC+S0Sfvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMWHTOp2;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6A4606A33B
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6A4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMWHTOp2
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so2937806a12.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803595; x=1797408395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=;
        b=FMWHTOp2syoXmA2PkfUjQ7md2eZ2m74S1+ZsJ49jfp3sLieVAbiEQ6X+NT+jOq2h4j
         /VYRJAy3RD3puWbxDqJ2WcN9Z2dggOLTOxnpbFr518e5Po8GesmpaeRlq61eViUX+kEC
         k+UGzUhc5MyAS53SjFUZJkeaPjlxL11n5wAdkx6rHkJvS54tFdyeL+9hYdGs+ydbuOp5
         jO0pKDhqFEe93QHUCzdjBHwualLyjVkssFhZ7Rhn+xR3aBd6917Dt02DKYa2N3QUStRC
         sLFnl8Lflq0ZN6pe2hagiJqGiF0tZ9ZfvNlv3Oa4Ulm4A90qLacdJ2JkvAKta1A1BG8f
         GHeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803595; x=1797408395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=;
        b=uZprQEkgD6f4uudSYvDzHSkzlZVXf9VWpWRpycB4awYorSJWIjUCMbgh/v4j6OhisA
         0yOMVdE0K2QdLzXKhd9VybVxcwj9gWtWYRz/heiYEainGeM9ZFLuofmAxPfdXyUj/tBG
         rnVz85eglSukK6ElitpEikK4wnbKLI81mmxaZRL5ohIfmZbpmCxvFuM5D5DikgYmPvqW
         DmNHgL3C2WylcA6aIkX3znySe6PkUZVn4cqj+rwe4M7eLR1w31Vw4FSXHFiPChl4ilGw
         OLOAfK5t7AV948lQe4IxDc/Ott1KXgOy02jPtmwfWMdwP3rkNA4oae6zGyyc/Uqr6hl/
         a0aA==
X-Forwarded-Encrypted: i=1; AL+hErHpPMF5ii/CsW62ZtnI5a+uIRnoYY/aKjkM1VGrFd1Do4bguXnK5HAajhOkVnHDjP+r5Uogp7CZuQxp@vger.kernel.org
X-Gm-Message-State: AB4q+uHGovuQnWA31Y85DvQLk7TR61xJ23JJrzlr0DPs5xgBJeSSkKc1
	0/1yecMgtOF2ANu6Za2oKFeJBjA4gklwuWfyZWnIT+9ROoP2+lr/fwn0
X-Gm-Gg: AZFdTZfJ/RU6elDoC5aHJbzaN5KR7bVe6uczFs7hP9jAEKcEXPn8AON8W1DcvypoT8j
	g49he1y3rxqI5R7ON7mWipGuUf96Sfvq742ISjZuB2X1OG3sDC7+JaCAwxA1uMivlj4HvmUCXo2
	Ap9/buaSzsNO32bT3IxhLTQ6cN4AY6B+I0hEGdXiWR73cu1ePsECPMK7+UVcC15qAvP5wBkqdmg
	BKK+F7lSWcg1R/kvqUHOuL02xbubj6BAeuM0XAXYPIT/DOHxHMuPUIJm4CLDxRwsoeByO9fwP/y
	qg1arQXO2aG4Lj9+Ug2nLQqSXwIHvqXt0xoptcXXnVSpIqXJy6jlboKdUBnxed9e7t7BMtDet30
	c7BjxgWScELJegV8MIyps+z7ZzLz5j/RnpCCQuOBbAIPP9/VF/QlP5hOuHyzBFItQewKNb/YSQ6
	PJQjATVO0uNycWt8vIAtiwWVKqq7xrF477J77FWLULQ+oaTpT2ONWzYSqjeyTBnXTq2vF6jbC+K
	2Q4al868YPx6oogvGCxmNe7fR0BQN93mn3QwDTj8l8N5/Y8WGGIp/WQLPRl2yvIrXSlYvZB0B1B
	vL0hWWkoW/vptqhq05URzcEjXw==
X-Received: by 2002:a17:906:cec7:b0:c54:8ef8:123d with SMTP id a640c23a62f3a-c557700a366mr264589266b.20.1796803594833;
        Wed, 09 Dec 2026 00:06:34 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm57894666b.34.2026.12.09.00.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:34 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v3 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Wed,  9 Dec 2026 09:06:28 +0100
Message-ID: <20261209080629.24676-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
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

RT-AX56U is based on BCM6755 from the BCM47622 family.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/arm/bcm/brcm,bcmbca.yaml          | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..10635b056610 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -98,6 +98,14 @@ properties:
           - const: brcm,bcm63178
           - const: brcm,bcmbca
 
+      - description: BCM6755 based boards
+        items:
+          - enum:
+              - asus,rt-ax56u
+          - const: brcm,bcm6755
+          - const: brcm,bcm47622
+          - const: brcm,bcmbca
+
       - description: BCM6756 based boards
         items:
           - enum:
-- 
2.56.1

