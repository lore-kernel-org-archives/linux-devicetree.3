Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627573;
	b=ygJVpdtJ6+B5+mzwpgFtuwktd8oV8r45u5v8HZtlDiARdsbP7onVCwFjNm04Po35vcaw
	 QMt12lIGckuE6Phz8r7Y0UGuPwkjBzNY6yRhGsfyyBp9JSGLQ2bZDH9uRq4ms35RvAWHO
	 wUAhpvFtrpky1z5+QgwHfKztVhUXHnaNJe2xYza8fEbW+gymtm9DQ1k4R5b6T9F5qRKzv
	 dLCLwujboM3wmECJRCcaiNWkhuYP8ezNvZ5iDueXokUFlQ7S23d2khM6PSJG1+MShs3uo
	 M120TU2P4oqnVp1CsmJlKLgR63SiAyV8GclRIfLejbY2u3235cnpF9tWPAcCWVeadcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6THuSMMw1W1jW5VbQLYQ9IYZgbxX0tyZ5b4NBBbBO9A=;
	b=w0ucrlx56TvfOtXijDaLriTET8Awa4rUci4IcHTrG2ctAjHbVgd5H7m4jfzYNjrWry+I
	 PgRUYL4hSK4ZGpzyj1Dd0k4HZkGEo9F1VLg9QJY7pWFxp8wTIbpJ69+kgGPQeDl8iq49D
	 iQH5q3d/DO84eWomRlPFPX9FTZgolKE1ObP84GyIwhagw0mAURhmbDR3x3IQR1XyHJ40L
	 ZAd/Cnery1+nP2oXWJEYaMht0D4W6dK79rEM5HTvXVhkF7nmqmAwxoPjYpcTDTKdg7Zdu
	 yWgcV3O833gVNwR3i6SoTTYyOenWKr4cM+y3EyoQsk7wro0pWh4dVifzIGFmZH9rrSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tpl1EJNM;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF45E606A68F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF45E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tpl1EJNM
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so11247223a12.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627571; x=1799232371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6THuSMMw1W1jW5VbQLYQ9IYZgbxX0tyZ5b4NBBbBO9A=;
        b=tpl1EJNMYmLM9X/c6Gn6MlKH6vaZPE6FdmMhsW2dZQQqDlJQL3DggyGVZbpUjS3Kq7
         vG58uDS77WHIT/PxKlR7i3KIldmTZZkiKsX3fnWlSxTEbHi0X0SfrYLhdXY2aE1c3dll
         dAdSJ7KLP0v4XfeiyjemwXv/zrFUpoQjU98WDh8yYCbRMmbuZlliSMWPIoFL8M5e6WuY
         PuxWehoidDmHjCAwSP2lac3fPKhT7e7bbRR17WBty1gqodXxIQIMBCVng//vN2tyP2HH
         TU4Yhvh+bQIuIBCfiVVatYtAoc8sHMwEqQTs0r/Hx+g3FAcJfm8SbNcO1+imdyYNFZdB
         2p6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627571; x=1799232371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6THuSMMw1W1jW5VbQLYQ9IYZgbxX0tyZ5b4NBBbBO9A=;
        b=tD8rJi+yLNMzZIBf7VOJMDIiT7yPf7308SFxqWUT/ZpFjdl6oT6624whTs+1bxKmXZ
         0wKKMEoFPOSA5W3iH7l/fXrvFaNrDPAzag24rFR+Cn2qEy+wvXzqmrLBZUXOAiXFc/oj
         mL57sPZh8ILMv/r1egq0Jy/a/0Ot/YIZBjZWTSDykU7LJ2pgRSU7duMg20/lo8XetJG+
         R3kN5ujyik+IGljJ/bH060NoCmQZ56uGWT4Zg+xlWxnRj43KRljaRvmfw0nyyv0LEh38
         de/DP7RHou1ZnjULfFzhUhBvSp/6RJ/vUHGRngW+0H/gGDvMzh6Kb1uSECW+jLbuAVao
         KNjw==
X-Forwarded-Encrypted: i=1; AL+hErGB5UcuvuP/ZYbwVe01tQMGlOht/I0yaMqjyiuiB8C4HVhiMHsKhP1NIBAxk6UjbzPP0xWHguheHcxa@vger.kernel.org
X-Gm-Message-State: AB4q+uFHf5oFCOvdmnL0DZk8Tp2npvDUpaNY4B7/zaktHY2ygiu62t3y
	O3VydI4pYRPkroc4UVlAr+mrxNXtRlZnwj1cKJvJsbisECSoqrIa7/UQenfiEeyqbrU=
