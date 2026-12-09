Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830298;
	b=MVv4FXhgXbnnQ+mlETrC2nTbjci+RItopqdAO55bQKu4ykibJhxvScxv1ZabFI6zHgcc
	 PqK/6WNk1JC6z/sWcgMOehNmtvF4QPsztvHGyaFKafom1KZ0KtdEdinUT+pPsIcdl5/yz
	 OmPhuC/uBkAN06+LvlbTnyV5tQNkXqu8O2o/g/fVFn2ntUEdJttnPoD5GE2TecSEMlFuz
	 3k/cDXMyW8oYYlg0avVQW50LjM1NyRrXmznrbWoVeC0T7bcP/sBitkbnCV6UYF4Jj6eRA
	 I6a3vpMW9pTnvbuiq6oxYQ+ZLN4wsw8c0bJfMuuZnGcZlEH/QEmEbibykgn1Pqq56+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830298;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=hXrbNymzlHk1FtEarcnGKzpkNza9FZU7+GWfrCqULa4=;
	b=v9LnKsa8u/0nXEMdd9TiXKf2Sve8BS/TRYywtouP2YCdwcX5QTxyNwgCbVYiE2EJAgEc
	 ZgLsmsBdTLSUeJtfW+g0qs9jWUtwfvW+gXFx8YCFd0/IuBL0JOB+E3EuDnot8fvr+b89B
	 s/Ew6g2kD+3uBcbcxvo+8VKy0RcIR1HmClX6NnqBjwagIjOFei1U3TQqYmoJAEPzF1Tcd
	 lFt3McvWLqa168KXWrC2B4xEsBT1KwlhwfJ86AkWA49L4U+vJUGWHUx5J/2lw+qCrHGSl
	 l877uxot1IoM3iWwT0d8Qe9to4VqwTlNmIfUyrTlcK/tWi92akX+c7/JOl5k4ajgatg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VgfkXZ3l;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D37606A6AC
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D37606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VgfkXZ3l
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 93D04C08CA4;
	Wed,  9 Dec 2026 15:31:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 768BE601DE;
	Wed,  9 Dec 2026 15:31:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6453E11ED1BB9;
	Wed, 09 Dec 2026 16:31:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796830295; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=hXrbNymzlHk1FtEarcnGKzpkNza9FZU7+GWfrCqULa4=;
	b=VgfkXZ3lXpPiKobMTH43o2AJGjdDc3MpNnR1NJiEw8eAQQzLyMfKidpb8CZ1GmfcV3Ph0t
	S5vmDAA4Oy9ZN0IDoYwVCp8wsSWmMdUIqZcXRLl8L5Tor/AWswfJfbgeiPvJHLKoSA7UHF
	iSf6A0fbLpVLS8l4YCeQorQa3TgNOgMXBJZyhDeif0guHHlhPqK6KsysRFC7YrwItT5Luc
	4I1NfZzx6awSfNjEL+7/Hr+nDbXaOa7bmFKcc36StuIVwfnGt7rkox55lE1kftRqc6RekV
	MR4mD7Mp1qSl6QClheeYFdncDbx94izHyxJprXhvl9s3Z0+VwTt6x0WabBxWMw==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Wed, 09 Dec 2026 16:28:51 +0100
Subject: [PATCH 2/2] reset: simple: add Metanoia MT2824 support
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
Message-Id: <20261209-mt2824-reset-v1-2-7cf101ce9e1b@bootlin.com>
References: <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
In-Reply-To: <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The Metanoia MT2824 reset controller includes a 32-bit register driving
the individual reset lines of the internal controllers.

Add the compatible string and register offset, and build reset-simple
for ARCH_METANOIA by default.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 drivers/reset/Kconfig        | 2 +-
 drivers/reset/reset-simple.c | 7 +++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c698a95f..b42768d7b88a 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -297,7 +297,7 @@ config RESET_SCMI
 
 config RESET_SIMPLE
 	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
-	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
+	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_METANOIA || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
 	depends on HAS_IOMEM
 	help
 	  This enables a simple reset controller driver for reset lines that
diff --git a/drivers/reset/reset-simple.c b/drivers/reset/reset-simple.c
index 79e94ecfe4f5..fd851ec7fc26 100644
--- a/drivers/reset/reset-simple.c
+++ b/drivers/reset/reset-simple.c
@@ -128,6 +128,11 @@ static const struct reset_simple_devdata reset_simple_socfpga = {
 	.status_active_low = true,
 };
 
+static const struct reset_simple_devdata reset_simple_mt2824 = {
+	.reg_offset = 0x0c,
+	.nr_resets = 32,
+};
+
 static const struct reset_simple_devdata reset_simple_active_low = {
 	.active_low = true,
 	.status_active_low = true,
@@ -148,6 +153,8 @@ static const struct of_device_id reset_simple_dt_ids[] = {
 		.data = &reset_simple_active_low },
 	{ .compatible = "brcm,bcm4908-misc-pcie-reset",
 		.data = &reset_simple_active_low },
+	{ .compatible = "metanoia,mt2824-reset",
+		.data = &reset_simple_mt2824 },
 	{ .compatible = "snps,dw-high-reset" },
 	{ .compatible = "snps,dw-low-reset",
 		.data = &reset_simple_active_low },

-- 
2.56.1

