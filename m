Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627570;
	b=L1eJytkzHXQIMgPqyLjAQpUrHj/XUP4+tcj/I2aTRkDQsWU6konek1J4N7YCNjoDRvJW
	 wq5gCtyoe+KCJyejl51/Uvtl/Cnn9rsPWsmynKxiIk1bAqsP8zNy+8sTpfHRcUepaFYsp
	 u5WR1G/xodsc3F8oVGR+883m2vKzNOvM9RHFNEsjT5KyT+7WWPfynhOGlK05WcljfoJur
	 sntzkbkBY7s7NFA33OtlZjWvgewRhOnhC627MDA6GNLA5diRpL0Mso19mx+eeENTaaCDw
	 8lbZIXDst3pQ82x24yKJA0p4Ki7dx5L4qs75LJYFKvuMA927toTtn3+1FKMVnSbmfag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=f0xm5G23iaQsQZJXTQmTQMumbnerrGAX6MRbUfOurJs=;
	b=MovA0z5hl7bH51myogr5qdnqw83HDf4qE3YHBA+QdK2v2E11DlOvp+UgyQAvXsMvN+az
	 V5RnWCNDzbES4Pd5zHOJXaSqMxIH9vADEbDy2IXUA5/BwH1B/cXeTJfk+si51A0X9GQZ+
	 Ts9X8YDqxpXcuGlxAClntpZN8SR2bdRVefkUZm3LSCL7KzsnFJlZe25xwhPCIWYNbyjh0
	 J8NyCwM6OxUL3S50Lj0VVctr1Cojfh6Smf6HFjoAN5ff2vuyM5cUftZ4+L4G/j4QiVgBi
	 XuIGlvllGRQbCt0OAh8ZmC8JrsGvw/U7BxcI0+LyUzSAusZni6zSWAw/KzElBwtlpAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y7cojcba;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C24606A68B
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C24606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y7cojcba
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56bf0629c1so1171397466b.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627569; x=1799232369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f0xm5G23iaQsQZJXTQmTQMumbnerrGAX6MRbUfOurJs=;
        b=Y7cojcbaqVYqZYbHdWUm9RuFzmJZuyF61jYPHtZorglt9ao/NJdOCQPLg12lwIOsZq
         HFKiO7/DwLobVxC7kKPsLZJAaTy5gjcRXt8j2DjOZWKj/2Z8QKCNJRVR2rslBFRWwmMV
         To1Fbm0ap/zUSaXZOc80dGrQwXtyqgc474uhIb2aXkWSnF2m1T4iVcQEX93SAmITVCDp
         b1aWK6jj8+JnDVqseoh24yL/fny/GvASFkTOFsOulzJGZNvfsA+MoDMyd2QgW47fm8i+
         iEIb472oodvLJdjnGieqZBjRHPTamoy7I9Fov79uQYO+Tu46kf//37dGHvhnL9fHdL5B
         YEmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627569; x=1799232369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f0xm5G23iaQsQZJXTQmTQMumbnerrGAX6MRbUfOurJs=;
        b=Vi66PJihJ67HoyXI21Nr198Iil04O5KmvkekPpmqIj/HCnMeo/pFFanpC4KCiI5N4N
         vaYoMEzg/cgZdjkL9D5AZjoyDX8GWf/x282CMhq5C374xReQtGChC+v7VONiLCNuPOdx
         MuApwqnpGBpTAyLknS9YysVhXFdnPY0jHChvWbzkC/DeBaODGeDYbIPjwcp/sMf3ZRa1
         6ayYVmUCsnAMtIJxwnu/o1aCscHXtyY/E/7yVIdjW+EFx0Ymd8ucdOM8sD4pzAlPhu/s
         Y8rtxDhyo+euUwvD3za47FexVsUdfIlqr5FqpqTQorCfai2dEaMyrx3CdnhUnBaX9DKC
         aU9w==
X-Forwarded-Encrypted: i=1; AL+hErGWn5bqdXC0acNxY334HehzZ3NHbd8gWcgrky0uLfe1kOs8Pwu2Cczt5fIA54JDxeb1oEYEZqrReR17@vger.kernel.org
X-Gm-Message-State: AB4q+uEvmpSZr/m0hzEdgzr8/p4B24n4v6v1sD2h5+6IB+w2t5V02NyI
	zB1q+hg0Sg4UQ9mWF3P4bcSmIG59J4AQGJAcrGUBoUiOOEf2sGcl6j2+p5ZZgGnKAjo=
X-Gm-Gg: AZFdTZf291Lm18XfL416HVRmwh7Op/WZy1gzcI92DYmyvKAdl28LUcX5L/3Ti0R04oT
	UDTk1Tmva/lNyeH43UqiKYja9qNm0FpB2eXp/BigrRuugy124FuzTZ5rGndpoTblEuLiJmQsBxB
	6zbqtLLpTjM34FIXlRKqz1Q5W2YKfMheQOIAnZX4Qhpiatce6U915pKHe+J5+8tsfwytEk8iLbR
	fzDgh0OgilKiEyOP5ytW/bpo/B3fZr7OJaQa0gPLvOoz6nShO9f7Il+Gyohclbf95cUGK0NQTcc
	qEOqpC8eo4OZfgYCZNimLAr99jOeOQPsq3F27QXqneJ2GbNOc2exNoFmdw9strY1RgUEiNPqk2z
	RybC9iuEokuVp54CNL2JBYYF3HClIZswqVkJ8hyRaNgJ5FrCd6XHOUddiBEuSOezpdeenHpVieH
	vxam0AKsVq/iYStd7JapZhyl36qw/herP+ebGPL2HbO3yveqGf0V92dx4dPzTxUkRh/GPEH1doB
	QWqXqyoTwAFwbCbCNSVRuDd6Kxrj6+xsWTwXtF2AOmAJjUYykXqC3Vhy2bPU+ElqRGTBbInXvAi
	fsZ+85Fm3ZA6y2AwtrR2kOhe3r+1FhHFf9UNa6hZvAJYm4oPmDzR98yw5F69j5HQuZWoBvEQelX
	aez+XPIwYqKTB2wFB6sB2CfNMuCgjKNbGSpNTMfs=
X-Received: by 2002:a17:906:dc92:b0:c5a:95b1:8380 with SMTP id a640c23a62f3a-c5a95b18a39mr34825366b.25.1798627568761;
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:03 +0000
Subject: [PATCH v10 2/9] pmdomain: samsung: use dev_err() instead of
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
Message-Id: <20261230-gs101-pd-v10-2-634993bf6c3e@linaro.org>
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
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

dev_err() gives us more consistent error messages, which include the
device. Switch to using dev_err().

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 824ffc0b9c3c..5716835f4864 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -29,6 +29,7 @@ struct exynos_pm_domain_config {
  */
 struct exynos_pm_domain {
 	void __iomem *base;
+	struct device *dev;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
 };
@@ -52,7 +53,8 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while ((readl_relaxed(base + 0x4) & pd->local_pwr_cfg) != pwr) {
 		if (!timeout) {
 			op = (power_on) ? "enable" : "disable";
-			pr_err("Power domain %s %s failed\n", domain->name, op);
+			dev_err(pd->dev, "Power domain %s %s failed\n",
+				domain->name, op);
 			return -ETIMEDOUT;
 		}
 		timeout--;
@@ -116,6 +118,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (!pd)
 		return -ENOMEM;
 
+	pd->dev = dev;
+
 	pd->pd.name = exynos_get_domain_name(dev, np);
 	if (!pd->pd.name)
 		return -ENOMEM;

-- 
2.98.0.rc2.307.g244b56dba8-goog

