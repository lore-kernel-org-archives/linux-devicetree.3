Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810873;
	b=E2CxrhgZgxlZ6M+Vj7TIL6HJFE7IURVAIXoLT+hEorDsOF3hqk2RPQVQJjSxozqYGCqH
	 hrTCnj5ooxtM6TH65tBqK2q4KpsjarmN5kCDAQkdCs8po43IswDfsg6twYhblK0YS+he2
	 mI3OTyuqISlb0tCE7g+MZDx3dPTbe9TVC5UeBCcvw+TFeK3jwAIWF1ZA+V4Y0DjYNNTWl
	 Akl44LFA6hmicyOl1zOLywPgeLRBKkeWgo0SITu8QYSl1E3nARw8n++RqVg/SrpakTY++
	 eWYZM4p3DBhGkghChu7WRNBROmlyGCqxlAo/UMvcP8prXmN9X2r8Jgu0mBIyS36a1Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ksVJAS5KBPgmW3MQTae+AWHioa+SruFqgxKIR0tRbD8=;
	b=q4BPkdLbVBKFmrnvLhLcxjSIQZbEp/MKEXDtseda72qvokRdr2YUkgHmL1VOZIhk/LM6
	 fd+LnH96LFXgTFLxpjv2sbS3OWUSpW4yKzN075WHjbY5mjWLkb82nydnpVyHLCwEO0utE
	 zL2fFMZ8q/Qncrn6HzcfxR4PATUeIZ5sUfzsLRh3/CaWZAFxE9qesuLAwZXLydTmvVpEM
	 RMGnxVt41yw0gGECVbXXQz0ak6L8n/s2ZHxjB0eyS9soLplO8ck9jiDLZhZpfZZOU/H1W
	 0z2bMkXHb/pPE2hnvxT5MrF7Z26lMV4+O0fzLbUsrWfcBubQlOdyvnyjyq2Xn+p7J0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gwAfdoI/";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EF1606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 13:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60EF1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwAfdoI/
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1e1a25c75d3so2218824c88.1
        for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 05:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810872; x=1799415672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ksVJAS5KBPgmW3MQTae+AWHioa+SruFqgxKIR0tRbD8=;
        b=gwAfdoI/Tuk469Fh2L21nj+anfTimV4CF/lUs1twQnSqCd/oyX0vUw1HjHyGaxmXLE
         l8NJqAa2isDH21EE2K0Z8l+TtreP8Cbp101QMPFe/VfwrtRQHP28cPesjfilmh68jeTB
         AcbcWzJmHqXlO512i/wCkO/OCBmgVx9FhfFKi9C+oeY3XGGnS+uRcegO/14jI/rFDaHE
         oBrbtS0lzkjOAuwJ1EhyktVFDARCbNgHa/6XW0ClEzbBguV/+Iz1lgT2TGI+yDollDPg
         Uf0uvQTmoaL5I4Vf+thRrfUCYSQFCDUAojMIKTwxYgoJZAiDDdbFqwyYwUhvIfN6EvJJ
         4myw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810872; x=1799415672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ksVJAS5KBPgmW3MQTae+AWHioa+SruFqgxKIR0tRbD8=;
        b=OnhU/Tynf+/Y+5GI1ugOTQkL3DKuvd04PrMceDtn0ydN3FlqwIgpPnVPhTicUoVW2l
         YFv8NQPtF20D9IH9cK1AhSDW0sDvkgP74XHccx7G7lgM/ted2+0UpiiYNj3MruQBFpgY
         GpWr4CbBm2vaAh1NUvPnevlz9CZe1Y3/8PqliyrFaVItrjiIF3neJidts023PhlVBAIA
         /IxIfM3ojx3IC2Yr9l89N6+oN/b9CCTmrMEsR9wmaP6wMQlKG52rmH55oy86nU62CSKq
         5T6LN76vX7nvmLDpwCMMCBhTRFwSihtwxSNIw3q+mdm13p2cnI3pKk8YlW1FdBiiZF2j
         4aMA==
X-Forwarded-Encrypted: i=1; AL+hErGaODqPJmxtakEiQTGQnZMl/b1tDnYDDEVJOASjKVTYLnCltiUlCbnyqSkUosCyBzTEz+e90OQuNKRC@vger.kernel.org
X-Gm-Message-State: AB4q+uEG2Qk5XCSjUKVVS8bkk03Mcf6JLe5HxPnKeSvmSVv48hVvu3ai
	PxNU9ZyTBkxqBoTBjvR4S80HpID1I3QyzUqo/gnQvEKHX3+bRpVaNBE2
X-Gm-Gg: AZFdTZcUbyJtfcpJX5vkrNLVidaOHvxQBzeJQ3+Q+P6KfurjWWi54IuZzKd4ji6O6v+
	IM2tSNZgp+7feDY23p2TyHYiLYfOXthqdYNkY6aOwTI+O6Xyw/mQGKKFiXTGwrrF1ukYA4HsFlk
	6zvZUsL1rHvy1ae4t/58LQWJKQlzTYfHN2/vMJnSo4tpuK8cM48Oq7W3lsGXZW4OWtxjcsq8Z3X
	W3RUmP/K4bPnrGZe8ZI5xzmyAMs1oR44obBTFzFXvYnAdIQF/IwYMFjl+upJlUUH+WLc5+G50WB
	Qx255JJ6VBlVy7UdGCv2fNR9DudgHVqziIpGvtUGgtgXxMMyzdMXKHXTsSBNct4euxKYrCXP+bO
	BHGxE9YcMTBu9bNjmJlT5fG+wSQHy6exTypj3xITz+55UpLRsMcdAaBbRHC++kVDDf7pDsqTLZV
	saLbRklePFBkKl7pSl6BVoJc2dyPOB4W8Avn5muXv7/YAgDn8yu65xlQqYW3dUzamf8QwzLPZ++
	HyfYazxTSMiP4hmFd4JhKmbKHAZ3XtMVMQ85Z96zj8S/wQtH/A6EA408jN6dpH7NsPee+3s5F8N
	CWK8Z0Uhj9YKC+iIGm7SkNxFFcqdVWsSGfnZQTzV6g1ZA7s+3gBdE2KmmK6FSqdYX/giqlcTrCw
	m+w6f7jzsNMGUb9lHBsj8EpEqQuRg6ttT9faM5iogRhRTpKvcThyj6PvZcDuNb9qH8u7qk/GjQ0
	DWkKGngs5j
X-Received: by 2002:a05:7023:a5c:10b0:1b3:ac53:da84 with SMTP id a92af1059eb24-1c9b90fc70dmr31235290c88.32.1798810872480;
        Fri, 01 Jan 2027 05:41:12 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm121986684c88.0.2027.01.01.05.41.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 05:41:12 -0800 (PST)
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
Subject: [PATCH 2/5] ASoC: max98927: add the chip type to the match data
Date: Fri,  1 Jan 2027 10:40:45 -0300
Message-ID: <20270101134048.59477-3-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101134048.59477-1-mest2011mest@gmail.com>
References: <20270101134048.59477-1-mest2011mest@gmail.com>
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

