Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273748;
	b=2Ky23jvYCJtCDlZgJ24SdyR1YA+DoIREiTgKcyS7ar2bU/0hKZsjjHE2RSpbGtVGgshb
	 GF/kiKJntDIrSo27TKQuA+CJ233+ypE9EQo+8TftlXFlfIGCAbdV0QdEdLxZVKfhx95dE
	 6wKvre01AW0AbN4sRheOk9vlL/3tFV6i3/+ypMmJl+1kpyg4h7LOzJTjZ8BDAACSy6dt1
	 urRn+eXHi2jkGr6dlp7YFF8zPJqRVi5ofj12pPym3ns9XpxQdS9GEw/rJs4BZ/dROL7h9
	 +btAZ9wgMAEJQygKA6Zz3kHz592m9Lck8U2131foECXhXnzclOEXkuqmxaW1Gr5xt9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
	b=FYWELvwMZNqvEBNhCw+jJhyNQBtg4iMAqkU6u1MZaBYhAWCplVdGr7WX6Pbg1SjI79n7
	 gFAPm487Z8U0IkjTnBwbtS0qLncDX+zZhgG9TNPOL2cK5TpYW6KgnR2TFMO4h4E2Smrzp
	 u9aTYcxY9YPRN/yUcc6ltiSfldWNrNdND7DE2V9JDV2FsNc6atrpzKn7Sump4T9W+c+Uc
	 HgI5fkfjyiKsxKz40PupvHCxMx31a2QtvHhC+vzlIcZ2lGMSyRGhHtfEmhsOLSoIf/YZK
	 FfSvqDJGoS2pcFS6bbLUyslMt7vz0a/3aoVi65hu8hIpIYGPKshXU6rC23gpt+ynxzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=viuRuP80;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BAD606A323
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BAD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=viuRuP80
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so6215766a12.3
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273746; x=1798878546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
        b=viuRuP80j9DyNydlYaujR/2VjWzM61O1R2Djr2M2we+0jwr4NN8oTLWkotKWUjzeVP
         C/c2PcYyxrw8LiQUajTYSg/EOOiTeAxObataJqw9crtoItzJ1gq2QGym7aurUFIjjWx1
         BWDsEl+AnTKTT7/Fj/E/E3HkZcrQ63uwYScA0AEmRS9H67Rr2UIxNB9Y9S0YIPs4gU8l
         3EwrwdJJHRUe8jROGXQ2fuS8qQXwEPYSCq5hrX1xQTKifYP5JObIpzx/9J1ZluNYsEh/
         Ks1myOug4kmHmGGXmbl5AL1zwNfmaj8fi7aUP0Mv6sHkQqCqmey+uBMv6zMDGeclv6sz
         aexw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273746; x=1798878546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
        b=yanXB+Ls1O9CRXNGIN/c9PzGmyb8LUUemRkBV84Rl7LQ2MNDnf7Htp4UxpnD9nZHyA
         zkaO4RdtiphHDFzs0D8jASQuw+T+zFJaQcwBc4xmQMC7WDX1iAwfgFRdB/35ZZLu2s+m
         GQvsqFAYu5r9nIsrxLIrFqTqKh1dVAmEoLBaWMstextyfyxY7YgmTzlUoll3G7LcPZN0
         imfzHyTiENKQI1xSQnCBDs77ZvyGLhAeLlMdy3A/wGAvc7CVVEGui6tsxMB31Q4xB8kM
         +mpOLxsz9biepIIvuvzm0BVAxIGt1QMRwcfm8r77lAe1OKcsySAaERE7BRkRUuO0zGEI
         vQQA==
X-Forwarded-Encrypted: i=1; AL+hErENBAl9nyAAsPpk50ncV+dcYHRC26CAcSiOYDUi2w7qs1I2pjmc1ttD6XECEzXqS4k9sYPT5eCPFDsi@vger.kernel.org
X-Gm-Message-State: AB4q+uHZh7icjxnJMj/nUnUYObCp3z/YtC/GJtgVDY002FC7k68H8k1b
	YwCS2bMGbJEfG1XdNlPAdcJQLpY3hZgqGNWnH3LM+1+cMDKUc0i6+RQyCoKBdIge1Q8=
