Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528247;
	b=iiFC5/vKuVpze2/XMsSFbEU/PfTCvSoMIMrCLax49COsSvrVyqZGmU42OgrwjWQAZOVq
	 GQ6zSWtxt7b6H3RLB7nyu6/Eftk5j7/LdAc1E7ufKUAd9Q8ktCqAKlZ4cgCfXNBjKXMhu
	 1dC2ZmB8s1pIs7Ha3JSuzHhs8e4UO6NJ2dPrltVZq8RdWZg9zb2hjSJFoMGfEklMhib3F
	 OIrkEfTv9Wl0Tx6bSgHzG3LCtO6ltkeSuOlb9WmODVTjNjPu9NXVkn3zkIvaK7Quc8bQE
	 9qU4f5t4YRTIoRisIXOzrPiJGiNd86X0uptvp7liCSVTaghXk9jY4hPprv2NspxLsVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0sgdjBcT+EqupV2bUwwNYOfC/vuMDTwwmj4o2nytR2E=;
	b=kCOT1VDLClgKC862aWTFkA7Qx1wsRoLqs4+XVGHvUu5Yexc38oZOx5WvKmZ16m8bIFoO
	 NMQZEteNL/Rf6ZL8kBt/Lir1cg+WWve7oxbmr0HTwmw21iHYJSPhDD/pzBRn/FMuqPDn0
	 dhP0YsBj1FN0WpdvVE/kGgKTXBQ65sA2BaL54uQi3GGyYRnzJtFJPc5namOpH3z3HhyBR
	 zDaI/VKl0RW7ltyfx/iXVkJ2P5vB3P89WsUWDx6CH3t0QRimLUJ+hLsvWOMqoFvBwySm3
	 BQhRi1Q66avo98Hof/JMIGRiGXwOJnHv05QqDIYZaS1wSKqdS2Sr6DxY/yigk0GTu2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=L6gIvCA4;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA939606A33D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA939606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=L6gIvCA4
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so7450685e9.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528245; x=1798133045; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0sgdjBcT+EqupV2bUwwNYOfC/vuMDTwwmj4o2nytR2E=;
        b=L6gIvCA4XhCDTGuMB2k71pxepcBGY6I5k+0FumIh5hFiHQQ3xYLH2yDjU7Q5R16JZZ
         hEK2qjFnrHvq7XOdC2NSzEHBr+SaG508IzlMgtmxIRJDWgm4RqDJ1YXeOCyCE4BzWw1/
         CKJqxnUyPO+avHFJJsRi5bYv/BYMGrEbQyuZa9FVw1HXWpnQnwjDSfOrSynUctq1FCHn
         /RZyzLJJUfDKOvZYY4dyhKng6sRPasKzP4c0ruIJY96MRa1jk7Qc/zE+gqSj3Ea/aho5
         Q2edcw3YRkJUT2ZQgpUZD4BeGW3yAFJEW4UNQ04sC4LFfSbe7JL7v8Ilda72sSHifCi7
         j2wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528245; x=1798133045;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sgdjBcT+EqupV2bUwwNYOfC/vuMDTwwmj4o2nytR2E=;
        b=oBwvz/zumw7Vpwk0Rl+yoDI/CK/ntIQKPM8rHc+RYwOtkdIPyfBZfXD9IWwM4J4/Oi
         mQH8MkWwMPRXoXkmmmvvKaLzvJJmWYiOLr/on72uGvHeuxBJyJqkIMj3lBGvAWSsrtiz
         TrnUg0H4/T8s8Hk7yHpXGy3GjNa6W9pIgLziM7wFbR4M9RAmEP6b3xN3uB8JWiAb5r6D
         hbXk4MxVVn2Kbg8KY87UipgJMT63+F/ItoAqBlT0reK+f+m1inibYMqx+C4xEbCu+p49
         gVro8nN9hnF4Iv+fr20nr92l2STzYo5++b5YogqaZnVgI2Qt//cMAWzM5Aer1d3EF0s/
         xtmQ==
X-Forwarded-Encrypted: i=1; AL+hErHd+81GKt2kEYYlcmkQh4GESM4IgVRb8c0jbWYlkpc2+xhNXz0+YwUUqbgwT5n13kUm5DkTSQ7mifge@vger.kernel.org
X-Gm-Message-State: AB4q+uFuBubwItgjZhNAr6MDQ6i2R8TVvqTOzb/6rdjFsu7ODA0Zy+Sm
	XIZz34nkijhUmw9Zfb5+A69xyTqkJwKIFSmsYOPLbYWu7EhdOSO3N6L/OWdUgXG6og==
