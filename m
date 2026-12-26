Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273750;
	b=nNYObI6LSjGs16aoKqm8cmg43fVnD6wYJZnoMC05g9BVGxuE4Vw7D2JO/LnxbO/tQEXf
	 ULdtfPI9T+UheVbt1EGiEH9loSeHtU4wNhYho1eySU9VfPNjs7ize/fWWBP6sL2yX94vX
	 OBQMB4W9M2yLis1ot/yam2fHQ2GDQ8yNPnq2p30Z+4Kf/6HRP/mPl+GVxeQq8c9fGYyWH
	 kNYzUEtjeXLDcA5dvqqH1/Jm25QxhmaauvIO2S4cK/PHBRRv1GsquEe6A+OsxSdDdYN3n
	 yeCPIY1QcW3/TmRB38TV1qzxUCLlfwhqhKy7EsX/DVM+950sVJRov5SoNP0GUJ5lswg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Tz9QEF3auLGiuRf6bFNkF11Tby7OaEjp4tW2PDv6l8E=;
	b=dAH7qitecnRmEe4nOoowcYaBfi6sPXxiREbLJuU4rmRJGtLPgpMKM0r/UdaaySOI5CIA
	 wJ9GzCYkCJQ7wDv++VRxov4ZfyPf6fzb2OLvEWmD88yJOcTu/AVuyRtL+xCmfiY+aha2X
	 Q3LyUM5PnqIo+Zck91hi04ef9r8QWnr1PabIxJNxnpmlViwPY2mRJLI9QBZT9jzP2aC/O
	 WaBllEUZbFgj0NxrAB+bdtmBHHt7XDhIFdcEKMEIAQgKT5T86jiedVtELt3cW3tG/kBHv
	 pmzBvsgC4IP0RXPJGFhJf16JoYViL3X1+LbSEu8pVHkKPmmMAs3HjlPuF2q2OrwlUdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t+BT+yDh;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBEC606A6A1
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BBEC606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t+BT+yDh
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so1597318a12.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273749; x=1798878549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tz9QEF3auLGiuRf6bFNkF11Tby7OaEjp4tW2PDv6l8E=;
        b=t+BT+yDhAZGo1Gc2ykI94tYgmvYXDLzNep98fFW6I8QCx1rP6xj5+g0F3rf/Pz7J/5
         DWczRbBRQCRjSbrPqutwDW9B5m7nchWoKGSYykD0u9/iD4MFNosgxH7FdGOwYqGmMbSw
         JGE2OvZidg9eZjK+3FGKLhDvpDCsoWBIn8z9o+r6WoeUTl0yz0OIaDfXOqedzy9bjcNi
         E7A6ofLl3LzE+bf5TOcd7c97ZozwgGFSicAx2FmlwcM/w5hGZihl8TTFsucTc0d631+8
         vZyYtcTvYyx82YCfc+4Qa9ymDbVQJut9aojskosJD8Zg1RtFLy5Tk/ZBr+j7OTRAs6UK
         5bAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273749; x=1798878549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tz9QEF3auLGiuRf6bFNkF11Tby7OaEjp4tW2PDv6l8E=;
        b=OSxCAlyJwuyM2s/w7ZkGZwhYnsMJ5E+fS6CJod8nEeqT5I1rcGPUZ5wORItI7Ute3j
         zP/2wriODtcvsz2nOiVFtWuBdZe6zESBNdSNSyPfJYZ5hANLtCuy3QENhBy/xiU0xGk1
         DcozhqsgSn049C1eXd6K6KNHyrRtDpUosZP4MmtP7ITkJF4llDXpiHslrTy+rtAp1BJi
         H0clTiQGm+8+ILlQNNf3K6cn8g9i51OCgV7I94VtIR0Obp51bNsHp4PfwozTn5CEZE7t
         RApO9tIIZSmnpsKkLkiyJeKd1+VZVMPnyJiQTjHwUFmLtsvcvXR+TEB2o5WG4HW6ImoR
         CSLw==
