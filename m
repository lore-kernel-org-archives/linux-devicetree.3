Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906097;
	b=IAImyoih7hwb813mijX6Zk92RdWRmcbMpajAKAB2nAtCddZ0dUH57TTGkUEcyrd4Wg0Y
	 iI37X7oUfzKPclek7rKBboyVNELrUBoo66uBxwVz2qL7B29f7zEfiZqiT9ULamKhHdcga
	 BmSDi4VTMd0FATzkON3AHjMtKezuk6GFCATWfFk7a4Dh1/2MimB2VrTRYhNCPT6JBnxDm
	 dm5lY2dgrxpP6mwhy0rYT3AP0jHc6V7og/TfXEzS0gU5Z1cdAk8akEVKZo/pPQvarQfwz
	 Fsk/0dqtyQluY2mm2RqltL4WytORslxMqjlKW29rzn/Fql+BDJvuYGVVKPF6XwHPAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
	b=ZkJ+maxTXgfN0VMEGxMCTWvlMwfxFE1uM4lth+f76yRnzAhaNI/x0Zn8hrlX2U3w/RSv
	 vVc2rnlzqbZ83tlmeN5vuQUJN0NueoJGENOZN6H6VsSmH0JkV/Qo3425ylaMjc83LKK1P
	 4xcbVqaA3bf7oqkSDK9C29FJWIlj2PSue2krkWO4KZrr8voXREogpm0IO0moe7Lz1hM06
	 Pnk/fOvN5IO3rHWs2ymopKeCJI87y79fjSTEr0AIDvydCKH2jvY5nwE6reGKdGYzZj+Dc
	 Vy5GQDS46x7mftmMgu9Y6decdRUjflIQJPKq4pdKbMZ/fiONThsuEokU2YtfKrs6Juw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ws2Cd/Um";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B61E606A685
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B61E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ws2Cd/Um
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1722377f8f.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906095; x=1797510895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=ws2Cd/UmG2N8pzKEbWD25dmdaQoignI3PZas8VT6MrJ1QerdhbF1VkbKRNTn44ioRg
         QvVKjVr4G6jZ8gacHVy81crpcJYLKmjM8CVr85nsouHRG3HUURrVJMSDfNXFZqQ/6kXB
         h2EHqeb1uwIjpjOiVWSX9slH00vmdZTFlCnGvD6dWPobRV7AakRf+NEhLV12b72pZB/i
         9VBEXN132+9oJJZpiCtzo2KfzHTLCr6QvZjyg+XKM2/tUlPCP8s8SFUW+Kt6iT2djz7v
         fMhl6J30LgU7wq0ADWMf9KAVTF6ZItL4+qBvMx0J+mgynLwWKs9ny6N07U8fun/+uGK5
         9mVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906095; x=1797510895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=HAmyreMIfiCCjS6tnmiWQKJVxomElx/vkGelZKROOLRwRqsXaJ7yp5M7dgSWsQCU64
         3BmXL5JkI3aNPpewRJ4u188Xua1+v5P5/BWAqgHAp5j3qdW3+ArFB8fujNXJycTY1jYt
         TN9JOfz4P4rP9k1bNzTIvA5NySw96Po312VDGJqnFwRL1CwOqr+Z6jx1iPIgKDVieR1N
         dIob7o9yr2ZwuFO3zKJjHt4M/rfrIkeiVANKN1GDsz1XeinvkGPbrqNAP4r7sxnZBsuV
         2SZBbfmCmW25Pqr8hm2JfLH2KxCKkyJkcmI4jKWWFj8xKZrkb8nPXILQS83I+mq+IB/Y
         PTiQ==
X-Forwarded-Encrypted: i=1; AL+hErEs2LJixneupE+Vfau7edujVR9k9GRb0FUUSGrfQ6AFMQyLGp2Ge8JVNFeJPs1KtT92eQt7h1RIktbr@vger.kernel.org
X-Gm-Message-State: AB4q+uHlPWX8VBjVwARl8ZOphr9Kffg4CkW5Fo1xLWQuyAYkc5iXMJjm
	ytesibrqQU4QinyIPKpKjqwfzDp+/9YfFD7JhB49q7Pz8yM8aOVFwpVc
