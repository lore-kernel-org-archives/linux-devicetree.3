Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810884;
	b=zAumCcMSQZz/e/LUyzzSYDujBcxNxjMVXkLeiaQW3UKx8muoCfUYCIOr9nF8eghV6L/S
	 jxriMe+loNopB24Nq69UuneLrkANguycvcC4+ODbYP3nM84CbX7643/cp/QKwcWDgV7b3
	 LjqCCydOGyMUFJY/BNu7GyjfnC8cTBg/zYeEo74TuSuSCHYz3TyWXMSPMvV8Of0zzm8kV
	 VpIfXNWwgKp3GPTQE7FNNDyIIgdQBgWD8zQIeFAFBDNE37N6u2gMnWi8PFm1GjndrN/9b
	 X5FLlMPx8//T/RKxwyGODOJp62AgSmEp5hg9DkQAfnMMrbyQ4tVKjout662zeSPbmBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hpLVxRcq7Dcs4hxXdpKrsAQjjbOWwasAL8oszHsaWUI=;
	b=1VIf373QJZUoC4h2cMjyiUZwVVJCxCuwNGONHTII18uOzPMVBbc1f/chiWnsxGeEj/8v
	 pNHDxna7Xqv3qm0kBqHjGt6zLLUjB7psoDhHOFSFbikU0LNQ9z8lXy1gRyRf54G9U5+C4
	 L/ZoT3YA19ugtYhGJBEtIyqLr6pCiNzLvcfTK3vnjSYGGBheGkagHufoi75yjtuWixG4L
	 XBWBtWRzVVQmcv7ygTd2uEwXMLglzOimHKYfZVoiqKx6pcMlzXmbdEFmqP5rowPoqiWv/
	 eXtlgtZFuPm6iCTcsgM8rgZb36NSA3tw2KbI/r29e/QtJ8B3oowFPnjAjkTOxKZOmUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jQGBU/yb";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C94606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 13:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQGBU/yb
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so10519565c88.0
        for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 05:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810883; x=1799415683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hpLVxRcq7Dcs4hxXdpKrsAQjjbOWwasAL8oszHsaWUI=;
        b=jQGBU/yby0/9mETDZ5WT4K12aCdlonrtc+g+MjvbzEjjWZfIcXtbaCxEbXATJ34qHU
         6teHiNwYYIT2Mtp3vBMcFEZoF0Aes7Y7CvNsAyNjzjRrzoCS+0NIy7eE+N1zvx995rA5
         B+z+rLuSZxk1AV14K9gfTOEqXd2STs+9qYpJ6U8RUnpmvKjY5wMpPzTu7+FtMjdgwlSU
         egaWPwmLV1tlX7sWD7EqtE6s8X3y/USh+QHyfHgvxo/90kP3YCGl0GerWaanYXsndNcs
         8+Ibd8ih4B+jxWJ8rGCTiLR7ahaC6hz8ZD27l33yC7x5EW490sB/dslTUNsX19Wq9NfM
         Cr4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810883; x=1799415683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hpLVxRcq7Dcs4hxXdpKrsAQjjbOWwasAL8oszHsaWUI=;
        b=yexwHvMYlQRlTB8EJTiaKNWFzRwZIH480Ym/H4SW8sSQGukC3+6EcNSBFXPedT2T9B
         5kyGrPif/KX0f9uzzNWcqeol/J62zlAIJlJ6TT58HsQ83GzSDtZq9rlCKnGSyg9RvIDW
         1BZFQtHZB2qcvqmjad3grGfV+n4jg384NHk5NjBRpDOWjZRNH8W+lRaaGjBB6tOov5PZ
         n1rFNCtIE9KUI2Q1UGH7tDEAwkLnW/aj29xWAtMzZYIsSud07HQ6vGOQY7xE1FlE2se9
         BLP6d5fyf4FQKGnZYwz6G/o84R85X2Z1qyxSMMYmzbd56mcIn46BweJLXa/+SoTqJXLl
         P02w==
