Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273757;
	b=jeGOlsEx5dbyEHWqhO1Dn3mCbhC0Eyf6KAyWAKd1RTi2OMelhVI7mVm2kiGUPAhxjvfa
	 zGK8wgMAoyd3EcYATz4Y8EV26VE0BajxRVupuOAzTnUeaSlUD+7K+YAxEMBySzo30/foS
	 T4gLvu3DvjaffVwqxNvNtbK/j0R96pkWCgU3wyQSlZ/X2ZI9e2AZATtKGIIZb+Knccjsa
	 t6jBLjF/cg0zBt/COMX9gBpHKCuyXAAJGUaTTBQdLgK8kRTUomPZrXJer9Wo17q+1rt8y
	 pAOTY1TporjGlPfjQMA5oocKj09xkNIm3HBO5gxZ+nmKl5D9GMjnE/CPHu7+4F5CtPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZbReEeCiz1a7mESAS4S8NlFq4tKE/B/3sF8HQuXT1fA=;
	b=1P8jZSBXa7aga+eBoFk+FzYeW2HnggnQM7HoN2gUEbZYFqby19prPLuZ8bmH1dw9LDiZ
	 +9mVWONo5nafG+8ywIw/r8fIxaNMFos6Lp1hINo+B3YHVwE93OlmIGkUABBkhxDKOjCef
	 7ixmdzXyB48GdFjKMIFP2psaKScnmRtSH77N2AeHokkhsd/olfu/IJAQduVCO3Fjl0v+t
	 FF0nu3DkDe8vkby3myKmBRToA753tH6uEN7sHT1aD4rrklciJ4nbqgTNmYS10YP0ZtsvT
	 p2/A3y8XDQJzUX6z70MXvQivaO5Qp47bAYiIi2IGt8e1zCUku5s1h/7KwBR0F3zwwOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pFzQjycv;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C9D606A6A1
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C9D606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pFzQjycv
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so4977199a12.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273755; x=1798878555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbReEeCiz1a7mESAS4S8NlFq4tKE/B/3sF8HQuXT1fA=;
        b=pFzQjycvlx20Wv6fOWO3kCb2nTayUHKFKvt7jPulDj0krvvuPWXn2CfTPrESB3fhFv
         uqQJkW9dLIg1Mk8wAPUg9bJ4nQVyEom+zfa0KhV/MtMU0jNDYFORTRsIFG6lUAKTYrnD
         Ta0iiPyQYnazaqwajCyu5FG9glAh1UOhEs2aR1AsPrGWDwR/FgsGvG2gOdcUEB+5wkqB
         t7M+wFq734SRNX5iqRkTyU0nZ+9DnS1B9DnD+Bfot8rD/uPBwZxYTqZd0OJCLcoUF1EZ
         K0nxfkuMvniYQOHOyzoxONwkPQBL/tVxyRi51mVYGvJZ1cL1omyqyGyTDusIodc/OBJE
         8GGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273755; x=1798878555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZbReEeCiz1a7mESAS4S8NlFq4tKE/B/3sF8HQuXT1fA=;
        b=dOO5OW0Sg6lZDr3FjAqPfLpiZmwABYc2CzX2lhrSvTuZYkbyco42ygJhSqlDO80kiH
         RXYzPIdsYDk5n0El7g0Bh/KixFJKH+xuu96kz7wUgdDIlOSmizaESQ6c9xeeepE1oW3t
         my2hh/4sH+s7ae54us9vpTYM+y/YTx5F9k1/ir0bCryEXuqcNZY+Vq0vf/nqk9spBwBo
         cZ4Vd0eYdQuv1QDeNyM6svcKRS0E+mhTA1h2OnODRuP1EO4V/zikt+Qt0jBtlUqB6ci6
         9ZoQdYd0laC2KD1/kwLR7fQRC0i6QzCHaCoaZA+c1C7wuAs91DoLwTCUArzerzTcL1As
         y1Ow==
