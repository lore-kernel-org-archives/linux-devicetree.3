Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889713;
	b=RoAcYxgHPTJe5I6r1Z3odKaeblLJP7wlo3RJZixix1Y0ggaqwauQ5x9a3A+gSbn9qXL/
	 OqhwnQRPm97ED1q36AbAIeYR9tj0qLouXCxB9lzb/is9DO8cTtDQ6eZjHu3jEqlmRpgWf
	 9ESSTGkU2hTVFYt4HmnQ265tkHdElU3ELuX9SbGYx8JqeXiBsOCKnDm3Cjrvw6oRO/Q6R
	 /QIAOQMC3mpvclo4TUTJpPrKfz+34GyQL2fejbrvBdIy69ClQRgqtV9EJ6OECiWNyke1R
	 GiT3XFOvvtiKLleOSdKTJiPfLbPdLhR6uJHFnauo/IW4rT26wU7eXUWajMUWNNPOs+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4moRpiMvZt+zHy5958LaEUJD+egMTKB8cOSPqNPIbX0=;
	b=x3Ju5hPoEU4Gsc6hYHU2LDDx/EOMnnRCIuaA5tz+2QILd7eLIv33Y2Gk+G4gqqqeho13
	 euTeWpRs72RLeTkNVv0sfFXQFSg66/TKUgae8Lu/HQ2AqvvxxleQ4vNCav2PIJQOopINY
	 fJ2XBvEu0REUmw4EgpmLLOLHbkF13YiqNWzg7+bxw4bY9Sh0r53SRY3sSQs45Hhh3G/PL
	 FmaJYl8yBNdAR9eB2+n+XZ4Uj9jdgHcUTkwLbWEoXDf0a60logdCW68EFfB9iNd6WL4xk
	 ZlfBV3AaJ1mxKV9cSkV/d1jW809EcTLODWjPKA/sY1tGuTZe5UjKawZN9SQ8mpKqPAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekIMWzm6;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64332606A684
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 11:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64332606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekIMWzm6
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so21827233eec.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 03:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798889711; x=1799494511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4moRpiMvZt+zHy5958LaEUJD+egMTKB8cOSPqNPIbX0=;
        b=ekIMWzm6gkWmrVzL3S3ya0O8QqBLxqxdSdCJz5Z3hLO8VBo9WXn1YHz5bBecY2Khsw
         5KZZ2SjbTVzfN1oIdf0/UGQBp5mDHUNOo7Pv6l5+1IQ84j339WLhbnW4upKDqRg/BadZ
         pVI2D3wKgGpY83sCa9EcIJpze8Kk3G5CEzr06yIrBrlTlr8uI7r3Hcw9xLqZdCd6LAYQ
         Csxg5j8pTrtkFNLUQ1X+GuvzF3lGggbYr19adivHYbyfInEC1YC8Hg9P6s5AGJ5X9J7R
         VaKm3xn6Ef5Sly5vgDX0n/ZkFPsLcm1VW1YjHSkYyS7XibBa0V+pCS54oUc//axAj478
         TOBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889711; x=1799494511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4moRpiMvZt+zHy5958LaEUJD+egMTKB8cOSPqNPIbX0=;
        b=DY7yv83SYKOWFngc1cf4HKxJGbdREgxegdi+GrlyT+KpZxO0Q7cHeqSu9hkeNWdOfL
         Stxt7fEKq4Pmi6GPiO85NMHJ62BWe/D1jYKmKUmVFYSWP3TPkSMvlEAfkaM5QgwI2K6y
         Lfkl+b+zCnsDKEVUr24gWxDSaFRPJ9YMYppBaopgADADfJom/xBfbBUuzv45w4agJe1r
         UZGPYzoW6LADioYRROv7eTQl1GAeyXTCSaZm6JGlc7ioR6qL+GR37xies6VmB0009Aub
         U5x00HVgO4x3K20v/xu+mxnsn9SOfiEnYdc6IQgbmTiLAzedGzEDuH71oDe94VHWQXrK
         oi0Q==
X-Forwarded-Encrypted: i=1; AL+hErFqb8OTCNi4jupX3xe1bwuf6rsUDsqSSJd2pHjBntGjh3kdYuxNX6OCAl/3b/nqcwvbZtipjoaDtM+H@vger.kernel.org
X-Gm-Message-State: AB4q+uFhLK3Q7KxLpbahXY7aJ+99fGEVSbWsjADEdzsHulwRhLFJ3r5e
	otrC+YeoRFaeKRwX0AA1oX0+5nwCl9iMK+ePajRlmiKuT/sbEoJ+PHhT
