Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364392;
	b=MN/glYAn3vQjzDtwtVinROa/zxkVsYXAsClNVYhfH3R7LYUVp7m0YqYFnuoGo71OJmlf
	 DdwDlU+yyjnm0Gxr1E4JwtjFFaHoV8HJCvkBDIO2J1WGYLM3IsEOLlZBRZqhpfvnS3nQT
	 aEViGBV7YqUHvifumLavlcRimeO+24o4aRPk/fswVvcOJ5FeZnskzj/1QkBLlqvap2H/T
	 L1ySrK1psvDW88C9aGHe35B3+HmGazFdICRqzM7bfpjMlHrUBIP4DggmfAMu9lTPqRs0h
	 in0/vdF9wuS9265G+lXbwjc9ylkX4l+50tIWkeKbNrOtJzIyb1jjg67ch262d/NKY3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
	b=18MRbTrD839f3lG/OT9F4h6JHXfl1FG6F21iL7plPohL4XQM0J7rBytqyPar2+55lYpv
	 oZ+clwRIQ/UciRQ870fGjIRYQQ/QGEJ4m36sffCErbmn88dQWmaHped/jFIKVa46mu6C+
	 ioTUomvRRTnHWyo+c5yDSwvdXfJ6BZo7tZ/tTR8iUIaXoJZTF3cVYRc1w4XgnvB+5N1XL
	 bP7SNK7STPBqhk2IXNhhkyYY5UGEnNoQVklyw6Iwdo6EIO9zMLbSNu+TZGAe+s19N3Elr
	 WRhqSVygrSYgf+IUba+0BGRjw+/8HoMD2V1m4uw+/FtrdYqy8sGHg88C+zMWcINfA9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmkpbggV;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5A9606A691
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5A9606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmkpbggV
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so489659e87.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364390; x=1796969190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
        b=CmkpbggVYGDDtTW6gaTCs2W7Sy+OsnCazU94uJHACa5lux9s5vLYPrzCAUNJWz/366
         nd8Te+tW7Dn/BoEI71zkX0exlm5jYdA7xLydKxc2+kbTNN0PYWygIxbi5zgHtD6Zjz/u
         S7AHRWLxyYemqG6XwgGH7kFsfF2Zxd2YOuiNrbhPd50+Rh7FdlZocHzgvEWp2xBCfV9g
         kWLWQ9XJ6P57Sy+us04L0p/TMptO5i5T9RnuDLs069O5cE85Ug4hVXPwr7CZoPD9LV74
         hGRa7/ZN9lRjHKMs/zqa0HQJufz+hDeFwjmH2Xjzi1zQ2P+GFrZPnCY095l1uSokTzgQ
         /RmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364390; x=1796969190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
        b=olC8kOFt993GbW43f2c07xcBXsbLYceXdVZ/gtvpmi54A6/1fUF0on0e5FN0PPrL78
         Z7GY/1+tqGHxmHFMshxJsNTDTaK0WrlAxkqFWMaqFHwoXOrQmT5Yhos8qedEUiBNQLbg
         tlHnC7JiANvLqc3IaNHOB4lNHWC5TLi6U/sBmO8pBONdqC9n2J2RBxlaivGYtyB//GCf
         fgIUY0jzZQQ/cwShcT7N519AWmM0DIc9vQ6NgHx1DckSlfIIjwD/iTiEnOGYa6x0Jq9E
         TFZdfaBMzksL2mDsvF9ppZRY54i+ofHysOKm1yyLyZ97kfxG4vPwNt/Y2c6me8sHtZE5
         XjNg==
X-Forwarded-Encrypted: i=1; AL+hErH25jnDcJNIimslz23jksbpHL0THdAex4RACTAgJPegOIK9LZ/GftcYFzAs9NulApIZUToGw1oOTKtH@vger.kernel.org
X-Gm-Message-State: APuU4Z8sjfVkczjRhDI0ItuKY5HREu81MOAgOePJF67Z3sK+V4pZekLN
	qnYfLK+aZI/FimeBv2PIllaNCgygRec8Lx7YUfUgfqRPl92Evmy/aprJ
