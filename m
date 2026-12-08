Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737776;
	b=MKdjZsyrAJdfV335rpJ7DdeZky/pu+u92swYJ+ZKY80LdM6gWcZ4yWusx6F7ALBU3RGX
	 0Cd6ZSNo30yh1mOgknXADT3Pp6ptix9KIu+i/Y65BTLeGYLS/pSQ0ps9vNe3peJJxXpOb
	 LSDRK0orURl06SwKGZYMF7IvpZWuIqtFMtHHLuo2VPpAwuRGR3kyzybMA7tX6Xn5KP2t2
	 F+ZFcUwX+dRos14+Ay/xjdgFydd7JFqun01CiZPdqxh/zJBnyzhUAeWwpF6FmxYJREdBH
	 0mjM1F9MQ0obDskJGS4yv9CSc9DE2ktP52jbJz0ILzVuGoKFWpsn7uzYvUYJ2EdYaXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
	b=t5ggnuppcHLZLtdZYMS0fyhvZuPOB1xoMMJYWPutqzEhhJafsX0UoLPTFffbzcJs7Lrr
	 cQiw5MwmMJoSwtxqSezQl+yKFIJvIhWaZLEiMxZBsJ4Y4Kc+O1xC1FvNn2QraGoEUgloI
	 UKimHvkUoAVOlgyXonbdMnr4RtzKBLcZ4dXPTnNsf66XG4HID1FZXfIrAAr9AWh+aPM88
	 aGx9p5IpAldPM93IwZkbQFrT1pQMNExaNi5yYQV3asNPTv0vKnkpCkU4Wrpr90F2cuK1U
	 STQZC1LHc7g8Wp+jqCT2tABA8Dh8WPZD64Y7a2pTFWjeEj34NgZIs5dWAfvPPgCcVNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWVuHlk2;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAA9606A685
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAA9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWVuHlk2
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so7649675e9.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737774; x=1797342574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
        b=uWVuHlk28OCalak0/1Xc76/kc3MVb9itwNUIyBf4df1g8rm+0caVT6tnk0ouAohQoL
         kTGGRUULhQWMnkJrGvRY9R7+qYSLlBRRTsS0/+0CXSUDbgWpi0iVb6fUvipKNFxFNRx+
         KspIufRPvVAUiOSJ/TExEwOHkrQYqHAzdLc7Q2lrY4ZkK7N4SXJZ7gT37zPWxsbpBPDY
         WvsQm2GWMhWKwQeO8kwTiKsUuZCc8h4Xl53RgmpvEp5zNcOuAd/wC68avhkqAimamGdT
         H7CfCKBHgbDPCdBtUDu/F61Bg3CqPaGUwqHUt2v7EBXscEgWpQnF62w/foMJkNJoPnz4
         vPwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737774; x=1797342574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
        b=Z1fIBen+HVGpjrBDXbLfVvfa2wEFnSbZz7KoIMfL0U10FREKiexobw1DoBVbEVEbKH
         hWVvGrctoSYDZeGcZVeNvNjZexsaxcgM3Rax+b15nGNoC5NgjaClZzw/DA/8617H5nhW
         th1f6L64l+YY8M1ILhIJjT1bRnIn7IFWmxJao+sJ16DDX47Si40H8USU38+8uyMbPPGO
         gf7hA+EBAvBFNf+Mbos6UzS0/gu04aXqe9u4NOzWznEbMw+8SXPoJjplBEamG+NovLio
         PT6uC0OcenH9MUrmCLY49YuvcJhTGjlAJiWM65/ej+VamxQolC0kJrAlUfG8RWlDakJK
         xXmw==
X-Forwarded-Encrypted: i=1; AL+hErFYcqgcIml4sIrk4kcIYDGVBMfeZncGD9m0spoSVD5Uj/zAhuk0fc/1sVWpX7wM2mTZhm1V5CTRrGpJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+l9spWiM31aaCdhSvyd3dQn1lFXh3mOcFsPK7jD0H9/wOG302X
	1uNSYsyU2ktZ47p2ISdtPrze74pHxBG5S3I4au4JKF9qzL4DVdw5suXd
