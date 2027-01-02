Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895898;
	b=BawIIyHEVdMao6OufYYeP8KA6K7NKgRr8htOqnO7DJuVaA5HHZts5tl0H1vQkJwFCM2l
	 D+s6YaOtN/JUeNGcydELOem3Yz17LKG9RhXOPb1XtjcQqxtJkLm6lqDuXtlyaG6LffpSd
	 wr30b6QXD2XSouk4DplYxf41Qok3mduvCt1eqBf8nL/fk105c88AGqFwZnDPIbFYWaK4G
	 czhFvAU7ppko5WpILGiCbLvhJGS8zOjgwAXoPY11OVNi4naShxs3GiTeoauLQFJcHCQup
	 YshccLYvSsqLM+Y5C7ZPnTWghgbUzRicojrMWKoFylVf8Vph3ob9jVQII5fiHIXdTBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i7iv8NVGzkqOyk5FIkXcBzbj8Etv+wYTEZsLKJ0V+PU=;
	b=aQ9GkBUFu6E+l7IT14TMxEHatHAazWupLLBZFZylCNW5ko3LVGS0Oo22eDgX8E/gZXyz
	 cofVfQ3f/b7hUtvXlv+rh+jV2xqzPsz0fcXEJwR76F2uL2ChBEdk2YMRTPdfx4qmMun5Z
	 Kh7dw5y7Cq5Z3659j0NaNn75W3gmwy0gbgHP/gtWn4rVUFIGZlpaghBIvtxlTp/auDfpY
	 kX8fDnIrou+bggq+yLnAmEozy/W1SUK4N+NL6eRmZSP/hd8FymrI/jyZOSOdLklwG1q20
	 l/iTnClp9N5qKM/KW6Cn6GKHlhGy/Zup7ykJTlyZpW36FntY95AVzWhxc6RvR71ak8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQiD45KD;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBA5606A683
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 13:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBA5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQiD45KD
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso15362263c88.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 05:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895897; x=1799500697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7iv8NVGzkqOyk5FIkXcBzbj8Etv+wYTEZsLKJ0V+PU=;
        b=JQiD45KDODfaGQEBbMvN8jsnt45Xyb+DeEWnN/h0y9opT51iSDfv5UHQ6t2MPaOxsW
         ZUyqhLiXVl2rToCWTw/Yh/lbJt+Ux2KMZaKSdsXBH6DlmulInxRlIpN0mghHLZj0fuh2
         bIccT2KOFA91w8jbaXoHCFq1mF+WUNJrEDh3OcOZeblBcNVkaJzjzjBYId509o7DU1eP
         qcul3sUiNZeOAzxrbZN+bLw9E1Aib/Nhh7l9jWIrVahPgn7QrQYHeCnM2OsgfhA8mZIG
         J5FLvLzQRlceyI9TsZF5d2bhR8TFuJtn0vUCs+Mf0Z9bb8lUVbzgSQCJz2yxcOUR5sq8
         vetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895897; x=1799500697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i7iv8NVGzkqOyk5FIkXcBzbj8Etv+wYTEZsLKJ0V+PU=;
        b=B8PwQUlcBRj8Q0QIx55Ua3Fa2k9Ui8IuVWQkL9UITMjUpAkbdrlrjCmDkkLymPB3sO
         H7GK0tH4VKaq9Rc6u+rr7S82+U5KqLvKEgT36PqbKz+DtNEDQX0DEpdvFML7hV7Sz12Y
         T7JF5F4cPNjg+PWiD2Wu5XmgNnpB0k31roVwgKaTtvIOrvZGnr0aC39MwGg98xhFe2qm
         uNwDkfM+WviSLQm4lOq6txYpJzMJIB+c8hB/7CGL9mo6aM+I4LKPLFZUl5G/fI8e+qe4
         GT1wGquS1KL9euTpApHxzaUiPmX4GFsAurlEcSJXlZaxcOegtiAH0zOFQZ6MCm0gisVf
         6HvQ==
X-Forwarded-Encrypted: i=1; AL+hErEof+l+/jHys16NhllPTdwRltbwDTIoDBDzllvg9Y/HZyHs/cSSNqbotW2DXo0cwvWxwelO2YtciXbt@vger.kernel.org
X-Gm-Message-State: AB4q+uE7yfnyze7BxHDii8def7WOxDNrLLxZrG3e0obKSgNOhSucG+cs
	HmULAtj/bSdrALUpXvVziOfTZ6ggbtglqm/QFxDMspqNWUmEk1W8Itht
