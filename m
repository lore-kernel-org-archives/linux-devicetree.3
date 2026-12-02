Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217740;
	b=Z609l3PzomfakbF89WdIpF3hdWNqwjzyRUPYal7sx8u93ZKxF1QIHh6j7RdZ2CStxsJJ
	 5AxEnSgcUFmMqDzBApH0R25xgQd4lFJCHrVxskPzshkkSopniCkrAg5a0nqCIfsKQ6Acv
	 BhFt87V7I7s/qmvUQmXRuiuUfX2nMrTJNkPa1WhSBzAoAGJagJorpWvWGXMeUWejOBokx
	 hsA4zBvLrxEPv/CnB5lY6qSJ2HQfmPPXHWZar+yCpvAZitcZpimcAfbqEmIh2E3MmoaSn
	 LXRlmwcUg522YK/+eVEN0mnYDHEl72Ye3BAAxtJyc9MxWcfM5L+tJzuvyuI9zEYrC8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217740;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=E5AmlGZfuo6KcWvAZsD4gCCZ7H01zTANr3Ulgu+vpb0=;
	b=PytNoS0lqus+c242qkuLCLeqz+uxNE6u17ANaZNflksABFnYvyXa4Bi/1J7nVbDYrxit
	 rOho9XYj9MW1Os6/scjwE8xI1G5QurPAcS2Tw0+CSyIM1rFICJgbxsB58SyBK2sikcFKi
	 THA7VU1UwSvY2iViqBvR0s6ZhYoAlgGwypt1xC5U9apgKvkmc9WhpoU/GWzXhMFEX8n1j
	 9LZG0YE/+9mrTxmZpAdDEV60ck68NzHSAhzQT+biH13CfFAT9Dty9YTIt49lbSBl07an2
	 hFEsMc3kuO83uX61G2LN+GE8Fz8BHphBaWj2SXMVvhyzLZh1rBMFqa04XNiyW4mTLig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nl3WOXQ0;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDF0606A680
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BDF0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nl3WOXQ0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C23071A18E2;
	Wed,  2 Dec 2026 13:22:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 97A316075F;
	Wed,  2 Dec 2026 13:22:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 27FAD11EA1901;
	Wed, 02 Dec 2026 14:22:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796217733; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=E5AmlGZfuo6KcWvAZsD4gCCZ7H01zTANr3Ulgu+vpb0=;
	b=nl3WOXQ0eaz3VBhdF+1kRG5vapzFc3QG6BplOIxavZGkMqevUwsyouET0Doe+kfY+S4emB
	NV5P5iCIhCEcCp6KXDhaNX2ASIdh+SM6d7Z/YsvzUlt890mVwqTSA8C6kVjwrv1flxc/t8
	72LezpLeacKLnm+5PGpZR+ZzQhnu2IICKvuEGORG2GY2O43TsYrrU4HOzFm0OXgnZBQcQy
	gJUz6Oqk1/FQp6UEOCcaquUSKD0yLX4niz4ZgStxg1RwaP3dI2muo2fqFYJjIAuqfh5S9i
	clOiT6Lsq3b/8gChgb1elpY4FKNUO7ruuPeBfJs0yKFSjriDXxNgW6v289s8PQ==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	Tanmay Jagdale <tanmay@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v5 1/4] spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
Date: Wed,  2 Dec 2026 14:21:32 +0100
Message-ID: <20261202132135.470814-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202132135.470814-1-paul.cercueil@bootlin.com>
References: <20261202132135.470814-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

From: Tanmay Jagdale <tanmay@marvell.com>

Handle SDMA transfer errors reported by the hardware in
cdns_xspi_is_dma_ready(). When a transfer error is found, just print an
error message and return false.

Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v5: New patch
---
 drivers/spi/spi-cadence-xspi.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xspi.c
index a42fab719b7a..f5106df93355 100644
--- a/drivers/spi/spi-cadence-xspi.c
+++ b/drivers/spi/spi-cadence-xspi.c
@@ -1236,12 +1236,17 @@ static bool cdns_xspi_is_sdma_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 	if (readl_relaxed_poll_timeout
 	    (cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG,
 	     ctrl_stat,
-	     (ctrl_stat & CDNS_XSPI_SDMA_TRIGGER),
+	     ctrl_stat & (CDNS_XSPI_SDMA_TRIGGER | CDNS_XSPI_SDMA_ERROR),
 	     sleep ? MRVL_XSPI_POLL_DELAY_US : 0,
 	     sleep ? MRVL_XSPI_POLL_TIMEOUT_US : 0)) {
 		return false;
 	}
 
+	if (ctrl_stat & CDNS_XSPI_SDMA_ERROR) {
+		dev_err(cdns_xspi->dev, "Slave DMA transaction error\n");
+		return false;
+	}
+
 	/* Clear the flag */
 	writel(CDNS_XSPI_SDMA_TRIGGER,
 	       cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG);
-- 
2.47.3

