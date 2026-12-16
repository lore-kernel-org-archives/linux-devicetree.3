Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436794;
	b=Wsu6WinxXfHgLKQ0QrZY9lBOZpLoKoIIJCPIfssK1QtJ8jpl6jOetDQqNXya2hlviy6V
	 xdfLE9CNGKT0zqX5yBHkgUANJ8N9HNHqTpQrn2LYKLsNmoBAjMKgeaMI+vw0bWBOqJG9m
	 wm9x8S1twsjrpJ2k5oEJdO97tuZkBjvvn9RGRH7LMQbhtAQegZPuI0/jgL1mJ3QlMClpr
	 D2U1RS51QHYo1TfYVh1EJBQPJmnQAJARTfG6fwOZZM5sJSAosR9tzgNbKykuVfKFU3Lpo
	 zgR4NU8L51naPM2PyhEFkGrk+D/iBYFz3X8q53Yipyh9YjRPo+3bMNu6OMOPDkec4eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
	b=BQbg10zOIQ/eQl2IWwKVIGagQmL3Me3vpqQGuJCeDb8fcRnnCKFopPpFVuLPlL0Zra82
	 82eUtpozWRvxmlXRdgDV2mUDpctYHp4oT2kTSB6B08hS3sv430EgdhgEx/bHE3gzkO9vt
	 CCp3cvpGqqkeF9SoYqLeVnVeBVFeF/RM4gjS3fld0tzKWDTka0jZR3XoFas+K7P9DoJI6
	 kvhoGJx/zA44TRWUJncRAd5OCEtaBqg7WZT1TaDHdZLZ6BKO8euriayPiPvokDEbgTSkZ
	 WzGzfjes7dhbWO0RPW7BjvjzMcvvM+EL5wDMbEiFdt1uFcLGW3vc0+Wkzj4YkjyHjKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqguAMVt;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5CB606A339
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5CB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqguAMVt
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso1561530e87.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436792; x=1798041592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
        b=sqguAMVt82tAhxG9bWytPmaSZ/Nvlt9MNEk6Jk82+doy0zALU3vFCJbIwdy4kKVZrU
         gAJk/9c94aBuTM5hBRRPtA1eBvHVpW0lBxeUAyn2Y/t48lmYV6z/bFYiVpSItZE4FmGM
         AIkP5yjyrV/1RhC1X6gkcvcTbUkH1CoHzjDbUSzHuGYtE4J1h1g5h+8TsvbwCc7oAQaQ
         3Zr36DTaei93SbtjGBvwVF6AGEWyxnsvBHUvrRPEaygI7kvg+i7tWCTq5tk7b3MnChEc
         N1JFikwXOOuIZBEQd1CaEGYF2GfQ/X2YczrNc3zh0lERSZ3H6ZgSpjCXkaDParBeHK5i
         uWXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436792; x=1798041592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
        b=orM0hRppuYq3Sl1brWtpZyl1JO4k2ldnIQ/Ztmxj41liSMfzC9yFmKyphTTxbgDHOL
         8ZfsA4tEx3meKpKv4Wm/kCJ+YFVhKVSAqLWDATbqrYxF8/zt3j37DW2Oe0MjgCFZu71H
         PM2cbG+y7mkrT4MG/GNNA/65qOnRXavaCjGrrgwn1zmJTmpo+m8w5Q9TzApR8/ccGnUk
         ljzEToKxxstFA6PEX1gBogIv859/5UgK+/hEjP3IrgvmPl8xT2zTyzYIpYxppB8cuKOI
         U9uoA7Lr4G7LoHQ4RMEeWVsA/Dm+X0WEKzSmV0e6YVyLcyrAwL7Wyfc9k/3iUWlZjlJ9
         LMnA==
X-Forwarded-Encrypted: i=1; AL+hErHmSvG6O/hx2LHDQ21TU0REGHLpqltNTK90LLboSYtFG10kd2Yi8tdjgp9HuZi1rjKYS/SQ/SvRXgD5@vger.kernel.org
X-Gm-Message-State: AB4q+uG27dVyhz6EtyHpiRH4lqRlGY5DWM+d0JGZQ/xEbdL4nToNJbMo
	Juwn5qdx+2llp0eqEg5iM5haoyihiKYpJX25LrNKl9pf3Jow2IeVTZ3B