X-Gm-Gg: AZFdTZcM0JcIvOjU9zW8zhro+opE09sM55oxwpteI+oQ9SBUaMWIrZ2ESFZwiV1WsO8
	7JiUP09701c4dWdvmTvbZHD5Y13CDUz8QPi5ly4nqqyXcU6xcSuULi+OqPfmHiftlSQ5slNn8Bv
	Fo2AZz/k625WHFsnVHUaYCR3h+ruJxYInsShapVfAiSm5H/pqKdU6ynWRFBDc2zjGeaVU4zJs+X
	NdADNKSZbha6hP7SoM8cOzFd6qHlcaflWxjDOLLu9a9x3M/lc1Iw4hJeSck/VF6SyM2VO78BU5G
	IJcyIjSri9dT3J0aNrOsgv8BAgQRnYIwl/UhuDqJ1hQUEf/RiIDds/vlSSWrfvYrqLavXaE3YOd
	2CoQDIR8lVzA4T6e8/DGRrHn0nWKBIdFlt/atHVkO5iPJ1ipOx2mZZBfr1gLtjlRXRuGxLeuzgY
	f02lu3poD+Qn8P9JoOg33ZmvFOBl8TG5nCbA92/ZYD91Px1Vmhgk6IhzwgThJoVgSOxW6rlGE7C
	iX6Ms/B9+DWgCh3O85ce9RQDgQNKbkIVFI7N/soAZzrRbb0u952vBs4zuLBZk42MCq/UsUbaj3o
	MqW+GPROf1TO1OzClw3QhSJydF0G7B5i9b8wJ0jpRZFxgzQ5ygNTXSEbJx5JsYi1/SYYidEly67
	wQjCFIBI2C8KUYHjbvCqvzwRfazQ+41ZqPQ==
X-Received: by 2002:a05:6000:2c04:b0:48d:ed0a:e064 with SMTP id ffacd0b85a97d-4e04b781d3amr10535069f8f.24.1796906094761;
        Thu, 10 Dec 2026 04:34:54 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:54 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Thu, 10 Dec 2026 13:34:28 +0100
Message-ID: <20261210123444.1105789-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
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
synchronize RCU to wait for any in-flight phylink_pcs_change() calls,
even if phylink_major_config() already cleared the association.

Conditional RCU synchronize logic is used to handle case where a PCS is
not used by tracking the RCU state for the phylink instance.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 32 +++++++++++++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 030330a5c373..479ae87d2daa 100644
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
@@ -45,7 +46,10 @@ struct phylink {
 	struct net_device *netdev;
 	const struct phylink_mac_ops *mac_ops;
 	struct phylink_config *config;
+
 	struct phylink_pcs *pcs;
+	unsigned long pcs_rcu_state;
+
 	struct device *dev;
 	unsigned int old_link_state:1;
 
@@ -1240,6 +1244,13 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
 	pl->act_link_an_mode = mode;
 }
 
+static void phylink_pcs_clear_phylink(struct phylink *pl,
+				      struct phylink_pcs *pcs)
+{
+	rcu_assign_pointer(pcs->phylink, NULL);
+	pl->pcs_rcu_state = start_poll_synchronize_rcu();
+}
+
 static void phylink_major_config(struct phylink *pl, bool restart,
 				  const struct phylink_link_state *state)
 {
@@ -1295,10 +1306,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			phylink_pcs_clear_phylink(pl, pl->pcs);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2070,6 +2081,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (!pl)
 		return ERR_PTR(-ENOMEM);
 
+	pl->pcs_rcu_state = get_completed_synchronize_rcu();
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
@@ -2157,6 +2169,15 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		phylink_pcs_clear_phylink(pl, pl->pcs);
+
+	/*
+	 * UWait for readers that may have obtained this phylink throug
+	 *  a PCS while phylink_major_config() was clearing the association.
+	 */
+	cond_synchronize_rcu(pl->pcs_rcu_state);
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2642,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
+
+	rcu_read_lock();
 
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