X-Gm-Gg: AZFdTZe5qCU1kRRsaFV/N2H+9KvVPkIbjXVZDjlxxtxFJKDvJgYoSgcAQ5F2YHfjzjN
	OTpvZVCb2U5ooRe9dsxFFVg+MmFQcecMiZvCk3cEE5/s+Gqsjyjk/ymNsS+RNh5dQdx23ymVmkK
	+qK0LChpQ2a/RKJu/rmVPi5PuCYee1pH2jQr7Kj5QiybMKduoHSo7+rC6yoQi1V7qpnAoizoNus
	CFzuVRnAeY+vYp0DUzpX9NrMMz4FmVqnM2KRlOH5etkN66kD5YhjxlF+vUNF99ADEYne73vL4XG
	IxQW2Bo6wVzaCcHLLBHF8zfE5efFRl6LznHvBbsN9q7wSCDK/MahgGx+O3Wci3U8wGx+Btj0KbL
	Q8C/cZkjTsRMUdCRDjtmxZTWVrM68Qef9xCjFpfJAUhitdcU05mT2WyBWebABkTgJ4x9N03zRv4
	XTHunwAq6oXO4utWa0mIFH31VSoj84Tfo+Z1mgQKuBXXFJLwBb/PpA+Ylk7n4ruKkvOMbJ0slRD
	tNVKd9uVPvmS0FEgYokgcN/9v+CPCjZWLwnBpRylimNcABC+Wsny1K0r7nteZYjoBW0UFYavruJ
	cLXxceG929Q/RaxH2lyfo9YA34DTilUV2SFb4Dg8Hw6Kizwhm1W9NsACTs6srBQKdT1RYDdhYUa
	uU7Pm7jPfbA==
X-Received: by 2002:a05:6512:3f05:b0:5c1:49fa:a741 with SMTP id 2adb3069b0e04-5c3861f4118mr167260e87.51.1796364390158;
        Thu, 03 Dec 2026 22:06:30 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:28 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v8 2/4] backlight: aat2870: Derive brightness steps from max current
Date: Fri,  4 Dec 2026 08:06:03 +0200
Message-ID: <20261204060605.20688-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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

The AAT2870 allows only 32 steps of brightness, with this amount defined
by the maximum supported current. Remove the need for max_brightness by
calculating the allowed number of steps from the maximum current.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org>
Reviewed-by: Griffin Kroah-Hartman <griffin@kroah.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/video/backlight/aat2870_bl.c | 35 +++++++++-------------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/drivers/video/backlight/aat2870_bl.c b/drivers/video/backlight/aat2870_bl.c
index 5af36d3784f11..ea955b55bca18 100644
--- a/drivers/video/backlight/aat2870_bl.c
+++ b/drivers/video/backlight/aat2870_bl.c
@@ -20,22 +20,9 @@ struct aat2870_bl_driver_data {
 	struct backlight_device *bd;
 
 	int channels;
-	int max_current;
 	int brightness; /* current brightness */
 };
 
-static inline int aat2870_brightness(struct aat2870_bl_driver_data *aat2870_bl,
-				     int brightness)
-{
-	struct backlight_device *bd = aat2870_bl->bd;
-	int val;
-
-	val = brightness * (aat2870_bl->max_current - 1);
-	val /= bd->props.max_brightness;
-
-	return val;
-}
-
 static inline int aat2870_bl_enable(struct aat2870_bl_driver_data *aat2870_bl)
 {
 	struct aat2870_data *aat2870
@@ -69,10 +56,11 @@ static int aat2870_bl_update_status(struct backlight_device *bd)
 	dev_dbg(&bd->dev, "brightness=%d, power=%d, state=%d\n",
 		 bd->props.brightness, bd->props.power, bd->props.state);
 
-	ret = aat2870->write(aat2870, AAT2870_BLM,
-			     (u8)aat2870_brightness(aat2870_bl, brightness));
-	if (ret < 0)
-		return ret;
+	if (brightness) {
+		ret = aat2870->write(aat2870, AAT2870_BLM, (u8)brightness - 1);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (brightness == 0) {
 		ret = aat2870_bl_disable(aat2870_bl);
@@ -143,15 +131,14 @@ static int aat2870_bl_probe(struct platform_device *pdev)
 	else
 		aat2870_bl->channels = AAT2870_BL_CH_ALL;
 
+	/*
+	 * The maximum number of brightness steps is determined by the max current.
+	 * The aat2870_current enum maps directly to the allowed brightness steps.
+	 */
 	if (pdata->max_current > 0)
-		aat2870_bl->max_current = pdata->max_current;
-	else
-		aat2870_bl->max_current = AAT2870_CURRENT_27_9;
-
-	if (pdata->max_brightness > 0)
-		bd->props.max_brightness = pdata->max_brightness;
+		bd->props.max_brightness = pdata->max_current;
 	else
-		bd->props.max_brightness = 255;
+		bd->props.max_brightness = AAT2870_CURRENT_27_9;
 
 	aat2870_bl->brightness = 0;
 	bd->props.power = BACKLIGHT_POWER_ON;
-- 
2.53.0