X-Forwarded-Encrypted: i=1; AL+hErH4W5NqTYZ3vQjJIon3x8iGWhCFw/fcdisEfQiSzTbCKvHQMOfWEROYMXiJModAou/RQrfObxx2hZMi@vger.kernel.org
X-Gm-Message-State: AB4q+uGn9qIKn6G6OZXbpDctdADN3m+FM2aYB2pXfZOEw+xhaS1U5e7D
	+AcccI316M8EmRx0bc8Xm+2M6cdKNVGjlTXLNyXmeNhzyFBMefyvtPKIK+J5mLswXos=
X-Gm-Gg: AZFdTZfax188e3NNHiZyZZpSOn/i3sWFGKPT4HWViqrBlKdh6/wzQGNmxfgru/gUwb/
	Z9n/2F3tTumOWFBBqUwVGUf815oClzqUOrLJFh24xZCSfBUsyOIrbsVsB+AvInG8BhIFqugWo6Z
	xwQYZzuRfPXwnuZdkpMx13I+SKg3BxgsUnxlouay+ShG7WlNyIIwO4YeYGVjEJt7ZmeRxnkiH1O
	BHg/S4kpA9mqsEchcA8jMD9zFhRyyXdZgS7x9gx8k02BEJaiM+/mHU9rZVTq0A3A9lJouq46EtA
	h9LoXKX68UzoCLosJTsqGksAiYvJRKSs+sVb5AbLT8guBia0kRtbm2wxM8BbXmzyPGpO789E3m+
	Lwf2gKm32YOqcm34651WbeEyu0+1ZfAOWeF9RY4nMbBCil+4EM4b2kbWHvR5rFhuQjoCzCMTeyn
	XkgAFtbsRikOetL+UfTF0d2LGMWAlVpbgYReYZFb4577EansrH2j4aMP4hsR05D9MKRoNhTd7fE
	ZPQOYLGY2cEd4POS0sWxUMHZTxVe/9hghOaf/ETy1FnJZwZsyd2nhxC9rTLygYz30Rmh3j1Kd/j
	hdMwkuJNPI1ZGj3gEOHOZm7lft2TEWwuFe8EZeP2OMpMkHAFZopfpz5D/GNLQTSs+zCY+Y25n1e
	/uOzdprHrgnhGgRWO3kWRDMoLBrOKlVqbY25CVIs=
X-Received: by 2002:a05:6402:4597:b0:6bb:3374:42c1 with SMTP id 4fb4d7f45d1cf-6d2ff9c68f0mr7723577a12.19.1798273755291;
        Sat, 26 Dec 2026 00:29:15 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:29:02 +0000
Subject: [PATCH v9 9/9] pmdomain: samsung: add support for google,gs101-pd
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
Message-Id: <20261226-gs101-pd-v9-9-82aed26e3e52@linaro.org>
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

Now that parent-PMU regmap lookup, driver removal, DTZPC SMC
save/restore, and optional domain-supply regulator control are in
place, wire up Google GS101 power domains.

On GS101, power domain local power configuration and status use a
single bit (BIT(0)), registers are accessed via the parent PMU's
regmap, and DTZPC SMC calls use offset 0x0204 from the access
controller base address.

Add gs101_cfg and the google,gs101-pd match table entry.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 6e42ca8f5a4d..ff9976aee88b 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -10,6 +10,7 @@
 // based power domain support is included.
 
 #include <linux/arm-smccc.h>
+#include <linux/bits.h>
 #include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -265,8 +266,17 @@ static const struct exynos_pm_domain_config exynos5433_cfg = {
 	.local_pwr_cfg		= 0xf,
 };
 
+static const struct exynos_pm_domain_config gs101_cfg = {
+	.local_pwr_cfg		= BIT(0),
+	.smc_offset		= 0x0204,
+	.use_parent_regmap	= true,
+};
+
 static const struct of_device_id exynos_pm_domain_of_match[] = {
 	{
+		.compatible = "google,gs101-pd",
+		.data = &gs101_cfg,
+	}, {
 		.compatible = "samsung,exynos4210-pd",
 		.data = &exynos4210_cfg,
 	}, {

-- 
2.98.0.rc2.307.g244b56dba8-goog

