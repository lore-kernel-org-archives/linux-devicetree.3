Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739172;
	b=C7Huu6BMJDHzhlADiQLwnPFQ88rG4uJ5j9G6Pn8DBW9+3oGIUzoJ+m+7NnDUeIhnfs0j
	 ij/8XVifihjH9Qz4ixYMrkhtSFNfEveM/kWY77xFLk0g+7RFpD0hKrPb8IzktCczpVIV1
	 yc9O9rM8aryD02PmWtTVZ5tQzANOi2RSToYAxClxFaXag7BVdivsZT/fmlWp0YNBp2MEh
	 7DUMd6vOoKQm6MN52H8qiWZdj6NOX42AhyfVjNKRXfm0hf9z4ORMNxoGW9hqU6M7ZnRxA
	 PLhzDEk0sjHwx6Llh5sa31Z054MIwPOrWB0ce/suG6sTpNyMwIjUhxe6MGO+L6nKoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6RGctlJZU4u/X/cGo95Kw1NhM92Tvpao3MnwnvUHM0k=;
	b=IOTC5pjyjipa1tYUgFrSU4iFLUS3VG0xT/qozcdgAvAq9Snr4LuzOGgmMu19+Jf/iGPd
	 qcwvdk5c9zo+r2Z5C/mSPD8Nhq0n7vKISJKd08CkZV3QrRYpW2V1hYawCESisvCiqaIZX
	 xgnG9R8XzXJ7NQyDg+AwvBN81dYC5BGzj8zOCVB6ZgfpOZq6VOuWuKGx7sz71Of1n6FQK
	 YhDGWiYEo/7NeJBIWLumaATl0AsXi8M7QbyrdSvWITAw2+SBQ3SyS7x7TXuKmdvnCdDYN
	 1lhdtDKkN9OQq4fkZ0TQG0mD1MOQ10FxJtCY+Vv73jt9C9pfbMjB/R4Dk+SMFKc5HBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=cMZyBtGJ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40BA606A688
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40BA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=cMZyBtGJ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so48548765e9.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739170; x=1799343970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6RGctlJZU4u/X/cGo95Kw1NhM92Tvpao3MnwnvUHM0k=;
        b=cMZyBtGJGGoQTjOiAOqoqOI8Mdnxc1RdlkZPhwqAoJcu3iUq0hOBppgRzi0UdZOUzp
         fEkbQMoDvlfyFCUhDAeO6b3sDC4rX5dcQ/OiNKitIl42Fl5Qxu+DQVN0IbphL6Uc8wWL
         sUqbJJxN8hvuYerFtzXSh9nDTxEFjvSEt7fZlEfAbTqKc0VsBTjzUEVSNdjloZ/eg2bL
         xXjoaogRGY2fDujZsy5r7sINp20EKyX30d929aV0oDIlFYoHTQ0NLLiGYj59Uvr8anr5
         je/wgq2Jz/+8Tpq3ZCk5RmF0u9TbFiZgbmU3+DbEw+lhkoww6sTGNY/ZXOk+ZcmP5DQU
         Ctuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739170; x=1799343970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6RGctlJZU4u/X/cGo95Kw1NhM92Tvpao3MnwnvUHM0k=;
        b=FS3XKMdTxqIa31xC3VBRhzWKrH/vP6RRsLgRIZtXPSdKQ5Tw61Tbm8LIyY4vRBCUmu
         9kiQs4NLfm6FQM+2XWDLCudmx/IPEoHAOcf7GF4foYRzKdk3P+fKtR/OgUm3MOhpYXjn
         KkmsfcQoaEEWI3V/0ffPm1Vfh1WtYI78TOra9hEbuv7arU1nfQfyHzlsSiUUmy606MXT
         D+ZNxZMor3/YsCmAC63CQZXgvVcYPSUJdeHJeN50XqPVuGSjitp/oGmDFNi8ntFfbkl8
         Rk207D2uvAEWSUyti815iV1WaUx7335kjsDikauVI4JpLfukrG9NyRgBUg/UM3DbOFa7
         oEvw==
X-Forwarded-Encrypted: i=1; AL+hErHFl/0MRCmL15f4M6vqRVhBMnvOtWcg7m31P5O7rPF3WbGFkCY8x+UYE86ZLpFvgRWRGQ6//TzBmmW8@vger.kernel.org
X-Gm-Message-State: AB4q+uHP0TblRjPdKWH1uQMUMbncAVxvCjNnOtimsOl4Cuwf/SW5p7dp
	RsXDCqpcnNkPYQErbTnIZ+Ovh2DVF1oFkUGnj75ysnUATyuTQeexqR7jt3Vwzjbz1RY=