X-Gm-Gg: AZFdTZd/5a+/wWDAkbGGt4uhpptu7Mhv71Uz4SBkAjHGdiwjJeaiIIfd24plqNWGoZV
	ouTB7o4h0YIETzsipvwvFQnc6pCrJKV9UnPj4Sv/+oEA701ydyM8AktkKqRv6GcJ1XgqUjwI4fx
	JRiDMP9C8L2pW9nRzACQXmy0xjB7v4yyOjKPQtCYjLTOk8pNo7dI2WCawo2HRDa+AGSSGzoxh9m
	sfE+wUrFmIJnXml1xamCQbhKMmiDxNDzl84cNwDAGR6ahGxx3JkEtiD5GFmv3b1I220JtBb9iwR
	HScZJJ2IUqT11kQ/G+poSvN2HVeT9iDG4Ro75Sdn7u4oFsva7TFcSwi6L2RVyfrRMy1inkNS8Vq
	+VI1YrrieWFaQD9ad0Ptc8rST+vrvlw2wzwhJI+pTvkHV3P9qVtxkODmHDXLc74HrtQPH/plkZz
	nRdIx1fk9LH4HHsDcndL1YH/xLd28FcynU1kSyj7acj75FybEo8m0Y7Sqkzjb4+x407OnubgYwv
	cLD/NwKV76YAV0OyuE3LEeopX4aPNOBtkOvtt8ay2oxnYNFnRRs3+NDlObuuIgd0coM4Y6y928i
	8quXJrTNJZjoBjkzKuewHOrr3LiRn41lLOh+REJGx8iZAeuFBUU8jn0SxLszGyIsfaP7koO8Bt0
	6k/kJ5675O2GBp5GWqdOKfb3btQ74Qx8kcfF0YazPg68NUWodd40cSCNPjII+
X-Received: by 2002:a05:6402:42d1:b0:6d1:9179:d51d with SMTP id 4fb4d7f45d1cf-6d2ffda36e6mr7012781a12.35.1798273745913;
        Sat, 26 Dec 2026 00:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:56 +0000
Subject: [PATCH v9 3/9] pmdomain: samsung: don't hard-code offset for
 registers to 0 and 4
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
Message-Id: <20261226-gs101-pd-v9-3-82aed26e3e52@linaro.org>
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

On platforms such as Google GS101, direct MMIO register access to the
PMU registers does not necessarily work (writes require Arm SMCCC calls)
and access must happen via a regmap created by the PMU driver instead.

When such a regmap is used, it covers the complete PMU memory region
rather than an individual power domain, so the configuration and status
register offsets must include the power domain's base offset instead of
hard-coding 0 and 4.

Store the configuration and status register offsets in struct
exynos_pm_domain.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 6b2d6bee30a9..dabab5c9d461 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -34,6 +34,8 @@ struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
+	u32 configuration_reg;
+	u32 status_reg;
 };
 
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
@@ -45,7 +47,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pd = container_of(domain, struct exynos_pm_domain, pd);
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	err = regmap_write(pd->regmap, 0, pwr);
+	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
 		pr_err("Regmap write for power domain %s %sable failed: %d\n",
 		       domain->name, power_on ? "en" : "dis", err);
@@ -64,7 +66,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while (true) {
 		unsigned int val;
 
-		err = regmap_read(pd->regmap, 0x4, &val);
+		err = regmap_read(pd->regmap, pd->status_reg, &val);
 		if (err || (val & pd->local_pwr_cfg) == pwr)
 			break;
 
@@ -188,6 +190,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
 	pd->local_pwr_cfg = pm_domain_cfg->local_pwr_cfg;
+	pd->configuration_reg += 0;
+	pd->status_reg += 4;
 
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
@@ -198,7 +202,7 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	ret = regmap_read(pd->regmap, 0x4, &val);
+	ret = regmap_read(pd->regmap, pd->status_reg, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