X-Forwarded-Encrypted: i=1; AL+hErHBLe+ubbfLIdC423IsNhGe/WLsVxnqNVtbJ3On9XgTx/THFkb2T6W6f/qWvvekuM0pRq8sZzqUvIy3@vger.kernel.org
X-Gm-Message-State: AB4q+uHsN/1HnalmHTNciRf1atTVAeoM5xNftGDbNngmNLbz6W9nbDmX
	V1N9160HS0ViAIbrPCNKtwxpLDaIPCPYqOfI/tUgJlJDwQX0Hw53WwtBMqQB7znyw0s=
X-Gm-Gg: AZFdTZetKEfSwM4HnuhIVN2A80RmEFYp9gxYm9WtfLog1r4kqzTKyo6MADDSXjT88ku
	1ZgvEqMzi4E/p/+a2G8sRaRCj+rNGcK7kDiRvD3BfKP1koVCNhaqt4vINNS0Z49ovS+xVCIgzga
	V7ZRCuKzQtOPBnHF9OEWH9EWtKf5szC+l1S1fWl4lA8cLyVorGZ9IkyEcWAIcy5Y2yRkPabliSs
	S8w5D+pHwBYR7zzKJwOw7cSRlvkDEsOGH72BQIr0Fu7QuEXlvjyD5IrQ1Cp7fkyde5M+tEJ3gqO
	gos77ZsXV/N48pS9T2o87GTFSDFiTB3zVWgTMefX514XjuujdYki2mOcMcq9psDg5PRiNEfULBM
	fBuDG+DsExV0Bq3rEkgkOQtnpfmND8ybZ+h4Qq6iB4uU+Do8BUmQ6Mlu71UDMAY8OQY/QcQISfR
	Zjwzf82HQtZ00Un9gt0IgYXQtxRmZHP9AZP05a9ZDlfD7AwB1hvQpj8Fl3h1v8qnfo/zLEcBVtf
	DbgZpE4XMu8fXGYJ//7VjANrUg1WwBReGc9WIArT6/giMMqyT01CMw30CfWclJjVejgxLH+XfNB
	l9vD5jyVbL2ELP84ew2bmAgqrcLlrZWZIe+J79thW38ULm22Hu1E3TzcupQmGogAei6KHRM8nNe
	kCEcRdCH+Dpqtog9PaiybyXGyeQy0cCMSOoVkHno=
X-Received: by 2002:a05:6402:4445:b0:6c5:fa3:fa39 with SMTP id 4fb4d7f45d1cf-6d2fff9067cmr7349486a12.35.1798273748848;
        Sat, 26 Dec 2026 00:29:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:58 +0000
Subject: [PATCH v9 5/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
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
Message-Id: <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

dev_err() gives us more consistent error messages, which include the
device. Switch to using dev_err().

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 3005364fc8f5..7c0237aae31c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -32,6 +32,7 @@ struct exynos_pm_domain_config {
  */
 struct exynos_pm_domain {
 	struct regmap *regmap;
+	struct device *dev;
 	struct generic_pm_domain pd;
 	struct of_phandle_args parent;
 	u32 local_pwr_cfg;
@@ -50,8 +51,9 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pwr = power_on ? pd->local_pwr_cfg : 0;
 	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
-		pr_err("Regmap write for power domain %s %sable failed: %d\n",
-		       domain->name, power_on ? "en" : "dis", err);
+		dev_err(pd->dev,
+			"Regmap write for power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
 		return err;
 	}
 
@@ -82,8 +84,8 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	}
 
 	if (err)
-		pr_err("Power domain %s %sable failed: %d\n", domain->name,
-		       power_on ? "en" : "dis", err);
+		dev_err(pd->dev, "Power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
 
 	return err;
 }
@@ -168,6 +170,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (!pd)
 		return -ENOMEM;
 
+	pd->dev = dev;
+
 	pd->pd.name = exynos_get_domain_name(dev, np);
 	if (!pd->pd.name)
 		return -ENOMEM;

-- 
2.98.0.rc2.307.g244b56dba8-goog

