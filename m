Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289087;
	b=yyppQRpBv42T6qmmJRMhVxJJvptMuC1rNvUrMRLOXpxXRGdghDHVPM3KXxX6NrdU/Dg0
	 +jXmILDGpLYEnIpb/vrJF7LAcDEVpRWXIm90+uaAhxa4gI14GdCePtpKGi8sTZZfv6sar
	 W3o23uMAli7qGeuHLLMj/CKbWLIYY6c9yXwLQAOYKWq0vrnIgd6GDvlciGw8LriGaCMND
	 rBJPF7abcle/3kahA/VH1dqIfRaGkUG9Ltlh1UhG3h6mxZ2lxqGDfPcbGaiCRLiMDe8VL
	 Z1PC8WCVSsBDSJ5ALI0wHyap1PgEmcLFMmKkeZIeF9rsZPX84Tq+dS8DzIz3M8tMjtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289087;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=PDgtwhPsSn8mtXIsSqlx+h4m4rQUNsRbZ+vQqlZJnFQ=;
	b=mPX7S7U8PmvAWgFfnyBUHg+JAGRHMMJ0QBSxHz1qDz7x4P4B8Bp7nv67NThirckXavmN
	 eKmHR7sElXHvTREDASrWph334DJSJGBzeVl+fiuSsLK7rN/4CLQ6NnTmRIq0hmsRf+mfw
	 TB3wVZwStmLtm579SPnrCdQ4d58+k52IdawuIunKuaQ2FG4ojXWUE3fv8b4a0KI77awxw
	 jvBhLFr7RvKWICOi1Ut6iK+jcFMTLEES6vAq1ZIPlWojGp00eW/lF56TIsKNlAON2A6Zr
	 GW8khZq5N2iI1STzTKEyTS4ffMvlOZi82W6JcKvOZTlGn7aWAupzevklWPgdntcYJNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="rRWa/6L0";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AF1606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08AF1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rRWa/6L0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E20574E4185C;
	Thu,  3 Dec 2026 09:11:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AF87E604ED;
	Thu,  3 Dec 2026 09:11:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7742D11EA1E0B;
	Thu, 03 Dec 2026 10:11:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796289083; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=PDgtwhPsSn8mtXIsSqlx+h4m4rQUNsRbZ+vQqlZJnFQ=;
	b=rRWa/6L07vvM1tpLUSIedoiLxpIlFqA4ekt2vJMCRzuYZcU9OPzbGZU6tWj5J2Soln79+B
	Fd6MfEl+3xAoiErEyYfGpRQHE0/16/RUNmWNccriumIm0MnHYDSK8LhLQIayPS++t2LnET
	nnFQ20bfQrtRzp0NcV2y4pl5r1Wkm9diIf58afgl2K+KbjjUIIXwH2rkpkBNoBsj7ARqoJ
	IABcEwGHrbkncfMQ4cNJ8Vq7MIrs4uMvyYTNuPgp3v9yJvyAm2zPxlSviIkIG0IfoUSTqM
	ZrQtFnlFTRZTlWXDdKWnBfyaxrWkzlpmttfhjx5ZSgmVkrQXngXG38zqF1Jr0Q==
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
Subject: [PATCH v6 1/4] spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
Date: Thu,  3 Dec 2026 10:11:09 +0100
Message-ID: <20261203091112.9449-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203091112.9449-1-paul.cercueil@bootlin.com>
References: <20261203091112.9449-1-paul.cercueil@bootlin.com>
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

v6: Return SDMA transfer error after cleaning the IRQ flag, and also
    clear the CDNS_XSPI_SDMA_ERROR IRQ flag.

v5: New patch
---
 drivers/spi/spi-cadence-xspi.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xspi.c
index a42fab719b7a..d041f90321f6 100644
--- a/drivers/spi/spi-cadence-xspi.c
+++ b/drivers/spi/spi-cadence-xspi.c
@@ -1236,16 +1236,21 @@ static bool cdns_xspi_is_sdma_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 	if (readl_relaxed_poll_timeout
 	    (cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG,
 	     ctrl_stat,
-	     (ctrl_stat & CDNS_XSPI_SDMA_TRIGGER),
+	     ctrl_stat & (CDNS_XSPI_SDMA_TRIGGER | CDNS_XSPI_SDMA_ERROR),
 	     sleep ? MRVL_XSPI_POLL_DELAY_US : 0,
 	     sleep ? MRVL_XSPI_POLL_TIMEOUT_US : 0)) {
 		return false;
 	}
 
 	/* Clear the flag */
-	writel(CDNS_XSPI_SDMA_TRIGGER,
+	writel(CDNS_XSPI_SDMA_TRIGGER | CDNS_XSPI_SDMA_ERROR,
 	       cdns_xspi->iobase + CDNS_XSPI_INTR_STATUS_REG);
 
+	if (ctrl_stat & CDNS_XSPI_SDMA_ERROR) {
+		dev_err(cdns_xspi->dev, "Slave DMA transaction error\n");
+		return false;
+	}
+
 	return true;
 }
 
-- 
2.47.3

