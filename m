Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627571;
	b=v7Nou8trWnXkWV9h6HVhZ5xtRuLOUMRjSfQ6B3giX0eJRAZkl+yFf09n9EOmIrkh+Xp1
	 chFFW2CpdLbjZ46I58cMcfDkQppSjOM//FElYIOrWDtF5AqAWBa9fLajtjPSDVgx4mF6W
	 z8MC3hMdMRVs724M+zfwYZtkzrARnfiCbElgF2Ol3KsEBSvncO28fRkIsGKuqY5ojLf9J
	 d0c+d6s18jqrabgNX45Jhf5EqNCI4HhYfEpvu22RNTgWuxE99iyWH2c0R8uUmm5VYpsFB
	 XbBmdlpq4Jh9326mEpZRLkLgIEhAAltAZCiCNx+Tn9S9NlUFUFayxqXcaLoCjaiDfJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=08SugUvCRrOe23YFHhgn416rJQ394Xc+B8b//cPTBf8=;
	b=nksf7zwUEUz+NW7ykaaxyWDHYatrYWHxaBY+q0ljg6cFEv5kyHcei1ykSLzJAjX1hrB6
	 2b4ijzDRPfh8X2Til53IYA2jbwkbq66YmzDZM+tLSiuHb39gaysc61YoNKOmFcdm8ADhz
	 lO8pO2gPwUxB08DoeGzy2Oj9MJ8OxLORE13SgAiA2nx1A3wrYSyfa/UncjUx3piqny45/
	 NO6qcwUoaoGIjNF+kmqAk7/5B3y4HmvDO7Cyli2eH3kM23wBwua+N8Wt60Z0kHfjXgw1/
	 +MbbOP1EZ3FVTTywDnmT2NBrT6cDYd6c54Y9Th1ADBKonMxkqpLvxpUz7PGexYYe75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VO3QqWyf;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E0B606A68A
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E0B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VO3QqWyf
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d6133ee1c4so6110672a12.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627570; x=1799232370; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08SugUvCRrOe23YFHhgn416rJQ394Xc+B8b//cPTBf8=;
        b=VO3QqWyfkeuYrhwE/JPx/tLpw0bexF9HEacsKxqM7Mwn8J8nnzKfxXcFds8EKmJ4HP
         YoghHAU9V0DFRVqi0eXpohk6btTJvYTRFz3DW/+yTw81T02rzF4YwcQZWEdFRd4dOlhK
         9LuSO9raGiyJ+HyLQjpzBdN0XJQKWsQqINwxAtc7HtNfBMC7xXTHkfiNnx9y0eMAcS/d
         GBG99anTLPSQVCJYJb3zMdo3U2ZRRDcN1EAhKS9nPiHnQGBITLHN+giTA0nTcmxnkXoQ
         eykmann5Bg5FybPsOUitEhtoUjtsrl5HFit61RpNioVy2CfwG8zOZGmcUWSJ9lRo44kL
         r/3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627570; x=1799232370;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08SugUvCRrOe23YFHhgn416rJQ394Xc+B8b//cPTBf8=;
        b=dfDVXfjgqu1dmLkEvpiC2060t9M0M3o7C9YFmiyJX1hbG7rn7C0SxAiJnbUYrIiq6y
         ynwql83Z/x7TLn8+dUlnMQgVl/T78kmgAiStodl2vUpHYHEFNcYJuc20qUIv0VMgtENS
         ktZXKkXJ+AVhDtwmcT2tXBDfzYrTMGC2odVaf/vr8pfA06IRhQwVML738c9yryFoErQc
         RlAqz50Ioq+/JTXkE5vPWIVm4HFB35id+7hqWvUCemcwytgFxaAgBx+h6tUafKByeJh/
         CGrdT9OdOjojw8mHIUT1Q+vliABnvm5Bjr4q/5MhJhgUGYtztnpXePlV7CtVdj36moie
         J9Vw==
