Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114394;
	b=NoOGrOpaETA3PWD/bMRijH7/DnKlQrK2Li1tE2eoDzxJXBdGK08Ovq4pc3RdLWEKLw9g
	 LkM/WQTGvbQTh77Gul/CB2Ol5Bh4przyFoHVIGqpyijyypljRCfGA+s4I7L6Bj6NfULFa
	 7SzIZo3fyS7D+5hK/X7RQ/DXuuEhXAnvW0SOGXCQp7P5QQYQFVGPEXHRhCytjNfWzfvbj
	 EJpwBuWk6nGKwxsnFoyAvB8zGLmzdYB5X6f2qliCtFklsuoYKRqbvBs/+pg5nXV/lKten
	 MfhxxplNKK4gS3Fx3CkyyJf3cz9c/6Pcu6TrVJT2PZh3k3xKLLbBbMhVWH7cFbQDpQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yzahmLYKgkwq+duYqfMrghrI4A/qw4RHAelUpEtnr9A=;
	b=DIj+KM+ZE/xVoSEGWO9/bffviUqGO2XjBhJVzDp9/H1fiyUZ3cMj0aNXIKNQxJgQC6b8
	 A63NhNCq+N7SrDE9bnPuAf29DJECKcWkepdQQhfqAung4ZKgFlc9yFOLDQiZBw0xS3X9C
	 zOnSCfteir3RYxpr6VyQbagJfUCFz7nLPDt52eFvovIbS6F4YQ7akyU9nhvhiZLmaeW0J
	 WIBt1k0gxDatIqOSSwagDenGtp5/DYGz3qECU2ojJU/p9I5CSK8kSe4fQJfGU5MwPN8jl
	 eMblKSy0LbLgvqzZLuHTtFR7KDJjPEYwcTS5GY9l3DXCT6CsbLp5LpLtSZUAdNQ8GPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iQvplWGt;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC9C60A2602
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC9C60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iQvplWGt
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48dee593f18so10925383f8f.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114393; x=1796719193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzahmLYKgkwq+duYqfMrghrI4A/qw4RHAelUpEtnr9A=;
        b=iQvplWGt4OPSOZyXpjY6hEg//Z9kBdMKNc0/UPKvUxTQ4eqZRSsDRLWDau4fUX69+n
         uwghIDIwPECwFyEFBm4vTy6CSUrI4fRmsWV9+dkqcyIX9XowVWaXKScOv8hryCqgHtgr
         MvAryx4oDlRqgG3619KKXphObC775rLWhagQk9Y5LY2yOmoiPIqu0nk1jxV68F2a/jFG
         /PMj170ugBSv/qkSd0lL3dXRCFJEx/gJ78PasNl6XnZRW0Y7MhrEyopfMi/FXQbAIxg2
         i3mgclV7vtfERhjOsPV0JRbChVfgZm/Q1kkf0kj1tiM5UWA/UHrs7Q7GGxgoi9B5I+BG
         /uzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114393; x=1796719193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzahmLYKgkwq+duYqfMrghrI4A/qw4RHAelUpEtnr9A=;
        b=SenHy6FZg82U9owwY02Unqir+LnZlesDT9K2v9WIckygLlihN+8NSYfpTavn7ijTnM
         1D/DL8n/nOS+vWrFAvQEbA/5/dYp9mwWKZ1sJqJ0XubCykxESlhASmoOj1/ioLmpOxxc
         N3iGPnqlRqe10nxnqP5HK6gYDUjgnMZ5CVz/RilQkvj1WhDeg2uNzFsRvbKMoiXLB7PQ
         p3EE35Tn7kOPRP1Wbou3Nh13FctUkM18SDSgnMFH9JTFt26cQW+RA83ZxCHSymD5F9w+
         3WWDu+x0eYfZg3WuOmv6gT31sMeTXkL0JrqAw7QSk4CjtVJnmtg/1+iKXW+L3aMbUnwG
         oSdA==
X-Forwarded-Encrypted: i=1; AL+hErGMdrkFI8sLY97YDKALJEe8MRTeMbaHSzNwyEE05oxTQ7cpuI9x5nY2+CgyT2Q8MruBllQywIfrZT8F@vger.kernel.org
X-Gm-Message-State: APuU4Z+WLmXEL5/0tVC+278TWarbvzOFE9pDg7YfStzHYjxHu0MfV8C/
	sluRO5ofiiTAoHmNW754+5hVckRI0TWyGRFmhGYZCtjh+yYnPxHceH1h1AstUUzQaN4=
X-Gm-Gg: AZFdTZcLineRh9E+gWBU+184bLi6DyxHNhPqXJsrROHDAcDSvv2/8EtJLx7d2nB2VeH
	yiUWhWY6pWa95IiiAKWRmNPP5Yp3AKkFlWwgTtYQTKb2B2uWFzkZdNN6Wdjz8UvdsoUTO/G2eHW
	kS0Y9MhmcaMfhI6IB9T+/mzVNTOG+3mY6X8/gDVW593aZPMusrDQC7dL+UKDe9EmASld/SoCaew
	1lmkiodlJylj2Jbv0v6zv5SPBBukY8NtBWQuwwZEZnzHC9XCWy/bc/8qe4RYSx61T69Dg+zD80i
	WDAYEVhoL8yyxH7yHarUkp7LRs44RYyBBFxk1kalCeVeP9Cpb831vHu7DMU8qTttXBXZgsnGPgc
	7ouJZ82vJSUkRyi9D37EwkiwcvJYwgrQ3RRFXVsiOhFNp3KM+NAxFibIG3dAYTd/MQ5hL4aW2Bf
	cbYYwT2aDVpTAhZOJzRpJEPs9auP8GeziZXuF2EAO11XlVeX/4R8h1+MdISpzH3qxrz7YYyCE/t
	aBUFAqbP/oH9+ugDtPsXT/gPeCSgt9ooUIQ+ljkK8rLHPhaceHaOah9JQOeaJWK5asQW1YQ0Hub
	I6t7mKQKeH+y1Nk4oYtr5Xfr9WYXXGQVLG/R9n2B7/oh44fn/gypKIvF1g5ietJBa9OzoY13tAH
	9+8bfOJeozv7KVISJU8/lKFYuc+aJggY/0VELe/vJAFAn6KdzGJnYy4iBktNsvNnh/4FkhvBzzW
	r71n4fRRSBh/CqD3q/7HyQY07vfcZEdV3RTQ9E38C9yLA6jmAPYBRpaksJPXFI+2OVwQ==
X-Received: by 2002:a05:6000:4303:b0:492:46e:d4ce with SMTP id ffacd0b85a97d-4abb2168e19mr67792691f8f.13.1796114392507;
        Tue, 01 Dec 2026 00:39:52 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm68859942f8f.1.2026.12.01.00.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:52 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 04/12] wifi: cw1200: unwind GPIO interrupt setup on error
Date: Tue,  1 Dec 2026 09:39:40 +0100
Message-ID: <20261201083948.2283803-5-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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
2.56.0

