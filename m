Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048385;
	b=p+lCWILuCX2TCbzeoGP0Y+w5cTFrcLbOeZL7f0slCvL4Vzeft6vd1u5UliWUGqo14E3Q
	 26LNbSX6gZ0s9PVT7tSBmmjolJPLEJYriZWg9pIaXstFX1mMSeYwITA/e+KRQTdl8ow/m
	 D23UK1r5BRnK7o4inMFg7yop0R190T00IbILKgfUVAFUF3mEL3M5a/xw1wFk88PKy2aSW
	 /Qz9h98K4SXS4beCcR0Nuj6L/6HuLkUIrcDFiQgCmvydXI76R66IAotSj2lode7qFLOwQ
	 wBuEkH7+pkMbSptRqE5XoMZTw/22SWzmZpx3olRwn/CWhJO0FDcNJUkPZpD7hZ7mTNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
	b=QSgWFDpeRHhCICb9+CbJdJ+S8S9OFaZ4Vc47Gq1CLLvVK8B+wK80BzVZu8/T+GXoVlJC
	 y/KA+XkRmYGXfaAG1OiPOqsTmWzyG4ZELqUWDAAI5fgoWWoAb/lUcL5faubcPjs+qex5Y
	 JqZS7dQ7PMFOqASeLskcFwp9uWDw3KIA2Cy4mRVZ+lrEX6BkPsUJQW2MSvBfhAQuA7nqY
	 doPl7wxFt0JXALTtFvXTjyUn9TMsx3+v1sRmGOmER12TAWYHIpnP/tsId6JGiR3dF0r/N
	 8orw+gUyuglUZmI7JqMBzM7BdQBPypml5UABTnKgRTEkqPxwWB/ckg1G0thTnbzDHZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z2ntWHDK;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676E4606A6AE
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676E4606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z2ntWHDK
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so89963825e9.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048383; x=1796653183; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
        b=Z2ntWHDKxGELtet9DJoe5wk52S8Qa83/QXabF8C7Itg/7Mkyawu6zED30FOuXSmHu9
         d2zrfR+j/gqV01BhjKZoF7HQDCecZ+FX2IEklUtq/ymL+4wMKDhYBic5aPWoDCg01Qmk
         PeN3CzID5ezufJhLf9lnabgoMy2hVQj8C5NQRl4c/X2w7te7KfWPdp4JqljXBLFzUaEj
         0iedhvPYJKWTmGQRpvHc44lGZoz3cMX8WOgBGGFsedIcWk5AIdmlz7605ltdWnBG3gcC
         xe7BdeDShT2lVHHO/nXedbgXr1Ufp34IOHBF+z4+uHwKH0lpyK+gCTISEZq5Qfz26se+
         LaXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048383; x=1796653183;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
        b=cFmRFbdLqtRSXhNILtVGWGZ9cnfWbDgXneBxmfG46PdTJGIlhHmZqvo7kERx/xrjaT
         qxWRsYRsaT+2H5CX0/0kPDzlxt7MF4ZobSfxX1M1LrB6e3RTVQxjp7yyYRrd5ME+G2m8
         4rPIJ8s2ll1soORJ1g/9xHeTBmf0AUgtsD+ItggBL1mg6rdSLs9554cEps6bu6V784Fm
         UA9T7TpDRVK/bQLK0bsaWif3nMayegqDyoAiEpNcTAFRWwqmTkxpXqfwQCWCPUoL2XM4
         mxDhWiGr+JjzBAlFY47L3pHq2/lU9woF/yiuUvknJwCeotOoCc4a4L3lp95JT3Ez4MPb
         hYpg==
X-Gm-Message-State: APuU4Z/Zg+fp5WXFgACD6OSmvukB9rAtP/+nQUNjHrhFmirSXK4Oe1C6
	wa5l2UshzAqkfY0v+yYT4AinJB7TmP84wLb/1rm7+r7yq5hecwN4b+E2EBaU4lIDmUM=
