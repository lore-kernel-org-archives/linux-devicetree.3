Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889719;
	b=yNbSkRKbtDDyyACxyqYVmb08uZLe3Y9fAu0oazBHrn3G3hb8Bcyl90eFXqvMBVfNqbni
	 QOKJxlGfesle6V52FmyCuVPgWyPlD17VCRaSNngiowx52Q4sosOsTSQx79HJpsPu7kotm
	 PFXpFNAqv8nXsmCYH3lZ+BfqyEboi4x7/3CN1T/nSYG2f/4eqUTSchcp7xT+Oh0zX0eLb
	 ljWPlHFwkgI0aTX3feLphJQ9zl2ZhJD2+k9EY2bG5HC6UU/6i1hrksfVNT3i5D3X/IMWy
	 NADH3jesbSHdUZH+0FiwbsuxtVyMUPaUnWXQXhcrNvGEb8ru1ywXYTsTBBEzWdVVNvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nywB/MwznJb8ViMXTGsSvw39V1dszHWNKfgnfYPUYQU=;
	b=F8cjPcFNTqFUkIcWy+EKV0U9l7yoPJp5+gewTnZNGnJCIc4JOkliXGWk4tk8S3m2c61v
	 Cb0sa7pQKCdodssbQ6VMARzJHHlq+gPz/ybmirOYttfgpcKusDOIRw9WUfWqpT7KRicy9
	 i32thMKPuyOgbFN/VLKt8yDrShrblf+2WFdQ3PFMC6h5Y5uRFu+2ZJim9+T2DEdMZwdm5
	 YFoDXFc74PJemvX++MPMXzY1laAXji9sEwcvGRO7eq6ceKjvByPLgyumYATggTkYe033n
	 EsAtNRb60XbJ0WffM7H+9tvEP2UPBPgpXHReUSoYoWHdzdzNbPjJ7caLhOCE+TcQGWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYn1hK7F;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77260606A685
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 11:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77260606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYn1hK7F
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa699ce1cso16003907eec.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 03:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798889718; x=1799494518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nywB/MwznJb8ViMXTGsSvw39V1dszHWNKfgnfYPUYQU=;
        b=rYn1hK7FHtb6TyG+BgAQgmV9AuSVjGuCJA8zyLnwNt8QLjj5D0WxbGrJ7ohek7hlTA
         LG8t3ad8BXllRiIK7DryCy7lcKB6RZEhvLOEoergaGIiBUExAz8LGLu0UbVXacwWzlKN
         mgqDq2kdb/n98l7HprXh+Nzs1pEAAJxVjTlW3w+CQjPYgKUKVkPsq2dDDFkCoRRRNmSz
         pqEOQdqvSUrFf5+A0Q3QPwyvxyfEmikyY7WA9nCcONVAjA++WHd5V1luRfWiqw55RgFU
         0534wxWXzAbQWm9OEBrCQo1IGWxQHG453IvxDZAEdNZfLP1gvFQJ1hjLYgFIO9V+Wiyn
         t3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889719; x=1799494519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nywB/MwznJb8ViMXTGsSvw39V1dszHWNKfgnfYPUYQU=;
        b=lRK/Z3H6a5zQYKK8GLVVfnq9dSL5jEBm03fIk5vI3AxqFwDiI/chkFs5ozeVvQJg5s
         J8aG7VgPP+i5mAcf5Z2sw7U2QKhVBujKch4YOsDCNwlQB4doJECSPBxhCOVKsSUuc+HK
         or2XqAYUnBGyVXI57gRm8k4pQJZRyXt9p4pR8BVAU9kni9SrZDhUaHwaT21Kvvq5W0EE
         QQ2tNcJB9MKrSJKNf5vn3daOyxpXABkI1sioKnrn6MOJYARHFLAGtGlhfNOIIBqDF01O
         4L4EqC6VIwlhZcoJm6qk53U+TIUMNODdpDVBoPcLNAao911q3f87zZQ4yi1PtrJJbF1M
         cQAQ==
X-Forwarded-Encrypted: i=1; AL+hErFJzbN225QROvx22J80FFm4AQ5mZVF2TLcOBIA2ei9hUG1K2GfovwOJjLqqTapMZ6N2ANDwxd+zWAfU@vger.kernel.org
X-Gm-Message-State: AB4q+uF2j9j9SJCtJ5bcAUV19Y5Nw0tRom6K2IpHFUI2V962dm4BMThh
	zLZRwWRwt5Z47hcKzQg2zdqWnFSypQYBHlf/ZSm3B5PI0Btcvdk/6M5k
X-Gm-Gg: AZFdTZcTnOkl2lfsTJNogh0RaNxaTVOdZb5r7o9lEizAY9oJr3ibfcABA1DIfL10BXk
	w6dlPwNZAzTUmD7v/99pfiSaeEqSz2EfByPKifFjO1GxjQxZxnzlylGhIzOV8Jvvv1jtt3rS2tq
	obdhonkRTo3Y6YzEH6lsw/rTXDJ3TCX2+qDwfWUl8Efx6LqWOihlVjAa8gyOFg6jQQG8OZS2G6O
	JNxbTJzT6s9lW7dGZXBsYo4wzZBGmXdH6NF3FizvAkE7XsJ55dG0fqzryiASPbQpMnD1/rDY76E
	xSuNWyyeXjZNNGbE4iWRpw0KQMiutVAsgxpikczPyZ60+P+JzM4EGquomDxiIIJo0U8pMYZr0RM
	Mk+xd/yu+qNvU4HpIumfb8gjjqeOLU14YBPHJea0ure8kvTMgJ1BDmWKTnhVi/MfQlJVnrYIAxC
	7MERzTJUlTXYc/YbQyfESPYDmgH8ozRA0TMi0cZ6tXlygod3YSgKmSPrh2p8Bqsur6dwMsXyAtQ
	/G9AslZxLgaDddWEhoHbep6XHz0x1LS40Ib8djYgbdY7ch5GH6xyE9obSYxJ8q/l0Eq3dJLgxzw
	SjfYOpeef6piudj+YRRbL/TAIZyGCjXa77Nqc+5/4vONu7JZFzgmc5xQRCu8shtxzYAFzU76M8f
	8uVQOSn4Ro+4U/PrfJng954jFZ/YQ+BjJdryeFkRk3Y1462X2US/NIYl2CyOKOXg=
X-Received: by 2002:a05:7300:5b83:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38b278826acmr47458326eec.13.1798889718471;
        Sat, 02 Jan 2027 03:35:18 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm87926368eec.20.2027.01.02.03.35.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 03:35:18 -0800 (PST)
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
Subject: [PATCH v2 5/5] ASoC: max98927: hold the reset line for 1 ms
Date: Sat,  2 Jan 2027 08:34:54 -0300
Message-ID: <20270102113454.56170-6-mest2011mest@gmail.com>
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
index cc9e87f03..9259d857f 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/delay.h>
 #include <linux/i2c.h>
 #include <linux/module.h>
 #include <linux/regmap.h>
@@ -985,6 +986,8 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
 	}
 
 	if (max98927->reset_gpio) {
+		/* Hold the part in reset for 1 ms, as the vendor driver does */
+		usleep_range(1000, 2000);
 		gpiod_set_value_cansleep(max98927->reset_gpio, 0);
 		/* Wait for i2c port to be ready */
 		usleep_range(5000, 6000);
-- 
2.43.0

