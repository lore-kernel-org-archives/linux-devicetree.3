Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627572;
	b=d70roKbZutZ7yZ9GYAmFHwRo5V1qhob0DlqlF1r1HHK8zbeJwlyf+dvBmi+1slj8lGy3
	 EUeVEoJBEXWAFpE6krtuWDCNgc/85wNZEUb4FqcBUf/6bROpgrQJNWse1oiB268rxczvB
	 evuFz+5s4ny/3De4DHlXKmNpS7veQfeZW+1HCK0p/L1WLWtUlPwczHhNlYE04woACA+k4
	 uQ3h2HtJxwl0do0r3fbUbf/gVArU3APGl5X6g3d0AN8jO0cM3n55+fcQG36kHDaLhaqX+
	 M8FOGuLrtt2vjhwUQFdYDkvRxER+BDFOKaSafHJb3tXfPB7om503tRc+GZhSQJ3MB8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aSKXRZqxcLiLu7Y6UDWxJLlMMyHFIPU2W6YQwBe1xts=;
	b=Yv5K2RptcwH5dIaCCmUDF7X6ui34c6XMW6OF4hXXx9c4REByybljAdTh44SA6BFsyByc
	 JPhEBpSwvhzxtA8M1bwJlDV4m6kWzEWtpdc4BW67VOrk+XePAHn22VxTZjVxv8IpJGV9V
	 fG+hHcswauPNhWW0/H/p9SUnXH6ddumSPT+Y3oBGrU2tpD+45Prrnax8yTjnZ7Fk+QW0O
	 3jTVdXD647C3td6ZgG8JPxPVX6QygyqAy1u+PzTn0UnI2xGQRv99MvT6+NCjgW7HtnpDy
	 zEyZcX549U/cGwfMhllHyo6BRhB+zKAeFEWjxL3hK9S3B84sO0xSePPfWrZBwQoIfiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kdpRrlUr;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9AD606A69B
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB9AD606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kdpRrlUr
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so11247208a12.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627570; x=1799232370; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aSKXRZqxcLiLu7Y6UDWxJLlMMyHFIPU2W6YQwBe1xts=;
        b=kdpRrlUrR3htjT7KKRy0e7I+XtaCOsogONLGKlceiPPUgX1888hNrO2qCaNxnaMSBa
         hs0B5l9QGgbycojfoGyadLvi5XSOzyJm56rVHSJsm+NA446MlSXdn0Sw1Ggk4LT5GHcu
         idzpuqftvSI3AZyuIXyPr2d3oPf0EV5S+PMHv8qK8c+2y2HQFhroVjZbl/RiX2lSHdC+
         uNVaVlE90zWVxKkF4Vm7ult43m/HqK1ZqwbL3UTUhfUEkbEX7SRxcMkIu7YA4YSdCzJa
         WW/KstRhALPGFxhS1cHUCgdbX4rXUwuFhL44QVM/rhWGonLFBuFK6KO0GY6qhEHaa70g
         gVIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627570; x=1799232370;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aSKXRZqxcLiLu7Y6UDWxJLlMMyHFIPU2W6YQwBe1xts=;
        b=zAYTpMfQ+Wp1yZ5hD9yjwmQxPVKAore85QPFui9dYp5pXe34+lFx2BYsA3lt8gBluu
         V43Egz6aL+pHADIPXJwW62cAhb5Y0EN1Es74OgsccVMsQj/bzXH2y3V5F8OAC4jQSQfA
         76ykk7UQb9QrqmJU2BUbhpvRFxv3pa66lwO9l41Vtnayi6eEfeCXb1sHdXgWrTQZIX6q
         j+Xs3+1gOn7WeEdmu0zxn5bOJJhcO0iIXaiNrsTULP+beQlOMkAZhZRGeXPNG46GsTLo
         imq/1gQwU8MuJzJnjfRaVuC8yR8uNKWWayZ5ssRn/yZhOHxFa7IMJ/THPjqjbHFNKPyN
         5zIA==
X-Forwarded-Encrypted: i=1; AL+hErFfNvKz4GWfe5hHMc4iaqOTBP2mqpb8qD/T8rVIuJVhCw4cGdBtzjqIk/lOCPUgMgsrsyUjJr8iDGLA@vger.kernel.org
X-Gm-Message-State: AB4q+uHlIafnxLaygjk7mh2asHtJENPCApZ/0FKwtF7qSBm/dtOte4d6
	6kkC4Yvn7xyri5OCgff9pQfmCU/gSmrJ149m61kqSiaVvBUAeyFWtlEqknHOaZRxod0=
