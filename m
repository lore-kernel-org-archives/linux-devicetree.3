Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207677;
	b=VVFcy73j1WExLA3dsFiHXkpNbELhwvRmQhs3TBrPKyYoCKWREao7NwCnZRtc8Ux0K/yB
	 QR/mziEfHQ4/3syBry2MEJ/Cfkr9roEdh6S40DQ77ZyETtxEPMPJ5/WHuxp7EMicdxkPs
	 by/BbyfJjpjR/UpDOVNr7xOXAzB2uyEGVCA4IHIqxURpALjdlt2grAeYcH/5Ec2xWfw3U
	 l+zmEu/ru5i98VLKRbgnTew7h6MsEE/cscz4vvuWUomT4JP4xEMSJR5yFwIuYLqgeUitA
	 Tnah4nn91Ik5J0bXOtR7JBhgpsTLm1JsIOTbVGhq/DX/qnor3Wa3Qy/Yriv+Y+0KoXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WVXoTBiNn3sFKbtfZ7T4sRe1XzsTROsFjJjqwxMWZh8=;
	b=AyFfw9RUYppJseczKOv9G9pb8JJXnQfAh8kJ75IM/sB8uA7MvZYn50NvIYjLXqMB8hoi
	 nTNjjTzzk9LlaRoExWo1q5Q/a8xMROO0EBTt1IlbEk/qUD/5lc0CSGrmBd3KdTpPmMk6a
	 SdOJG4p2tNwvjsi+pvBvpLn3JPurjet7DDjlHMnl36gwI3mLxll9tzwOYb2pML3DUFMyl
	 nc+xxMeigHFzVhclxzGH6OR6CFuxTHDCNhuK3PPJi2yQRZNfBHgkVgl+/MMlVvlbxCUEn
	 ZnqBYrHdyP+Dh8Tm8rIXlBJzxTPqg2ZEKj5exJv0SjA8el1dak/HCAA3jlzsZxUs/oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCH5zCiS;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A1E60A2600
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A1E60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCH5zCiS
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so9056798f8f.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207675; x=1796812475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVXoTBiNn3sFKbtfZ7T4sRe1XzsTROsFjJjqwxMWZh8=;
        b=sCH5zCiSctcNEhJgo6J6+iPfhugspm1F+B/r5dvtiOmsNelR6Ivlh2Zq6vtWkX4ytw
         6ZhwmZZuM/Q1oIsvvZqje/zR6C2C48jmyL27eXwP0VaJmFsCu2aem7t5neSxbBWvVWTf
         ikH31KnXupzqbD/f4tQ3wOC4k/cNE+gsfGvl8AtuSuRzD/VdMRJX62lXujm0Vyi9I4Na
         XySdASiYkeUCCVIktENYUPi8bLChSXSIfbSnyKeSc2epYQDOPAf3/1fl5twVI4mipRkc
         0yGtdIyRTgrzvfZTji2UFD0oTlPDUxfb/WJ/zoqapqpVm6YjR+RFTowxTzJnscFPQUtG
         1ljw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207675; x=1796812475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVXoTBiNn3sFKbtfZ7T4sRe1XzsTROsFjJjqwxMWZh8=;
        b=icUySH0QKFqJwPzOgVSwa0WLyyhlwYBZSoMSEeD/gGI22EccSYz9CC/MsGcifwZBNT
         JcRWxhxkZewyRZUpK9QptmwiFcjQZuwCqIcWpS78PNJIvZJ0KOlRF5/uz3Ibz4BWAMtY
         1+Td90I69aY1L0jpUhB9/dJ2NhKN6yn2qX2jHatJJbJUi14RrHgSNkS0zl8iszyk+QtR
         rOjcZFT0ohNC00VMWsE9j0l7ucFDeC004+O+HsY3dTCQFelVnzvTttCwohF7ZiVAAaap
         D58jXSIrxnCwm+Ne6Y8a/HQIXge/CfGbiA1pfAWSp3rJ+5PSMWWt321bAFfCSfyePriy
         FaLA==
X-Forwarded-Encrypted: i=1; AL+hErHnIQ8h02tbvQQok2Io9Zrqqt8PoY2qJzZvoeTb7zS5uJHZs74DWGvoNvAN3CDbVPgAMOgm85MAhUEV@vger.kernel.org
X-Gm-Message-State: APuU4Z8FtShANPwqSZ7Xbkuz2oxGzQQ23tx94STuq4+o8kV9fSLMqrmt
	/YjksBJX/RMFMMitS5D51VmY+n61LNm6GqSHEukOi8q2RaTBUMjWX7Qjj0xtApanvWo=
