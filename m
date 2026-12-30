Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627573;
	b=rshnoVpdbU9HGtZoTcYZ2NDNIxbz8jgBs+gssDIjZ60l2Gtc4khZvgELVlWmKqOwXCtx
	 5ANe6H0Y+UO5eQH0gtOYs8TqbIXc2bQwPBIeNXIPPgS9WEclCdewawyCLk/aCmxByFQaB
	 hugeAW3HpTvWk7u14R6tqVjxK2rOkMTHbSytjIxGtoSBnKlli5fltQl8tGzaYxIQ7Et2B
	 l+BUZP4VxQhej4PQg2LqLUdPglbgywrtGtIEWJRwsw5RAzpZWGXosRJ+RyB59x+vFvsFh
	 ywOU2FXofzx/fYqEToMIEzD2Ys8+SDmRbo4WaioSfP+CQMxQTQkvTzMK1isGj/O6asg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iBlv0viIYEznP4dtSAnHUY2XFXSeU+NXKJ4+QRLzCnw=;
	b=37T/la/ErN2Jf8LXe7C5KpyWm3+FcympUb3ad+uW/Zy2LPpnFPqr8yw5r+UE5VB6Abdd
	 7xF/rGcKhWkdvAT2hPOrw3bzQmskbAqHj69cqzuuQSb86K6vsfyvSkatEioVzIeic/7or
	 TLLEeTnMzhmM/lF15ugRtFqKHeKk4BBhD8FhIGFObZSPmF4HlBULiWYSr1lZ9k5zOeRs1
	 Y0OXhOaDHldAOXNeONsyeACMf+RxE7E7MdIdqMD3zb+/Lpoo/MhJvh0yGUC+ICafcv5mU
	 14Yw7KfR9UBcBG6OOSdMUalxkSX/z7kx17OAOsaZaA+ehXHN9OIot09zUGWCAae1qvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T30zhVKQ;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3E6606A687
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3E6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T30zhVKQ
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso5910086a12.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627571; x=1799232371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBlv0viIYEznP4dtSAnHUY2XFXSeU+NXKJ4+QRLzCnw=;
        b=T30zhVKQU5z3QdQKwLk1QFjnRwI33+piWGcx/9zuznNYSTPKhnTZPDNFrXkhZ90yj+
         vT8FeAJ8X8oDsa0KMUbKCy6FMYo7RCIIsVgmdZWIuSyVQVpeLjPSZu5/HU+QwQTkhoTP
         hcbXzMOGM7OKio3Gw3uKMqBTJqtJqXf5rat9Ma715+szUIwBGTg5XHSnP91iUtrIYwmG
         6f6W0fZwcyLxvLK/atzjr8P+yM3V/LUdrBGi0y+GdwinEhdymz8JAvwL0909ocCDHsL6
         tHqPl7drMIAYFsqC/XGJBkHWvYPDL6+CFyEk5szBcto8qjH0N8NntiDkYFJzQyNErkW5
         ioRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627571; x=1799232371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBlv0viIYEznP4dtSAnHUY2XFXSeU+NXKJ4+QRLzCnw=;
        b=LUTxN9DD4TQ99POzwdV0f1ljfvIWANvF6vXpflqxLvl+mPfEGbmD95xACKR4EUQfkZ
         IvnPZrlOGtMQ5i9fQHiEuqSFtKNpQrFSGHqV4DgsjGIIa1NlXkFajUnjFAbrlNc9jwgw
         enE9ygF/9LAV6dxvo2085WQUhFp4MwgJMUhEq0kqctOxse+PpOJdJp8IvGHCG3Wo8axT
         Rme3+0lRcH8OpVBt4VhaCJeHTxDucq4wTbHwmLz5iirRZz102h5fCuNGg4O/pkHiHZM7
         YzCdFPB6FNurPQlTX6eSaeLwveBd7T3mx4+92tOAnPq+975c2BhZW3R4phREXnj4d7vk
         f8YQ==
X-Forwarded-Encrypted: i=1; AL+hErHA1PZVqHp+O/5nMoBpbUFdTKtlZT7RHdQOWRAVy+eJmsU4nNjBKanQ3aOi9i8+vo5tYihfPsUvPpzw@vger.kernel.org
X-Gm-Message-State: AB4q+uHaKvylUHZleerW4cXdAJYDny18GMvUEE0pjDxKtLvep6zc7zgW
	uoTi54H7L2y18UCjbfgR1BKc7ydV+65W6Is3YP7L2sqJa6MVh9V3JgWIHqNdxJ4oCxU=
X-Gm-Gg: AZFdTZcsZ87lY9L7DcmB8G77VjSfRH4Hg6PJcTQciPdssgZ8qknkRKKmemlTctXij6q
	NNAINzgNbWIiC97WoKeY3dh+wHHZaogfFt6BefJ3M4pw8TII61UAy9BOuCbhMtG7f7ANCaZKuqI
	IjMEIK9UI8xpjL+EvaqWsDzP+jK6vps1cu8/5BdAU0K2BDL0clbSo1I0nsGmad0wws0xKyfqgWR
	YtqtPOiIFO3/vwVHHzJzRwcwhz+k3IXtKXwn2sop6U5C0ew/LT6scHAm7pHSlLg0hEnUgZq2NST
	ECgQ9EgKIfyD3rEJ/oX9OGgX3fzioBMTs/nvUUZtP+FheMbI8dnCnXXYESuSzvmvLMbZYmcnsLg
	hVvHc5qGagR1i3EuwzjO1q1JwGcimS0v7O+e7BvWNRZ4NfqN8s1Xt/eV27IDgWkGIK1fvSFf7Rw
	/VnOtObLVEUsUMyCv6SRPo0+lKWp9phih1MDzNBz+YWqrZYOSX43IoJR9L1p0ZNRn09WFFoag1g
	y7azTxtF1ng2wY4JQR6lXt0USTu3NRjaJMmf5HXWHnEuQGABvQ10lISHz480pi0kHm6sKxhPyVO
	6QSmFHTMgw42dgnju/lAUi/cF5980c4duKbPk/rOz4JnWmECLfDq1dc1CZNXhMmtnFtkMkuNtdi
	fDqE0M90cJFB2OJE5i1VZOzdMgeQNR3wJrdU5Hgn3mpOI1QSxN4sdRHRo4sIK