X-Forwarded-Encrypted: i=1; AL+hErHiuAbb4bS+zM/HFk/QqPJimlZ1xxoKEa8YdUWAucPzg2FqW3CSXcKl8lIHZGU1aid0Fbn3JxQ8SfU4@vger.kernel.org
X-Gm-Message-State: AB4q+uHnMKYtcPnLXAedno7eOVECFIkHzCusX1axdUjaI8uKlqsNPcdv
	jtPKfj7CmAfGhOwFbXIhBJjNfrVnedzn1yfAl84c3WJGlsz03+qR+eQUekMDJDZ4S64=
X-Gm-Gg: AZFdTZfGPYoGAbPdRt5f52E055Er6LlVMH8a6kqC5fBXqSXXs5Idie1urA9uO1r2Qg6
	hm4L/YYq3joyj1daa2Q4GNtmEHpRZeeUTDFqG6DEjeWC27ZyFEKXoUiBY36N7DQEHKnUtGSAizi
	rViNEUE+2ISlW/yCunl64iuRHjfziutW44pOaGrp0fwcHGyhT3X8Qkt485Ut5KfcVfRYYKpl3rW
	7ecqCOmzJkgp1VOnh8ZVAKbgpbDeKYISXCiRu1aZ/8bUUeJU1VCpiCaPZWL6Tz10TROv74sNjys
	46vMHphmSt92uXI4Lr6GrcTbbaz/ATICjjmoFA95BR/cj16LxeQgA72EQt+XvDUrFIfJxxV6j7q
	v5WKypYZAHZrAkIykO5y4LrDk8WTsELug0KjYLQ7AOf1bo9jqnpLXiq6sPKdMH66toO43+xW6Wt
	dj9D2e3zaGzqdvR0xU3//PYxfrEzQI3/rrxzsBaeqliWnu8CwOBIwPXkpFYoPHiegj9DJFvYrkA
	BwjxG28hG4UlX/oilxVwoVD5E3xX8Rermpn353z/HuMDfpYAx7hO5rvoOPGGzoOGbxLSKnw+lVU
	zGXcALDlP8zKaeHNxmcnTrsIKnr8GjB1J4mjIaZN3hNN5viAUVdCps8VP6ZO59JzhB96aS1XxgP
	bUVfBDLnY2wGx0JadhIaYKp629rGJamfkuAcacRY=
X-Received: by 2002:a05:6402:3512:b0:6d4:41b0:f6f2 with SMTP id 4fb4d7f45d1cf-6d441b0ff64mr11170161a12.43.1798627569745;
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:05 +0000
Subject: [PATCH v10 4/9] pmdomain: samsung: don't hard-code offset for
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
Message-Id: <20261230-gs101-pd-v10-4-634993bf6c3e@linaro.org>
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

When such a regmap is used, it covers the complete PMU memory region
rather than an individual power domain, so the configuration and status
register offsets must include the power domain's base offset instead of
hard-coding 0 and 4.

Store the configuration and status register offsets in struct
exynos_pm_domain.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 8aedbf0d300b..1487f3021b86 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -35,6 +35,8 @@ struct exynos_pm_domain {
 	struct device *dev;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
+	u32 configuration_reg;
+	u32 status_reg;
 };
 
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
@@ -46,7 +48,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pd = container_of(domain, struct exynos_pm_domain, pd);
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	err = regmap_write(pd->regmap, 0, pwr);
+	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
 		dev_err(pd->dev,
 			"Regmap write for power domain %s %sable failed: %d\n",
@@ -66,7 +68,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while (true) {
 		unsigned int val;
 
-		err = regmap_read(pd->regmap, 0x4, &val);
+		err = regmap_read(pd->regmap, pd->status_reg, &val);
 		if (err || (val & pd->local_pwr_cfg) == pwr)
 			break;
 
@@ -192,6 +194,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
 	pd->local_pwr_cfg = pm_domain_cfg->local_pwr_cfg;
+	pd->configuration_reg += 0;
+	pd->status_reg += 4;
 
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
@@ -202,7 +206,7 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	ret = regmap_read(pd->regmap, 0x4, &val);
+	ret = regmap_read(pd->regmap, pd->status_reg, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

