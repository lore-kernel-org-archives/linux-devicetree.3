Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289089;
	b=kxn0FOaZOd5iiaUSyf+GAv7bYCk+PCku6ghLPCnQUloVNQ4zPSkkjj5Sj/1MQTksDk33
	 LL2o0MC5NJoUCAkjgAJU+3b7FfUzu3sEGPlwUYlUf2Yc0ZaF3hLphBNQzqiQ9gGw5NDnB
	 jsAZy8KXkly9oAaI4hlV3++FBikuCA9D+YkgeSrmfQ9nmXVuJn5wuViiXfhW0LaQAdVUD
	 DXI9Do865aoVDReyNRWnpCG2daHsR79ZKikxbh7FgPJBE98ejYyaboF19qHv035ti0od5
	 1VJH6pfENGvIPwhsufDWExpCztEwZqFRWeN8J5AOWTzJqql4Yh8LgOcQMxtzKtbDrEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289089;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=yMwhzUECJJ0aYKpplhT0NhIQHmRKal17cw5g09gEiEc=;
	b=qnuk/kSlmmsnExkBZ1aQw0Zvf8hdMiVnmuNpK4p54F7egn7e9Nnuti8YVthFzLb1yGJP
	 e6VeW3gQZE5a/aahP1XzgKU1tTdjFN0X4vOxbi83g/aTdqZwzpXeg/2vYwzuc+xv3mw6j
	 v+uar1d9wP6D+uXU/TIDr9Ca6u9SnRsPDdvsOZA/0tUHJFy2exSyx6pUaL9AT5AvTcvaD
	 oONKqDl9knz6GI7VZ9oXzfikkYrXwz/rjRaV+EpQABH4PYf21uiaeMiu52Lboj39ccXNs
	 Yg9h67MeHE0Dgjk6CEejBGv7WuhFtynexLty3IPiNju5lrkAm1QT+upzZnv761g3oOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zQBOgoKG;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BAE606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BAE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zQBOgoKG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E9CA04E4185B;
	Thu,  3 Dec 2026 09:11:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B6FEE604ED;
	Thu,  3 Dec 2026 09:11:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AC21511EA1E4B;
	Thu, 03 Dec 2026 10:11:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796289085; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=yMwhzUECJJ0aYKpplhT0NhIQHmRKal17cw5g09gEiEc=;
	b=zQBOgoKGLXUP37zd74iJCjnlV2g/iLRUvxkTmvdQP7vS05gs0hF39Jg3XNZ+3cahgbI/RY
	eOnYIxmHZ6Sy71baZPryfDlZcsXaP/z9h99VYGaIM1ozwzJRrv/kBndIiAfqn6AtdjYtdh
	8Msfl34hKcHk1wyK+GkE3Vmg00b0Cck6H/LryDnNXhhDYTq22GKZ77gZu8L5mHsRPxsFRf
	FBDr6B6qrrsqu9PpyJLKEDBpnVxmiUkJRAsoy+2fJ/VWLIaoT/VSrRaAPEDyNyjdizfpxA
	yhMqbmPscrjfl6KhVQpgMGKWHOTAbHgK7CA7q7d4N4morqT8sbVNgmfmoRkK3Q==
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
Subject: [PATCH v6 2/4] spi: cadence-xspi: Add irq-less support
Date: Thu,  3 Dec 2026 10:11:10 +0100
Message-ID: <20261203091112.9449-3-paul.cercueil@bootlin.com>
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

Make the interrupt line optional. If not provided, the driver will
instead resort to polling registers.

This can be useful in itself, but will be used later to support write on
kernel panic.

Note that in irq-less mode we use cdns_xspi_is_{sdma,stig}_ready() to
wait for the commands to complete. The old timeout value was way too low
to cover large transfers, so it was increased to 100 ms.

Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v6: No change

v5:
- Use forward declarations for cdns_xspi_is_{sdma,stig}_ready()
  instead of moving them.
- Increase MRVL_XSPI_POLL_TIMEOUT_US timeout value

v3-v4: No change

v2: Make sure we only enable interrupts if not using polling mode
---
 drivers/spi/spi-cadence-xspi.c | 49 +++++++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 16 deletions(-)

diff --git a/drivers/spi/spi-cadence-xspi.c b/drivers/spi/spi-cadence-xspi.c
index d041f90321f6..1738a5983f05 100644
--- a/drivers/spi/spi-cadence-xspi.c
+++ b/drivers/spi/spi-cadence-xspi.c
@@ -277,7 +277,7 @@
 #define MRVL_XFER_QWORD_BYTECOUNT	 8
 #define MRVL_XFER_MAX_LEN (MRVL_XFER_QWORD_COUNT * MRVL_XFER_QWORD_BYTECOUNT)
 
