Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287917;
	b=p0O9dlf93E/uU8/5ValEj4kS5eAzIZUaFm0hzhnn3WISKu4EsO4J+koCs9WooFW0jRGk
	 S9K9PIizqfeW9T9iznTFbZdlaWsXY52YeERhps+0HFmxzRxcKAJ/W70lk5CJ4MjzGdL21
	 W8m5iXbJ+JevBtwnsq3spLSz5qI1N7ylhcoa6OCZgjapz09FxjPcTG8ZP9ghPd+kUi+8K
	 y79lSgtKiMyQifzQdQQ5DzLbIziQZ1fqYHectAAI3g4rLWaCv414SqytOyj/uqQw6bf46
	 IfALcniWCDmGd9JD5yH6j8qs/NBX89P6zyGhW+KHhIAzfI2tITuBiYSF3zYh9fH2YvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=V3YlNhhuf2Yco7e2pUD4j0ggYxqqI3uL3tBoX+88A5k=;
	b=dR4+UOwkb8BGazYsCP6YtrA8KEWZc31OiGeXe+etANldFjoG+DgYwH8l/Vonx3G2FILo
	 1NzGNNHMnv/TrBjQgcOtSluefDM7nF8P9/Vpvax8hxjd/QW3baGcAAvZXB3Bqh9LUqYtx
	 TPchzEFzE9FNdtyj7ZXrb4AggG6xJum8KEsKB/bB8HjTxYvmvBu+jupzeNPZsI0k8tfEU
	 1HwkHpE1EwZ7ccRpwCSW6SY4+AAo82CaYoF+wx4KtR6r6vrK12BNp2TQqw/s/AcXQvbSq
	 T6BExVQdIUwlLfDUFkOigQMe1cBp9fJ875FJQRXxNdueXAOISgDdkWQOWc8UWu1ts+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=P5CvFfXB;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CA7606A68E
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8CA7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=P5CvFfXB
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so132604695e9.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287915; x=1796892715; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V3YlNhhuf2Yco7e2pUD4j0ggYxqqI3uL3tBoX+88A5k=;
        b=P5CvFfXBDgLiray/tmezYzLSn3VqA6PsdVRhm1hHBBaGCwiwJzBfAlX35ABZmK3kc7
         mSG5hDZceaWe0QiYIHLZxWdp9d4ceSdxAguQS43i6iGTHmiYMOzU/rBD6ouduPbep6gC
         GCJxwKBSHD4S4nlkp1u20SbXX+EEQN39BnbpI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287915; x=1796892715;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3YlNhhuf2Yco7e2pUD4j0ggYxqqI3uL3tBoX+88A5k=;
        b=owXZ8l8do8do3gMgjhWM0Jtqp6JuYjH/GJwnwIQVR7AyngEpyO9hp/HS4i63/7QYFk
         Nrt3BpmrHvyTf/0HOJ32o1opiuPyH4E7gQhn50ZpTP8xWMJxsO56MLhef61TPeOeavCO
         zqwf3DzTcXOLwSP/0/Ng1XoFKeevZfH5C9Klcv3+YoxXIXbupqQRT3ofIQLQfmzTFC23
         6cf2gzVAtXUHUv4JJ1S/XfCQytiB7yBWl29LgPXTkc0kqNMF/2wrnS3seYmLwnepGheJ
         NivkFaMAweHiRlhs2Z35mrJGk6XDEqBbRPDY83JsbXNdgdOVo5GdZs+QzaW+yVlNwxsg
         LmiA==
X-Forwarded-Encrypted: i=1; AL+hErGJTMNPoLUqoMQl9kBfnp13/7XgZDS7U/J5SBpxjmLWaH9/x1kUNNMknDxFRS8RJom2KU72HmweO2ta@vger.kernel.org
X-Gm-Message-State: APuU4Z/Iqo3pt1C+e7BOz4UuSn/PXxEPH1CSfYSCv/SfPw97/akVGo2G
	8BD0mz8IIoMmxLwpAE2V9UsfDwXxaP/jNKKWoZ2NfddRVpOerlWNWhLPDybD/6lRzaw=
