Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458745;
	b=m5en6SovW7U11sFN6G4D5Qrnbrqe755OAjTFqUybmf8yQuyqOrHJsACrMANXI5Uog2JT
	 wHNa2j2Uf7v2py5ae6LEF/hdelWJiz/WwAR1WJwlSGVd7w5jXuWQpaxJiSnP4HZhakuW7
	 tlMAyXvzARNdwvbT1FsHCE+ki3y8etgp468z6csHFkT5AjSYBTxvWw8wXx1stSFygLQiu
	 GtbGsIaJL0l0SygTrJ+GhEApEq70AGiSSq2/i1eVMketul/28EHGnXNkjyLFSpRMQeXJm
	 3vcnzzKctPkwPS0nMNw6dIjAmxLQu9cghAc+5/GqrkoVLq44vtc/DVXOisRD56BWQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tVntm44O7ScqBuTx/KdKp1/PDvRTaRwb9oUdRN48ZwI=;
	b=hMovuI1IlYU4r/DxgrII0Wo6xY8Z2YqP3hWBTaA/3O1rJtdE6S/FDge82vp6d324M+GX
	 vlqiK0+woOjumyv3ZupYLR38QFuqhv9nOroHbhELXTdMJZiNq5GruRPX15WQiECszOpoj
	 NM2c2BPbvB6H5tNwJJ6JYtNW5FxJeV8wIXlfDNhqm9cgMXaCaphHp5R+6XxxuljH6+NZ8
	 I5qh36Ujqm8eBC9iUgPanlnTIV8Q2SQy3oNhVERBHV4rwDpDcaqTUgG+pnNe+dyd8DiJZ
	 hxN3RrUtslpQ4vFcsBoQl8ucIwvvltpjP60R2YShYIRhyvvdQbgJcZLSFH8il+h91BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMqH0w3w;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA5F606A687
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 22:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA5F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMqH0w3w
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c560b2eaa55so19338366b.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458743; x=1798063543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tVntm44O7ScqBuTx/KdKp1/PDvRTaRwb9oUdRN48ZwI=;
        b=PMqH0w3wMFw3oEywmODfWG1iWUqkl2kSxNx43ccb6yiFXsIEdHxQUhPiA46QSXe/W6
         ljvREPWx3ZRHHQijxL/p4ce7z1wV7ayEi2VOs+GetjmUjpKn80VVFFzw3WyrXtEpyXC9
         7pEIbtgrRmfkjZhOQKJSog+gLy5Xa0q3sbP6S/a8v6tvegPIjymiUcXVoEVGdiUZL0xl
         usK44cErH5xEs0ez+2cFp1xxtuUVBmWVbL7x/ezSUzTa/aIM/mLYCLSdXLHPVfJG8caD
         TzrqJODewiRXeuHHREpSPjJv16alk4GU7GUj7KVlv53Q8BfsKQmH9lD8TC7oX+/i20cO
         tGkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458743; x=1798063543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tVntm44O7ScqBuTx/KdKp1/PDvRTaRwb9oUdRN48ZwI=;
        b=lmby7EW+bdUzubK2RUsu/5cT4elgCu/Zd69hhk6Jflbt6WVQm/MPtLwwcezlyVfUp+
         5TYHDscCooDzMhRewx0ezbDKU9rXsFWOc6u050GO3dyc2DhCMUFlbfxVCXg/mfzvf7lb
         v5tiU29F5WUH3PK1aOe1UqXwnKrNF7612XoSx/Qz7MLr2PC2MxLSEm1YpTSpaSedTVzx
         8JKiTS252BHaE/D+EE4QTzbayTOf1A8DUpp9X5DjLX4Q03Zsmy6Og9BO/f/h4tsJx3n7
         YKsM/XqCJKfhw6uQCMX+IiUQc49tpOSl9/NYubeXaEoyBFkrOSfCMNm1/E1+Pc/SiOgj
         Lnaw==
X-Forwarded-Encrypted: i=1; AL+hErFnf0Fz1EU9gCWd7I380XGW+9+2JVwu4tClA5yLT47fgHhcGR2iNdGtZ1aMoKpqLxBbMy162KBqQ1rA@vger.kernel.org
X-Gm-Message-State: AB4q+uGPjy5h5jyIpCF0WgdMaXPHuKoCgN3MK5ywuWtn+YHjURenRZIg
	1us4WUxFIolcHZjzoVhsl41v9/2UHcJDbCaPzee9NToatojxpCdoxdJR
