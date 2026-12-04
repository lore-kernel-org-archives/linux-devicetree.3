Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378729;
	b=CyAD59YFWlEZh/7D/n/ZbZhGnaBu14hFx4u9kZS0OlBQNr7zQBCyJVDJW/8Q8pa9SPTf
	 aOHiEeUAAOld2BZ+1Vo85+xB1tiMjVSx9p3wTUs+sUvFnH4Cpow+OJpDKDuXUDpuQHbmw
	 9rnhQZHPr8pEBz+DhjFeI9lIZeEN4uGmMXeMXrRkbKE9uIzCc6kjJVIz6lHBGk6WckVcX
	 LHdnulu6k5wYZRQ//+vh4Bazdlq9AAvCJrg3VhDpgpFwMp907H5PygavZYgGyT+vfqbZG
	 zlZi+hrHLHcYNiIjgbKVfcUlGD8Srk5MmMLkW68QQMDjThVNipK0lj+B8gfPcTFDWjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
	b=HGt1jv8aI//hqWe73ZBk9Un6qaatR/WBYuRdhbTulNAn3aKS0LgtADtCF3OmDf9dcUh2
	 DvAHawMx91aUgrcQ8idKXAnjQXQMR4vvYnsfb33swSOkNWKJcv4NiFtEhL92APy0sMYXg
	 FhR2Sh7gipPHLNukBPeuCTyrWrDKQYlB0+QspOx6n0aean+h/ecSC/erf4O/Gin3kdltI
	 pw0fa0QncUShz5VSFyJ+/cKYLJwE+/UySu0GVGkrkh4kA4axAgpRiZ+Bmn1XDquq+i2Tz
	 u3sQ8AIsswCqQm8eSzf+ElSn9fvBOJVKOh7Jnyh5FIRRLoQp46Zk9gprkJm6rSBl1LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w7qdH78H;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEC3606A6A9
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEC3606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w7qdH78H
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so1076326a12.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378728; x=1796983528; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
        b=w7qdH78HImvA7MyILWdE0dv7jGR4wm8XEBaNFzj/pAgfokKBx+IViAn9A5elWXv0wM
         3BdjPbYOCgbM/emYwOs3RslQ8hg4TO+fkKMnGFyLxQbv51icvSIPaJuax4MGT6DxHb4o
         4lnMvgylKehBuZTaUvX5J00m5agtW7btQD/RZTUP6CNx1ZTRzofcgwJKM8qZP01IfNv4
         hK0iwNCa4uQMmZd6hZVL5eduUQYHwBiWYGG8phihd1lEbjUgUtOIGa4xW+Ebwz3zBpwE
         j4SLjpnBAGiOYJqbHQDBIhwaO0k3OnEqAE4RRxDkqXAnQP2N8d4sNcapvG2JlFqdOJKc
         k50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378728; x=1796983528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
        b=mldUTITuthyoCi4np+9w7ctpzmwfnPTMfKapoKABNSN9UC3xsOyXawe0Y4fcO4Bo5r
         JhVaAsQY56F/fwMw9TCqj+D4ifRddoEFdLflrWWtfPIF+Xr6CWTEH+BNjDTuI98IGMPM
         qlYQTINmVppUHAy1LGQg1QtvbzeiTY4kOSSvG1Uhc/KhqbvlKnWASFTxWv9aEoor/8Tr
         1WfIAtsGqvbOx2r1YPIuKM9pbfr+Sv6qUJfDjBbBrq2xr9nnnGNBu9vXs8ZRtAmSAGut
         rZGi84MCy7pgoNwTvlV+ZLlh/VN+KBK0t0hM2OHtRxYxbvxCZiu2DWKLEBqVaRtUoJRm
         vgFQ==
