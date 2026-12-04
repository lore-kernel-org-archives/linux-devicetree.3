Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381029;
	b=VCoDO7dtEwLIlCEA3SJ7fMasNbhDzQMs6uyph8cmil2DvI4SiFJHNxaIEUF6ZhbUi/sa
	 QV/9ztfPy0SCGSPnaEb5/btoKFJUeX4VuP9g4MBRk7m2iszLCzd75Q1OW44Bukl1agWM1
	 bBInKAMFmBYVjcZ4Dvguwy1Vs6BkNqD5SoYOd3YFRxa+slfHy5hIj4wc1Llhmivye06vw
	 K5Ru7uXZ/b/EfgbWQQ0YGSRqYouxxnh5j4AkRwDX7VewbDBtGxsOuVa1teqZmN5/Z8GVq
	 roVRpfapsBPzYuHvwAMFwbmP0ghHmZAmUnA2N+QqCCFSUpIiWLMjoxfKek5nfi7Ms2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
	b=QYUysFAqsSNKZF08qqkwehNOBOej9asWrMK9/sP64iKcWI/vYPmkWZyxojc4ylqAAYuZ
	 ponrKuxbUFTbUKrpar1V9lVc3oJh/2pNT7OqMtpyrFgvB8D5eiF0FZ0eCElS4HDZ9IGSG
	 JKord38Tvd+Axb5Z9wdE7dUSEnztRk5ad9MwQIT5Wle/0NTPmM3QcVRZuVhRWiQ8viXS8
	 bI0R1FBy+MH19wtCJdABVIwN4+1uQnJFGVSDUB/EwTQSd9tybcbNi2CBp/Giwpt0t3kFF
	 4grZaUHCsZFCfXqYYmpDZ+eHq0M1GoBoYNLz1uWkdGhCVJ8ipv4jVzQWq+ejrhJBNfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXMWaCj3;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD124606A332
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD124606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXMWaCj3
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so409993a12.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381028; x=1796985828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
        b=hXMWaCj3cFT7Yi/uuWP5ot++mhg32YLEwCgc22TPzriUfDqmz45qtfGHVJBmqefTAs
         lh93YyG/SKFmAlywYy3b5rBW/GsiZbRr+Gv1PMzYtHN+4oO5ijd8t5nknQzUou6nL/Sw
         EzApwyEZ88YbZpwZjmg9hVrIxLEVjlw1xWoL8eat/i6p/6w01FhbVezzg2mqpbLG2zsX
         TElmCyhCiHCVwOnzBY7FpgVGJtS8ToJ7H8liSctAuI1L0S9jJlN1H94GU+l6dhd46+NJ
         ucoOfyvPBw2TXCYuUoON3ZJJaiVliKwnfSC36JxtmHtI3/aRfa7GUMvegDdw+SlP0X8c
         nXuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381028; x=1796985828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
        b=mYQxl2dOCaeM1MXaRgIsV2dngOzI4u/0Whl6eYB/VYvqs1wwvIOhupRJHKBya9Xet7
         hJ0Fd1yPP8fYewUntCgD/TtDKxatc/4oLYk3yghrPrn5R5xAF8pIAQn3QIJQJQJA0/cF
         oTp5Abbzep6kt4ksGcQn45BhuyaXlRQ3oqZ1mQYh6YUnTJZG+Wi+VvrD1kWJy66TGzQ5
         nTKqhcY0v6B4oD9h6rr5Ii2a9msX4KFuZYFTjCSu8ugRa/19vv7PKNktgT937TQ3K9eO
         8d+yW9Muo2VT2O2d24GnwM/MFFoWzdbKpCE7CIeOu20Ylhz5ILgrqYOo4PJHnda09Gt/
         0cKQ==
X-Forwarded-Encrypted: i=1; AL+hErH7xMhPZO8RBWyXcmstxiXgeIilGEirk+W8EPERJhV0YuE4bEWbFsb+qBkRDadmIQYvrib1uZZDFZIP@vger.kernel.org
X-Gm-Message-State: APuU4Z/jaietUIYey1EabKi7FlX1MlOCKc01QPgv5oy60TCd9+J/zOpy
	EsSiCN6qZ0Yr89z02YYgEl1xaMwLQy8crIU4Rzye3Xf0rUd7Hwl4EZzb