X-Gm-Gg: AZFdTZfXYiovOOILfaxgWwUG2CcsdncBMg8FP8gyBVluGc33QdGVzncsCEa4aZg8v+A
	8TRNboMDIOvTjpxj3ffZWvRPk0pOoafHINKlupFMzXnyboYNXF4YZLcyfjw282jCbo5rSnA9xd9
	/pbRvDPSH1WCbTWuIJhsvhoCrUmFtztrJV6dRxM1dqK7ob71xCPHpQYnFkokCQ/6JznDuaVOm9W
	j/QXLqjdtdwxH4+SmqO+HAuBJ7rPZX+kAHS0Pe2ZWxrii/BT+zEt2esRJfjuDuWI0mXzH+4vuBJ
	NmyxuOdkakEz4ucVzvK2wW43xsiOi299wpbGLfK2yYw480FSU9UeD8Jk3KuRfgn31c34ZJKRwyK
	vjvwbGg82utVbCspZjKsn4a42olWXQeIIP2K/Ulq5Qwbt077Pck9fOhuQTyEpiiyTF7VrYuR2QM
	jKs0f3jUiJKlt4zC2m/VYWZFXtGLd2TL5QlMuVbBO5Otxx0mpHI1PKWRAUZ6vBF79bTkTK303kh
	3aLjQLT4UQi7j16C/pdIg6yRiGg2UTDmnbL0Uy6Wwa85JEQNJXxRRiahYaLN6Tkf+rMFYJy7Kxe
	o6NuoRE3ZPTXu9IUayiZzhXVkuUE3ORKS93idvPvv/9n2o/r7kX2HbPR50T41Rm+3E4Hi7k314b
	NtzCIf/cxAGipHFH8
X-Received: by 2002:a05:701a:cc02:10b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c9b8c2a1c9mr37916387c88.23.1798895892789;
        Sat, 02 Jan 2027 05:18:12 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm139453099c88.8.2027.01.02.05.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:18:12 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vincent Cloutier <vincent.cloutier@icloud.com>,
	Yaohan Li <shunsheng1218@gmail.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] power: supply: bq25890: Add support for Silergy SY6975
Date: Sat,  2 Jan 2027 18:47:57 +0530
Message-ID: <20270102131748.a6f989f25bd3e0ca@lapis-mainline>
In-Reply-To: <20270102131748.ced79cbb9093a02e@lapis-mainline>
References: <20270102131748.ced79cbb9093a02e@lapis-mainline>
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

The Silergy SY6975 has the register map of the BQ25890 but reports part
number 1 in REG14, so the driver refuses it:

  bq25890-charger 0-006a: Unknown chip ID 1
  bq25890-charger 0-006a: Cannot read chip ID or unknown chip: -19

Accept the ID, which none of the TI chips handled here reports, and name
Silergy as the manufacturer.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/power/supply/bq25890_charger.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/bq25890_charger.c b/drivers/power/supply/bq25890_charger.c
index 6af1811909e4..5a7b0653e3fe 100644
--- a/drivers/power/supply/bq25890_charger.c
+++ b/drivers/power/supply/bq25890_charger.c
@@ -21,11 +21,13 @@
 #include <linux/of.h>
 
 #define BQ25890_MANUFACTURER		"Texas Instruments"
+#define SY6975_MANUFACTURER		"Silergy"
 #define BQ25890_IRQ_PIN			"bq25890_irq"
 
 #define BQ25890_ID			3
 #define BQ25895_ID			7
 #define BQ25896_ID			0
+#define SY6975_ID			1
 
 #define PUMP_EXPRESS_START_DELAY	(5 * HZ)
 #define PUMP_EXPRESS_MAX_TRIES		6
@@ -36,6 +38,7 @@ enum bq25890_chip_version {
 	BQ25892,
 	BQ25895,
 	BQ25896,
+	SY6975,
 };
 
 static const char *const bq25890_chip_name[] = {
@@ -43,6 +46,7 @@ static const char *const bq25890_chip_name[] = {
 	"BQ25892",
 	"BQ25895",
 	"BQ25896",
+	"SY6975",
 };
 
 enum bq25890_fields {
@@ -525,7 +529,8 @@ static int bq25890_power_supply_get_property(struct power_supply *psy,
 		break;
 
 	case POWER_SUPPLY_PROP_MANUFACTURER:
-		val->strval = BQ25890_MANUFACTURER;
+		val->strval = bq->chip_version == SY6975 ? SY6975_MANUFACTURER :
+							   BQ25890_MANUFACTURER;
 		break;
 
 	case POWER_SUPPLY_PROP_MODEL_NAME:
@@ -1318,6 +1323,10 @@ static int bq25890_get_chip_version(struct bq25890_device *bq)
 		bq->chip_version = BQ25895;
 		break;
 
+	case SY6975_ID:
+		bq->chip_version = SY6975;
+		break;
+
 	default:
 		dev_err(bq->dev, "Unknown chip ID %d\n", id);
 		return -ENODEV;
-- 
2.98.0

