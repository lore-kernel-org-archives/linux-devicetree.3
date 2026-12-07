Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681647;
	b=ayioo4YBLztQlZWn5/TxtSa1UnwUKiS549BUX82IgOulFOft9PGus+YfV9SUAnKbdi3E
	 ygD0rqU5XBq8rueYqxhuN3gSgxj8Dw2LISQwU0hY68xsCyms61lQxgWzdSQOvMsz2aOFL
	 6PghAJPJ/1LysgDHNdTJs4hsVbkJwlFx4u5gkRrfnFtIjwlUF1XU1o/wpBXsPh1AB7++4
	 8f4smryaCQSKqCwOy7vvRCOCiYkuAbQxUZMFs31o67b1SWuLkjs0iDbWJmy4+IznrsuXh
	 HHi1i0zJG2BSOWjvUH+E8TSX5fztYL9edQPMA9Mgib2XDM43eu10PbBa4gdXa6ngfPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fcDr4gl9iiYpr4e6dxgJcYlLHGP+/c6k+djuORX3VG0=;
	b=mp2yWXxRnlOC3aCX130s7X13a98sU/AVF+vXgn6p2f+pH0a9J7y4028M/pjOtTAeZqNf
	 6sFAUlTY95dZj8RzrfYTDOKdnP9w3HIlyaTTg+33zc6JQ4f1kokHT7OWNXEuhhyQACuJ/
	 6wfAgsYZm2AQHTE+L6bzSTckbc56CxtVJIugO9zPoEkI57aFoW+BqD5lOPai7jcNG1YU9
	 z1Zc6LvPTeQikl5v8LTdAlzg4LzGWOt7LTrkbTDtlU2/vXxJO5w33u+sE7zYxA5LigavF
	 32Rj/3VHkZ86tFTParuFRgBk2xHb47bKpGcxLk6IIw33zbiNW4LrY3DebAe7j3dmHow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5ZCaEnd;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393D3606A689
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 393D3606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5ZCaEnd
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso44431175e9.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681646; x=1797286446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcDr4gl9iiYpr4e6dxgJcYlLHGP+/c6k+djuORX3VG0=;
        b=Y5ZCaEnd2VyTRjSbIqSZIiD9KojUG5+opSLxEkNWUsLcYY7V1tI8WbKg0JtFESN2ot
         +zvO8HSa9DW6DqNiYLrhqThkQdAedhuYRpi+BUvGWXyeVyheiU0gP59loiRHCYY8hlXE
         CsdA/eQVuSC98XtqrAe0NF9cs+2Z51A96DB+mf32PRdgOGKc37bGi0aDRXCNWjaS1YjQ
         gsY5PuRHkAckP0SlcDS45xVkkNdI5Ksowk4ChLqy5yj3cKcHNexYDfegaNvw1Yq8hQZa
         BQB+sz5ZJfoPlgA6CaIuGD/BOajSHZZtULAySlaxcI/k3pvLgAxtk4hDQxHyqZVleErN
         N9bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681646; x=1797286446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fcDr4gl9iiYpr4e6dxgJcYlLHGP+/c6k+djuORX3VG0=;
        b=i69OpRjXSxnz3TKB4/Y5ZUI7pgnR1djjEZ9m5CK8gn/TejHkyY6uNYJrNbWjz2bYpq
         tgIxx3II3eMcEgIMgvHy7yESBcljPEC3yId4GT/UOzvhI9E6jriafTher/awHGuAvhqH
         yN53KT3mX1f996pcsiIFksBBcHN/HzjTxptCUexjYTZNk6x98wtTLzXSiLjsmmxIvWyG
         x1WcuKU5YvL4qAwnhXNRoRsI5j9OT+f91krptXq5EOKJPBA+ZuztKXj9HfPMBrW4yYW0
         obGi+wYX7FjqDoaar5/VYBWFEsCHkKz9fYprfRKIIeb3yRfoQ/BIBme62GDJQR3CWsR7
         A2WQ==