X-Forwarded-Encrypted: i=1; AL+hErH9L2vArr9lgOmQuQieiSPOVhpPo0t8/83TCIr1BXaXkdw8B2Jt3394h1MqPEZLWKXi9YhkQUe8aiOw@vger.kernel.org
X-Gm-Message-State: AB4q+uHS8O1XzVgJZSLynqGH6q/E67cvKKJ0JUOZTsO6Cswe7J3KSzSD
	26coQ5lch9u3YPY8E/d8sKWnoHqgnOywOz6sZtFrQ0mcS8ZP1/a/eOHS
X-Gm-Gg: AZFdTZfpYqz36MBGPRRNIs1HDgg2WEbYyd0Y2roJUM5Q0vaIprkYC63EmuFaNM3nSGM
	HzYoQRCtOkTVAG/3VigqcgXehF55hnvLop804XhxlJEWmQ6OE601CGpAY2dkIk9eZ/LSV07l1Ul
	gTKKkzYqNjzPwtTk8lCu7+5dB5dbqLe54fIqO5/JZ1cVlobpgqSwe47ACVUk3yzy95JkLQUGUcE
	d1dzjH7ThytD47P8okgNYARRmNWjhaOVeM2RzriBPYLABOrxbhJAt/nVHxtpMOxkhCGa3CBapDn
	JjJQMZqUTA2vYdk7ua11qi5n8pnWpP9ALnPSTj69Xfi40xEAPEwQ7CCM9+qcl/ppIXfZp54puoY
	PD7ApALGYTEul022XnUlS3wGtTBt3xctfm7CTwKWNWknNF8ZxNC1qhWzJ3ANQx0JpSnR252Vqbe
	be2NYSlNHH1YXJs7TC5oigUrPcQYh7L/b3UVC8yd1+Vg7ixMZFlceK1VAI+vqarSMJ2WHi5RkJ/
	zyvn4eLaAigU6NuWy7yDt+IkejsJADSVdhkOZ+BLFt/c/6/CLPLebx1D8N+ad30ZwhuNeHCgM3h
	lGRhttwcKKrng0vQrDkwbdiZkR4cHOjxEXVER7aO1X0eml5BKSvrXh2wKNKnHAulu8sAsVjC/dv
	j1hnZu/unc6jqDpyjvdrSFp7SiX9wAbS1FbJqp9KRwrxRtSFw4aUHbHyR78w9Bl3o7LEyQtMNkS
	AYRNgCWGHV
X-Received: by 2002:a05:701a:cbd6:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1c9b5bfb285mr28277248c88.6.1798810882887;
        Fri, 01 Jan 2027 05:41:22 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm121986684c88.0.2027.01.01.05.41.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 05:41:22 -0800 (PST)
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
Subject: [PATCH 5/5] ASoC: max98927: hold the reset line for 1 ms
Date: Fri,  1 Jan 2027 10:40:48 -0300
Message-ID: <20270101134048.59477-6-mest2011mest@gmail.com>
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

The driver requests the reset GPIO asserted and releases it right
away, so the pulse only lasts as long as the two GPIO calls. Xiaomi's
GPL driver for the MAX98927 and MAX98937 keeps the line asserted for
1 ms before releasing it. Do the same.

Tested on a MAX98937: the amplifier probes and plays with and without
the delay.

Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index 71aeb1cd8..4e60d969a 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/delay.h>
 #include <linux/i2c.h>
 #include <linux/module.h>
 #include <linux/regmap.h>
@@ -967,6 +968,8 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
 	}
 
 	if (max98927->reset_gpio) {
+		/* Hold the part in reset for 1 ms, as the vendor driver does */
+		usleep_range(1000, 2000);
 		gpiod_set_value_cansleep(max98927->reset_gpio, 0);
 		/* Wait for i2c port to be ready */
 		usleep_range(5000, 6000);
-- 
2.43.0

