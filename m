Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889709;
	b=QucXBcxvljiJ0m1L40uKfJ9DWrxGFBO04NTyP8UO+clR6EUVSTcQxqIAvQ68JV/GRyEp
	 ChIxXyPeNzdoNPTi0EbF7HkkPRMzYiL1UNYQfhpB9juH0CDww3HiQVIsVpN5HPAA5kuG5
	 uLAzbrdYAkE79yO7JJ6ooBq3rBZnabNGbQ5kXUAV5LHIJiAGStn3V/+stNq3LaKrmDoZg
	 gI7dYAEFDpgkrkOdDLHLdop5vMCc0WOTO6+xIacgwZ62Ri3tfIvoaqndW4EFAbWrsvBqf
	 cQBw9v47mr/yfggwDR1ZDBNREgp+5k/+MZr7Yb6Up+CQdWnhpHrms/SSCVnTjKM1oBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ksVJAS5KBPgmW3MQTae+AWHioa+SruFqgxKIR0tRbD8=;
	b=xZRgaNdMh9dkqedofq4ZBYLeXyHqGWmSLBvD2KmlIVnyI7KdqQlHwldxQG3VpjGXeqva
	 diYppEwvOxeu9PDdbZ3WmfznBmArZaPHVrALOtFw5a5L8jWvGp5+S8eMt2rRIFMWdM9s4
	 IsRLWehFHw1JaHoRjzWepjDnD3DEDTnTmkQrOopmVxKox+ki/47Of8rfr5YQ2k4WUeojt
	 xykCWkTsseUV0hUXlTON337frnjr3wTwE2U+FeM0LgRMD6WdAo5R4KIpTF3FaC8L0YJmZ
	 usbik80WE8ESnLq/vEzPLbvGL9ltScJ14CittgSI73mvqg4XrUgB7NSgMvxzFgglb+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IYC/49Wv";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC55B606A684
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 11:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC55B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYC/49Wv
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab8092b33so14001049eec.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 03:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798889708; x=1799494508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ksVJAS5KBPgmW3MQTae+AWHioa+SruFqgxKIR0tRbD8=;
        b=IYC/49WvF3YjwW2Ztfa5kLfY7QwXsAm4OeCar/fHHTnFfBbbJaR8d6m9e3BeVzTN6p
         IC+y2AC39ZrWF75RFIYVK8jgIDFDK4lk78Xdy1mfMKjW/Eyroh5e8Pg4A+AWB+FTZfM6
         Cnc+OmUHuExcszl6kwZ3mP4FWuVcAGs3jwJzQ5sUHLUEzr5ekxQHrAZUGxaWRQ3vkfJv
         GdSL2/ibkKr9acUPqv6jbVtR28lTHAKPu5nQ4C9sr+DVx3M9ZTwmlYWCjrc6WuUGhia1
         jmDWpW7nI/8DFQ/IHhv44E6AWsn/tVmsNR2dhJ2QnH9JQRTkyVKUWUsir1z32BN01QjT
         /68w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889708; x=1799494508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ksVJAS5KBPgmW3MQTae+AWHioa+SruFqgxKIR0tRbD8=;
        b=VXI2bAY1TygodGYcucraejxLIokEXihSxA8HHyVKR4QDdXYz0J/Ww8FWnELVjS8Y1V
         sRpgy0YuIdlZoHD+d4hIckzsWH7APAy9J6IbNZwriss0jberIqB+bRDyEUW0H9ChaxwB
         4acsHQcmUUGNHbTCg1snfoWmmc+rDaRAW5rjLzgZSk9o32bne1l8YdgQXcjWhKBtv38G
         pd/ClSEsllbJNc1QJIztCQS7mtBIfzSPFF5freV6ss9sCLmTBG/tIuArKlQPYfWraRsK
         RoHxKuHYT285JZb51f+ohR0S7NqDMjKsw76Jp7IrW9C9UrlVeaHfxVPinsj8A7yMbEUo
         nL6A==
X-Forwarded-Encrypted: i=1; AL+hErHrb1atONgG5x9rntaznwILCx5PnpS7BkuqrrC710fexgIPaGccHX3JGXViGkBj557pwSxsdNwJd6v1@vger.kernel.org
X-Gm-Message-State: AB4q+uH1o0OCKDuAK6FBn4Kzzh7jB0lVadtyT71xy3IGAotu8RuBz+t8
	agS7JJGBg5tnuYKRDcnXh4iwFPLAVuAhYlV0GS1NaNQ2JXaI+SBsF8TR