X-Gm-Gg: AZFdTZfsWhf4V6xjf+CK5wjxxXdJkJpNtF53DXq3SXSjNF9t3dZkMGA5irqTW9v9zWD
	bAySLVEuYZXPlVrAizPOTBriDqIl/Ur88boDOkrS0a22hZotHG7kTQO6XTZ/MJjhY0f18GgHBR/
	+m1rtrUTKK7sEi4lms4YHLHrCXhteYfSYhBahSH9TS6luTQlpYFHmGInzeyIX8eWAVNzSBoQJGP
	+ei9bN4ZVq+7oBFK/tn5ZOLw3kz5AmYYxrdmXFkCdFTEFl2KRmuVQYsJmHb+LtctuOUgxflFG3t
	36H2nA/65/AofJgREU2YjPS6ILc/M6vRrejpNv2mecnhpZx7BJ/CRC9mise0S1kU+FnAJcE/5AX
	/nniZjT4s2zmazfhbws4EBQ+EosFnMaQ3yiPDW5kpue9XzBW7Lq81n9Ful83XErVNYz35OLopSb
	a/aOzw4wIoOczHePLun8ummuu/pE0wFeZF5f0YKs1tLVgrbU67fb4YDM8B2vLB0e3HCRmefoA6+
	7RfCWoCI84yiLBIis4XtEweniXHNF8+H341lSYtK5CsG1rNUFtc+SB5/JA66HcWlwCq1SaQj6Sk
	KL3WE2Y4LlPhv2CL3JxMbSNVzSQgyNy586eT/e88T6RWIoQ8Gy67A59pRv7NXTH/A5b82+2zrG0
	ucDVhEbkhH8ha4xKz871xNr13VofyY3MSQWnzg7EDwVx8MxPrnLTAoHsFrTqwRCDm2kttZGRd2d
	TqSdZBvOTQ1mvpml10D5KJSu57ZWu46YvvpZGMHxW+wF3A
X-Received: by 2002:a05:600c:3150:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bdcf8cb7demr494189425e9.13.1798739170039;
        Thu, 31 Dec 2026 09:46:10 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:09 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Claudiu Beznea <claudiu.beznea@microchip.com>,
	Romain Sioen <romain.sioen@microchip.com>,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 1/5] mmc: sdhci-of-at91: disable selectively clocks on pm runtime
Date: Thu, 31 Dec 2026 18:45:06 +0100
Message-ID: <20261231174601.1011498-2-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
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

From: Claudiu Beznea <claudiu.beznea@microchip.com>

SDMMC run-time clock disabling is not supported in newer SoCs, including
SAMA7G54, SAMA7D65 and LAN969x.
Disabling the SDMMC input clocks in sdhci_at91_runtime_suspend() starts by
disabling "multclk", also referred to as gck, and that may trigger the
"GCLK cannot be stopped" silicon erratum [1] which leads to unpredictable
behavior.

Make the clock disabling scenario conditional:
- still enabled for the sama5d2 and sam9x60 compatibles (which are all
  those implemented at present),
- otherwise avoided by default, for subsequent SoC families.

[1] Microchip document DS80001016:
https://onlinedocs.microchip.com/oxy/GUID-CFE060D6-6076-46C0-B8FD-60B6DA382A42-en-US-11/GUID-3205B886-CA92-4E43-9495-A4B882B5DBE0.html

Signed-off-by: Claudiu Beznea <claudiu.beznea@microchip.com>
[Romain: Fix unbalanced clock activation/deactivation]
Co-developed-by: Romain Sioen <romain.sioen@microchip.com>
Signed-off-by: Romain Sioen <romain.sioen@microchip.com>
[Aubin: Rebase before sama7g5 support and edit the commit msg]
Signed-off-by: Aubin Constans <aubin.constans@microchip.com>
Tested-by: Robert Marko <robert.marko@sartura.hr>
Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
Changes in v3:
* Replace v2's clock management patch with Claudiu Beznea's implementation.
* Pass start_clks to sdhci_at91_set_clks_presets() so it can restore
  presets without enabling clocks that stayed on during suspend.

Changes in v2:
* Introduce a per-SoC option to keep clocks enabled during runtime suspend.

 drivers/mmc/host/sdhci-of-at91.c | 48 ++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 15 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-at91.c b/drivers/mmc/host/sdhci-of-at91.c