X-Gm-Gg: AZFdTZdrKwJbLHN0KLUcvpcYzzwb6thRgG0TreWytJQKlBcLzohT2cBo56SPUlyzJVG
	DtdX4BFQhK8+qEMKTa2ojoVcvK0iERuBED1SkhODGEB/dPqiJedQe//zetyygm06pXnY9FeQjyb
	XikoKWNbFQEPukAhWOA4zh6pcCuLEuHQpdbOa+i2YZQxwcc47bng82ZlYj5uSIzX3Kph7ayGvul
	N7qjL13/u8bRLlsXDSjX+wEvjro/ACIu6Oa7CZ0J9TOG45jDd2sKzJvji0ti7+GgOxdVmsJwqKm
	/MXl7rYzO5NVmVn4Wf1IUDB8pTBjprbSSKXj6MRLH6YiXJxh1Y+9vnm1mqbXxDqSruqhNpSbo7M
	uhux/ZYJIUktwI/GwYe9laSMmMawCgDQHJUTxwuILYlWCmo9zVVsoL58eLX225dWfgToGEKmKgp
	eFjaUl+9SOr6CPX1q1ijqA/pTIL8mihxl0trRgjDwTKO0C3Fpsgs7ixFVUzjnmSjKft+Btt5MYS
	xe2pOehXbMgFzFv1Zk6A3rGz3RVreflYzeHlARKXy4YQhcP2CHigdH1bgAXQBIkOzB9X2vF
X-Received: by 2002:a05:6a20:9f47:b0:3fa:c1f3:5406 with SMTP id adf61e73a8af0-4156124503bmr1702094637.12.1796381028029;
        Fri, 04 Dec 2026 02:43:48 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:47 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Vasily Khoruzhick <anarsoul@gmail.com>,
	Yangtao Li <tiny.windzz@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	=?UTF-8?q?Juan=20Manuel=20L=C3=B3pez=20Carrillo?= <juanmanuellopezcarrillo@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v7 2/5] thermal/drivers/sun8i: replace devm_reset_control_get to devm_reset_control_get_shared_deasserted
Date: Fri,  4 Dec 2026 18:43:03 +0800
Message-ID: <6316a1dcfe32a07fc7e1ef982f65af69d1742dc0.1796378254.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796378254.git.iuncuim@gmail.com>
References: <cover.1796378254.git.iuncuim@gmail.com>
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

The A523 processor has two temperature controllers, but they share a
common reset line. Make it shared with the shared variant of
devm_reset_control_get(), and also simplify the driver by switching to
devm_reset_control_get_shared_deasserted().

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
---
 drivers/thermal/sun8i_thermal.c | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/drivers/thermal/sun8i_thermal.c b/drivers/thermal/sun8i_thermal.c
index b3f551e02..b11aab0ff 100644
--- a/drivers/thermal/sun8i_thermal.c
+++ b/drivers/thermal/sun8i_thermal.c
@@ -341,11 +341,6 @@ static int sun8i_ths_calibrate(struct ths_device *tmdev)
 	return ret;
 }
 
-static void sun8i_ths_reset_control_assert(void *data)
-{
-	reset_control_assert(data);
-}
-
 static struct regmap *sun8i_ths_get_sram_regmap(struct device_node *node)
 {
 	struct platform_device *sram_pdev;
@@ -388,19 +383,10 @@ static int sun8i_ths_resource_init(struct ths_device *tmdev)
 		return PTR_ERR(tmdev->regmap);
 
 	if (tmdev->chip->has_bus_clk_reset) {
-		tmdev->reset = devm_reset_control_get(dev, NULL);
+		tmdev->reset = devm_reset_control_get_shared_deasserted(dev, NULL);
 		if (IS_ERR(tmdev->reset))
 			return PTR_ERR(tmdev->reset);
 
-		ret = reset_control_deassert(tmdev->reset);
-		if (ret)
-			return ret;
-
-		ret = devm_add_action_or_reset(dev, sun8i_ths_reset_control_assert,
-					       tmdev->reset);
-		if (ret)
-			return ret;
-
 		tmdev->bus_clk = devm_clk_get_enabled(&pdev->dev, "bus");
 		if (IS_ERR(tmdev->bus_clk))
 			return PTR_ERR(tmdev->bus_clk);
-- 
2.56.1

