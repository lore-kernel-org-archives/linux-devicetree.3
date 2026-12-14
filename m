Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267974;
	b=4Xw7cuo05Ik/6DYwnBUjZ1AwWCsFTM6a6MbhSHRPH9+n8d3Ihns5yTMeE+qgQmpvZFdF
	 xnvnUCrpLr5ok+C4A1dWVrBBIfFfNnh0ysjgT9vZuONWVbzisQVdILHycwnZzq1qK+tDZ
	 ctrbNjdV4VGHgWXU68/qLqbwUHLGTFFrW6HVOGMtvfiskitIxBB45PXhoE8tRfQEwhkU1
	 rjQtbijYbiIVBNa2WJMKOIj9ruq4ABpC4B6EmmgRAG2YAegJxPhfwxC2VQbecKgrkNn3m
	 YQQKtjNv0/VOE1MeV6xw22pLT0OV988njZE79v6ptilprUvVJfcNFNqBg5E09KEztfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F9/OCZzBCoD0fP/FBeStexKgs59n9QniBv6HvTOZ6SE=;
	b=vRtxidftT8EuEWMKzIYeoOtNVgepHdP3igSQkXdt//Bk6Rsz1hjiDwG6dWw0kQoWIodm
	 /s1khlnCd4OHiFa0MTWCwJLMlGiSttezlj7DRJHXMKuINFSBklPZ9aXTUheVEja9yW7Jm
	 RzTc93KoYv/SzbevoQJAR8VHpQbH9NMwV+/t+pT+dy84X1n5sGRujvGmaEiuzz17uHigH
	 atfOgoXxpA8y9LA3Sl5Bz+WK6M3ycR3KwsJnvpF0O2W1DW8iIQV7nm3eTa/azvb3m6db5
	 RVe7BVpDZ3SM+OphojMcdBr6tPKiwzH3zGzsUMDJBG4NnmPvXKwH4j+lJovwfX7jsGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mk6tJTVp;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294AB606A33F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294AB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mk6tJTVp
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2795459f8f.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267972; x=1797872772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F9/OCZzBCoD0fP/FBeStexKgs59n9QniBv6HvTOZ6SE=;
        b=Mk6tJTVprCtY3SkH6qBoKQC7X5+NwpAC4BByKRtj6V9PPtmEaM4y05RZhG9pG6H46e
         Wb70dgwbkDi0AiGLHqSTss9pkobfXOY7/5m1j9TqUv78Pvvnhc/15lH1Sg/oCNeRnQQ9
         wA7TW/R6XdUgA30HjrC1XzzWpdCF0JPubXTh715ikCdbYl4G0PhAUuzbGgtiYmZ+3hsI
         R8llYMvcbe9ycl8sv7wi85psfH77LX67CRr0/y/mYqSa7UCLGqwYNq7DMsLsM7vS8tg2
         Kf6ASd34vdXInYFHg0G2xVVYwMNK0Z+5MgeFLsMnMNmMc9YfFY6NPoB2ohLb/S8capSa
         zq+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267972; x=1797872772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F9/OCZzBCoD0fP/FBeStexKgs59n9QniBv6HvTOZ6SE=;
        b=tU0Inwm3wBkkiekcYteFnOTaP3ZZ9iNYXaqa22mrc2g8XAzfECsxKmsA8HET4PXbrz
         b6HkAQMY90J27XnPkqJyJXHPNMVlRufWPiN331X68VW06KtRZxJRKOEA1ywOPDsnQsPO
         emUuX2nAr7gGhpY9lX0JFmSxYop3UqWxHme70pmhYth9SRlE1yiR/Z+keJNDrqrH/4e0
         uNOH9PZE4YhCeZIGgdK4vDeFSbyIf9NGTorQXMOdlZik0d1bQ4E/EWIdgbpNaV1gD8Vj
         Mh9e6c+hWoywneaNwncDpS1MeiEoJRkmHERUZRZjd/7/7dmggR3G6cSeUtsoC77kHzG/
         3QVw==
X-Forwarded-Encrypted: i=1; AL+hErHR0VlpTexp97WEPNwNJ78Q9RVXuVGXoBfMRblaGwAFGMgHuSF2qCb6SX1vZbtpD8RhlHzFlTwAU7kf@vger.kernel.org
X-Gm-Message-State: AB4q+uF+l0wWV4dJmNcRYqvD0Is7WIy/uyeFUkoQoA1d2oIlQvdP8hiE
	aHi4pbfF5YcbdWr4AjG7nVrSAqpsovCw4zRcXo1achWL9Nwz9OfYbHI=