X-Gm-Gg: AZFdTZfVFCDCferjtxO2tcxkOlOYx6Ze4n13loyhXACaFsTF1i+ZoGUQMKOAV/mybUN
	2CDsHMz0hIIZ+UD6M/i+IOgEo+fzZN4+fVrtBz9UvBK8LIlL/PweMoCrd3Re3fl6WCumUqTbx3l
	bv7cVzOK9YQPHKAAnKalV1gDmJl1aUNQ2pHi7l0g8maQVPHsW50ZmEmbckFwahO34i48xYnkdM2
	1ADjakadiKjaHqvdmyvh/mTsyGdR923NxPAwIpPKKESixWtvjakHYEu7cRpp9kLLYkIrqNAUo2O
	FGSoQ5R8Y1z09tVkYHMPqIG/uxAQli848OC2LM4SjcTcw2IjWboQAscTiepXHK6S2ZVpluMK6Pr
	PnbDE7hMOuxF8D95j7eYx/BMZk9ZQS99Gf2e07Hky9yBo38FzzV+VvO8za6EBHvJee9KlxQprOz
	cRgyjqKrzkBR/Frjhtrze9JK16jIVWZ/XyaSg5SVE9XKIdx5MTwpN59q17nhOpACrfWxhNzEa+Z
	JT9PYXoWZgzU0RjDyioD7mElKfTCYgH4E2N54gROV05ev+cINEkhUtfEWFHcX8edYhr1HRgyRVb
	ws/ujmtGrIjJJRGrlV9nSvZZhGdCEey3BFRcZnPoqTkn3fMzR1y2nf0wnQ0psylPOYw8yryenWw
	bRYiL0amqKvNMxzYQcQ==
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr263516715e9.7.1796737774018;
        Tue, 08 Dec 2026 05:49:34 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:33 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v24 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Tue,  8 Dec 2026 14:48:55 +0100
Message-ID: <20261208134922.236684-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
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

In the context of phylink_pcs_change(), phylink instance is dereferenced
from the pcs pointer present in the phylink_pcs struct.

There is currently a fragility where this pcs pointer is never set NULL in
phylink_destroy() and would reference invalid memory after phylink instance
is freed.

In this scenario, if a PCS driver calls phylink_pcs_change(), invalid
memory can be dereferenced and phylink_link_changed() is called on freed
memory.

To address this, make the phylink pointer saved in phylink_pcs struct RCU
protected and access it under an RCU read lock. Use rcu_assign_pointer()
to update the pointer in phylink_major_config().

Also correctly reset the phylink instance pointer on phylink_destroy() and
unconditionally synchronize RCU to wait for any in-flight
phylink_pcs_change() calls, even if phylink_major_config() already cleared
the association.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 22 +++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 030330a5c373..b2cef28367b1 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -17,6 +17,7 @@
 #include <linux/phy_link_topology.h>
 #include <linux/phy_port.h>
 #include <linux/phylink.h>
+#include <linux/rcupdate.h>
 #include <linux/rtnetlink.h>
 #include <linux/spinlock.h>
 #include <linux/timer.h>
@@ -1295,10 +1296,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			rcu_assign_pointer(pl->pcs->phylink, NULL);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2157,6 +2158,16 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		rcu_assign_pointer(pl->pcs->phylink, NULL);
+
+	/*
+	 * Unconditionally wait for readers that may have obtained this
+	 * phylink through a PCS while phylink_major_config() was clearing
+	 * the association.
+	 */
+	synchronize_rcu();
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2632,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
 
+	rcu_read_lock();
+
+	pl = rcu_dereference(pcs->phylink);
 	if (pl)
 		phylink_link_changed(pl, up, "pcs");
+
+	rcu_read_unlock();
 }
 EXPORT_SYMBOL_GPL(phylink_pcs_change);
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index a7b6294cc4a0..27515d0bc57e 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -494,7 +494,7 @@ struct phylink_pcs_ops;
 struct phylink_pcs {
 	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
 	const struct phylink_pcs_ops *ops;
-	struct phylink *phylink;
+	struct phylink __rcu *phylink;
 	bool poll;
 	bool rxc_always_on;
 };
-- 
2.55.0

