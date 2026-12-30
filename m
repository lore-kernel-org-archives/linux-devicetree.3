Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627571;
	b=vijXqtfIXNWi8u8myAvgzvmlmKcljg6dMzc5WP91ZHEqtgk70/8o+qomhM3VNySyPsRY
	 wmwrUuD/xAFZEjrmkBgK2bDljysa3bkZCeCULzFLNqY2xurx+btWG07dnYy3aG+YdN7b9
	 ygo2T9twtV8oZZH21w8tKkqfh80dnu82G5mKbevqtBesCnPdnGU0KEvGtGjDwPycE9bcQ
	 o4oTzs6qQ+c0b82xGKBPWP7jKIELRq1dfGce1UHEfQMpXyXWoCYwqOBYUbR4yfNK6rlfD
	 R0vjkZluoKnS2r4nqU6PW6fFA8u5wvjtYn4KeNUjUg1dSs+jowyKmGOw0v6XXEt4j3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cuPFajh4MOO3xwwOR+Cz4xXa3UFO9JaEWUgS+A2jzBE=;
	b=swZNxDLHw2bwat7itqHG+dWQ9xXaneBT22YcJ7ST/0dy1Kzte1o0Vynlz+MJgSbW53Rs
	 NSqn721pWFr6MVFM7UeTib/zXo0rN8tYEps/GtK3Du9hWYZ0t1Mfo+Ls9GPrFctfDECIH
	 LeGVE/xGmOGTFnR8vec5OMdu5Pn8fY/uyB/175qOxwVukbeipjd8IIFmcq+ktEGXE78zX
	 wZdwdNT0e3WGQ4nLhumM2UiDVAJaQbpuFMrg3pRBH5b+u7MzOuMy19wqGRkRrZgahUhy1
	 oWU+TyDVJA0yheEKTzZH+fmE8xTpKuR7vc8AZx8+6l1W1Wu6lToxkRgr8GYJLrC1AHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=im9GOTNn;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99EA606A693
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99EA606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=im9GOTNn
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so11247192a12.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627569; x=1799232369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cuPFajh4MOO3xwwOR+Cz4xXa3UFO9JaEWUgS+A2jzBE=;
        b=im9GOTNn6OdOe0IIpk/w4EodzESQfJruP+FvUhx/jNK+Wrr0jOBO7zmIH2CdUQZDoC
         IB+EWRjshlXlByQjIoKcK6qK1kE5ud2odwVXv/4TQZUrrlpR5oE7z2hJPEDPUsuXe5Km
         Wqx7BC/W7xYomiSPXKuZRAy4p0MS0dC+4vn0mS1ldz24AEA4ZLukR+QrpEIQ2wcHfKgp
         JDvcGo9eJN9Gho7shCd8L9rHWTkVk4BtxdL3ospn+Mn0gcVlQYitG41zyG+38VjmhIW0
         k1zElMzindpicpanLHzY2MBBiPbL/yf9TmZ6PPYGFfz8/6bv+0lDoyxBIW3fQaxjuoOW
         ondw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627569; x=1799232369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cuPFajh4MOO3xwwOR+Cz4xXa3UFO9JaEWUgS+A2jzBE=;
        b=paIMZ0tw1Wzd5o/LCG1zuskIu6t3X3wuBmA2ZfQwB+WBK6kzjjUR30Gd18u4X7KJTE
         sk9bbuTaA6weuSxPuV5ilKbHvV0Bne0LEfp2zM23vU9d1EVAyCTqRBXvGYTie4zHDTHe
         s3pe/o+XrtmMGj/WBAmVDLQaNRZU2RkyQsapWNhhUreBUJK36NSLzbOLmttmAIRvHGBe
         54/P6n+tcV7gvgL2J1EVq6jD08PFhYSktvW+EmFsZWf6igkdktSFTQasZ0gVXR6ncrzD
         Kwk8RUg+lB+ITim+B50q2zeE6tfXvDieG4yGNbcG36IsY3CHMVlbjXXQO7uKTzC5yyWM
         7dnA==
X-Forwarded-Encrypted: i=1; AL+hErGb2mbHej+vQysn86a2ebnWovYhDGwvz998SaC4nKVMiZbnSYGBUaUvaLliHZ9SD1FY7A6wITIP+kHt@vger.kernel.org
X-Gm-Message-State: AB4q+uF3EbKTl9tvZtecD1ex1AMSy+vFrYSOW5K9fm5HFrmufk9B5WjA
	zrS0KhwWq7EourY2Tz+JSkaq9U4pRwk+S1fASICgh5vMO7KMvTjfO15TsnFqFDjiPpg=