X-Gm-Gg: AZFdTZfj23gGnx9GJoJ4yi3aXL60zX3YHAF/RYvfQY2pcgIHoKhgo7hf4N8535yk/3w
	ucSxzIJslfTJheid5cWLAtM3dDB2GwxA5LpxlhFSr7Rp3Sj0b1Pu8omiI3REARnkD1X7v5cgfy8
	58+Lt67hvS2Kd77J/P8ta5eGSwnLbvAmcQ1cKwkCxwJ+7jVfbCl4+54yX/322SSJXaFyjfpczhf
	HAQue1PrjMMkbDLtNPY2q3d9wG4jPkb7soGMbfcGvqQp1dThFefbPspBX7pUsD65MkxTC2wWXk2
	kPh+1TqEV58YsaAMr3JZOw253MMOx3N6yNpko2ycZGCSNwJECVOGTbZD9wFxPpXfTSXfPQphSjv
	dm64RWcRO1kNPSRHmu7lAA9poMKiXULwLA3KAZgE0u4T0qTamTNChYQPEZdFotco/XbMmyERS82
	x/76l+Af9d4xz/ow9CNXP6y1/h0hGkX4BSYyVHcBZTx3jXRoX5pq40ka9RpxR1tJgxPTPZFD7te
	VYbD6XdnqOQYkTFBqEqpCVkxVcqrfvJlM220gcDKPTCtIR9tXvyluv7qfEhEK9Mo3OuNON7xQZu
	S7dF3hQEbFVsjiY0biALGfGSIZXOJabX+iAttwTJ01h3Fx6OpZYCTkB2
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr618760225e9.9.1796048383529;
        Mon, 30 Nov 2026 06:19:43 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:43 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 30 Nov 2026 14:19:32 +0000
Subject: [PATCH 2/3] pmdomain: mediatek: mfg: Expose GPU temperature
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
Message-Id: <20261130-mtk-mfg-thermal-v1-2-e0617e26f902@baylibre.com>
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
In-Reply-To: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0

The GPUEB reports the GPU temperature in the shared memory that
mtk-mfg maps, but mtk-mfg does not read it, so no thermal zone can
use it.

Create an auxiliary device for a thermal driver, and export to it
a function that returns the temperature reported by the GPUEB.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/pmdomain/mediatek/Kconfig            |  1 +
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 29 ++++++++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h         | 13 +++++++++++++
 3 files changed, 43 insertions(+)

diff --git a/drivers/pmdomain/mediatek/Kconfig b/drivers/pmdomain/mediatek/Kconfig
index a2eb704a773c..b7c0fa40b9cf 100644
--- a/drivers/pmdomain/mediatek/Kconfig
+++ b/drivers/pmdomain/mediatek/Kconfig
@@ -32,6 +32,7 @@ config MTK_MFG_PM_DOMAIN
 	depends on PM
 	depends on OF
 	depends on COMMON_CLK
+	select AUXILIARY_BUS
 	select MAILBOX
 	select PM_GENERIC_DOMAINS
 	imply MTK_GPUEB_MBOX
diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index 1417ffc22b3e..28f6d84a2774 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2025, Collabora Ltd.
  */
 
+#include <linux/auxiliary_bus.h>
 #include <linux/completion.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
@@ -22,6 +23,7 @@
 #include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
+#include <linux/soc/mediatek/mtk-mfg.h>
 #include <linux/units.h>
 
 #define GPR_LP_STATE		0x0028
@@ -908,6 +910,28 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_mfg *mfg)
 	return 0;
 }
 
+/**
+ * mtk_mfg_get_temp() - Get the GPU temperature reported by the GPUEB
+ * @adev: the auxiliary device created by mtk-mfg
+ * @temp: the temperature in millidegrees Celsius
+ *
+ * Return: 0 on success, -ENODATA while the GPU is off, as the GPUEB does not
+ * update the temperature then.
+ */
+int mtk_mfg_get_temp(struct auxiliary_device *adev, int *temp)
+{
+	struct mtk_mfg *mfg = dev_get_drvdata(adev->dev.parent);
+
+	if (READ_ONCE(mfg->pd.status) != GENPD_STATE_ON)
+		return -ENODATA;
+
+	*temp = (s32)readl(mfg->shared_mem + GF_REG_TEMP_RAW) *
+		MILLIDEGREE_PER_DEGREE;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(mtk_mfg_get_temp, "MTK_MFG_PM_DOMAIN");
+
 static int mtk_mfg_probe(struct platform_device *pdev)
 {
 	struct mtk_mfg *mfg;
@@ -1024,6 +1048,11 @@ static int mtk_mfg_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_power_off;
 
+	if (!devm_auxiliary_device_create(dev, "thermal", NULL)) {
+		ret = -ENODEV;
+		goto err_power_off;
+	}
+
 	ret = of_genpd_add_provider_simple(dev->of_node, &mfg->pd);
 	if (ret) {
 		dev_err_probe(dev, ret, "Failed to add pmdomain provider\n");
diff --git a/include/linux/soc/mediatek/mtk-mfg.h b/include/linux/soc/mediatek/mtk-mfg.h
new file mode 100644
index 000000000000..8ca41b7faffd
--- /dev/null
+++ b/include/linux/soc/mediatek/mtk-mfg.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#ifndef __MTK_MFG_H
+#define __MTK_MFG_H
+
+struct auxiliary_device;
+
+int mtk_mfg_get_temp(struct auxiliary_device *adev, int *temp);
+
+#endif /* __MTK_MFG_H */

-- 
2.43.0