X-Gm-Gg: AZFdTZdJFRI0UJMolG4U3efsp/GvepXiuZgmzzBJmsi3PU1Pypk2wi08xc2QHaaAdVl
	BHxCdtwIJ/gNFRvO5dEQNqhiBPHIBtWmRGjoGr1ZIQMFzKNN6BR9cW+Tqbk4H9YpLDWO6pdU6cy
	8UoA4AMkWTGUBhnLCJmaWCFXSZibZP0x65OVf8O5kFq+d5og88Q3mIe6PoW2pDKDB2+5iFGRpbc
	5wqhllaKmvTBIC2ljCjPRnF19NMpTrgp90TLKkeVM7zqw151DdfE5023uWCloG2UMkhfP9Xu1/l
	VRzrPhpqJChZv9azHY6XDfk4nC6k52hald00Hg/L7cgvsOr9Xlnh7/derCuIO9Bgdi7BcDDV13+
	tTsWaIYAPYjq5v0Lyhzy1DdWojcY6EvaXIllcA/lR00iehDWoUOVVSE/bUCwjfevBL4hSkRGBDT
	EMN0WtwkwjoeTmUxO3/8OMW82r4ya+NuPvsZVImdNA0SodM79CgOW0A9oLqOHRjIckN5jQeMehR
	tRxsVyaHKlXwDLd3tPGM+l/GR3iD78OvLBjBWtjYPijm+1Wv59HrjEOhiqHTstzd8xkgOhcQs6I
	Reo0fZxoX8JqDFJuWb5Ddq3Fqgn5hcREyBc1I9EDqFXKaDeYj71wijPSC+q0YNf5O7R0eg==
X-Received: by 2002:a17:907:c21:b0:c33:ca5e:8ddb with SMTP id a640c23a62f3a-c56751e2d8cmr255929166b.28.1797458743396;
        Wed, 16 Dec 2026 14:05:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecef67sm116984766b.50.2026.12.16.14.05.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v3 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Wed, 16 Dec 2026 23:05:34 +0100
Message-ID: <20261216220536.320251-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220536.320251-1-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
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

The reset GPIO is only known on BCM47xx, from NVRAM. Read it from
"reset-gpios" on all other platforms.

Use logical values for reset, so DT can give the polarity. The
BCM47xx GPIO is marked active low to keep its behaviour. Use the
cansleep variant, the GPIO can be on an expander. Errors from the DT
lookup are returned now, so -EPROBE_DEFER works. On BCM47xx only
-EPROBE_DEFER is returned, like before; other request errors and a
missing GPIO mean no reset GPIO, so these boards still probe.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 19 +++++++++----------
 drivers/net/dsa/b53/b53_priv.h   | 15 +++++++++++----
 2 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..4ba1b0dab1d1 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1020,16 +1020,15 @@ static void b53_switch_reset_gpio(struct b53_device *dev)
 {
 	struct gpio_desc *gpio = dev->reset_gpio;
 
-	if (IS_ERR(gpio))
+	if (!gpio)
 		return;
 
-	/* Reset sequence: RESET low(50ms)->high(20ms)
-	 */
-	gpiod_set_value(gpio, 0);
-	mdelay(50);
+	/* Reset sequence: assert (50ms) -> deassert (20ms) */
+	gpiod_set_value_cansleep(gpio, 1);
+	msleep(50);
 
-	gpiod_set_value(gpio, 1);
-	mdelay(20);
+	gpiod_set_value_cansleep(gpio, 0);
+	msleep(20);
 
 	dev->current_page = 0xff;
 }
@@ -3363,9 +3362,9 @@ static int b53_switch_init(struct b53_device *dev)
 		return -ENOMEM;
 
 	dev->reset_gpio = b53_switch_get_reset_gpio(dev);
-
-	if (PTR_ERR(dev->reset_gpio) == -EPROBE_DEFER)
-		return -EPROBE_DEFER;
+	if (IS_ERR(dev->reset_gpio))
+		return dev_err_probe(dev->dev, PTR_ERR(dev->reset_gpio),
+				     "failed to get reset GPIO\n");
 
 	return 0;
 }
diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_priv.h
index df00a5ae46c9..c329411dbb28 100644
--- a/drivers/net/dsa/b53/b53_priv.h
+++ b/drivers/net/dsa/b53/b53_priv.h
@@ -476,6 +476,7 @@ static inline void b53_arl_search_read(struct b53_device *dev, u8 idx,
 static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
 {
 	enum bcm47xx_board board = bcm47xx_board_get();
+	struct gpio_desc *desc;
 	int gpio, ret;
 
 	switch (board) {
@@ -488,19 +489,25 @@ static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev
 	}
 
 	if (!gpio_is_valid(gpio))
-		return ERR_PTR(-EINVAL);
+		return NULL;
 
 	ret = devm_gpio_request_one(dev->dev, gpio,
 				    GPIOF_OUT_INIT_HIGH, "robo_reset");
-	if (ret)
+	/* like before, only a deferral is fatal, else go on without reset */
+	if (ret == -EPROBE_DEFER)
 		return ERR_PTR(ret);
+	if (ret)
+		return NULL;
+
+	desc = gpio_to_desc(gpio);
+	gpiod_toggle_active_low(desc);
 
-	return gpio_to_desc(gpio);
+	return desc;
 }
 #else
 static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
 {
-	return ERR_PTR(-ENODEV);
+	return devm_gpiod_get_optional(dev->dev, "reset", GPIOD_OUT_LOW);
 }
 #endif
 
-- 
2.56.1