X-Gm-Gg: AZFdTZf76QU8zPgS94zhZW7gAjw4KJhG+CxG0vCbW60WL7YaLtXOGV2c+5Oa9MIKGNT
	KBAur+i/PHgeQfqAYsFJQhUeBq0b83WN7Dc/V1guMQb9BoHFjf6JGgMMQJmP//8TNC31VSBS75v
	9tvbr+vmpwJekk7t6bEWARy201zT6zsZu4/IIHOUYN2Lrs0Nw6Z2R5zlyehEQBAFPH5PY7Vo4j6
	d4GfsS3Bo/GpFAF7/X6i2e6ojLmMY1rTpL1SHY2H68R4g8wKomOLH6uSUdcXKZ1I2Bl9RWdHV/7
	yZEvHfMWfsN3vtNudXZneBKYYoll1pmEDSmGQwupa7+m9JXVeZ+oDBC+1YnacmjAqKl8tlgViiS
	uY2NQQBeomqz45mPcMv1jFt8slOHPD+kegQY86yVhSiZmLap87o1e+1b3a/eQBWd/pg0DuOz79S
	u+pIzkrdj7uXPk1ZalDVujIiLyp5RzKM4Zm6DDBNTHtyq4ODVK2Md/chQ7HxD8RSQvNx1vqVH7w
	z/+5FSptPUkDthUju9h+wDtEwFEeb2MeRWZ3U8FqZA3VtLZgiIwNo1Tp0K3OEjtTamjsY6ugoSn
	TdeLG1uDyy2s35soxnVVH1f3yXGFMKwf8DHSLKly5IvDShYr/CHvK51yhO6sU3itZ+OmSA0oxWu
	kZ67vNbzpPt2V7UGNwmCZRmch96RtVdh+Jl++Er4=
X-Received: by 2002:a05:6402:510f:b0:6c6:953e:427d with SMTP id 4fb4d7f45d1cf-6d2ffabd2a0mr12873799a12.8.1798627569254;
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:04 +0000
Subject: [PATCH v10 3/9] pmdomain: samsung: convert to using regmap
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
Message-Id: <20261230-gs101-pd-v10-3-634993bf6c3e@linaro.org>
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
PMU registers does not necessarily work (writes require Arm SMCCC calls)
and access must happen via a regmap created by the PMU driver instead.

Convert the existing MMIO accesses to a regmap wrapper so a follow-up
commit can acquire the PMU-created regmap without changing the rest of
the driver.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/Kconfig             |   1 +
 drivers/pmdomain/samsung/exynos-pm-domains.c | 115 ++++++++++++++++++++-------
 2 files changed, 89 insertions(+), 27 deletions(-)

diff --git a/drivers/pmdomain/samsung/Kconfig b/drivers/pmdomain/samsung/Kconfig
index 0debfe36b00a..f7f21953ccae 100644
--- a/drivers/pmdomain/samsung/Kconfig
+++ b/drivers/pmdomain/samsung/Kconfig
@@ -4,5 +4,6 @@ if SOC_SAMSUNG
 config EXYNOS_PM_DOMAINS
 	bool "Exynos PM domains" if COMPILE_TEST
 	depends on (ARCH_EXYNOS && PM_GENERIC_DOMAINS) || COMPILE_TEST
+	select REGMAP_MMIO
 
 endif
diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 5716835f4864..8aedbf0d300b 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -9,15 +9,18 @@
 // conjunction with runtime-pm. Support for both device-tree and non-device-tree
 // based power domain support is included.
 
-#include <linux/io.h>
+#include <linux/delay.h>
 #include <linux/err.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/limits.h>
+#include <linux/minmax.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
-#include <linux/slab.h>
 #include <linux/pm_domain.h>
-#include <linux/delay.h>
-#include <linux/of.h>
-#include <linux/of_address.h>
 #include <linux/pm_runtime.h>
