Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156271;
	b=XQ+NoTB5ChXDzm/9ed0oqC5vdtpeqL9/jZiFljhNW8TSYWkocHxTgfGAyh35qomywqdy
	 KUG3Oah1yEXRLkCSggFEfhLroSKs3sRX9z/lMdjmKyUDOuq2uFmICVtcpoas3/9GL4oye
	 ixEVBGWeym/W6vPjMvryb9dg4vM5qgo+l0mqyPKk7Od/G8rLbkDJcPaYVibgi4j9walAu
	 ch57Yq/ZYyFW8FbSicsDRcl6SCd4a2+BoUFj7I4BMoX/4DdhiuwAHcAmrjtS+b7eX0wDi
	 IzDmCWb+wgK8MDo1SNEiEJGkNT8+ZOZgKPRVGyEiPQeR3gbD5H4uENjQEDzQf8mKDpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156271;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cCUwxkC02Ed4kN0cm/sNMB6B6wdTpWLWk8/XjorOvDQ=;
	b=PDwJv+wINCGmH27yFM5txhuMc7BmWzgGWBtAiYl85NcanN1Rk2ibvbA88WLz13yUhbKI
	 n4j775vk41zpm7vrd5d7NpmxNVOvZK3I12mCnPTQO5mSUyGKHSG97jbsDR7uKYVFT//1F
	 W1yP2Os2Qvb3qlLszF//lpIwgOWqVb7c30EfI3wHlwnE3feSyJVfsc9SVflO5AZPzBoYt
	 fwbWg2yyTM4DaqwrIiVzOkXX06fdl7OlqVLgrT+z60jjV9MNI5GrH3+gpkdo8gVgSTnCB
	 WtYSgDQVhLgSk3HllTCekAOqKnrsNRGFiMtZT8IjsfJd4jMCmhcE86XJhbJ6RCH0AyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C51460A2607
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C51460A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc36c77c23so4487935e9.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156270; x=1797761070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cCUwxkC02Ed4kN0cm/sNMB6B6wdTpWLWk8/XjorOvDQ=;
        b=yGAIEqiL17yWWimrN8P6zOCC/iihPQjwLnBFKjpsgVRkgl0rk4EFvTvRpERchtYPGM
         b+ygc5EiHaz4sU4uG9jdAEIdBWKPTMpFNv5n03Knq/xFmaDaAQZI/PQViYvPVRVYfZVM
         FwIOvEqeoBgdMbRF4pFXdyurg75D3vpZrPQKYZl2rRw1GbtzkJ5agjWTKMtqglmU7OE6
         j3kcS3fiZEQYpb+3uOH1zPJFuMhRbPtHuL2pcpMoEONl/b+NB8YkqVorFx47KH3eIGua
         Xhs1WixQMkAGN0Wyur75WhKUDBALGDdl/nf6SIwj9p0mxkwCcC8pasmVgGa7ZyGjJJtA
         uN7w==
X-Forwarded-Encrypted: i=1; AL+hErH9tFNY0mJX+rT0J0rUV/Glc1mspDhA78PPAL6PPlFr0NMVs3GkKA3qt9AFdCGxcJEULpjSKxD7ZlAI@vger.kernel.org
X-Gm-Message-State: APuU4Z+BfexPkt8b3Tgg1Jzevk3nouW/kmpxR797zrpTQm15QjernXEb
	ep6bbIUbsD13ePx63X70SQNDg8Okk01m6E3HXkKG7QvGzUe8P2lYmFch
X-Gm-Gg: AZFdTZeD71V95c5owmcwdpRXQ1+/DAeCaiaQfOP5IqRkpgox7jeRK966C1cySjztPoW
	fF2zDK5SGsViYwDldRNJg09JYnDkZYpzMd05ABKeRMEHDEUUGByeW+MsONqyoY9ZHtq6mIVDlfE
	vSxeCHSLBsA4FHIS2OB/n7UwkTDrXSzsvyMIAuz3A4AkBbA/oU0XxYs0zxJS7UZ7VqJvRRbfZdH
	8fi8exVzvI4WDEzuFLWXkeF1hdeRXTxP0EH1Mo1jGDK93kxdN29Dgv3E6f1K0aQXH4crskLt8WK
	6auyZYZfj/aKRnU2ZAS6n69sdhsYOvnDupa3YjbOaVHGc+ELlf9E7owdE+onN1ql9UIxBIPs6SD
	+qeOG2lJR8/y3hxMEyG8gUt2T/TMnBYtWEmLmjSfap4tEFUWNw00NVrAvCCuVcwsxu2wNdUtGAI
	Ro9jKmUUOv+pVKBxhNMnqLK1+NiAaDClFhmkwf29b1uQPH3P8MhBWEqyU9b4HyRsiqlNJ+3eaGy
	Ip4XXDp5lSKv66nJw+8XRB5MG4J/r+U1PtjhW7I5ei/jtaGcHsBN5eejGzcpxA449I4wxB3SQND
	XSH3zhaok+UADTQMWkKEcGm41cUqsw7BnfUhTJYAudfheBVxRx+nDJ/z7QQRNPQVOYRBsnxOt3r
	h7LjXdeMhh0s0CSZU7H4OzMg+
