Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649004;
	b=LHcMh4f0OtbjvWkkkG0klzUwj8P4pylVitmS1UBIhpgAQkqEzph3MmV57Yeaf8hWNQUx
	 riYJDSml3SRqF18l12xyN70NmoSGBWbNxF0cQ8viaz9PGpq8nmRWAId5uDvIxL8+x0wsP
	 2yKdFTGMNn+UzAaqcUFUSvIZs+INj0TQbwcTbPrvve5UjhGpQS+z+Q5IyIhvBDr5hwe/2
	 xISWkjsnAZnTYOYkTQ+jKnnq2bkJSWDj/eiO21QAwVMPOmr8Bt3w0EVIe3jvLRCnOjVOQ
	 CTIqbKw+jUwe3kUO2t+mJ7OGoEsl1j2EZKK5AYW4zltIJPI02JHL/EhoARwvt+AWMug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649004;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=NYhc4WGyrbgQwibsQSBULsPGJkkzsKOayP92OJMpvVQ=;
	b=zWG4B/NkG8II0nY+xVX6bz3T6CPqYeQt4ejMn5smw1W/7EssHR63JZJFzN7ffO9wxuQ5
	 AxuZ3zMDUCrkXgsHgY2CUfqHkzD7jAiqU8xuQoi8MwS0XF3EyszSjh2g8LW8rKeTRx7pw
	 ZbQI3bL7+FLW9D0YB7Qnmyfln81ZrD9b00zEfH6BMX6SZHnaojjbfGZXG4xic2d9hUVZM
	 JyDWGbx+npT8gvaaLyNwErUQxFingt3it68SuMMN7fnEPJ/jlQQSYjxVcPz+BDyTVdg1E
	 hnNhkTwnsHa2AkgI/F3BlAFFw/6zFk3SlpWkn63dzPF/3CkTmVO5odAU1fV9q9VlQUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yy4iEvm2;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65EF606A6AA
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65EF606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yy4iEvm2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 8CEFF1A19BB;
	Mon,  7 Dec 2026 13:10:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 61076602E2;
	Mon,  7 Dec 2026 13:10:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0FDB511EA15C5;
	Mon, 07 Dec 2026 14:09:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796649001; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NYhc4WGyrbgQwibsQSBULsPGJkkzsKOayP92OJMpvVQ=;
	b=yy4iEvm27kEWRHZOyMs/I/7RZOJWvap1Uo1buWhlkxOus7MMEoZQ9ujDP4yx0ktgQuhygE
	KKensSxVCKii+tZXnNMX9y/cwgHyJFBNPi6/rutovghyp3Z4hXtydrSSMWEKimGCbh0Y8A
	FGOlbPzT1Fj1Nqv0WDoPZawatcKTuVIHLfyX9I7PQrDFgBchoumbaQjpa44Mkej88KijdN
	AbMfCMztTUqLMjMqLjqfES2OWsrghVaK4nc1+QNtQySjrhc2JvAbfH95p39BDBAxzfKrV3
	0pUCWD+tMdoTrzluTFMKhaixOmFe9wIZYFNlSHgDXU4hQBeExvvXRqjcxeCo+w==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Mon, 07 Dec 2026 14:08:50 +0100
Subject: [PATCH net-next v2 8/8] net: pse-pd: tps23881: Add support for Vdd
 and Vpwr power supply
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-feat_tps23861-v2-8-56cd36af4767@bootlin.com>
References: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
In-Reply-To: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: roman@damex.org, maxime.chevallier@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com, 
 devicetree@vger.kernel.org, 
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

Add support for the Vdd and the Vpwr power supply, and enable them at
probe time.

Move the required initialization sleep time out of reset, now that probe
can power up the chip itself.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---

Change in v2:
- Move the msleep out of reset.
---
 drivers/net/pse-pd/tps23881.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 8348545dc7ad0..be65bdf7b5467 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -1442,6 +1442,7 @@ static int tps23881_setup_irq(struct tps23881_priv *priv, int irq)
 
 static int tps23881_i2c_probe(struct i2c_client *client)
 {
+	static const char * const regulators[] = { "vdd", "vpwr" };
 	struct device *dev = &client->dev;
 	const struct tps23881_info *info;
 	struct tps23881_priv *priv;
@@ -1462,6 +1463,12 @@ static int tps23881_i2c_probe(struct i2c_client *client)
 	if (!priv)
 		return -ENOMEM;
 
+	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulators),
+					     regulators);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to enable regulators\n");
+
 	reset = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(reset))
 		return dev_err_probe(&client->dev, PTR_ERR(reset), "Failed to get reset GPIO\n");
@@ -1470,17 +1477,17 @@ static int tps23881_i2c_probe(struct i2c_client *client)
 		/* TPS23880 datasheet (Rev G) indicates minimum reset pulse is 5us */
 		usleep_range(5, 10);
 		gpiod_set_value_cansleep(reset, 0); /* De-assert reset */
-
-		/* TPS23880 datasheet indicates the minimum time after power on reset
-		 * should be 20ms, but the document describing how to load SRAM ("How
-		 * to Load TPS2388x SRAM and Parity Code over I2C" (Rev E))
-		 * indicates we should delay that programming by at least 50ms. So
-		 * we'll wait the entire 50ms here to ensure we're safe to go to the
-		 * SRAM loading procedure.
-		 */
-		msleep(50);
 	}
 
+	/* TPS23880 datasheet indicates the minimum time after power on reset
+	 * should be 20ms, but the document describing how to load SRAM ("How
+	 * to Load TPS2388x SRAM and Parity Code over I2C" (Rev E))
+	 * indicates we should delay that programming by at least 50ms. So
+	 * we'll wait the entire 50ms here to ensure we're safe to go to the
+	 * SRAM loading procedure.
+	 */
+	msleep(50);
+
 	ret = i2c_smbus_read_byte_data(client, TPS23881_REG_DEVID);
 	if (ret < 0)
 		return ret;

-- 
2.43.0

