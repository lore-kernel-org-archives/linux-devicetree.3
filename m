Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273755;
	b=SLT0hA1lxTBNFwOr5pSwyMDe+tDrCOt4b/U+tVME2j0+8HeGFZZ2NmGEbtiwAu40z3zL
	 IVW5Ljl2CSE/nWYIPAiwwndv2KoBOOcG8GqFKpHbT13+CR4OWENyHKlp0lLk6Qigcwa08
	 kZirLAVn64Jw8fD2fUGpmyvNzH2XUYROc8TJTjilw9AoGkzvBpS+0Ff7Fkh2v187mQRt9
	 /jmWtSJB9wILJjLpYx35mHgqyzuDBcIwgBMGlyx56oRXDwPYQFVeTCTc+Ac84ilWGmlMc
	 j00bVD1+lOVFRddb1mxOhSdbSgXohAG0RKWMHlafupvOh2+6cO4Pqc6MJHXuREwfz9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NsJfKgkUlDqf7BLApOUuUX2/jT46ZlmPTLTy83XQVYE=;
	b=sXSwRZ4C9A9BDwlkMOvbgMXE32mDemH0E61E1l0iOLW7DxxzR6nSkndg0GpKRG3cFsVu
	 6mgZied3V4ivh1DsZZ0ceOaDZPRdhNBGw+mSQEM1XGBK16INt9qQC3qLnDRK0LpNwl3u2
	 fNFmnWDen5ThZKm0wiZdqrBGP2lOPqOEiksOiQN+iFAmQERZxDnP8uJiitJK7Xkh1dnU2
	 r8FElDHsswwFdEbSJfXdxYfqtA8B9BaXJjA0jc5nxInVSsqK2hhNpUNncmhHvo320ELjn
	 atm8ri/Mt0q0zLeA7UlC7LWhn6cPQC5tH4nZRac09O/KWTUN528ogP1eOU57PkhMESA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vUjFOCb2;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DF1606A68D
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DF1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vUjFOCb2
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so4986592a12.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273753; x=1798878553; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsJfKgkUlDqf7BLApOUuUX2/jT46ZlmPTLTy83XQVYE=;
        b=vUjFOCb2Us7z4zadPhZ7RWzEdz6eblhu316MySDPFD8kXkM1pyT9i46Ciyn+A3rMWl
         Ioqtqy40KVF1LzDTnjsuZ5mkNQ2v2983HWEMPOPuuqxt7sagn1qK+5T94Nf+gV+8CujL
         BSVVUkBX0qElFopMlkU3pWFYKKFKyJaZdGR/zHHx6t8tlALYUelNu9TwyKVMlI6CpHnh
         L4GAsya9ctaBkxkZNH97qOcydYrAkxKF3MrPufPRD+xGh5mH0oiBmh2ALgeE4OpwXLkp
         JwDVIlA6z01whpTi7bL1hgNd4sGiNzqQDcakx+mY0Sp8h6P1mAr5yT3XxTmI1fiHtKlp
         RQYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273753; x=1798878553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsJfKgkUlDqf7BLApOUuUX2/jT46ZlmPTLTy83XQVYE=;
        b=0YCVLqmmUcjSW/+83eFlPnkvnrAeVIGaG16v7XmRJoXSUe6Tx3t2YHgjkAwHqwfT4K
         /yA6bk2z/2EJLzzZ7nIHqEGKzY0gvFIH/iLb3LeD1s4QMH4sLa53Ot2kWt9IShpC/c53
         K6y09zNGo9XEmkHRQUnUq4ZGGVG6SHYTSOyIa2uUQhTbZHzTDhYmGGM1yFS+oBAjRoBG
         MTo7ZtWKvyWlglkSmjOJvlIwZhat7liIxiFMOw85vB3tKIPPmXtmVMfLM9+866iFjtpD
         WbLGQH5Qjt4qF5nt08Nz5uz5Kjq5lgEuqDz5P90lc/XfUboSFfDG6+uI3vKpl1yqcocn
         H2Cw==
X-Forwarded-Encrypted: i=1; AL+hErGQzGZu7BX5P2CIV2DpGYl9AZKscIbQu5tzwPfqbwMWZK1HrlkPJEv5AYaMahh6s8KeBW+9GZtJytbZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFJqIMB1Zq8KyGpNXtP7ARhoWh27mFqL5SCQK5jMvtqSOO9Hs7K
	xx1LxaoL+snG9oWgb6zQ6e4ae7Uu9ynzva7tgOwidNfpQsqw1vQ73fVdd/G8UE6OFnU=
