Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575830;
	b=mvti/aSgVpvhJhrxp/3n7kYrENqBlsx7hA89zk0G7qnhc04d9m16xlb13a53nrjoTm3y
	 hF5nFxSGcpdMzvOO7K1mPkYMtVOWE6ofliKl73+jYrEdFS1VhMUVgnBQzItkRDe7xgb4H
	 lvf5yY+92AdVr2Z8ajrMg6wk14CIQ2pPHBvZ/tLUhidLdUZj/WR0GkD/qOw5tmQrX09zD
	 o3Uze+BVFQ567HxHLBuA9Axe0/oQZTO01vwXiplnpzZ199XR8xCdjYphcDAfMBseXrmpa
	 ygIFCOng9rHfvdgZLZHvaEQAMmh/5Yu3ZSWUbFmGdnPu0UdRRRcmggKt096TunRIXaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vo4BngLNR9wLPXLz7U0btENzJjpR/JuEGFTNPgOmDSw=;
	b=KuAJewYEfefJqX7iI8rQN//AG7NaQtorHwrof17Lhnm+8NGEYUAl8gAKbZVQPqXSijEJ
	 ODNB+DiH5+VB4dICRuMlQAnIMytw+tr0ld7tsxkA6b5y97xOsneK0FoMrXbEmkPi3EXsc
	 Hb2eMDpTQiFFrAUpyv69AyaZ0XDmq+9pUcUH+4iAj75fLnZMBDDqdgHIEWQKaTigKw00f
	 BLZQz/AgFFystPPmNxdCqS7LiiYwLHih0KZFJCyockmOX6HM1Um4SZ48EUbc9EcpE/obP
	 2jrv0ahp3fZvvZzEdSgLdGICm0wlzbmDsPgRu4qXevKficctz8itMkwOGLGzNhQBSvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okhvQITI;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9975960A381A
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9975960A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okhvQITI
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55eafee7931so93610821cf.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575829; x=1799180629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vo4BngLNR9wLPXLz7U0btENzJjpR/JuEGFTNPgOmDSw=;
        b=okhvQITIM3wpVDYoGE6+xN9Zj5AWoECFWdo+fbEIK+s5ekjeCWqe8eo9nXWGBg0ACM
         nDv+j51zT6SAD3HzBhKL3aTCx96T7TRne5WOaTTT+DxggS5K1e+mCNsfyix83+E0/W8p
         kfpitflWQU8sRXGOohVA/HU///SMlLSDVlNd0qCNYASdkxYnH5JS+cCgHgSFh3OuWS6d
         al4v6FQJ+UpAFBniJFHOhb4s/9VkrrczPJB7vLTwukSPY9HnKrxW7Ey8wYjf32OjRaTL
         xSH15/JkU9chr0zkEwxvkCX5k+QLLSxHMa7K3/LcKPPz6gVx38psD2wuQ2nwYMWwfUGt
         6Mng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575829; x=1799180629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vo4BngLNR9wLPXLz7U0btENzJjpR/JuEGFTNPgOmDSw=;
        b=zuGDxHm+GSzJaCN6WbkO9BVgo7BhUR1dqBFA50+3QnSP//K9ayE+QD6A1+Mo0jH8to
         lWSQyL49rte07MVnSf3yz97C8Or6nzoYX0JXTcGYIb687rbH+87C3kS0y5TUOeIdeEB+
         hKRt6+HjxyY5pn66ZxYUsvwCOjAMeIL/BjJeD4LcJzcgasdIzndrcKEexyNQMG21O5bE
         6pTznneji1+X7Bu4gbJryC1CuiNIhYku8qDKBpkulcfKY7uBoQ3F4Sw6u41ZMJ9UHVp0
         kA08QccQDE5NxQqd8KBDviUrCSBlEaceWyq9ql7FurobpQT74DynwId0Dn/+9lXu5eQF
         0tSw==
X-Forwarded-Encrypted: i=1; AL+hErHjfT7Kdfw+rw8n7qVgFE2JHEh0rPcsxyC03JqYlsBnGa6bO9dqoYy5rFOahFmy0m8h7skLRtTZbvy5@vger.kernel.org
X-Gm-Message-State: AB4q+uEdHffq99P2SRJkh1OiSCMrFn+hhRFdm21ZYweJJ/NjeKvX/tHU
	9wWFf+LM01Z+6t3hG08qmh8x/oXPNYE4IHML9NfLUA+dBrlot1cVmhcr
X-Gm-Gg: AZFdTZf2Zf5I/+OnFYsLwymZmFKMb1FmQkXEAM2AmdfzurFdQJjZua3olawsNRPCZsp
	3M4pXb1u+KbmxvUImZCo4jS6/10TSfMlLqQmsig79rMD10yN6300CQ6nwFiRvx9fgxqq7wiVEdB
	3GbzK2MwB5ve8U7G4JUpbJy3D5DlT8EqSxxN3wLF7xM6sPSxZKj59VSy8qfjXLWOcSZToaVFTAF
	QXEFasNUu2oi9/eKXlrBTDlbYjm4cdoVdzxHcJPuzGNTITGvuqk54VjPTmvjS1c+lD+tHI9Wyet
	VORoAEZ4njdFbS101RH1Hrr/zS8BaLtnU/zyu9STPk3/T+lDF5E/BYug2RLyTbkf27dAcPhqdhY
	y/jbWjLHp1PfM+N4pLNLEZQzcWOi2DbUmm+cM9EWlZxL8QfFCF9NpGKd0Sv9xlic6EZcfVb1K5O
	zc97DZutquU4iXY8Ot75nKe8Q7XA5P3TTxlWY+7K8cCJo26aq9tYqxFxr/a6wV+sI8uZQ7iXb3P
	ZzUUHGUxzFPVapbozS61h64eGrml1mvk3319inE7K0KBdIhEuo976GAxI2WwT3YL05AC/fWqsBF
	2XaB8iB56sxAFDzRswzzAoigyACztlF+q+mNCLtsNOgsTRsWenv1RxW+tLvVS+SqysUVRUf1ina
	AnBAdOoCVEheO6A3DQ3e2q4Ltx00i8FfZttY9dMlQAK8KR36fJpu3NMRBWNGqTmvA8PXDLbktnr
	6O3yHpng==
