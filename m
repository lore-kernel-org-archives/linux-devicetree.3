Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750337;
	b=MSRttfYNQ+HgTDOaNG7BTSuEHLucVGrdYUA91z/+7cBO0IZRfyL7/wO96oQ1o1J23bnj
	 NMOEIUYlwst9nJmCRW6kAc6Z6DKJDQgUgoeQ/CM7nUeqm+NxLFfNuCKg0vdstOrI/QS4T
	 WIhjgy8rcCRwZy3i9EGCzNHareTlZkAzUgplIAY1GySkW0IlpOH9wppthmIjN0prpUSGg
	 gu3JXqfSR95pbeDlL232Li2ClRDjBMiAuSZUG4C9Yw+Kt68ZffyYnyBMaJUW8/TgtEmeU
	 2vyUztBkOgLjENvZEeZFSxIZ9ZjSy9rCAnpxgP0cGAxbhPKJWHsHvsNy0Y2xe1BRk/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NlTjllVi1hbUuCQ7HSZWvrNKNSc+ab6dgUk2kAxqugg=;
	b=TpKgvlIsUUCNVTda6Gi9313FPj7w4OQT4CII37QfALf3w3uiuvEJ9t/3o08U5wRbXy7Y
	 oKgJSSUwco23jAC5BbkrqIGZELYfl4TiZq+Dk+3tKg9u4aq/lwgDFvhtkPUyAhdQVswuq
	 xjj93/QSQusNNmKkLvsXEs7WIYR2ZI/EzIhrLuiH49KcWVDVIoPF2HVj0G4h5Pdu5c1pi
	 LJZcFrFU78IchceXXsRr2f1jlsrPJ4fyPzsgFi7+fVLCy4JlM9L/egU9LkevNMU8WdtX5
	 usqy97coATrZLgRPQ2L1GrpvkDgMvuP69AIuNPhyX8gFutFSGWGDgsDAFpQFhXHqedQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=PGnLwj1C;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40621606A685
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 20:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40621606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=PGnLwj1C
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1507310a7so3742622f8f.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750336; x=1799355136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NlTjllVi1hbUuCQ7HSZWvrNKNSc+ab6dgUk2kAxqugg=;
        b=PGnLwj1C3G6w7rNcZ7wHV4qSvAm1nYL5J4BYCWcYyAn6/GcmFqVssTI+7y3IcHBgV/
         JR+W7vt294KGQE1ZRJ8Vfqfe7vP9bFpEjZTVSoOFRGeYk8TmpklNdQuI2+AW80b2X9EN
         MZNGsmUlw8UXp3Py729HQUOD9qtuU5IFUNSuBE3w0yFA7URIXoz+irV9pgOkOGJ5N4XS
         CawkYdkt+Is9DyY7imfI0GgQrMOLifeztqcQc16UKHSWZKnjWxfM1FtQDFJkZ5t/JMhy
         jkk81vSOOIVJ1iPAQ0NYHzSOi2+sRFshNt6tBv5zxOe5aRb2u5avk0fIu1uQsmtfv/ci
         jclw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750336; x=1799355136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NlTjllVi1hbUuCQ7HSZWvrNKNSc+ab6dgUk2kAxqugg=;
        b=kBJelMmNijeS84uEwcJRgPdqlP+FqyzD21OhY6PgXAAfziLikHdCWsGFZWtJ3/pvBW
         ZC7K7xNRbE2JJ8cefJ1k+JXsvSfgYlEQxNmQItmg/BIV9uMhb2Dc2iplPupOY3NYwu8I
         H5iYva0hfB+pwGEYH1P35sz8xZIbQ6ogii0/y7hncGox01LtsJTOWwTHsKtaLWXIBDo8
         dOFpqspopul57H4qySAMlOzQnjS+EjGas9pVn5iXPx6x3V72ZAZzlrQdP6sAp0+NTtO9
         C5EHKW7HruJJBHsk4OwSgQ0sdTfcJOIBFcteaUpCBauyLJbb/12hRJU5ihiOuFl5BHMm
         JJxQ==