X-Gm-Gg: AZFdTZe905Abdb2ELc/M7ZbOVHpsBWChg4F3z9DiVinyz1uJdNtBb5vXMypbAOH890/
	UXaTwZN1Idq57mHoKSy51ihOT8t9GS9or076n7HWpC+GlPZBZe5Duzxs/fyBVmcZcV1dNuTztm6
	eOCI1YUcHH5ROTbBuTfQLCtVnJlWoK8mVWj79mDRESKILfeg51tOLcWfCeZgIdnqQR0mGvAC/AM
	+O5FWNGSoAvv5ufBaiOiLqiSuXfmrlekKlSdhm6kb33tP9hblGwXuKyeH4zumTALsz/dX3uxKOP
	a1kW+CWS0frSWIcAsqGwgsIXIgPDI67fPycvNTgGZ3cvnETQD+XutkxgykzMRIcuTfyIH3bndUz
	B+uZdTspJhEDMfQPet/uxRDDYwRtcgAfyW9ndNUpnHwQv1q3eDe15IAbRsgaqVKNdeR0CeialsU
	vxLjO3W/iSUblSljyRdV+d3YAqiOIvQSd2LWSZdg41pVT/xsvZXwaUQuGlubwDcaJTjDCZ/w/xu
	1Xd/13if3UP279kiFxvJ5ioPbRV/W3U4HdXJtd8t7sUAfAphRUlUSlohu46l5Vbispjxkc+LAq3
	j0n4r4rnwyR7i3rIS2ODVdnvkJKG0v8agsJhmnG1sHi8Y+QrfwCd02cJRMqrm57RrMShgTFigC4
	MKLPBes9cIrGz11cBOR0Gux1CpAUHJKFzORchMfW2iQww4dj94wuaKbiKWLTgpUQ=
X-Received: by 2002:a05:7301:2f85:b0:38a:abc3:9e67 with SMTP id 5a478bee46e88-38b27967bf8mr52113509eec.27.1798889711514;
        Sat, 02 Jan 2027 03:35:11 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm87926368eec.20.2027.01.02.03.35.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 03:35:11 -0800 (PST)
From: Miguel Sobral Teixeira <mest2011mest@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
	Franco Ortiz <franqitto@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	Miguel Sobral Teixeira <mest2011mest@gmail.com>
Subject: [PATCH v2 3/5] ASoC: max98927: add the MAX98937 register layout
Date: Sat,  2 Jan 2027 08:34:52 -0300
Message-ID: <20270102113454.56170-4-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270102113454.56170-1-mest2011mest@gmail.com>
References: <20270102113454.56170-1-mest2011mest@gmail.com>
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

From: Franco Ortiz <franqitto@gmail.com>

The Redmi Note 7 unit this was written on carries a MAX98937
(revision 0x43) at 0x3a on blsp_i2c6 as its speaker amplifier. It has
the MAX98927's register contents at different addresses: three status
word registers are inserted at 0x20, the DRE control register is
gone, and global enable, soft reset and revision moved to 0x0500,
0x0501 and 0x0600.

Add a "maxim,max98937" compatible whose regmap translates the
MAX98927 addresses the driver uses. The address map comes from the
GPL-2.0 max98937 driver in Xiaomi's kernel source for this phone.

Tested on a Redmi Note 7: playback through Primary MI2S. Current and
voltage feedback (speaker protection) is not wired up yet.

Signed-off-by: Franco Ortiz <franqitto@gmail.com>
[Miguel: dropped the Assisted-by tag and the note about the binding,
 which an earlier patch adds; use the chip type from the previous
 patch instead of a bool, add an I2C ID, and give the raw regmap a name
 and a list of readable registers]
Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 123 +++++++++++++++++++++++++++++++++++-
 sound/soc/codecs/max98927.h |   2 +
 2 files changed, 122 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index e3a841a43..52241161a 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -811,6 +811,109 @@ static void max98927_slot_config(struct i2c_client *i2c,
 		max98927->i_l_slot = 1;
 }
 