X-Gm-Gg: AZFdTZdN226g16n4CJTA6QlMHCcbx9GEXvoNHBPfZ4b59uRb/+ZsKnwm2WuIxaVfVVZ
	9d2s7ECttZyo3eCpXV77lElqkEtdzZ2XquNP0FsNq1odnscHntRB8qBP55fx4Hmp8zZZdJObvd4
	dm5VB0Vou5ZnWMAKkI8vxOU7HELbD41HNjQFfrv8NPbHqQPOxNOZ8PrBlGWNuXYKpb07ndkrg9E
	v3J+ZrCjcA6LB4x/MGUeTFiv9l8eYk9I5B2NFSPZZIoER3m/iTAKnDVk7wINsJZScEQYpUjeWtd
	f6xgFVHfGDCJ87FVAU6RnrVX37sCzYnIqME4LuKXHG7j/aXmxOknaq2xPmHBUTu3J5DeJfX9dtT
	AEl9rha7pg+FIDo8zALDpF4GKDI8qmAmR3welXmAjrlANhsrSQPtYhneDNUz5J5AptXMmz0kH+0
	rKzry5mtnH1hXjq2FuzrYV2qHlqSgEMv4A0tj8p8NGlRoH8R81//YhFTxmqPlh92DHILFVU/EDc
	By2ArT+M0Rc3MZpLS1TCEh6dMydZGDya/xvLhfR0pGZ2onTDF2O0QLdMIlyj1LQ1kT3WtKCSbze
	BTqa7EnG+n7ii/4X0Ja2MRLk7wBfdsRqXOaedlnCG6TUcQT7mGtMLiVYrCqpXELq+J01ckhsVFM
	0CHRd6dMrB+4cKcf4LXsG9wER/sieIoCQcEJpC5DTYqaND1YdEftInB+5JGnBGyqk
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr50117063eec.9.1798889708002;
        Sat, 02 Jan 2027 03:35:08 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm87926368eec.20.2027.01.02.03.35.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 03:35:07 -0800 (PST)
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
Subject: [PATCH v2 2/5] ASoC: max98927: add the chip type to the match data
Date: Sat,  2 Jan 2027 08:34:51 -0300
Message-ID: <20270102113454.56170-3-mest2011mest@gmail.com>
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

Put a chip type in the OF, I2C and ACPI match tables and read it with
i2c_get_match_data(), so that the driver can tell variants apart. The
enum starts at 1, so a missing match is not mistaken for a valid type.

No functional change.

Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 11 ++++++++---
 sound/soc/codecs/max98927.h |  5 +++++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index 5a753500c..e3a841a43 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -825,6 +825,11 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
 	}
 	i2c_set_clientdata(i2c, max98927);
 
+	max98927->type = (uintptr_t)i2c_get_match_data(i2c);
+	if (!max98927->type)
+		return dev_err_probe(&i2c->dev, -EINVAL,
+				     "Unknown device type\n");
+
 	/* update interleave mode info */
 	if (of_property_read_bool(i2c->dev.of_node, "maxim,interleave-mode")) {
 		max98927->interleave_mode = true;
@@ -889,7 +894,7 @@ static void max98927_i2c_remove(struct i2c_client *i2c)
 }
 
 static const struct i2c_device_id max98927_i2c_id[] = {
-	{ .name = "max98927" },
+	{ .name = "max98927", .driver_data = MAX98927 },
 	{ }
 };
 
@@ -897,7 +902,7 @@ MODULE_DEVICE_TABLE(i2c, max98927_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id max98927_of_match[] = {
-	{ .compatible = "maxim,max98927", },
+	{ .compatible = "maxim,max98927", .data = (void *)MAX98927 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98927_of_match);
@@ -905,7 +910,7 @@ MODULE_DEVICE_TABLE(of, max98927_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98927_acpi_match[] = {
-	{ "MX98927", 0 },
+	{ "MX98927", MAX98927 },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, max98927_acpi_match);
diff --git a/sound/soc/codecs/max98927.h b/sound/soc/codecs/max98927.h
index 2353910f5..ca0f9d9f0 100644
--- a/sound/soc/codecs/max98927.h
+++ b/sound/soc/codecs/max98927.h
@@ -251,8 +251,13 @@
 /* MAX98927_R00FF_GLOBAL_SHDN */
 #define MAX98927_GLOBAL_EN_MASK (0x1 << 0)
 
+enum max98927_type {
+	MAX98927 = 1,
+};
+
 struct max98927_priv {
 	struct regmap *regmap;
+	enum max98927_type type;
 	struct snd_soc_component *component;
 	struct max98927_pdata *pdata;
 	struct gpio_desc *reset_gpio; 
-- 
2.43.0