X-Received: by 2002:ac8:5984:0:b0:560:34b3:37b with SMTP id d75a77b69052e-5608f4c3d01mr362107061cf.14.1798575828701;
        Tue, 29 Dec 2026 12:23:48 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:48 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 09/12] soc: samsung: exynos-pmu: Add support for gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:52 -0500
Message-ID: <20261229201955.731569-10-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The PMU registers of Google Tensor G3 (GS301) and Google Tensor G4 (GS401)
can only be written by the firmware, with the same call as on gs101. A
direct write results in an SError. The firmware has its own list of the
registers that it allows, and returns an error for the others. The
watchdogs, the reboot modes and the pin controllers need this driver before
they can probe.

The clock output driver does not know these PMUs, so its probe would fail.
It also writes to the registers directly on resume. Do not create its
device for them.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/soc/samsung/exynos-pmu.c | 15 +++++++++++++--
 drivers/soc/samsung/exynos-pmu.h |  3 +++
 drivers/soc/samsung/gs101-pmu.c  |  5 +++++
 3 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/samsung/exynos-pmu.c b/drivers/soc/samsung/exynos-pmu.c
index 702f7d21eda7..91ef9582da0f 100644
--- a/drivers/soc/samsung/exynos-pmu.c
+++ b/drivers/soc/samsung/exynos-pmu.c
@@ -128,6 +128,9 @@ static const struct of_device_id exynos_pmu_of_device_ids[] = {
 	{
 		.compatible = "google,gs101-pmu",
 		.data = &gs101_pmu_data,
+	}, {
+		.compatible = "google,gs301-pmu",
+		.data = &gs301_pmu_data,
 	}, {
 		.compatible = "samsung,exynos3250-pmu",
 		.data = exynos_pmu_data_arm_ptr(exynos3250_pmu_data),
@@ -514,6 +517,15 @@ static void destroy_cpuhp_and_cpuidle(void)
 		cpuhp_remove_state(pmu_context->cpuhp_online_state);
 }
 
+static int exynos_pmu_add_clkout(struct device *dev)
+{
+	if (pmu_context->pmu_data && pmu_context->pmu_data->no_clkout)
+		return 0;
+
+	return devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, exynos_pmu_devs,
+				    ARRAY_SIZE(exynos_pmu_devs), NULL, 0, NULL);
+}
+
 static int exynos_pmu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -591,8 +603,7 @@ static int exynos_pmu_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, pmu_context);
 
-	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, exynos_pmu_devs,
-				   ARRAY_SIZE(exynos_pmu_devs), NULL, 0, NULL);
+	ret = exynos_pmu_add_clkout(dev);
 	if (ret) {
 		if (pmu_context->pmu_data && pmu_context->pmu_data->pmu_cpuhp)
 			destroy_cpuhp_and_cpuidle();
diff --git a/drivers/soc/samsung/exynos-pmu.h b/drivers/soc/samsung/exynos-pmu.h
index fbe381e2a2e1..a985f1616711 100644
--- a/drivers/soc/samsung/exynos-pmu.h
+++ b/drivers/soc/samsung/exynos-pmu.h
@@ -32,6 +32,7 @@ struct exynos_pmu_conf {
  * @pmu_cpuhp: Whether or not extra handling is required for CPU hotplug and
  *             CPUidle outside of standard PSCI calls, due to non-compliant
  *             firmware.
+ * @no_clkout: Do not create the device for the clock output.
  * @pmu_init: Optional init function.
  * @powerdown_conf: Optional callback before entering target system states:
  *                  SYS_AFTR, SYS_LPA, SYS_SLEEP. This will be invoked before
@@ -50,6 +51,7 @@ struct exynos_pmu_data {
 	const struct exynos_pmu_conf *pmu_config_extra;
 	bool pmu_secure;
 	bool pmu_cpuhp;
+	bool no_clkout;
 
 	void (*pmu_init)(void);
 	void (*powerdown_conf)(enum sys_powerdown);
@@ -71,6 +73,7 @@ extern const struct exynos_pmu_data exynos5250_pmu_data;
 extern const struct exynos_pmu_data exynos5420_pmu_data;
 #endif
 extern const struct exynos_pmu_data gs101_pmu_data;
+extern const struct exynos_pmu_data gs301_pmu_data;
 
 extern void pmu_raw_writel(u32 val, u32 offset);
 extern u32 pmu_raw_readl(u32 offset);
diff --git a/drivers/soc/samsung/gs101-pmu.c b/drivers/soc/samsung/gs101-pmu.c
index 17dadc1b9c6e..a49db8ec0e72 100644
--- a/drivers/soc/samsung/gs101-pmu.c
+++ b/drivers/soc/samsung/gs101-pmu.c
@@ -329,6 +329,11 @@ const struct exynos_pmu_data gs101_pmu_data = {
 	.wr_table = &gs101_pmu_wr_table,
 };
 
+const struct exynos_pmu_data gs301_pmu_data = {
+	.pmu_secure = true,
+	.no_clkout = true,
+};
+
 /*
  * Tensor SoCs are configured so that PMU_ALIVE registers can only be written
  * from EL3, but are still read accessible. As Linux needs to write some of
-- 
2.98.0