+/*
+ * MAX98937 is a close relative with the same register contents at different
+ * addresses: three status word registers are inserted at 0x20, the DRE
+ * control register is gone and the global enable, soft reset and revision
+ * registers moved to 0x0500, 0x0501 and 0x0600. The driver keeps using
+ * MAX98927 addresses and they are translated here.
+ */
+#define MAX98937_NO_REG		0xffff
+#define MAX98937_REV_ID_REG	0x0600
+
+static unsigned int max98937_xlate(unsigned int reg)
+{
+	switch (reg) {
+	case 0x0001 ... 0x001f:
+		return reg;
+	case 0x0020 ... 0x0028:
+		return reg + 3;
+	case 0x002b ... 0x002c:
+		return reg + 1;
+	case 0x002e ... 0x0038:
+		return reg;
+	case 0x003a ... 0x004e:
+		return reg - 1;
+	case 0x0051 ... 0x0055:
+		return reg;
+	case 0x005a ... 0x0061:
+		return reg - 4;
+	case 0x0072 ... 0x0081:
+		return reg - 0x14;
+	case 0x0082 ... 0x0087:
+		return reg - 0xf;
+	case MAX98927_R00FF_GLOBAL_SHDN:
+		return 0x0500;
+	case MAX98927_R0100_SOFT_RESET:
+		return 0x0501;
+	case MAX98927_R01FF_REV_ID:
+		return MAX98937_REV_ID_REG;
+	default:
+		return MAX98937_NO_REG;
+	}
+}
+
+static int max98937_reg_read(void *context, unsigned int reg, unsigned int *val)
+{
+	struct max98927_priv *max98927 = context;
+	unsigned int xreg = max98937_xlate(reg);
+
+	if (xreg == MAX98937_NO_REG) {
+		*val = 0;
+		return 0;
+	}
+
+	return regmap_read(max98927->raw_regmap, xreg, val);
+}
+
+static int max98937_reg_write(void *context, unsigned int reg, unsigned int val)
+{
+	struct max98927_priv *max98927 = context;
+	unsigned int xreg = max98937_xlate(reg);
+
+	if (xreg == MAX98937_NO_REG)
+		return 0;
+
+	return regmap_write(max98927->raw_regmap, xreg, val);
+}
+
+/* The MAX98937 addresses that max98937_xlate() returns */
+static bool max98937_raw_readable_register(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case 0x0001 ... 0x001f:
+	case 0x0023 ... 0x004d:
+	case 0x0051 ... 0x006d:
+	case 0x0073 ... 0x0078:
+	case 0x0500 ... 0x0501:
+	case MAX98937_REV_ID_REG:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static const struct regmap_config max98937_raw_regmap = {
+	.name             = "raw",
+	.reg_bits         = 16,
+	.val_bits         = 8,
+	.max_register     = MAX98937_REV_ID_REG,
+	.readable_reg     = max98937_raw_readable_register,
+	.cache_type       = REGCACHE_NONE,
+};
+
+/* No register defaults: the reset values are read from the chip. */
+static const struct regmap_config max98937_regmap = {
+	.reg_bits         = 16,
+	.val_bits         = 8,
+	.max_register     = MAX98927_R01FF_REV_ID,
+	.readable_reg	  = max98927_readable_register,
+	.volatile_reg	  = max98927_volatile_reg,
+	.reg_read	  = max98937_reg_read,
+	.reg_write	  = max98937_reg_write,
+	.cache_type       = REGCACHE_RBTREE,
+};
+
 static int max98927_i2c_probe(struct i2c_client *i2c)
 {
 
@@ -841,8 +944,19 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
 	}
 
 	/* regmap initialization */
-	max98927->regmap
-		= devm_regmap_init_i2c(i2c, &max98927_regmap);
+	if (max98927->type == MAX98937) {
+		max98927->raw_regmap =
+			devm_regmap_init_i2c(i2c, &max98937_raw_regmap);
+		if (IS_ERR(max98927->raw_regmap))
+			return dev_err_probe(&i2c->dev,
+					     PTR_ERR(max98927->raw_regmap),
+					     "Failed to allocate raw regmap\n");
+		max98927->regmap = devm_regmap_init(&i2c->dev, NULL, max98927,
+						    &max98937_regmap);
+	} else {
+		max98927->regmap
+			= devm_regmap_init_i2c(i2c, &max98927_regmap);
+	}
 	if (IS_ERR(max98927->regmap)) {
 		ret = PTR_ERR(max98927->regmap);
 		dev_err(&i2c->dev,
@@ -870,7 +984,8 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
 			"Failed to read: 0x%02X\n", MAX98927_R01FF_REV_ID);
 		return ret;
 	}
-	dev_info(&i2c->dev, "MAX98927 revisionID: 0x%02X\n", reg);
+	dev_info(&i2c->dev, "%s revisionID: 0x%02X\n",
+		 max98927->type == MAX98937 ? "MAX98937" : "MAX98927", reg);
 
 	/* voltage/current slot configuration */
 	max98927_slot_config(i2c, max98927);
@@ -895,6 +1010,7 @@ static void max98927_i2c_remove(struct i2c_client *i2c)
 
 static const struct i2c_device_id max98927_i2c_id[] = {
 	{ .name = "max98927", .driver_data = MAX98927 },
+	{ .name = "max98937", .driver_data = MAX98937 },
 	{ }
 };
 
@@ -903,6 +1019,7 @@ MODULE_DEVICE_TABLE(i2c, max98927_i2c_id);
 #if defined(CONFIG_OF)
 static const struct of_device_id max98927_of_match[] = {
 	{ .compatible = "maxim,max98927", .data = (void *)MAX98927 },
+	{ .compatible = "maxim,max98937", .data = (void *)MAX98937 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98927_of_match);
diff --git a/sound/soc/codecs/max98927.h b/sound/soc/codecs/max98927.h
index ca0f9d9f0..aaf1413df 100644
--- a/sound/soc/codecs/max98927.h
+++ b/sound/soc/codecs/max98927.h
@@ -253,10 +253,12 @@
 
 enum max98927_type {
 	MAX98927 = 1,
+	MAX98937,
 };
 
 struct max98927_priv {
 	struct regmap *regmap;
+	struct regmap *raw_regmap;
 	enum max98927_type type;
 	struct snd_soc_component *component;
 	struct max98927_pdata *pdata;
-- 
2.43.0