X-Received: by 2002:a05:6402:5003:b0:6b8:854:da16 with SMTP id 4fb4d7f45d1cf-6d2ffabcff3mr12834688a12.18.1798627570723;
        Wed, 30 Dec 2026 02:46:10 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:10 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:07 +0000
Subject: [PATCH v10 6/9] pmdomain: samsung: allow obtaining regmap from
 parent PMU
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
Message-Id: <20261230-gs101-pd-v10-6-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
In-Reply-To: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

On platforms such as Google GS101, direct MMIO register access to the
PMU registers does not necessarily work (writes require Arm SMCCC
calls) and access must happen via a regmap created by the PMU driver
instead.

Add a use_parent_regmap flag to the device match data and obtain the
regmap from the parent PMU node when set, computing the power domain's
register offset relative to the parent's IO resource, while keeping the
direct MMIO regmap path for existing SoCs. Select MFD_SYSCON so
syscon_node_to_regmap() is always available.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/Kconfig             |  1 +
 drivers/pmdomain/samsung/exynos-pm-domains.c | 45 ++++++++++++++++++++++++----
 2 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/samsung/Kconfig b/drivers/pmdomain/samsung/Kconfig
index f7f21953ccae..fa22b1d8d5e0 100644
--- a/drivers/pmdomain/samsung/Kconfig
+++ b/drivers/pmdomain/samsung/Kconfig
@@ -4,6 +4,7 @@ if SOC_SAMSUNG
 config EXYNOS_PM_DOMAINS
 	bool "Exynos PM domains" if COMPILE_TEST
 	depends on (ARCH_EXYNOS && PM_GENERIC_DOMAINS) || COMPILE_TEST
+	select MFD_SYSCON
 	select REGMAP_MMIO
 
 endif
diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 7c0237aae31c..a0e42943624c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -14,6 +14,7 @@
 #include <linux/io.h>
 #include <linux/ioport.h>
 #include <linux/limits.h>
+#include <linux/mfd/syscon.h>
 #include <linux/minmax.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -25,6 +26,7 @@
 struct exynos_pm_domain_config {
 	/* Value for LOCAL_PWR_CFG and STATUS fields for each domain */
 	u32 local_pwr_cfg;
+	bool use_parent_regmap;
 };
 
 /*
@@ -177,9 +179,13 @@ static int exynos_pd_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	/*
-	 * The resource typically points into the address space of the PMU.
+	 * The resource typically points into the address space of the PMU and
+	 * we have to consider two cases:
+	 *   1) some implementations require a custom regmap (from PMU parent)
+	 *   2) this driver might map the same addresses as the PMU driver
 	 * Therefore, avoid using devm_platform_get_and_ioremap_resource() and
-	 * instead use platform_get_resource() and devm_ioremap() to avoid
+	 * instead use platform_get_resource() here, and below for case 1) use
+	 * syscon_node_to_regmap() while for case 2) use devm_ioremap() to avoid
 	 * conflicts due to address space overlap.
 	 */
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -188,9 +194,38 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (resource_size(res) < 8)
 		return dev_err_probe(dev, -EINVAL, "IO resource too small\n");
 
-	pd->regmap = exynos_pd_init_regmap(dev, res);
-	if (IS_ERR(pd->regmap))
-		return PTR_ERR(pd->regmap);
+	if (pm_domain_cfg->use_parent_regmap) {
+		const struct resource *pres;
+
+		if (!dev->parent || !dev_is_platform(dev->parent) ||
+		    !dev->parent->of_node)
+			return dev_err_probe(dev, -ENODEV,
+					     "missing parent device\n");
+
+		pres = platform_get_resource(to_platform_device(dev->parent),
+					     IORESOURCE_MEM, 0);
+		if (!pres)
+			return dev_err_probe(dev, -ENXIO,
+					     "missing parent IO resources\n");
+		if (!resource_contains(pres, res))
+			return dev_err_probe(dev, -EINVAL,
+					     "resource not within parent\n");
+		if (res->start - pres->start > U32_MAX - 4)
+			return dev_err_probe(dev, -EINVAL,
+					     "resource offset out of range\n");
+
+		pd->regmap = syscon_node_to_regmap(dev->parent->of_node);
+		if (IS_ERR(pd->regmap))
+			return dev_err_probe(dev, PTR_ERR(pd->regmap),
+					     "failed to acquire PMU regmap\n");
+
+		pd->configuration_reg = res->start - pres->start;
+		pd->status_reg = res->start - pres->start;
+	} else {
+		pd->regmap = exynos_pd_init_regmap(dev, res);
+		if (IS_ERR(pd->regmap))
+			return PTR_ERR(pd->regmap);
+	}
 
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;

-- 
2.98.0.rc2.307.g244b56dba8-goog