index 8acf2ddf5885f..c0e73deed3d96 100644
--- a/drivers/mmc/host/sdhci-of-at91.c
+++ b/drivers/mmc/host/sdhci-of-at91.c
@@ -39,6 +39,7 @@ struct sdhci_at91_soc_data {
 	const struct sdhci_pltfm_data *pdata;
 	bool baseclk_is_generated_internally;
 	unsigned int divider_for_baseclk;
+	bool pm_runtime_disable_clks;
 };
 
 struct sdhci_at91_priv {
@@ -149,12 +150,14 @@ static const struct sdhci_pltfm_data sdhci_sama5d2_pdata = {
 static const struct sdhci_at91_soc_data soc_data_sama5d2 = {
 	.pdata = &sdhci_sama5d2_pdata,
 	.baseclk_is_generated_internally = false,
+	.pm_runtime_disable_clks = true,
 };
 
 static const struct sdhci_at91_soc_data soc_data_sam9x60 = {
 	.pdata = &sdhci_sama5d2_pdata,
 	.baseclk_is_generated_internally = true,
 	.divider_for_baseclk = 2,
+	.pm_runtime_disable_clks = true,
 };
 
 static const struct of_device_id sdhci_at91_dt_match[] = {
@@ -164,7 +167,7 @@ static const struct of_device_id sdhci_at91_dt_match[] = {
 };
 MODULE_DEVICE_TABLE(of, sdhci_at91_dt_match);
 
-static int sdhci_at91_set_clks_presets(struct device *dev)
+static int sdhci_at91_set_clks_presets(struct device *dev, bool start_clks)
 {
 	struct sdhci_host *host = dev_get_drvdata(dev);
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
@@ -175,9 +178,16 @@ static int sdhci_at91_set_clks_presets(struct device *dev)
 	unsigned int			preset_div;
 	int				ret;
 
-	ret = clk_prepare_enable(priv->hclock);
-	if (ret)
-		return ret;
+	/*
+	 * Manage clock prepare/enable procedure depending on if the board
+	 * support runtime clock disabling and if we come from the probing
+	 * or restoring procedure (for backup+self refresh).
+	 */
+	if (start_clks) {
+		ret = clk_prepare_enable(priv->hclock);
+		if (ret)
+			return ret;
+	}
 
 	caps0 = readl(host->ioaddr + SDHCI_CAPABILITIES);
 	caps1 = readl(host->ioaddr + SDHCI_CAPABILITIES_1);
@@ -227,13 +237,16 @@ static int sdhci_at91_set_clks_presets(struct device *dev)
 	writew(SDHCI_AT91_PRESET_COMMON_CONF | preset_div,
 	       host->ioaddr + SDHCI_PRESET_FOR_DDR50);
 
-	ret = clk_prepare_enable(priv->mainck);
-	if (ret)
-		goto err_hclock;
+	/* Same clock management as for hclock */
+	if (start_clks) {
+		ret = clk_prepare_enable(priv->mainck);
+		if (ret)
+			goto err_hclock;
 
-	ret = clk_prepare_enable(priv->gck);
-	if (ret)
-		goto err_mainck;
+		ret = clk_prepare_enable(priv->gck);
+		if (ret)
+			goto err_mainck;
+	}
 
 	return 0;
 
@@ -269,9 +282,11 @@ static int sdhci_at91_runtime_suspend(struct device *dev)
 	if (host->tuning_mode != SDHCI_TUNING_MODE_3)
 		mmc_retune_needed(host->mmc);
 
-	clk_disable_unprepare(priv->gck);
-	clk_disable_unprepare(priv->hclock);
-	clk_disable_unprepare(priv->mainck);
+	if (priv->soc_data->pm_runtime_disable_clks) {
+		clk_disable_unprepare(priv->gck);
+		clk_disable_unprepare(priv->hclock);
+		clk_disable_unprepare(priv->mainck);
+	}
 
 	return 0;
 }
@@ -284,7 +299,7 @@ static int sdhci_at91_runtime_resume(struct device *dev)
 	int ret;
 
 	if (priv->restore_needed) {
-		ret = sdhci_at91_set_clks_presets(dev);
+		ret = sdhci_at91_set_clks_presets(dev, priv->soc_data->pm_runtime_disable_clks);
 		if (ret)
 			return ret;
 
@@ -292,6 +307,9 @@ static int sdhci_at91_runtime_resume(struct device *dev)
 		goto out;
 	}
 
+	if (!priv->soc_data->pm_runtime_disable_clks)
+		goto out;
+
 	ret = clk_prepare_enable(priv->mainck);
 	if (ret) {
 		dev_err(dev, "can't enable mainck\n");
@@ -359,7 +377,7 @@ static int sdhci_at91_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(priv->gck),
 				     "failed to get multclk\n");
 
-	ret = sdhci_at91_set_clks_presets(&pdev->dev);
+	ret = sdhci_at91_set_clks_presets(&pdev->dev, true);
 	if (ret)
 		return ret;
 
-- 
2.98.0