X-Forwarded-Encrypted: i=1; AL+hErFZeY5EjjzJjl/nYrxcRb6IZne+u9gcndFDo8t2fnGAkSVTodW3BNl9mJwydIn73GoZLy0pjgbx75NB@vger.kernel.org
X-Gm-Message-State: APuU4Z9BSMHIujHRGzFKZ/LiSMELfL5i44MHA941LvhrCOnFQpAsUEkV
	Qo1OI8uGLhddQ85uL3UErojZ1SjTYT6XsWQnlRvU9w7rKJfldh23MO6AzCuxLaP5A7I=
X-Gm-Gg: AZFdTZdxO32H5tu6Js8cm6j+YWoJYuY+bYZUZoS9Va0a2bgVT6OM7s4JjdL8DuNGPyW
	KlzKQ5BOv4S6hmg1WSHHByB5qlKTq3z+5tvLJTEQttpXvJlklsmuuDg29HUMfH14eOuuRKAJ2yc
	Jy/mmOQLZBZaRVAu+0AHx2kvKgw44VnKih2CS0/AydfMyKhY29AisxbFeiHVSa9xUC/F++nZNHD
	mRym3Q+ZOPuPQB6n/hOO1E5JfpTCa9pyfVaufz0ek3lXY8bUHUniZ7TNxKz2398Syj/a6HZ9Pkg
	JH0vytcdCGig74uwH8xgMMqaSCXHgomGKE93eDacwE4XZKxzASo+M8749dbGzEUFlt0pX7761k8
	2u4vOCaU5qA93wEPe+aBvN1CB5rCXjV6BspKW+38QU6WL42rbErWJkF8KfZYPYqdoislm/GRor/
	TbcKlNgJ9dQ34kj7Hq1k8LHRO/+FDbNFsC6K/Yk8CQVYk+TDPPXVldNEjUd4h2CF+0AR/joEPZ8
	KAsNFP306uDU+uLKOQCDzeAQ+RNQYlsxHLaUiEhrtLY1kr9SGCDmQcPJGOxrXZ2Tc36GtdYNMjU
	da50dDLYRJTgzouqjz9eqzuKzqNQVRddFNr7MDOVGK09fkn+PCorDqdjfPnYdXPaOt9S2FMpvsS
	FQgxzylLZDU9k98lQLQ==
X-Received: by 2002:a17:907:a4cb:b0:c52:5bf1:f240 with SMTP id a640c23a62f3a-c5262544c41mr90376566b.31.1796378727949;
        Fri, 04 Dec 2026 02:05:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:26 +0000
Subject: [PATCH v2 4/6] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-4-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Each probe of a sensor group has its own pending register, so stopping
at the first non-zero probe in acpm_tmu_clear_pending_irq() prevents
the interrupt handler from seeing which comparators fired across the
group.

OR the pending registers of all probes of the group and return the
result. No functional change intended: the handler still clears the
interrupt and notifies the thermal core if any bit is pending.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses the returned
bits to decide whether to notify the thermal core.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 08856d713d5d..56f0b6c70519 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -393,12 +393,12 @@ static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
 
-static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
+static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 {
 	struct acpm_tmu_priv *priv = sensor->priv;
 	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
 	unsigned long mask = sensor->group->mask;
-	bool pending_irq = false;
+	u32 pending = 0;
 	int i, ret;
 	u32 val;
 
@@ -407,16 +407,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
 		ret = regmap_field_read(priv->regmap_fields[i], &val);
 		if (ret)
-			return false;
+			return 0;
 
-		if (val) {
-			pending_irq = true;
-			break;
-		}
+		pending |= val;
 	}
 
-	if (!pending_irq)
-		return false;
+	if (!pending)
+		return 0;
 
 	ret = ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
 				sensor->group->id);
@@ -424,10 +421,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 		dev_err_ratelimited(priv->dev,
 				    "Sensor %u: failed to clear IRQ (%d)\n",
 				    sensor->group->id, ret);
-		return false;
+		return 0;
 	}
 
-	return true;
+	return pending;
 }
 
 static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)

-- 
2.56.1.915.g69d5ec7298-goog