-#define MRVL_XSPI_POLL_TIMEOUT_US	1000
+#define MRVL_XSPI_POLL_TIMEOUT_US	100000
 #define MRVL_XSPI_POLL_DELAY_US		10
 
 /* Macros for calculating data bits in generic command
@@ -365,6 +365,9 @@ struct cdns_xspi_dev {
 	int current_xfer_qword;
 };
 
+static bool cdns_xspi_is_stig_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep);
+static bool cdns_xspi_is_sdma_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep);
+
 static void cdns_xspi_dma_cleanup(void *data)
 {
 	struct cdns_xspi_dev *cdns_xspi = data;
@@ -687,7 +690,8 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 
 	reinit_completion(&cdns_xspi->cmd_complete);
 	reinit_completion(&cdns_xspi->sdma_complete);
-	cdns_xspi->set_interrupts_handler(cdns_xspi, true);
+	if (cdns_xspi->irq >= 0)
+		cdns_xspi->set_interrupts_handler(cdns_xspi, true);
 	cdns_xspi->sdma_error = false;
 
 	memset(cmd_regs, 0, sizeof(cmd_regs));
@@ -716,20 +720,29 @@ static int cdns_xspi_send_stig_command(struct cdns_xspi_dev *cdns_xspi,
 
 		cdns_xspi_trigger_command(cdns_xspi, cmd_regs);
 
-		wait_for_completion(&cdns_xspi->sdma_complete);
-		if (cdns_xspi->sdma_error) {
-			cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+		if (cdns_xspi->irq >= 0) {
+			wait_for_completion(&cdns_xspi->sdma_complete);
+			if (cdns_xspi->sdma_error) {
+				cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+				return -EIO;
+			}
+		} else if (!cdns_xspi_is_sdma_ready(cdns_xspi, true)) {
 			return -EIO;
 		}
 		ret = cdns_xspi->sdma_handler(cdns_xspi);
 		if (ret || cdns_xspi->sdma_error) {
-			cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+			if (cdns_xspi->irq >= 0)
+				cdns_xspi->set_interrupts_handler(cdns_xspi, false);
 			return ret ?: -EIO;
 		}
 	}
 
-	wait_for_completion(&cdns_xspi->cmd_complete);
-	cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+	if (cdns_xspi->irq >= 0) {
+		wait_for_completion(&cdns_xspi->cmd_complete);
+		cdns_xspi->set_interrupts_handler(cdns_xspi, false);
+	} else if (!cdns_xspi_is_stig_ready(cdns_xspi, true)) {
+		return -EIO;
+	}
 
 	cmd_status = cdns_xspi_check_command_status(cdns_xspi);
 	if (cmd_status)
@@ -1216,6 +1229,7 @@ static int cdns_xspi_prepare_transfer(int cs, int dir, int len, u32 *cmd_regs)
 
 	return 0;
 }
+#endif /* CONFIG_64BIT */
 
 static bool cdns_xspi_is_stig_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 {
@@ -1254,6 +1268,7 @@ static bool cdns_xspi_is_sdma_ready(struct cdns_xspi_dev *cdns_xspi, bool sleep)
 	return true;
 }
 
+#ifdef CONFIG_64BIT
 static int cdns_xspi_transfer_one_message_b0(struct spi_controller *controller,
 					   struct spi_message *m)
 {
@@ -1506,15 +1521,17 @@ static int cdns_xspi_probe(struct platform_device *pdev)
 	}
 #endif
 
-	cdns_xspi->irq = platform_get_irq(pdev, 0);
-	if (cdns_xspi->irq < 0)
-		return -ENXIO;
+	cdns_xspi->irq = platform_get_irq_optional(pdev, 0);
+	if (cdns_xspi->irq < 0 && cdns_xspi->irq != -ENXIO)
+		return cdns_xspi->irq;
 
-	ret = devm_request_irq(dev, cdns_xspi->irq, cdns_xspi_irq_handler,
-			       IRQF_SHARED, pdev->name, cdns_xspi);
-	if (ret) {
-		dev_err(dev, "Failed to request IRQ: %d\n", cdns_xspi->irq);
-		return ret;
+	if (cdns_xspi->irq >= 0) {
+		ret = devm_request_irq(dev, cdns_xspi->irq, cdns_xspi_irq_handler,
+				       IRQF_SHARED, pdev->name, cdns_xspi);
+		if (ret) {
+			dev_err(dev, "Failed to request IRQ: %d\n", cdns_xspi->irq);
+			return ret;
+		}
 	}
 
 #ifdef CONFIG_64BIT
-- 
2.47.3