X-Gm-Gg: AZFdTZfn/Vhzb8+bo/GSTlEHtoQsppjXK3KR5vSsPYu9B6zCIPxXrDY0d/hLFQePBvi
	dqRgXOVusk9H20dS8cR5bymDvk4qkOo/3PLT9iSdhhnyeK7O9x1PUpBj51Nx8Z1lkBgyiNwl4Mm
	YRsQ6km5+ifWPqvTK+GMwTNIRhm8Rsiqze3UOMUeGQ2kXVCRrBdIBLFzMmEDmlI9GRSgrim0ROq
	/x3lC/JGQ5h/ApQoZ152whef9NV3mvH9rk7l12fE6jVv7/efezkhxCQzNnmdYU55oLlTzdCFhEM
	cIfhoRHMalJQ2Bj/PACLe16W9ptnKF9f97nz7afsmGHP15fxj4Od0h3GNbq4oqydrTG7x/Lrqgf
	/A2Nda2caBLKiF/xp89qq5ImTcLT/Qi4LCk5j67Jo+cFPXo7v9cDA/knvVIetW5yKaOSVnsLU9y
	RjsUBSGlfhsLpRJBUGHB1hJNIocKodRmV4QyI8R5kFGGBNrw0pL92lvp5fl/UVBiVOdx7XDMu6R
	DIWueZhGDywfChrJ+WSBpdNfs61PN9EZu92Xj/RcqvvjnPXuO8F5Pj5yukpS2DGjoKLbXHcU1q2
	byOXRHbMBPtdYmpsSwMRETH4ROQzlFKdKudqMFqKJHAWF+LO6RRUANNwH6F1Q6APCQU3L/7I3FX
	sePf771JlK1zd2IBxRmu5Dm0XDL9bLf2kkJc20UU=
X-Received: by 2002:a05:6402:2423:b0:6b4:2960:d38e with SMTP id 4fb4d7f45d1cf-6d30083aff9mr12973143a12.26.1798627571222;
        Wed, 30 Dec 2026 02:46:11 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:10 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:08 +0000
Subject: [PATCH v10 7/9] pmdomain: samsung: implement SMC to save / restore
 TZ config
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
Message-Id: <20261230-gs101-pd-v10-7-634993bf6c3e@linaro.org>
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

Newer Exynos platforms have a Distributed TrustZone Protection Control
(DTZPC) linked to each power domain. It controls access permissions to
various registers from secure and non-secure world. An SMC call is
required to instruct the firmware that the power domain is about to be
turned off and again once it has been turned on, so the firmware can
save and restore the DTZPC configuration. Without this, register access
after a power cycle causes an SError because the PoR configuration does
not allow non-secure access.

Neither the requirement for the SMC call nor its arguments are specific
to GS101 (Exynos850 uses the same interface [1]), so prefix the new
macros with EXYNOS_.

On GS101, this SMC call is not implemented for all power domains (for
example HSI2 / UFS). Parse and validate the DTZPC resource during probe,
then probe the save SMC when the domain is already powered on and mark
the domain always-on if the firmware reports the SMC or domain as
unsupported (-ENOENT or SMCCC_RET_NOT_SUPPORTED).

Split exynos_pd_power_on() and exynos_pd_power_off() around
exynos_pd_set_power() so error rollback handles each direction safely.
In exynos_pd_power_off(), read the hardware status register first and
skip both the EL3 save SMC and the power-off write if the domain is
already physically off (for example after a failed noirq resume or
failed rollback).

On power-off failure, attempt to restore the domain on before invoking
the EL3 restore SMC, and skip the SMC if restoring on fails so EL3 does
not access a potentially unpowered block. On power-on or restore-SMC
failure, attempt to restore the domain off so the configuration
register is not left asserted. This power-on and power-off rollback
also applies to failure paths on existing samsung,exynos4210-pd and
samsung,exynos5433-pd domains. Call exynos_pd_set_power() directly on
the legacy exynos4210-pd splash-screen reset path, and add a
to_exynos_pd() helper to avoid repeating container_of().

Link: https://lore.kernel.org/all/20230308233822.31180-4-semen.protsenko@linaro.org/ [1]
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 192 +++++++++++++++++++++++++--
 1 file changed, 178 insertions(+), 14 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index a0e42943624c..2aa3ad6cb3fe 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -9,6 +9,8 @@
 // conjunction with runtime-pm. Support for both device-tree and non-device-tree
 // based power domain support is included.
 
+#include <linux/arm-smccc.h>
+#include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/io.h>
@@ -17,15 +19,24 @@
 #include <linux/mfd/syscon.h>
 #include <linux/minmax.h>
 #include <linux/of.h>