X-Gm-Gg: AZFdTZemrveRag9bE96XNegmpOk9xeA2OEUgJPY0mfvkOYUW049Zln3rCGWqtZZg9HB
	hPvCoZBUmIol60zS4f2igw/CWtAfrX3Uslve9ilpurMvGGsDF+NUmfzkriwIXQFslU4Lciqecem
	pMfeNkhqaB6GOkw3qprPFv0zs2BzImA2hfdx/qtYCK2b0zmhWr7zzR4GwQcpdNNgLd9aa1SIoSA
	KltVWFyRLtkMVhVuUSzNCCO+c0zbjeTit0FwvZ1E0Y2+P7e5lZ22Gg1qMjxZOIS/q0cCQMgSXEI
	josBbYdFE4Cy6l5cEhSy3P82jAv4/9Kb5HjQ/ini5eLAAhNHGE/LUcHozAaocTvKvfmXcTRa5nh
	lZklz39D0BBBw5jBZxM19Mx/qoZWTbxsep+sI2TVtCdnXmxdhrj/9kZlj8fvEJrlA0LsLb+q8Ow
	19bhuBhlLZZ5bjrr71gGc/qY8kKHFnEL9gkkdWXVT3VyrZ/r453nbSOrRnksc93ff4jrZoAH+5C
	R+0z+hpkfap3UfFA0ZernJDUP8KbaFAWwiVWZZJsu+q7Cu2Hzz3UWY0BwlPxkqpaO0s2w29vlmN
	QXkkaNhEKA5CMJLW1fuH/fox8L3eiiN9cHMrUgphg3BLajCtEU0EqZP9iZ9QIu10NEIxDSEJz5m
	ghgu3cLuetQ==
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr868419535e9.34.1796287915412;
        Thu, 03 Dec 2026 00:51:55 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm62479815e9.5.2026.12.03.00.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:54 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:31 +0100
Subject: [PATCH v3 4/5] ASoC: pcm179x: Add compatible string for pcm1796
 and spi_ids entry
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
Message-Id: <20261203-work-v3-4-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

The PCM1796 is fully compatible with the PCM1792A.

Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 sound/soc/codecs/pcm179x-i2c.c | 1 +
 sound/soc/codecs/pcm179x-spi.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/sound/soc/codecs/pcm179x-i2c.c b/sound/soc/codecs/pcm179x-i2c.c
index 5337bcc7c62c..e81e20fadadf 100644
--- a/sound/soc/codecs/pcm179x-i2c.c
+++ b/sound/soc/codecs/pcm179x-i2c.c
@@ -32,6 +32,7 @@ static int pcm179x_i2c_probe(struct i2c_client *client)
 #ifdef CONFIG_OF
 static const struct of_device_id pcm179x_of_match[] = {
 	{ .compatible = "ti,pcm1792a", },
+	{ .compatible = "ti,pcm1796", },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm179x_of_match);
diff --git a/sound/soc/codecs/pcm179x-spi.c b/sound/soc/codecs/pcm179x-spi.c
index 192fee90c971..4b873f2986c7 100644
--- a/sound/soc/codecs/pcm179x-spi.c
+++ b/sound/soc/codecs/pcm179x-spi.c
@@ -31,12 +31,14 @@ static int pcm179x_spi_probe(struct spi_device *spi)
 
 static const struct of_device_id pcm179x_of_match[] __maybe_unused = {
 	{ .compatible = "ti,pcm1792a", },
+	{ .compatible = "ti,pcm1796" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm179x_of_match);
 
 static const struct spi_device_id pcm179x_spi_ids[] = {
 	{ "pcm1792a", 0 },
+	{ "pcm1796", 0 },
 	{ "pcm179x", 0 },
 	{ },
 };

-- 
2.56.1