X-Forwarded-Encrypted: i=1; AL+hErGFOokIppdkyGibpOHqPHW2oGLIECBFqMtkcS5jIe0fZdCbnGr7lbyo+3xNyJlKwlu5TH1oxr34mdsD@vger.kernel.org
X-Gm-Message-State: AB4q+uGEL4s1PFSY3nUn9x1gpNWCwRKiu6tT20G8D/x61woYDrKvWi8N
	m2bx9ubZwipl7GNTagyH8IRmyPfGJZWt/PnnN1ikqLE5Mvx6v/E+W84BaX+SHJWQpO8=
X-Gm-Gg: AZFdTZcAXhDZ9zNUII7A2cGxnQtEwNREFKYdGuNLDZNzp8R1Jbe1dVDfSy/hUJikvCw
	M7JupAlHuuyXwlC4bMkLKyZ82CYH0OnOaEhvZGdxmzfJOhWwpU6HAozuhIa3/wSsvGmg9t1nyJF
	rH2DDUBmKkWoq+kmR8msR/xD3k6291FqTmyW1XM+ZX/whpjxAzjzZD3co8Owos4I3OFWjbAn1Vb
	nwkLkzvuiUEpthDg2BxV4x70hiaXuN3GdiMEHuxO0HY0BXnFSL0QP1a/A3vAp+/WaK6fMX2f7C7
	iWRtksaQK7nuY7VvWi0hn1T57XD+jDKdPgqLAIOeUgcNE5kvVTLqyBHj4kBiGVe7rcSnI9qH5bA
	5c+vrzKkNQt6i8KAkn5XFq7sGB4KZVCy5VjXIrAb+jdomgHRbCx4cesDpSRW9CnlQGZ7VjLgGsX
	b4yz2o/vSeVu9cW1R+k8DkS0pAnjO0UifEv8eSgAho+e05q9TD4ZSsxmbB7NoQtQ4o5y1vjBofW
	wuTcOoWp+WQqkaVSBasZrxnc8qKZ06T/r8XNruoy38ylzCPls3VBElYUXr5rSKk4EP3xti/0t9l
	0uNVH/pdkslfmP0B8t4VtwllhIwuMfUQxoBmo04kOxnzLc7jwMaK3/CWLj3jA52zDXEfB5rFNWQ
	0Xfv4rGw0to41LgPyqjzMIAF8VRrZEr1l3202rN+PbM6NaP0FBMbLEiFV8shLiOFudYj6Ug4d/s
	Doj/FmWUOD9slHBRkpu7iildnIuKAMqxpPtgLwGcc=
X-Received: by 2002:a05:6000:2287:b0:4f0:fb6f:b43e with SMTP id ffacd0b85a97d-4f0fb6fb91emr54155635f8f.3.1798750335709;
        Thu, 31 Dec 2026 12:52:15 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:15 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 2/4] mmc: sdhci-of-at91: add LAN969x support
Date: Thu, 31 Dec 2026 21:51:16 +0100
Message-ID: <20261231205203.1472700-3-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231205203.1472700-1-robimarko@gmail.com>
References: <20261231205203.1472700-1-robimarko@gmail.com>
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

From: Robert Marko <robert.marko@sartura.hr>

Add support for the SDMMC controllers found on Microchip LAN969x SoCs.

Like SAM9X60, LAN969x generates the base clock internally by dividing
the generic clock (GCLK) by two.

However, LAN969x requires a full software reset before disabling GCLK
to allow the internal DLL to stop. Otherwise, subsequent software
resets and I/O requests may time out.

Stop SDCLK before performing a full software reset and reset the
controller before disabling its clocks during runtime suspend and
probe error handling.

This follows the workarounds documented for similar SAMA7G5 issues in
Microchip DS80001016K, sections 21.1 and 21.3.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
Changes in v4:
* Use the existing clock gating and resume paths instead of keeping
  the input clocks enabled across runtime suspend.
* Reset the host before gating GCLK on runtime suspend and probe
  failure. Sashiko flagged the deferred probe case.
* Stop SDCLK before full resets on LAN969x and reference the related
  SAMA7G5 errata in DS80001016K, sections 21.1 and 21.3.