+#include <linux/of_address.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 
+#define EXYNOS_SMC_CMD_PREPARE_PD_ONOFF		0x82000410
+#define EXYNOS_GET_IN_PD_DOWN			0
+#define EXYNOS_WAKEUP_PD_DOWN			1
+#define EXYNOS_RUNTIME_PM_TZPC_GROUP		2
+
+#define to_exynos_pd(gpd) container_of_const(gpd, struct exynos_pm_domain, pd)
+
 struct exynos_pm_domain_config {
 	/* Value for LOCAL_PWR_CFG and STATUS fields for each domain */
 	u32 local_pwr_cfg;
+	u32 smc_offset;
 	bool use_parent_regmap;
 };
 
@@ -37,25 +48,56 @@ struct exynos_pm_domain {
 	struct device *dev;
 	struct generic_pm_domain pd;
 	struct of_phandle_args parent;
-	u32 local_pwr_cfg;
+	const struct exynos_pm_domain_config *cfg;
 	u32 configuration_reg;
 	u32 status_reg;
+	phys_addr_t ac_pa;
 };
 
-static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
+static int exynos_pd_access_controller_power(struct exynos_pm_domain *pd,
+					     bool power_on)
+{
+	struct arm_smccc_res res;
+	int ret;
+
+	if (!pd->ac_pa || !pd->cfg->smc_offset)
+		return 0;
+
+	/*
+	 * DTZPC PCLK is managed by hardware auto clock gating via its
+	 * Q-channel on register access, so this driver does not need to
+	 * explicitly enable the clock before issuing the SMC.
+	 */
+	arm_smccc_smc(EXYNOS_SMC_CMD_PREPARE_PD_ONOFF,
+		      power_on ? EXYNOS_WAKEUP_PD_DOWN : EXYNOS_GET_IN_PD_DOWN,
+		      pd->ac_pa + pd->cfg->smc_offset,
+		      EXYNOS_RUNTIME_PM_TZPC_GROUP, 0, 0, 0, 0, &res);
+
+	/*
+	 * EL3 returns 32-bit errno values zero-extended in res.a0 (for
+	 * example 0xfffffffe for -ENOENT), so truncate to a 32-bit signed
+	 * int before checking error codes.
+	 */
+	ret = res.a0;
+	if (ret == SMCCC_RET_NOT_SUPPORTED)
+		return -EOPNOTSUPP;
+	if (ret > 0)
+		return -EIO;
+
+	return ret;
+}
+
+static int exynos_pd_set_power(struct exynos_pm_domain *pd, bool power_on)
 {
-	struct exynos_pm_domain *pd;
 	u32 timeout, pwr;
 	int err;
 
-	pd = container_of(domain, struct exynos_pm_domain, pd);
-
-	pwr = power_on ? pd->local_pwr_cfg : 0;
+	pwr = power_on ? pd->cfg->local_pwr_cfg : 0;
 	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
 		dev_err(pd->dev,
 			"Regmap write for power domain %s %sable failed: %d\n",
-			domain->name, power_on ? "en" : "dis", err);
+			pd->pd.name, power_on ? "en" : "dis", err);
 		return err;
 	}
 
@@ -72,7 +114,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 		unsigned int val;
 
 		err = regmap_read(pd->regmap, pd->status_reg, &val);