X-Gm-Gg: AZFdTZdRMmLe3iY+oxtsiHlaPUhs3+YICSGllagDqFUTpaoDS20rcya7v5oZlZMN3g2
	gd5VrxYcAGkzxop3tBoHgZenFHhQyAEeC4Vpp3sEnRlIahTmlDVgk4Z/L+tcxEdhP8WkJchlKOj
	XzzUBLtexzT0TqsAvwb88JGWTZ1mW+LvIPQk2vFyptTZotgfNoT0/7aCbFE4UVFVuyscieEkzmc
	1CeJx2EHkb/HTz+0rrF1ucM4iJjXoU7cABhsC2+aW0BN2uigfuVmS8khk/53f3XVDnUpP6QAN6j
	/pIfL1x1AqyCK9ClTnyxEI+Ic9F+7G459qvyFQjp3Jiy3BxUWynXI+wQpxpx61VZGzackMnZCny
	bqIrw/+NL4jgF+xnE6iLqubpl/j9tHaeB5CPUDwpZVHHmNN2wqaQPgvi0HfBOTlb3GetkJRs8Co
	j6Ncb/z7REDMR3xcK/oxD0AMaPadWc/5eGCJvo/1YdPFp4AYa/PBAVKlIKjqVHKj9AEN/vCG/GK
	Qak0KUKU5UTW7Ux4tg2Mmbtjj7ZtIXxXedd+20+DaSR20Uygz/fBcucb5P2JTs9rxG2sxzM9rPG
	GCAgv7z9ME/ynsxjhbW8JKL+QoarQTRCmxF7SeQ2GsdGzmQNkjUUOemyXWF5SrF6+xwAcmcHf4Y
	RIBo4Hu7H58l7HQ9ZJn5fuz2vCT7nohs=
X-Received: by 2002:a05:6512:10d1:b0:5c3:aa1a:5200 with SMTP id 2adb3069b0e04-5c54c02a6eemr1182206e87.30.1797436791313;
        Wed, 16 Dec 2026 07:59:51 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:50 -0800 (PST)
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
Subject: [PATCH v9 2/4] backlight: aat2870: Derive brightness steps from max current
Date: Wed, 16 Dec 2026 17:59:29 +0200
Message-ID: <20261216155931.420378-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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
 drivers/video/backlight/aat2870_bl.c | 38 ++++++++++------------------
 1 file changed, 13 insertions(+), 25 deletions(-)

diff --git a/drivers/video/backlight/aat2870_bl.c b/drivers/video/backlight/aat2870_bl.c
index 4fc2febd07b25..304f036414373 100644
--- a/drivers/video/backlight/aat2870_bl.c
+++ b/drivers/video/backlight/aat2870_bl.c
@@ -20,22 +20,9 @@ struct aat2870_bl_driver_data {
 	struct backlight_device *bd;
 
 	int channels;
-	int max_current;
 	int brightness; /* current brightness */
 };
 
-static inline int aat2870_brightness(struct backlight_device *bd,
-				     int brightness)
-{
-	struct aat2870_bl_driver_data *aat2870_bl = bl_get_data(bd);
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
-			     (u8)aat2870_brightness(bd, brightness));
-	if (ret < 0)
-		return ret;
+	if (brightness) {
+		ret = aat2870->write(aat2870, AAT2870_BLM, (u8)brightness - 1);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (brightness == 0) {
 		ret = aat2870_bl_disable(aat2870_bl);
@@ -128,18 +116,18 @@ static int aat2870_bl_probe(struct platform_device *pdev)
 	else
 		aat2870_bl->channels = AAT2870_BL_CH_ALL;
 
-	if (pdata->max_current > 0)
-		aat2870_bl->max_current = pdata->max_current;
-	else
-		aat2870_bl->max_current = AAT2870_CURRENT_27_9;
-
 	memset(&props, 0, sizeof(struct backlight_properties));
 
 	props.type = BACKLIGHT_RAW;
-	if (pdata->max_brightness > 0)
-		props.max_brightness = pdata->max_brightness;
+
+	/*
+	 * The maximum number of brightness steps is determined by the max current.
+	 * The aat2870_current enum maps directly to the allowed brightness steps.
+	 */
+	if (pdata->max_current > 0)
+		props.max_brightness = pdata->max_current;
 	else
-		props.max_brightness = 255;
+		props.max_brightness = AAT2870_CURRENT_27_9;
 
 	aat2870_bl->brightness = 0;
 	props.power = BACKLIGHT_POWER_ON;
-- 
2.53.0