X-Gm-Gg: AZFdTZezzNgr6aaPkUnn15A/8OsS+7IlPrBi/KhGsJEwIEwXDLyzWXchxSwvO08TqCv
	Fz3aNA2V22b28GB6vuZivHLTcsrUZIEWFjShKP0Ll6cBcf0xS2xzZRQNFALt+bfe88Nk4ZRLmav
	3VmeJGn5QYAMO70N4AnRUACn9rTx1HH/YvU3irQNEVdMTVMCUgle4tCLNcloH8cYS2VXmCxZ9WY
	iGSvFuOzHq9ePsmy5wBPz27aIhLANTv49dew4593WVX5NSp//3Edi0ACIBZByDACiIxVyBI4RJD
	4z07f9xIamEqPfMPSwOjq4a+G8xyoP6LSAlpVlnzzPxYucmd7iMChuOIopMH/Daru2antpxy7LU
	doiljHahrjO/Wa3QoMAThXONMdFh2+ctWjuiFGzrQvbbsp996hbJAOMqXgAf7Xvucm3c84utROH
	nL1dh0uCUIMun30U3zL4wxOSf7vjg66+SYMbJS0b7AP2nQQyAKwz129N4keguP/yW6dr2jtcy8p
	MdFPBibqeztfpponyeN1YZY5PKc0TS1BAL5Z9r9v3JN5RCfVu6O6B7ZlF3VCKwkPIGg/CXpjddu
	RHn3NoKs2lchqKWwBk7MUdF94S1zgR+SifqBy3yhNwqSvc6U0mBxOgAqCBOJozd8igoY/bbA
X-Received: by 2002:a05:6000:2004:b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4e558ee1f18mr12193472f8f.42.1797267972471;
        Mon, 14 Dec 2026 09:06:12 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:12 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 1/5] gpio: fxl6408: Fix reserved register access and disable burst transfers
Date: Mon, 14 Dec 2026 18:05:59 +0100
Message-ID: <20261214170603.121255-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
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

All valid registers on the FXL6408 are at odd addresses (0x01..0x13),
while all even addresses (0x02..0x12) are marked Reserved in the
datasheet. In addition, the FXL6408 datasheet explicitly states that I2C
burst read and write modes are not supported.

Currently rd_range and wr_range specify { FXL6408_REG_IO_DIR,
FXL6408_REG_OUTPUT } (0x03..0x05), exposing the reserved register 0x04
and causing REGCACHE_MAPLE to group 0x03..0x05 into a contiguous block
that regcache_sync() attempts to restore with a multi-byte raw I2C write
on resume. Meanwhile, the read/write OUTPUT_HIGH_Z register (0x07) was
omitted from rd_range, and setting num_reg_defaults_raw without
reg_defaults_raw causes regcache_hw_init() to issue raw reads across all
addresses 0x00..0x13 (bypassing rd_table and volatile_table) and to
snapshot pre-existing register values as hardware defaults, which skips
restoring OUTPUT_HIGH_Z on resume if it was already 0 at probe time.

List only valid odd registers in rd_range and wr_range, include
FXL6408_REG_OUTPUT_HIGH_Z in rd_range, enable use_single_read and
use_single_write, and drop num_reg_defaults_raw so the Maple cache is
populated on access (priming FXL6408_REG_OUTPUT during probe) and synced
unconditionally on resume.

Fixes: 03810031c91d ("gpio: fxl6408: add I2C GPIO expander driver")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpio/gpio-fxl6408.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpio-fxl6408.c b/drivers/gpio/gpio-fxl6408.c
index 8a7e70180efd9..c82a5242dcedc 100644
--- a/drivers/gpio/gpio-fxl6408.c
+++ b/drivers/gpio/gpio-fxl6408.c
@@ -45,13 +45,16 @@
 
 static const struct regmap_range rd_range[] = {
 	{ FXL6408_REG_DEVICE_ID, FXL6408_REG_DEVICE_ID },
-	{ FXL6408_REG_IO_DIR, FXL6408_REG_OUTPUT },
+	{ FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
+	{ FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
+	{ FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
 	{ FXL6408_REG_INPUT_STATUS, FXL6408_REG_INPUT_STATUS },
 };
 
 static const struct regmap_range wr_range[] = {
 	{ FXL6408_REG_DEVICE_ID, FXL6408_REG_DEVICE_ID },
-	{ FXL6408_REG_IO_DIR, FXL6408_REG_OUTPUT },
+	{ FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
+	{ FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
 	{ FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
 };
 
@@ -78,6 +81,8 @@ static const struct regmap_access_table volatile_table = {
 static const struct regmap_config regmap = {
 	.reg_bits = 8,
 	.val_bits = 8,
+	.use_single_read = true,
+	.use_single_write = true,
 
 	.max_register = FXL6408_REG_INT_STS,
 	.wr_table = &wr_table,
@@ -85,7 +90,6 @@ static const struct regmap_config regmap = {
 	.volatile_table = &volatile_table,
 
 	.cache_type = REGCACHE_MAPLE,
-	.num_reg_defaults_raw = FXL6408_REG_INT_STS + 1,
 };
 
 static int fxl6408_identify(struct device *dev, struct regmap *regmap)
@@ -104,6 +108,7 @@ static int fxl6408_identify(struct device *dev, struct regmap *regmap)
 static int fxl6408_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
+	unsigned int val;
 	int ret;
 	struct gpio_regmap_config gpio_config = {
 		.parent = dev,
@@ -125,6 +130,11 @@ static int fxl6408_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, gpio_config.regmap);
 
+	/* Populate OUTPUT in regcache in case bootloader configured outputs. */
+	ret = regmap_read(gpio_config.regmap, FXL6408_REG_OUTPUT, &val);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read output register\n");
+
 	/* Disable High-Z of outputs, so that our OUTPUT updates actually take effect. */
 	ret = regmap_write(gpio_config.regmap, FXL6408_REG_OUTPUT_HIGH_Z, 0);
 	if (ret)
-- 
2.50.1