+#include <linux/regmap.h>
+#include <linux/slab.h>
 
 struct exynos_pm_domain_config {
 	/* Value for LOCAL_PWR_CFG and STATUS fields for each domain */
@@ -28,7 +31,7 @@ struct exynos_pm_domain_config {
  * Exynos specific wrapper around the generic power domain
  */
 struct exynos_pm_domain {
-	void __iomem *base;
+	struct regmap *regmap;
 	struct device *dev;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
@@ -37,32 +40,51 @@ struct exynos_pm_domain {
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 {
 	struct exynos_pm_domain *pd;
-	void __iomem *base;
 	u32 timeout, pwr;
-	char *op;
+	int err;
 
 	pd = container_of(domain, struct exynos_pm_domain, pd);
-	base = pd->base;
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	writel_relaxed(pwr, base);
+	err = regmap_write(pd->regmap, 0, pwr);
+	if (err) {
+		dev_err(pd->dev,
+			"Regmap write for power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
+		return err;
+	}
 
-	/* Wait max 1ms */
+	/*
+	 * Wait up to 10 sleep retries (~1 ms). Avoid
+	 * regmap_read_poll_timeout{,_atomic}() because their ktime_get()-based
+	 * 1 ms timeout can expire after a single iteration during early boot
+	 * when clock resolution is 10 ms. Counting retries avoids that and
+	 * skips ktime_get() when the first read already matches, whereas
+	 * iopoll's atomic helper busy-waits.
+	 */
 	timeout = 10;
+	while (true) {
+		unsigned int val;
+
+		err = regmap_read(pd->regmap, 0x4, &val);
+		if (err || (val & pd->local_pwr_cfg) == pwr)
+			break;
 
-	while ((readl_relaxed(base + 0x4) & pd->local_pwr_cfg) != pwr) {
 		if (!timeout) {
-			op = (power_on) ? "enable" : "disable";
-			dev_err(pd->dev, "Power domain %s %s failed\n",
-				domain->name, op);
-			return -ETIMEDOUT;
+			err = -ETIMEDOUT;
+			break;
 		}
+
 		timeout--;
 		cpu_relax();
 		usleep_range(80, 100);
 	}
 
-	return 0;
+	if (err)
+		dev_err(pd->dev, "Power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
+
+	return err;
 }
 
 static int exynos_pd_power_on(struct generic_pm_domain *domain)
@@ -104,6 +126,31 @@ static const char *exynos_get_domain_name(struct device *dev,
 	return devm_kstrdup_const(dev, name, GFP_KERNEL);
 }
 
+static struct regmap *exynos_pd_init_regmap(struct device *dev,
+					    const struct resource *res)
+{
+	const struct regmap_config reg_config = {
+		.reg_bits = 32,
+		.val_bits = 32,
+		.reg_stride = sizeof(u32),
+		.use_relaxed_mmio = true,
+		.max_register = min(resource_size(res) - sizeof(u32), UINT_MAX),
+	};
+	struct regmap *regmap;
+	void __iomem *base;
+
+	base = devm_ioremap(dev, res->start, resource_size(res));
+	if (!base)
+		return ERR_PTR(-ENOMEM);
+
+	regmap = devm_regmap_init_mmio(dev, base, &reg_config);
+	if (IS_ERR(regmap))
+		return dev_err_cast_probe(dev, regmap,
+					  "failed to init regmap\n");
+
+	return regmap;
+}
+
 static int exynos_pd_probe(struct platform_device *pdev)
 {
 	const struct exynos_pm_domain_config *pm_domain_cfg;
@@ -111,6 +158,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	struct device_node *np = dev->of_node;
 	struct of_phandle_args child, parent;
 	struct exynos_pm_domain *pd;
+	struct resource *res;
+	unsigned int val;
 	int on, ret;
 
 	pm_domain_cfg = of_device_get_match_data(dev);
@@ -124,9 +173,21 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (!pd->pd.name)
 		return -ENOMEM;
 
-	pd->base = of_iomap(np, 0);
-	if (!pd->base)
-		return -ENODEV;
+	/*
+	 * The resource typically points into the address space of the PMU.
+	 * Therefore, avoid using devm_platform_get_and_ioremap_resource() and
+	 * instead use platform_get_resource() and devm_ioremap() to avoid
+	 * conflicts due to address space overlap.
+	 */
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return dev_err_probe(dev, -ENXIO, "missing IO resources\n");
+	if (resource_size(res) < 8)
+		return dev_err_probe(dev, -EINVAL, "IO resource too small\n");
+
+	pd->regmap = exynos_pd_init_regmap(dev, res);
+	if (IS_ERR(pd->regmap))
+		return PTR_ERR(pd->regmap);
 
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
@@ -141,16 +202,20 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	on = readl_relaxed(pd->base + 0x4) & pd->local_pwr_cfg;
+	ret = regmap_read(pd->regmap, 0x4, &val);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read status\n");
+
+	on = val & pd->local_pwr_cfg;
 
 	ret = pm_genpd_init(&pd->pd, NULL, !on);
 	if (ret)
-		goto unmap;
+		return ret;
 
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
 	if (ret) {
 		pm_genpd_remove(&pd->pd);
-		goto unmap;
+		return ret;
 	}
 
 	if (of_parse_phandle_with_args(np, "power-domains",
@@ -169,10 +234,6 @@ static int exynos_pd_probe(struct platform_device *pdev)
 
 	pm_runtime_enable(dev);
 	return 0;
-
-unmap:
-	iounmap(pd->base);
-	return ret;
 }
 
 static struct platform_driver exynos_pd_driver = {

-- 
2.98.0.rc2.307.g244b56dba8-goog

