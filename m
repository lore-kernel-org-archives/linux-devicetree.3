Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624495;
	b=nCElvbvw44XAViQqtLQTZRm+GgQlPk4xOGIFjjVQfagLymz7GNhkTWFH93ShZR3ZqGeY
	 75GZTZLlSZ56wq61MPpF9mHyPl2+Lf/Ru2a6u30YmRQiaoh9UY1PsXD0AyKRmlFra/2+I
	 lPThQhHqhuDVJN0b4Cu1ocLgyJubEQ4uqYIeq6W3ThR20qNyVFIReOEDRaMIt9eAU+key
	 OLx8COB8HKTX/KLT5WpPAagmVDoPeW8iKhlN6c/u3OR9PdFlyJNFeyxGmPig0mRcXmdRr
	 CKANWyOhCF4yBetyZa2ugpGQWCUg29f4/qcEsaYjkHalkgk5OyH4ZIwfetOkX55YMNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+Zgy+ENyNK/Zm4zZw7luEQXQtdgT5zUH1CxGHc36F6o=;
	b=cTa88ZMmueGhNU/LkBJB/XxobF3kC0FURouOg8az9PaiC2EUC5ysNM6XMIpnPYJu2uFf
	 24pZHhIl/csL37s9n1TkBzBoqUygI5sUWjP7ABWNS0LRJW3ktG42lc8UJMK99yZWJndMW
	 d2X7O6UwxjgXqaTNkQO8F06d34+ApYoMxSTGGDr1JpkadvYPr6qyVW4Cih0F3yAi7Jv4Z
	 4XlHdWrvPmIwTixHUBCnAD/Oy8w+BJJMBrUDfkHURcvMq2YURLPd6jtEQz3piuLcVFfdK
	 AYQtiiQEKX3l9cXUxUjuWQAt/QOu0ldhFnk20pKJ5FihVfVi2XIfwPQUEs8mGykGcAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cQJ74K2/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699C4606A33F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699C4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQJ74K2/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1682849f8f.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624494; x=1798229294; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Zgy+ENyNK/Zm4zZw7luEQXQtdgT5zUH1CxGHc36F6o=;
        b=cQJ74K2/JV42VGdmMDxpYnSlBEUktn3VzZpIk4UId43ey5Jh/O4OgD2SDxkfjRxmk5
         L3lAtSlz2xIkE/JEOYBldUozglDW00KGnhQXq8oz+kNT6uhyzh2IQzflZ+F+smOOrQR4
         1TuvH1pEqn+cxR9qiQJQc294Y5zhDbHVXeiNGAPFEek0XtFnMSEhtymVlm+pTk+WaBpa
         Q0yaODVpakb5W/FFl04aLMJS2bFRMtJuz5SKZunLkPGFOOIMFZDYgfjpIsX6D/dEMYGF
         XZMeGVPsyo+Tvg1kaLVK83I+rGCnBSMDLjswCM/e8ZcfHOLibL1KbbmrM5b1L382YTvc
         9VwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624494; x=1798229294;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Zgy+ENyNK/Zm4zZw7luEQXQtdgT5zUH1CxGHc36F6o=;
        b=Ca0rinKv0Rty73cmCfVYziXHkRFD7E2x3VJQzP2xxxG+JOqh4LeQPhgcmz0ww3ElE8
         12FPfZdn97yr5YQjk2G6R1kV/w369ULd1bp9vlAeSIZQYOmkTwmG+zLeEtGTmrfu2Y6i
         HASm1N+0pwlZe+zp+p28Khlb4Dt8X18ohmL0C/7ZP3aJ26tC4uj1LAKybbYR3XyTweBz
         SZUdLLDFfCpR4ihqEiO8CA4J9QqjqCzeJZQLFWYnX9MuKYAUbWJkbmfXHLn8E3kQBhiS
         KTrpnU7rJFG3vmMRHYDQexw7mqRuAx9/ZuHcyREtfHgPIOQNr45mlqxeitNA9Ep/Ideu
         uQnw==
X-Forwarded-Encrypted: i=1; AL+hErF7PsW84703u8lseBE+h00lEYV0cIIJYD955v5sqHaeqrV3WNJoqtdcUms3pZpGFxkdtI4Xe776cHOx@vger.kernel.org
X-Gm-Message-State: AB4q+uETtHi+Fg4hW+hXZCx4iYZBWIBLmfleHvuCOd5qVMrnlvAEuBKI
	J6DsVXy7HX4Tp8lbOLxOSCjZmG/0IIHX8ym8gJr4u4cr/p8WzJGL9kxy