-		if (err || (val & pd->local_pwr_cfg) == pwr)
+		if (err || (val & pd->cfg->local_pwr_cfg) == pwr)
 			break;
 
 		if (!timeout) {
@@ -87,19 +129,80 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 
 	if (err)
 		dev_err(pd->dev, "Power domain %s %sable failed: %d\n",
-			domain->name, power_on ? "en" : "dis", err);
+			pd->pd.name, power_on ? "en" : "dis", err);
 
 	return err;
 }
 
 static int exynos_pd_power_on(struct generic_pm_domain *domain)
 {
-	return exynos_pd_power(domain, true);
+	struct exynos_pm_domain *pd = to_exynos_pd(domain);
+	int err;
+
+	err = exynos_pd_set_power(pd, true);
+	if (err)
+		goto err_power_off;
+
+	err = exynos_pd_access_controller_power(pd, true);
+	if (err) {
+		dev_err(pd->dev,
+			"SMC for power domain %s enable failed: %d\n",
+			domain->name, err);
+		goto err_power_off;
+	}
+
+	return 0;
+
+err_power_off:
+	exynos_pd_set_power(pd, false);
+	return err;
 }
 
 static int exynos_pd_power_off(struct generic_pm_domain *domain)
 {
-	return exynos_pd_power(domain, false);
+	struct exynos_pm_domain *pd = to_exynos_pd(domain);
+	unsigned int val;
+	int err;
+
+	err = regmap_read(pd->regmap, pd->status_reg, &val);
+	if (err) {
+		dev_err(pd->dev,
+			"failed to read status for power domain %s: %d\n",
+			domain->name, err);
+		return err;
+	}
+
+	/*
+	 * Skip the EL3 save SMC and power-off write if the domain is already
+	 * physically off (for example after a failed noirq resume or failed
+	 * rollback), as EL3 must not access an unpowered block.
+	 */
+	if (!(val & pd->cfg->local_pwr_cfg))
+		return 0;
+
+	err = exynos_pd_access_controller_power(pd, false);
+	if (err) {
+		dev_err(pd->dev,
+			"SMC for power domain %s disable failed: %d\n",
+			domain->name, err);
+		return err;
+	}
+
+	err = exynos_pd_set_power(pd, false);
+	if (err) {
+		if (!exynos_pd_set_power(pd, true)) {
+			int smc_err;
+
+			smc_err = exynos_pd_access_controller_power(pd, true);
+			if (smc_err)
+				dev_err(pd->dev,
+					"SMC rollback for power domain %s failed: %d\n",
+					domain->name, smc_err);
+		}
+		return err;
+	}
+
+	return 0;
 }
 
 static const struct exynos_pm_domain_config exynos4210_cfg = {
@@ -156,6 +259,61 @@ static struct regmap *exynos_pd_init_regmap(struct device *dev,
 	return regmap;
 }
 
+static int exynos_pd_get_access_controller(struct exynos_pm_domain *pd)
+{
+	struct device_node *ac_np;
+	struct resource ac_res;
+	int ret;
+
+	if (!pd->cfg->smc_offset)
+		return 0;
+
+	ac_np = of_parse_phandle(pd->dev->of_node, "samsung,dtzpc", 0);
+	if (!ac_np)
+		return 0;
+
+	ret = of_address_to_resource(ac_np, 0, &ac_res);
+	of_node_put(ac_np);
+	if (ret)
+		return dev_err_probe(pd->dev, ret,
+				     "failed to get access controller\n");
+
+	if (resource_size(&ac_res) < pd->cfg->smc_offset ||
+	    resource_size(&ac_res) - pd->cfg->smc_offset < sizeof(u32))
+		return dev_err_probe(pd->dev, -EINVAL,
+				     "access controller resource too small\n");
+
+	pd->ac_pa = ac_res.start;
+
+	return 0;
+}
+
+static void exynos_pd_probe_access_controller(struct exynos_pm_domain *pd)
+{
+	int ret;
+
+	if (!pd->ac_pa)
+		return;
+
+	/*
+	 * For some domains, TZ save/restore might not be implemented. Only
+	 * probe while the domain is physically powered on to avoid EL3
+	 * accessing an unpowered block (SError) and because ALWAYS_ON domains
+	 * must be powered on when registered with pm_genpd_init(). If the SMC
+	 * is unsupported, mark the domain always-on so a power cycle cannot
+	 * lose the bootloader's TZ configuration.
+	 */
+	ret = exynos_pd_access_controller_power(pd, false);
+	if (ret == -ENOENT || ret == -EOPNOTSUPP) {
+		pd->ac_pa = 0;
+		pd->pd.flags |= GENPD_FLAG_ALWAYS_ON;
+	} else if (ret) {
+		dev_warn(pd->dev,
+			 "unexpected SMC error probing access controller: %d\n",
+			 ret);
+	}
+}
+
 static int exynos_pd_probe(struct platform_device *pdev)
 {
 	const struct exynos_pm_domain_config *pm_domain_cfg;
@@ -229,10 +387,14 @@ static int exynos_pd_probe(struct platform_device *pdev)
 
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
-	pd->local_pwr_cfg = pm_domain_cfg->local_pwr_cfg;
+	pd->cfg = pm_domain_cfg;
 	pd->configuration_reg += 0;
 	pd->status_reg += 4;
 
+	ret = exynos_pd_get_access_controller(pd);
+	if (ret)
+		return ret;
+
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
 	 * and handing it over to the kernel, requires the power-domains to be
@@ -240,13 +402,15 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	 */
 	if (IS_ENABLED(CONFIG_ARM) &&
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
-		exynos_pd_power_off(&pd->pd);
+		exynos_pd_set_power(pd, false);
 
 	ret = regmap_read(pd->regmap, pd->status_reg, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 
-	on = val & pd->local_pwr_cfg;
+	on = val & pd->cfg->local_pwr_cfg;
+	if (on)
+		exynos_pd_probe_access_controller(pd);
 
 	ret = pm_genpd_init(&pd->pd, NULL, !on);
 	if (ret)

-- 
2.98.0.rc2.307.g244b56dba8-goog