X-Gm-Gg: AZFdTZea+MIJ8/YDEuaYILsF9N7fiZjyhWOPCH7g0zIdxaul0fqZDinbGhyMQ9auI9f
	X7t81pPUVB4XgJsONHcYtHHBpD/OLo+b0j1pGfdTPkgjnm4jjd7Zu/K1TcUQbFvDhSdCvmRwmj6
	XzAw2Gif9UwO+dwakRQg8kwenDgMEOdpEnMHOAcRUk3uSqfhOXFaP/VkMr9pj8hEV+4K0vQw9y0
	VexL9FHT+sarYNovOjllpkgSCiLqeDxSog3yPQRq/CkqcrXQL9IiYqcNAcfgvRbeDS5KdRdmSWb
	onhgY/hRwumUE+YnNIRkPnnD/ADO0TJ5SjQCetVdnxHUTIoe+ys+RqB0UviiSFLeLMDmEnVDKxp
	FuhsJODKk3jmt/zUGwD2KRO85fGIsL7z8GtioCaE6gjwgYXH7/AnWV3ypXSPRhRu1b4fFeUdsYM
	E7CC/JG7x+twAVr+sjFSIpySfYsn26YYQH819k0nJyh546bHHlELEDxXqC55rK4+6IGtw1+ySk/
	TexxKMx+76nxBVZvt7KLtVxwWVqDlVASUyCiU8dDMoRqqZSJmDc+5buAkG6BSSmRl5mVcZ+K+Vg
	RAmNVreuvqSR+f6LjexByUxSYGKk4iAUyY73UY+04rcF5dPqAIx8qg4pgHXRHgV55Xup5pGb4Xk
	7YqX3XXdXuoYXOARsNRdE4CpTrODCbc5mKsSTSRI=
X-Received: by 2002:a05:6402:c4c1:10b0:6ce:6a8c:ff5b with SMTP id 4fb4d7f45d1cf-6d2ff8cbbacmr4825084a12.12.1798273753566;
        Sat, 26 Dec 2026 00:29:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:29:01 +0000
Subject: [PATCH v9 8/9] pmdomain: samsung: implement domain-supply
 regulator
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
Message-Id: <20261226-gs101-pd-v9-8-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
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
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Some power domains on Exynos are fed by a regulator rail and need
regulator control during power domain transitions. On Google GS101,
HSI0 (USB) is one example of such a power domain.

Fetch the optional domain-supply regulator during probe and enable it
before powering on, and disable it after powering off (including when
exynos_pd_power_off() finds the hardware already off). If a domain is
already powered on at probe time, enable the supply after parsing the
DT access-controller resource and before issuing the probe SMC, so the
regulator reference count stays balanced across
regulator_late_cleanup() and the first power-off while DT validation
errors cannot toggle the rail.

Track whether the supply is currently enabled by this driver so that:
- if restoring a domain off fails during exynos_pd_power_on() rollback,
  the supply is left enabled with a warning rather than cutting power
  to a domain that may still be on, without double-enabling on retry,
- on driver removal after pm_genpd_remove() succeeds, a non-always-on
  domain with an active supply vote is powered off via
  exynos_pd_power_off() so the supply is released cleanly before
  devm_regulator_release() calls regulator_put() without cutting the
  rail under a live block (always-on domains or failed power-offs keep
  the rail enabled).

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 96 ++++++++++++++++++++++++++--
 1 file changed, 89 insertions(+), 7 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 2aa3ad6cb3fe..6e42ca8f5a4d 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -24,6 +24,7 @@
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/slab.h>
 
 #define EXYNOS_SMC_CMD_PREPARE_PD_ONOFF		0x82000410
@@ -46,12 +47,14 @@ struct exynos_pm_domain_config {
 struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct device *dev;
+	struct regulator *supply;
 	struct generic_pm_domain pd;
 	struct of_phandle_args parent;
 	const struct exynos_pm_domain_config *cfg;
 	u32 configuration_reg;
 	u32 status_reg;
 	phys_addr_t ac_pa;
+	bool supply_enabled;
 };
 
 static int exynos_pd_access_controller_power(struct exynos_pm_domain *pd,
@@ -134,11 +137,49 @@ static int exynos_pd_set_power(struct exynos_pm_domain *pd, bool power_on)
 	return err;
 }
 