X-Gm-Gg: AZFdTZdB7oHBM0e1nO9NeCOJZ266XsNaqftHnFHEIrJC0F29hT1LI8BHBi1Z+JKlHCK
	0bKHlHDO2qlO2pGs2NgDLkgdzqhs3vI2BvZm0At5W4UwhkjluWh4MRQ6Y+HWYRL1ggZDnKM6vk7
	Tdn2dKaIMh7PnWr7RW8BESL8p4VNgLsC4zGcOpFezuYX/aOaC1PlugL8j6RpbAgSm1Mg6ui6lxl
	2xoxJEXStam9QMdpjdmG344tHHsjhh4wEL7yzcj2w3suwIwvwIJDIQNzJAZyNMQro6AENCoH4YV
	5/8FlPN0ktv8UxMGF6MNVkMGH6aWv0gpGpRbBtNUk0S0wrs1sh+u8iivt3GTvBCtIibQFD1Liew
	DJ5bWeKv1dcLoGQDF4IkSIqrFk4cst4lR1ogfdW83+5bBrmk2nCp5Hw94Uw88p7iEGN+BVIRSBJ
	1WLkbJEd8TIOOIUGSTYALQBYIyl3/YgGLcU/nZJUIsQoy+fjqEeygjiGuqVqzS6e556EV/G6+ZO
	FBeSAkj2K+EQpneSgX23DzBP5cEDbhjCTAGrdxxGumvomxLxaPU5ynEfBnMKVx3Mo+VjD4Y/ZB7
	9k56CRXaGZN1nVqh2oHWb1iGaDdOduNT3/D0cI8bLLoYP13ZdGcSOCH3demlEGOtDobuOouwT7x
	xDDpMlSN5SLRfCi6w0s9QGP0uAaw2jCyOSKeNcnOHAILeHhBFlP6KXkpj5JepemlVDMtHZtzS+1
	pJF1r1/WgkEaRZF05bnmlW3D+bxfgqTRvzbEDLqlqZHnRM88+v9MJCpLLcC908q9H+Gg==
X-Received: by 2002:a05:6000:2c05:b0:48e:870:7791 with SMTP id ffacd0b85a97d-4abb18cbe21mr76892681f8f.26.1796207675037;
        Wed, 02 Dec 2026 02:34:35 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm75374594f8f.1.2026.12.02.02.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:34 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 04/12] wifi: cw1200: unwind GPIO interrupt setup on error
Date: Wed,  2 Dec 2026 11:34:23 +0100
Message-ID: <20261202103431.3727508-5-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

If requesting the GPIO interrupt fails, the wake reference and the
card interrupt enables remain set. Drop the wake reference and restore
the original CCCR interrupt-enable byte on the error paths.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 38 ++++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 1894359ee9b4..dda201e69735 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -143,37 +143,35 @@ static irqreturn_t cw1200_gpio_irq(int irq, void *dev_id)
 static int cw1200_request_irq(struct hwbus_priv *self)
 {
 	int ret;
-	u8 cccr;
+	int err;
+	u8 ien;
 
-	cccr = sdio_f0_readb(self->func, SDIO_CCCR_IENx, &ret);
-	if (WARN_ON(ret))
-		goto err;
-
-	/* Master interrupt enable ... */
-	cccr |= BIT(0);
-
-	/* ... for our function */
-	cccr |= BIT(self->func->num);
+	ien = sdio_f0_readb(self->func, SDIO_CCCR_IENx, &ret);
+	if (ret)
+		return ret;
 
-	sdio_f0_writeb(self->func, cccr, SDIO_CCCR_IENx, &ret);
-	if (WARN_ON(ret))
-		goto err;
+	sdio_f0_writeb(self->func, ien | BIT(0) | BIT(self->func->num),
+		       SDIO_CCCR_IENx, &ret);
+	if (ret)
+		return ret;
 
 	ret = enable_irq_wake(self->pdata->irq);
-	if (WARN_ON(ret))
-		goto err;
+	if (ret)
+		goto restore_ien;
 
 	/* Request the IRQ */
 	ret =  request_threaded_irq(self->pdata->irq, cw1200_gpio_hardirq,
 				    cw1200_gpio_irq,
 				    IRQF_TRIGGER_HIGH | IRQF_ONESHOT,
 				    "cw1200_wlan_irq", self);
-	if (WARN_ON(ret))
-		goto err;
-
-	return 0;
+	if (!ret)
+		return 0;
 
-err:
+	disable_irq_wake(self->pdata->irq);
+restore_ien:
+	sdio_f0_writeb(self->func, ien, SDIO_CCCR_IENx, &err);
+	if (err)
+		dev_warn(&self->func->dev, "cannot restore interrupt enables: %d\n", err);
 	return ret;
 }
 
-- 
2.56.1