X-Received: by 2002:a05:600c:3508:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc34d23d5cmr68279695e9.15.1797156269768;
        Sun, 13 Dec 2026 02:04:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:29 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 04/22] pmdomain: amlogic: t7: power the HDMI transmitter memories with their domain
Date: Sun, 13 Dec 2026 10:04:03 +0000
Message-ID: <20261213100421.907799-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The secure firmware switches the T7 VPU and HDMI power domain, but it
leaves the memory power-down bits of the HDMI transmitter set. With the
bits set, the transmitter memories stay off, and the HDMI output cannot
work even with the domain on.

Clear the bits after the domain is on, and set them again before it goes
off, when the device tree gives the power controller.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pmdomain/amlogic/Kconfig             |  1 +
 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 72 ++++++++++++++++++--
 2 files changed, 68 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/amlogic/Kconfig b/drivers/pmdomain/amlogic/Kconfig
index e72b664174af..a5a13d2721cf 100644
--- a/drivers/pmdomain/amlogic/Kconfig
+++ b/drivers/pmdomain/amlogic/Kconfig
@@ -19,6 +19,7 @@ config MESON_SECURE_PM_DOMAINS
 	depends on HAVE_ARM_SMCCC
 	default ARCH_MESON
 	select PM_GENERIC_DOMAINS
+	select MFD_SYSCON
 	select PM_GENERIC_DOMAINS_OF
 	help
 	  Support for the power controller on Amlogic A1/C1 series.
diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
index 53e3fa10328e..e26c6e64235b 100644
--- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
@@ -6,10 +6,13 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/bits.h>
 #include <linux/io.h>
+#include <linux/mfd/syscon.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/regmap.h>
 #include <dt-bindings/power/meson-a1-power.h>
 #include <dt-bindings/power/amlogic,c3-pwrc.h>
 #include <dt-bindings/power/meson-s4-power.h>
@@ -28,10 +31,16 @@
 #define PWRC_OFF	0
 #define PWRC_NO_PARENT	UINT_MAX
 
+struct meson_secure_pwrc_mem_pd {
+	unsigned int reg;
+	unsigned int mask;
+};
+
 struct meson_secure_pwrc_domain {
 	struct generic_pm_domain base;
 	unsigned int index;
 	unsigned int parent;
+	const struct meson_secure_pwrc_mem_pd *mem_pd;
 	struct meson_secure_pwrc *pwrc;
 };
 