X-Gm-Gg: AZFdTZcT+CmX1TTtkxMGol5YuAjV+YjxmMcjLQQOWszih/vpH4NYVPm/yeaZaJim3Wx
	xEPnNxfdARKXI4kM+ADt2kEZzrqvgX/iKeKbH/gGkJfdjENTZ0btRIY0cIqsJ4hrH7aNWqCvf3D
	SKfvQ8nzGf3xIQrItAZ6/35Rs7BLuwsaZ7kZQNNmWuHtP6WM2IC1Az0/J0K+iiUpfu+r4Y0PQCe
	elCuJ7Ooath+R1pmwN27zmx/I3r2Q5El06c2Orqq+qrFp44CniXv9ZpxffBF7nTThHZhAewtoOp
	5P0M/NZaGuzBjBWq1ufAQ4d/qvhiiWO1aS4q5+KmsmvvSBMKDMLy5IrU0TfmJgj89VRQEk4gDxK
	Dp6ROTp36J/ypNGdfAhuRgSkKfCd0uQnkYOiGUMvO7SrIWtTZCiUhDX/07X7J7TURzUB8+6GEcI
	QeHDdgBhJ3PxLtXPrlinCU6gNNpbtupf2esSAHdkZ89M9Bqr9Y4c7vI8VvhTJYi8eT2w+en2bFL
	CAyJNux7WM14ARETqbUoBhVUIM12kM2RiyMhYtNTtbTlYj60yx7uWrLx5LNt6ekS7qSNieceYiM
	jMz/1aPEkMZs2GDNuCFJDMJ4IDMUzzxQOWsdVE2klxq2hJie97XXJhcrnTmZdrvZdzLbHXj42M9
	pEvMCTMObyVxRp/ir1btWuHw10uPT/uxEeL7tbA4=
X-Received: by 2002:a05:6402:440d:b0:6d5:f25d:411a with SMTP id 4fb4d7f45d1cf-6d5f25d44f4mr9426761a12.41.1798627570210;
        Wed, 30 Dec 2026 02:46:10 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:06 +0000
Subject: [PATCH v10 5/9] pmdomain: samsung: implement remove callback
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
Message-Id: <20261230-gs101-pd-v10-5-634993bf6c3e@linaro.org>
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

Exynos power-domain devices have no platform driver remove callback.
Existing samsung,exynos4210-pd and samsung,exynos5433-pd nodes sit
directly under soc, so they are never removed through a parent driver.
In preparation for Google GS101, where power-domain nodes are populated
as children of the exynos-pmu device via devm_of_platform_populate(),
unbinding that parent device removes its children and releases
devm-managed struct exynos_pm_domain while its generic_pm_domain, OF
provider, and subdomain link stay registered, causing a use-after-free.

Although exynos-pd sets suppress_bind_attrs, that only blocks direct
sysfs unbind of the power-domain device and does not prevent removal
when a parent device is unbound.

Implement a platform driver remove callback that disables runtime PM,
removes any registered subdomain link and releases the parent node
reference, deletes the OF genpd provider, and removes the genpd. Keep
devm_kzalloc_obj() for struct exynos_pm_domain and log an error if
pm_genpd_remove() fails, matching the standard pmdomain teardown
pattern. With the default enforcing fw_devlink, consumers are unbound
first so pm_genpd_remove() succeeds (this does not hold under
fw_devlink=off or fw_devlink=permissive, or with unmanaged consumers,
where parent- or devm-owned resources are still freed on unbind).

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 41 ++++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 1487f3021b86..7c0237aae31c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -34,6 +34,7 @@ struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct device *dev;
 	struct generic_pm_domain pd;
+	struct of_phandle_args parent;
 	u32 local_pwr_cfg;
 	u32 configuration_reg;
 	u32 status_reg;
@@ -227,21 +228,55 @@ static int exynos_pd_probe(struct platform_device *pdev)
 		child.np = np;
 		child.args_count = 0;
 
-		if (of_genpd_add_subdomain(&parent, &child))
+		if (of_genpd_add_subdomain(&parent, &child)) {
 			pr_warn("%pOF failed to add subdomain: %pOF\n",
 				parent.np, child.np);
-		else
+			of_node_put(parent.np);
+		} else {
 			pr_info("%pOF has as child subdomain: %pOF.\n",
 				parent.np, child.np);
-		of_node_put(parent.np);
+			pd->parent = parent;
+		}
 	}
 
+	platform_set_drvdata(pdev, pd);
 	pm_runtime_enable(dev);
 	return 0;
 }
 
+static void exynos_pd_remove(struct platform_device *pdev)
+{
+	struct exynos_pm_domain *pd = platform_get_drvdata(pdev);
+	struct device_node *np = pdev->dev.of_node;
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	pm_runtime_disable(dev);
+
+	if (pd->parent.np) {
+		struct of_phandle_args child = {
+			.np = np,
+			.args_count = 0,
+		};
+
+		ret = of_genpd_remove_subdomain(&pd->parent, &child);
+		if (ret)
+			dev_warn(dev, "failed to remove subdomain %s: %d\n",
+				 pd->pd.name, ret);
+		of_node_put(pd->parent.np);
+	}
+
+	of_genpd_del_provider(np);
+
+	ret = pm_genpd_remove(&pd->pd);
+	if (ret)
+		dev_err(dev, "failed to remove power domain %s: %d\n",
+			pd->pd.name, ret);
+}
+
 static struct platform_driver exynos_pd_driver = {
 	.probe	= exynos_pd_probe,
+	.remove	= exynos_pd_remove,
 	.driver	= {
 		.name		= "exynos-pd",
 		.of_match_table	= exynos_pm_domain_of_match,

-- 
2.98.0.rc2.307.g244b56dba8-goog