X-Forwarded-Encrypted: i=1; AL+hErFMve2R57cc2PWpCSn0iKwKpcQevYN/q0iyJmbjUiKLKC7WrzaC1Dve6ppKbel+eamwBpIM663mLi2A@vger.kernel.org
X-Gm-Message-State: APuU4Z979dbmQcw757ntzR611wv0+M1UYMN5QVd66w0qHgzBC7l4tf17
	omkUGNlY/tQ0/J93KrB/Uu/FpdYIUg0TB8fpncNC7OzlQabzbtWF8c8A
X-Gm-Gg: AZFdTZfQfDkJfjNhkVAmWC2Coox7kMMFXkjZYbkYvsqjIZab5fcyrsHUIlZ4Pcc1bNT
	xBmHjDBemQiIW6V8TAXfrgQWQ/J9LhaB50luX6obh1cVHu7gALglQdw3+KhPgq0yCiGdm2GXGJg
	pIiXGkgbJ9RVePvhN+awvXFR/T78dybNgAj+CovqPKNDSRjUfIv3djVXTjiY6BGDwM1cwWrdbi0
	96DmE4JBA7n5/qIqR6JC1C0BOdGDnPiMEf5toz83mVLSF7Oyf4XJMlQktIW7U0yUoxvAzD06suO
	RT18F8tQ6T8w1gSlI6b4as/+gjVIsjaiUvU4wVSZTBgfDjLELjU8lcnWhND/vix/p5Ypt6IsYCP
	KOumnPzqZ6+Kjb/cNpOae1Oq+/X2CC8T+DFFVbRyB+OLNzQ5+SJx66OFfngnuXZf7FLQ3Xzcbn7
	XHtVR574U6S+wQvY7N6o45aDY+hLO/NEnkdCphiSTl5Zkx7OB/rg4puHCgwF0Pt8ASqzduEj5VA
	3Z+JTggkCwK1C5eE7Xc0OExs0llrXZRzyU/Uc9B8ELuRFto9LU5nhMEll6i7/ABShC6WBq0Xv6b
	SJygQC0Q5xMiVVkze2YnoLT1KdM=
X-Received: by 2002:a05:600c:1d15:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bbeb8cfb96mr251268785e9.32.1796681645602;
        Mon, 07 Dec 2026 14:14:05 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06b4de3asm19919285e9.0.2026.12.07.14.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:05 -0800 (PST)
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
Subject: [PATCH net-next 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Mon,  7 Dec 2026 23:13:50 +0100
Message-ID: <20261207221352.64396-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207221352.64396-1-wafgo01@gmail.com>
References: <20261207221352.64396-1-wafgo01@gmail.com>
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
BCM47xx GPIO is marked active low to keep its behaviour.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 6 +++---
 drivers/net/dsa/b53/b53_priv.h   | 8 ++++++--
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..8db025195218 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1020,15 +1020,15 @@ static void b53_switch_reset_gpio(struct b53_device *dev)
 {
 	struct gpio_desc *gpio = dev->reset_gpio;
 
-	if (IS_ERR(gpio))
+	if (IS_ERR_OR_NULL(gpio))
 		return;
 
 	/* Reset sequence: RESET low(50ms)->high(20ms)
 	 */
-	gpiod_set_value(gpio, 0);
+	gpiod_set_value(gpio, 1);
 	mdelay(50);
 
-	gpiod_set_value(gpio, 1);
+	gpiod_set_value(gpio, 0);
 	mdelay(20);
 
 	dev->current_page = 0xff;
diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_priv.h
index df00a5ae46c9..c407f1ce5f87 100644
--- a/drivers/net/dsa/b53/b53_priv.h
+++ b/drivers/net/dsa/b53/b53_priv.h
@@ -476,6 +476,7 @@ static inline void b53_arl_search_read(struct b53_device *dev, u8 idx,
 static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
 {
 	enum bcm47xx_board board = bcm47xx_board_get();
+	struct gpio_desc *desc;
 	int gpio, ret;
 
 	switch (board) {
@@ -495,12 +496,15 @@ static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev
 	if (ret)
 		return ERR_PTR(ret);
 
-	return gpio_to_desc(gpio);
+	desc = gpio_to_desc(gpio);
+	gpiod_toggle_active_low(desc);
+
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