X-Gm-Gg: AZFdTZe+7rqnWwSkJgKwniVBl27HRuY9Od/Bid9bgZe52qele7bdeVfFMaCCzYnZ/oQ
	bUomWBfMwvR5TkiPzI+x04LynJ713A72Er8qoL52b5SSkhyWXI8KkJ/0UbEARbvcGawcl09502X
	OHXpBkss2WbIlVFFdRQToMHJ0b+LKgpWIQdT1RPDGmgYY9b83mVuIxvpUNVxLibfId53YfjP1dz
	TlJMTZyJB9ShJ0AArXccU8GQks0+nbw8rtmuE0dqlWGKeuyDFaVA501ibpjyJBBDgN+KKY2HcZF
	n49i6JxpfZrsbQ9SUFtmcjOZO3o7mWS8HiBws17jMmDyAE80c3jwAxSov3BGLgpfn24ahmkO8Gl
	1aUzgHJardmXXKSNU3fGMiDpQ6XArTdZfA82PDf4YrTOS1f6qAWRb9A6nE01JW1/s6ZquEE2V3O
	rTzW9D4heElp91YEDmjfQqNyxa6wGl3eJ8kezzyj0deFKWhbiklBeB/EU+Z3955fn2tBKTOvRUi
	iOyCJlaEtsZth2X8Y36+CXcGIQ8MbVLUxotOE7wjyczZilC+DwAukL/ozSPHnlf9egX1lOGgyfg
	pwzRfwd5vPvMdrDXJSDu5jhuTZnzwPCM907BfQG7TUC74AnFh3BF47N9qeTQjGkOrCF0N59eUKZ
	ZfwNOZ596ZtU=
X-Received: by 2002:a05:6000:258a:b0:4e8:55be:5131 with SMTP id ffacd0b85a97d-4ec209bbc95mr11872387f8f.55.1797624493728;
        Fri, 18 Dec 2026 12:08:13 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:13 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:10 +0000
Subject: [PATCH v2 1/9] soc: renesas: Introduce ARCH_RZV2H helper config
 symbol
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-t2n_bringup-v2-1-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=2080;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=wv44yux2zS0vcI5yHli44/YMKHUh5BzmaIEwuqDmqhk=;
 b=9l8GSe7YpOZbtg7szzCRhqmTWDAwaSyLu2Re8VfF8U86ZlS/SOB+xPsznkKt3c1J6mxUIIeUc
 mCoyhq79ljzDpXPFhULAGBSd2GCuWwC/BzMkoYWSwNnKgvQ0ddOWOyS
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/G3E, RZ/V2N and RZ/V2H(P) SoCs share a common set of Kconfig
dependencies, but each SoC entry currently selects only
RENESAS_RZV2H_ICU. PM and PM_GENERIC_DOMAINS, which these SoCs also
need, were missed and are not selected.

Introduce a hidden ARCH_RZV2H symbol that collects the options common
to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZV2H_ICU), and
select it from the SoC entries. This fixes the missing PM selects and
avoids repeating the same list for each SoC, including future members
of the family.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- New patch
---
 drivers/soc/renesas/Kconfig | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 89cd60da03fd..0a0aae447005 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -64,6 +64,12 @@ config ARCH_RZN1
 	select ARM_AMBA
 	select RZN1_IRQMUX if GPIO_DWAPB
 
+config ARCH_RZV2H
+	bool
+	select PM
+	select PM_GENERIC_DOMAINS
+	select RENESAS_RZV2H_ICU
+
 if ARM && ARCH_RENESAS
 
 #comment "Renesas ARM SoCs System Type"
@@ -418,7 +424,7 @@ config ARCH_R9A09G011
 config ARCH_R9A09G047
 	bool "ARM64 Platform support for R9A09G047 (RZ/G3E)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G047
 	help
 	  This enables support for the Renesas RZ/G3E SoC variants.
@@ -426,7 +432,7 @@ config ARCH_R9A09G047
 config ARCH_R9A09G056
 	bool "ARM64 Platform support for R9A09G056 (RZ/V2N)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G056
 	help
 	  This enables support for the Renesas RZ/V2N SoC variants.
@@ -434,7 +440,7 @@ config ARCH_R9A09G056
 config ARCH_R9A09G057
 	bool "ARM64 Platform support for R9A09G057 (RZ/V2H(P))"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G057
 	help
 	  This enables support for the Renesas RZ/V2H(P) SoC variants.

-- 
2.43.0