@@ -39,6 +48,7 @@ struct meson_secure_pwrc {
 	struct meson_secure_pwrc_domain *domains;
 	struct genpd_onecell_data xlate;
 	struct meson_sm_firmware *fw;
+	struct regmap *pwrctrl;
 };
 
 struct meson_secure_pwrc_domain_desc {
@@ -47,6 +57,7 @@ struct meson_secure_pwrc_domain_desc {
 	unsigned int flags;
 	char *name;
 	bool (*is_off)(struct meson_secure_pwrc_domain *pwrc_domain);
+	const struct meson_secure_pwrc_mem_pd *mem_pd;
 };
 
 struct meson_secure_pwrc_domain_data {
@@ -65,15 +76,32 @@ static bool pwrc_secure_is_off(struct meson_secure_pwrc_domain *pwrc_domain)
 	return is_off;
 }
 
+/* Power the memories of a domain up or down, if it has any. */
+static int meson_secure_pwrc_mem_power(struct meson_secure_pwrc_domain *pwrc_domain,
+				       bool on)
+{
+	const struct meson_secure_pwrc_mem_pd *mem_pd = pwrc_domain->mem_pd;
+	struct regmap *pwrctrl = pwrc_domain->pwrc->pwrctrl;
+
+	if (!mem_pd || !pwrctrl)
+		return 0;
+
+	return regmap_update_bits(pwrctrl, mem_pd->reg, mem_pd->mask, on ? 0 : mem_pd->mask);
+}
+
 static int meson_secure_pwrc_off(struct generic_pm_domain *domain)
 {
 	int ret = 0;
 	struct meson_secure_pwrc_domain *pwrc_domain =
 		container_of(domain, struct meson_secure_pwrc_domain, base);
 
+	meson_secure_pwrc_mem_power(pwrc_domain, false);
+
 	if (meson_sm_call(pwrc_domain->pwrc->fw, SM_A1_PWRC_SET, NULL,
 			  pwrc_domain->index, PWRC_OFF, 0, 0, 0) < 0) {
 		pr_err("failed to set power domain off\n");
+		/* The domain stays on, so must its memories. */
+		meson_secure_pwrc_mem_power(pwrc_domain, true);
 		ret = -EINVAL;
 	}
 
@@ -82,17 +110,16 @@ static int meson_secure_pwrc_off(struct generic_pm_domain *domain)
 
 static int meson_secure_pwrc_on(struct generic_pm_domain *domain)
 {
-	int ret = 0;
 	struct meson_secure_pwrc_domain *pwrc_domain =
 		container_of(domain, struct meson_secure_pwrc_domain, base);
 
 	if (meson_sm_call(pwrc_domain->pwrc->fw, SM_A1_PWRC_SET, NULL,
 			  pwrc_domain->index, PWRC_ON, 0, 0, 0) < 0) {
 		pr_err("failed to set power domain on\n");
-		ret = -EINVAL;
+		return -EINVAL;
 	}
 
-	return ret;
+	return meson_secure_pwrc_mem_power(pwrc_domain, true);
 }
 
 #define SEC_PD(__name, __flag)			\
@@ -329,6 +356,24 @@ static const struct meson_secure_pwrc_domain_desc s7d_pwrc_domains[] = {
 	SEC_PD(S7D_DDR,		GENPD_FLAG_ALWAYS_ON),
 };
 
+#define SEC_PD_MEM(__name, __flag, __mem_pd)	\
+[PWRC_##__name##_ID] =				\
+{						\
+	.name = #__name,			\
+	.index = PWRC_##__name##_ID,		\
+	.is_off = pwrc_secure_is_off,		\
+	.flags = __flag,			\
+	.parent = PWRC_NO_PARENT,		\
+	.mem_pd = __mem_pd,			\
+}
+
+#define T7_PWRCTRL_MEM_PD11		0x6c
+
+static const struct meson_secure_pwrc_mem_pd t7_vpu_hdmi_mem_pd = {
+	.reg = T7_PWRCTRL_MEM_PD11,
+	.mask = GENMASK(15, 8),
+};
+
 static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	SEC_PD(T7_DSPA,		0),
 	SEC_PD(T7_DSPB,		0),
@@ -336,7 +381,7 @@ static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	TOP_PD(T7_DOS_HEVC,	0, PWRC_T7_NIC3_ID),
 	TOP_PD(T7_DOS_VDEC,	0, PWRC_T7_NIC3_ID),
 	TOP_PD(T7_DOS_WAVE,	0, PWRC_T7_NIC3_ID),
-	SEC_PD(T7_VPU_HDMI,	0),
+	SEC_PD_MEM(T7_VPU_HDMI,	0, &t7_vpu_hdmi_mem_pd),
 	SEC_PD(T7_USB_COMB,	0),
 	SEC_PD(T7_PCIE,		0),
 	TOP_PD(T7_GE2D,		0, PWRC_T7_NIC3_ID),
@@ -450,11 +495,18 @@ static int meson_secure_pwrc_probe(struct platform_device *pdev)
 	if (!pwrc->domains)
 		return -ENOMEM;
 
+	pwrc->pwrctrl = syscon_regmap_lookup_by_phandle_optional(pdev->dev.of_node,
+								 "amlogic,pwrctrl");
+	if (IS_ERR(pwrc->pwrctrl))
+		return dev_err_probe(&pdev->dev, PTR_ERR(pwrc->pwrctrl),
+				     "failed to get the power controller\n");
+
 	pwrc->xlate.num_domains = match->count;
 	platform_set_drvdata(pdev, pwrc);
 
 	for (i = 0 ; i < match->count ; ++i) {
 		struct meson_secure_pwrc_domain *dom = &pwrc->domains[i];
+		bool is_off;
 
 		if (!match->domains[i].name)
 			continue;
@@ -462,6 +514,7 @@ static int meson_secure_pwrc_probe(struct platform_device *pdev)
 		dom->pwrc = pwrc;
 		dom->index = match->domains[i].index;
 		dom->parent = match->domains[i].parent;
+		dom->mem_pd = match->domains[i].mem_pd;
 		dom->base.name = match->domains[i].name;
 		dom->base.flags = match->domains[i].flags;
 		dom->base.power_on = meson_secure_pwrc_on;
@@ -470,7 +523,16 @@ static int meson_secure_pwrc_probe(struct platform_device *pdev)
 		if (match->domains[i].is_off(dom) && (dom->base.flags & GENPD_FLAG_ALWAYS_ON))
 			meson_secure_pwrc_on(&dom->base);
 
-		ret = pm_genpd_init(&dom->base, NULL, match->domains[i].is_off(dom));
+		is_off = match->domains[i].is_off(dom);
+		/*
+		 * The bootloader can leave a domain on with its memories
+		 * powered down, and genpd does not power on a domain that is
+		 * already on.
+		 */
+		if (!is_off)
+			meson_secure_pwrc_mem_power(dom, true);
+
+		ret = pm_genpd_init(&dom->base, NULL, is_off);
 		if (ret)
 			return ret;
 		ret = devm_add_action_or_reset(&pdev->dev, meson_secure_pwrc_remove_domain,
-- 
2.56.1

