Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658394;
	b=aus/3fFzE6oZmr3SUJTF0uZFNWX6pZ6u5qaw51xum2faky+d+GPmS59a6mxEw/h834fb
	 Cz49H6z3xTSycDKwWvCUFTLnX82yXUfofEe9WgzN2v1sg8VsYK+CKmtUqwb6IUJJuHq7V
	 ttCYPE2RVcroTliE0OaVphyx0yVTyrZ3Swi/HBuufKZ0IWIGycvZcLtbzdQS2/bXPMgmt
	 kJwP55e02xlCt3gTreXt3GZHPhAAWQRMhzik6yGa3h3K1GkmTTRXU2ra66ZNvS7rFlAA4
	 H9icakc6XGVgJULRJPJs1rLICLqpDfpZwlr/fEcfO0FH3BCHwBncMHOCkSrAaW7ot4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
	b=LXaM1DtIcNpiYI2q+3ZygsFJYHmga2RrTBIEKJDbebbq42X0v7o8rBQz2ZyHrDYTPShR
	 EbIpT0llxUaPaez/PuzR4PHbuYf3uJjdFhXrH9x9h8skJPAjeVjjIrV20k9165iMAbI+7
	 0nep0uIjFEiDGw2JWaDJ9hmBfVUqynYR+oDYpFkHZ0pBg0r5e5IEIT6M2vrOJo8here2w
	 ast/tjiPAMnU4eATVkJvu3R8Ziz1SFjV32TeYWRusnTGFgG0QF2tdWxl23174ouDaFxGH
	 SWrm6qtMhZtbUMhVfllypmyqOcT229TW9J7GtESm22kXF5HRKdjhHkHWiotPSCjssYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SAujIrt6;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40E2606A687
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40E2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SAujIrt6
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso31567555e9.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 07:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658392; x=1797263192; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
        b=SAujIrt66Bh0m49ubCrgiprV726REaEnWXTfpFlQB9/IcVIut6++kDPCz48DOccCgY
         lpDK2WMyiKp/o8NxptlCzeu7GvdHHf9DXbxzUm/SBHYLmbfnRqmFPkcT6a/0AY//r4zZ
         nVPneKGpsAsXQRIAKJI50lHq8VZ5XiTj4YMob5uoSjwRT+0Dby816CkF1mBDQzn0Tcpb
         FrSmWZBd9o0s3G2ihLKshj4lriba0ArZ0n/Hv4+FVlvdP+5qmxeOMtVf63N0sYI2bJqo
         LBgzZFAwUYh5pphLEsROUikjfT0DIsq4C94+E/AFDsIv6sbvd9AXwsMM3rJcZ5zMb9Lr
         q80w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658392; x=1797263192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
        b=EKqg5Y3o66Ld2Obus0WirnUNXu++wJ/HuQ5t4+YTqLtH9abMDNd1UG25161TGVMCiP
         2T9H7adfbL7H+Fj5uxcnHBq+FPTHImIcUyTvd/iChr/V03JHC+/SQFu8ndkOzkJFllqH
         Y1vfYJG620JCUxjv2BOVD2kjK+u69jlQu3SuCGSSNzbgYnzYSZsOwSfmN9zZRqHwRHi8
         HN4TCbzTHyCf3lcNJDjkdFCC1Ss0PYhyLHxZyDyE297MYq0U1nwHnrrlrqb4f5G+Uv2x
         BAXh3YYoBjda50bRpwYUitJgJIVLYSXTeMnRWFnuv+uxrlxamZPi98RhPlYkBryfKYwT
         L2gw==
X-Gm-Message-State: APuU4Z8sbrGnfNUzwdM5WypjYEUti4zKCbtF7yR0bZcpocgACDYfGRCL
	h+PlnUUJ8u12jdTBv8DNnnjd1CeyWh+Rg1fPj88tsfmUTgyMHPhFGqMXpRRI17HvKvUM58uVwXY
	qm/rLsC4=
X-Gm-Gg: AZFdTZfGtJE22Hozo1dmUvPLTBGnVFgk7dtu6lftVBv2dC9tjn1flJPkEKDTiQJyRBI
	8DXpzWsT31F9JzYe1O/JaWoPLQRMhevhjkRWlAoJDczDHB8jY5jFIjXx7sJwXw7tkiG5YkaVAGm
	SZmUV9ZEgcBk8o5X/BTZIH4z6/z8zhl3AF0SBwlb08FTBIie0ubY0VsskH+v/PiLqMsnx5Z0s2H
	dd9IJwD/HZioras+ZR8DTTjwPeKXByW4VKBE/YbPRzf+0TDaGaFohFX5HHlEhK38Lgok2n/1Wsb
	ZEYlnLhn7ETYiaHESq/G5eoogdJnDW2a36RLSIfxlDvJdqpgUQp2b/TF54Kqf3mWiZObidM17YA
	HYaXo2qPRlrpveDaSoqowQ1XbdaS/RwPaOAjAD9HXAC1siWnYPNTGo/0RdVMKwDRioQvd5gNRcc
	W9eIOZz+k0Bnahi1Qo+SSae2Dee9rgHJsZ/FTh27ZKIvN+2fY/Yv+xZ8/JHr0j2t8UpM8fUeijQ
	u9sLGyP6m9IEEULKXNezrTOXYFndGNW2SwsL2v7HXyvjwEk2SkGBMQNkAsgJWaVTc9iHLPkKC5N
	jtwvvnqCmO6KlL4ukN/OGl7eIFJK8nwVA9KNqnbKOQ==
X-Received: by 2002:a05:600c:1f92:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bbeb850f9cmr225314135e9.10.1796658392151;
        Mon, 07 Dec 2026 07:46:32 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:31 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 07 Dec 2026 15:46:21 +0000
Subject: [PATCH v2 2/3] pmdomain: mediatek: mfg: Expose GPU temperature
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
Message-Id: <20261207-mtk-mfg-thermal-v2-2-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
In-Reply-To: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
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