+static int exynos_pd_regulator_enable(struct exynos_pm_domain *pd)
+{
+	int ret;
+
+	if (!pd->supply || pd->supply_enabled)
+		return 0;
+
+	ret = regulator_enable(pd->supply);
+	if (!ret)
+		pd->supply_enabled = true;
+
+	return ret;
+}
+
+static void exynos_pd_regulator_disable(struct exynos_pm_domain *pd)
+{
+	int ret;
+
+	if (!pd->supply || !pd->supply_enabled)
+		return;
+
+	ret = regulator_disable(pd->supply);
+	if (ret)
+		dev_warn(pd->dev,
+			 "failed to disable supply for power domain %s: %d\n",
+			 pd->pd.name, ret);
+	else
+		pd->supply_enabled = false;
+}
+
 static int exynos_pd_power_on(struct generic_pm_domain *domain)
 {
 	struct exynos_pm_domain *pd = to_exynos_pd(domain);
 	int err;
 
+	err = exynos_pd_regulator_enable(pd);
+	if (err) {
+		dev_err(pd->dev,
+			"failed to enable supply for power domain %s: %d\n",
+			domain->name, err);
+		return err;
+	}
+
 	err = exynos_pd_set_power(pd, true);
 	if (err)
 		goto err_power_off;
@@ -154,7 +195,13 @@ static int exynos_pd_power_on(struct generic_pm_domain *domain)
 	return 0;
 
 err_power_off:
-	exynos_pd_set_power(pd, false);
+	if (!exynos_pd_set_power(pd, false))
+		exynos_pd_regulator_disable(pd);
+	else if (pd->supply_enabled)
+		dev_warn(pd->dev,
+			 "failed to restore power domain %s off, leaving supply enabled\n",
+			 domain->name);
+
 	return err;
 }
 
@@ -175,10 +222,11 @@ static int exynos_pd_power_off(struct generic_pm_domain *domain)
 	/*
 	 * Skip the EL3 save SMC and power-off write if the domain is already
 	 * physically off (for example after a failed noirq resume or failed
-	 * rollback), as EL3 must not access an unpowered block.
+	 * rollback), as EL3 must not access an unpowered block. Still drop any
+	 * active domain-supply vote below.
 	 */
 	if (!(val & pd->cfg->local_pwr_cfg))
-		return 0;
+		goto disable_supply;
 
 	err = exynos_pd_access_controller_power(pd, false);
 	if (err) {
@@ -202,6 +250,10 @@ static int exynos_pd_power_off(struct generic_pm_domain *domain)
 		return err;
 	}
 
+disable_supply:
+	/* Ignore regulator errors - the domain was disabled after all. */
+	exynos_pd_regulator_disable(pd);
+
 	return 0;
 }
 
@@ -395,6 +447,16 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	/* get the domain power supply if required */
+	pd->supply = devm_regulator_get_optional(dev, "domain");
+	if (IS_ERR(pd->supply)) {
+		if (PTR_ERR(pd->supply) != -ENODEV)
+			return dev_err_probe(dev, PTR_ERR(pd->supply),
+					     "failed to get domain supply\n");
+
+		pd->supply = NULL;
+	}
+
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
 	 * and handing it over to the kernel, requires the power-domains to be
@@ -409,17 +471,23 @@ static int exynos_pd_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 
 	on = val & pd->cfg->local_pwr_cfg;
-	if (on)
+	if (on) {
+		ret = exynos_pd_regulator_enable(pd);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to enable domain supply\n");
+
 		exynos_pd_probe_access_controller(pd);
+	}
 
 	ret = pm_genpd_init(&pd->pd, NULL, !on);
 	if (ret)
-		return ret;
+		goto disable_supply;
 
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
 	if (ret) {
 		pm_genpd_remove(&pd->pd);
-		return ret;
+		goto disable_supply;
 	}
 
 	if (of_parse_phandle_with_args(np, "power-domains",
@@ -441,6 +509,10 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, pd);
 	pm_runtime_enable(dev);
 	return 0;
+
+disable_supply:
+	exynos_pd_regulator_disable(pd);
+	return ret;
 }
 
 static void exynos_pd_remove(struct platform_device *pdev)
@@ -468,9 +540,19 @@ static void exynos_pd_remove(struct platform_device *pdev)
 	of_genpd_del_provider(np);
 
 	ret = pm_genpd_remove(&pd->pd);
-	if (ret)
+	if (ret) {
 		dev_err(dev, "failed to remove power domain %s: %d\n",
 			pd->pd.name, ret);
+		return;
+	}
+
+	/*
+	 * pm_genpd_remove() cancels power_off_work without powering the domain
+	 * off. Power off a non-always-on domain before dropping its supply so
+	 * the rail is not cut under a live block.
+	 */
+	if (pd->supply_enabled && !(pd->pd.flags & GENPD_FLAG_ALWAYS_ON))
+		exynos_pd_power_off(&pd->pd);
 }
 
 static struct platform_driver exynos_pd_driver = {

-- 
2.98.0.rc2.307.g244b56dba8-goog