X-Gm-Gg: AZFdTZe669X1cd81uulD8JBjBJGuFQoTeCmed46cDcdnL7iv75P/aT3F8oymgey9Os7
	zJ0fJsSJjEHz8atOVkyjRMus9+mWhz6Owi0VwV5Cvz19sOJCkcclFbpx+kLUkvaZ9y6ORZGXgPF
	WKZhNlIUZJtvx4XdumaVyM1/Prnhx66th8Q1jYDUwC3dzwrgDS4/eSuzQAa3WDVz6ckOnWRkB48
	jmpUWu3IB28gCXMpzYIu924FHV8ZtNEUFWOuUzniMgUqVZ4F0RT4FRLWXzYI1HhobMk01RGUOAM
	IqvR/iOAYGVb0eR/js0/ztlPVz6NQslq5LFchROKh+O81ZJOvXsImdfMIkBHYIVOniSr0kq7vry
	Wn9RF9tzkFoh/dIW+fjBqDyKGC3fRHjCp2+RDNX7hQe2bsvORkoRVf7m/LJBLHzkV6RK9AYUJ05
	/6CP+KMIhFsoGJyu2OodaE2XoVpnpnU9tgx7pit5y+itG7PECowZs9NUkDu3nYYTieT11lulljX
	bQn6r1qV6zkjcCct02ieXnxEvR0lI0DIHqU22cipWYPStazwCejd+w7LmeXfDn35TOylGEnlKvQ
	+FwRSip1xDa0NwQRV307rZWe4X2ILLcsgiC0IU6E0+W+2vR3VJUCC4DIxRCw
X-Received: by 2002:a05:600c:3f14:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bd9e0ec4a3mr50956305e9.34.1797528245265;
        Thu, 17 Dec 2026 09:24:05 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:05 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:37 +0100
Subject: [PATCH net-next v4 2/6] reset: simple: add HPE GXP support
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
Message-Id: <20261217-umac-v4-2-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
In-Reply-To: <20261217-umac-v4-0-5b09ed224277@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Po-Yu Chuang <ratbert@faraday-tech.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1698;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=AUvyXBcZ8lTnQTKZZ0Cuj+br0zAke3frg/4LHAHs/kU=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqmOY/oamF47u/VluKzm8jfJAUWXQoWf1BzV
 xK3hMEkbEGJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQapgAKCRBimpLMgN6T
 y6i7D/wKQeMbG9Mq+nZi55EatxbeBLDu+58iboBh174SJ9vycIvj7fQ2RUJxtULW8pPisQTegRg
 Mhm3EBcXBa3TWCNfMKgex5Bk+HpnxPmSSSoacJJvVrEK2Qj1OXBcee169L8uBO1D1uvU/abWnPA
 /BdKSxlVZpOEEOA0GqKUUNpDDM/jkO8LnQ4RgYVgN6p+5phqJINcIkjTvmuOKIXdYhl9v6LNYos
 Cn+siOB7NwGfhuyP2AjeJ048f3wLkSm17JEBn3p0Sbhxcf7tUR3xsl9jTi1o1M7zCnt0FLxEoej
 rB7uZNfhzAoyCicx0YMGdRGu4AleZnbYYi84vF+zSDlSSHYP3GT0tps2huxRD4s6hmuCy7DuVMk
 o9dl7mcGAB7O+d+9HrGeLyC/jaEgFddSoBN3Ob9P//vaxY34fgc+uFSqDeohAba2Lj2ER2wWSN1
 l5s35WJNnLUaIUVvliDhp9l+s+8RAuL7gViwQe72hpoUXPGYw8gCxP9EkVSYx5pMg7CgJnY5TBJ
 wScstr/l/cayVxYwXVXLMj9Mk6YhxtCcRZw+OQf8WSxxHR8HEMkMxFi5CCMa1NXy3fq/43gcUTi
 5oJsge+c0VssNIJWk8kyVBkUTtR42ATXvupMpI8Uqt9jCpxAKiggOG8WP1G441A1lkx0zC5HJIJ
 LeIrXq0VS/a0jTw==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Reuse reset-simple driver for the HPE GXP reset controller.
It is used on the GXP SoCs for the UMAC controller resetting.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 drivers/reset/Kconfig        | 3 ++-
 drivers/reset/reset-simple.c | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c698a95f..fb20f52451fe 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -297,7 +297,7 @@ config RESET_SCMI
 
 config RESET_SIMPLE
 	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
-	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
+	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_HPE_GXP || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
 	depends on HAS_IOMEM
 	help
 	  This enables a simple reset controller driver for reset lines that
@@ -313,6 +313,7 @@ config RESET_SIMPLE
 	   - Allwinner SoCs
 	   - SiFive FU740 SoCs
 	   - Sophgo SoCs
+	   - HPE GXP SoCs
 
 config RESET_SKY1
 	bool "Cix Sky1 reset controller"
diff --git a/drivers/reset/reset-simple.c b/drivers/reset/reset-simple.c
index 85e3ac55cccf..d1d4c471b181 100644
--- a/drivers/reset/reset-simple.c
+++ b/drivers/reset/reset-simple.c
@@ -155,6 +155,7 @@ static const struct of_device_id reset_simple_dt_ids[] = {
 		.data = &reset_simple_active_low },
 	{ .compatible = "sophgo,sg2042-reset",
 		.data = &reset_simple_active_low },
+	{ .compatible = "hpe,gxp-reset" },
 	{ /* sentinel */ },
 };
 

-- 
2.56.1