Changes in v3:
* Set pm_runtime_disable_clks to false instead of setting keep_clks_on
  to true.
* Explain why LAN969x must keep its clocks running during runtime suspend
  and reference the similar SAMA7G5 erratum (DS80001016).

Changes in v2:
* Add LAN969x match data to keep the SDMMC clocks enabled during runtime
  suspend.

 drivers/mmc/host/sdhci-of-at91.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/mmc/host/sdhci-of-at91.c b/drivers/mmc/host/sdhci-of-at91.c
index 8acf2ddf5885f..29b3ef152cad7 100644
--- a/drivers/mmc/host/sdhci-of-at91.c
+++ b/drivers/mmc/host/sdhci-of-at91.c
@@ -38,6 +38,7 @@
 struct sdhci_at91_soc_data {
 	const struct sdhci_pltfm_data *pdata;
 	bool baseclk_is_generated_internally;
+	bool reset_before_clk_disable;
 	unsigned int divider_for_baseclk;
 };
 
@@ -116,6 +117,16 @@ static void sdhci_at91_reset(struct sdhci_host *host, u8 mask)
 	struct sdhci_at91_priv *priv = sdhci_pltfm_priv(pltfm_host);
 	unsigned int tmp;
 
+	/*
+	 * Stop SDCLK before a full reset, as for the SAMA7G5 SDMMC
+	 * erratum in DS80001016K, section 21.1.
+	 */
+	if (priv->soc_data->reset_before_clk_disable && (mask & SDHCI_RESET_ALL)) {
+		u16 clk = sdhci_readw(host, SDHCI_CLOCK_CONTROL);
+
+		sdhci_writew(host, clk & ~SDHCI_CLOCK_CARD_EN, SDHCI_CLOCK_CONTROL);
+	}
+
 	sdhci_reset(host, mask);
 
 	if ((host->mmc->caps & MMC_CAP_NONREMOVABLE)
@@ -157,9 +168,17 @@ static const struct sdhci_at91_soc_data soc_data_sam9x60 = {
 	.divider_for_baseclk = 2,
 };
 
+static const struct sdhci_at91_soc_data soc_data_lan969x = {
+	.pdata = &sdhci_sama5d2_pdata,
+	.baseclk_is_generated_internally = true,
+	.reset_before_clk_disable = true,
+	.divider_for_baseclk = 2,
+};
+
 static const struct of_device_id sdhci_at91_dt_match[] = {
 	{ .compatible = "atmel,sama5d2-sdhci", .data = &soc_data_sama5d2 },
 	{ .compatible = "microchip,sam9x60-sdhci", .data = &soc_data_sam9x60 },
+	{ .compatible = "microchip,lan9691-sdhci", .data = &soc_data_lan969x },
 	{}
 };
 MODULE_DEVICE_TABLE(of, sdhci_at91_dt_match);
@@ -269,6 +288,13 @@ static int sdhci_at91_runtime_suspend(struct device *dev)
 	if (host->tuning_mode != SDHCI_TUNING_MODE_3)
 		mmc_retune_needed(host->mmc);
 
+	/*
+	 * Reset the controller so the internal DLL can stop when GCLK
+	 * is gated, as described for SAMA7G5 in DS80001016K, section 21.3.
+	 */
+	if (priv->soc_data->reset_before_clk_disable)
+		sdhci_do_reset(host, SDHCI_RESET_ALL);
+
 	clk_disable_unprepare(priv->gck);
 	clk_disable_unprepare(priv->hclock);
 	clk_disable_unprepare(priv->mainck);
@@ -438,6 +464,9 @@ static int sdhci_at91_probe(struct platform_device *pdev)
 	pm_runtime_set_suspended(&pdev->dev);
 	pm_runtime_put_noidle(&pdev->dev);
 clocks_disable_unprepare:
+	if (soc_data->reset_before_clk_disable)
+		sdhci_do_reset(host, SDHCI_RESET_ALL);
+
 	clk_disable_unprepare(priv->gck);
 	clk_disable_unprepare(priv->mainck);
 	clk_disable_unprepare(priv->hclock);
-- 
2.98.0

