Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844430;
	b=SYB0DCt+V2P+9rVw8eeEGS4ZMaQ+oBw8Z3qI4OgslkgMpWtgJ+axU22tAjc60H5/fhIh
	 bEB92awA3mngLc2SgclJnLOkVIoXpVNdYvlxgQvK7mrdH1yxdYrWPZd9IegWuTsJFmNHK
	 uR8/dOT+i5bUCj4q8K80JnZJsRB1Z7MCTP7DGf17Y70bZ/ZB+4ByyOGmKuUQED6l/SuIl
	 2koW/piUNRhNUizDc7lpumMTsvLs8moF1VD2GFBya9ALrNcJKDvBBQH1JTn75nE8LWv9v
	 2qCUXUWmlR0bGs5QJI1t89VOx7TRhysy647eiteRUfmWVRWlIKnHzpv2NpIcyWYn+LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
	b=ELJZsgkesfr236AWdhtcaSjeuHtXAcTeEDlc4Nrq1Sgg7zIsCxBkgR7yxq577ts+XGQ6
	 ZxBcwG+cyQFJSnQsv03CEj8McLLwp1LIdiN0oY9UEM/2cwwbHcTKenLwE4aTBh7wW3Lls
	 9AoCe0i4DeEzRJMD8w5CSIL+nFlxt6G9HytI9RDlN9YvdXn0b286F2x2/2D5KIpt++pAM
	 Im8rGnlbLllmvr6K2sYrMNUpXO+JcxJHzWO6b0xDu+iUMlPFLwrQ3L5kJrm/+K/orToHI
	 bicGMmntRikBtO7ArZ1phge8tdhwokUL28yUjV093QRCikAoI+qkF+naJEn6Ncb/Xgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VW8QwvEh;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935A3606A6B6
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 935A3606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VW8QwvEh
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1231552f8f.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844428; x=1797449228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
        b=VW8QwvEh2FkPoOMvW+yG6Xf3+ZQjdGpWG5105tIGdrx9kDfZKtz6sCx+Z/Ci+BtNda
         4ukOn8Xj6SnGPThv0xVK/FDclWjV+Cr746umGr5uf1AzkAaX8deXTj1fkh3iTRVHJtak
         29XFhgPZpAbfXirqvE71UHXrMwF54Cll9xU/hLjHxdsF3wzVLyj7Z94EqOe0oqSIC5Y2
         a4W2rW4DpTDQyaUr2KKrAtPwApDlgoV80Se3tQwbJSC1ubgq7XkQm80T/OIIAtaNmedq
         J2qz+pvLQLmtvyZOe4H/MNFXdxIApmymtULYFQXK0ku9vVdGgZ2oI746z9LIBxpCrGCd
         7aIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844428; x=1797449228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
        b=spCVofIs73LEMSraf5VVmam9259T/nLMRuJeFLW2SEumSiAW/lvyP6V10UA/zSESt6
         YLOnhE6+dIsAo0+KTZXK/Cax7Z6NzaOLcs6xzY4KkKBMd8XNwrbawwynXHumkvFK2qFK
         aQzvC1/VIRB88UhSceNmcOhAP5RZb8dH/1zB8XYuhEerBr7J+zDMy7Bo8WKIFbekmWvr
         bMm1BO30RJsd0Bwa5EY9oqGXFpZjEnVa4dsAoapYKRdXROfJbLggUVLVq2abXEoIhZmM
         mXDY9sW6loL8NIxp3h7IfGB2s4WewwVk2ONvsyqMkI42aAaBaN9da/Y1cRvHU4kBScqg
         l+Bg==
X-Forwarded-Encrypted: i=1; AL+hErE9gU38fS79TzKRXTzURYn8LKZdxIxAEFNMmHZAnYENupbJaKtvojcQp4Xo/CH37UIsI8ddESTMeFiR@vger.kernel.org
X-Gm-Message-State: AB4q+uEWCtQ1vkW4MreygbYZbDH8466sShj9bds5Pr6KUyTgTbFBgv12
	os5rQ/SFqWDGeJEte0KXUIjQUlpYiBnydf29Qs9mvnXjpklPdPpve7G1
X-Gm-Gg: AZFdTZd7LbBIrCYs3p1ljBCQ9OmuZI6nGAI4pukibvAFwWaV03CYHXFhw0mJCeF38fx
	jzUPwrY8D9y8Aa6pjo6DatlCmCBKUB6V2fRjRlN7WYRGD045GBOd/Ld7Rbz8fH4450/5AucJo9p
	iV4WwIuQ1H93njJbwzujpL3Ct1ozR0Jrjwnr+W8jXha/I7uEQwxOD7S2w1ZcQ8I1fh5jdcEqOhc
	1rIomytvy49Q9XI9lykJXzIHR8j5Kb8AO7yBvu01WQzggOAHUqZVxfyK5Dr/MjRCfSW0EHbQY2B
	qMboDAhGN+Zblo3Tx5NJcLBOmSYQYJ7CJ487SR/gRAZE0avVWBqMjPV9hwCsmrpecCJ25AGiNal
	vfvbdDoeWCReZddLAWrkyN2WicxV8sYmfs3JOZ2j4alKc7xsMwR8EVBwNcd5Kn5jFTdEoyZQEDQ
	MpsPHHarxdNW2ZH5WF29JShmheqTRPmy3hOhC5bOiIj5SxTd5rqpQj25L7uiRr5BO6ZwKvSKwng
	2LrHMrrkeUgfSat9fdlZAqHDfz25FVOTdkB4ToKu5FVzvuNRNHUzOcY/WzC3ElReWfWDA7m1kA5
	PCFqO8jTtCithbo5v8vT+hQVOO1A+Kat+eJ3zDSoP320fN2VVJKUyQrGp1wwy4XytIMRjW1b4nC
	oWQE/rkoQP65hIP26CW/YLUr+VnS1PHfwhg==
X-Received: by 2002:a05:6000:2483:b0:4d0:6857:b988 with SMTP id ffacd0b85a97d-4e04cf727d0mr6679732f8f.52.1796844427982;
        Wed, 09 Dec 2026 11:27:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:07 -0800 (PST)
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
Subject: [PATCH net-next v25 07/15] net: sfp: support deferred module insertion
Date: Wed,  9 Dec 2026 20:26:31 +0100
Message-ID: <20261209192644.816952-8-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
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

Add support for deferring SFP module insertion when the upstream
device needs a dependency that is not yet available. If module_insert()
returns -EAGAIN, keep the module in SFP_MOD_WAITDEV with its transmitter
disabled. Other insertion errors still move the module to SFP_MOD_ERROR.

Add sfp_upstream_retry_module() to let the upstream retry insertion
once the dependency becomes available. A successful retry continues
through the normal module power and link startup sequence.

This is needed by phylink when an optical SFP is inserted before the
PCS provider for its host interface registers.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/sfp-bus.c | 16 ++++++++++++++++
 drivers/net/phy/sfp.c     | 17 +++++++++++++++++
 drivers/net/phy/sfp.h     |  1 +
 include/linux/sfp.h       | 10 ++++++++--
 4 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/sfp-bus.c b/drivers/net/phy/sfp-bus.c
index 8679d27bf1ba..66ac02f91bc0 100644
--- a/drivers/net/phy/sfp-bus.c
+++ b/drivers/net/phy/sfp-bus.c
@@ -563,6 +563,22 @@ void sfp_upstream_stop(struct sfp_bus *bus)
 }
 EXPORT_SYMBOL_GPL(sfp_upstream_stop);
 
+/**
+ * sfp_upstream_retry_module() - Retry deferred module insertion
+ * @bus: a pointer to the &struct sfp_bus for the module
+ *
+ * Ask the socket to retry insertion of a module whose upstream
+ * module_insert() callback returned -EAGAIN. Call with RTNL held.
+ */
+void sfp_upstream_retry_module(struct sfp_bus *bus)
+{
+	ASSERT_RTNL();
+
+	if (bus->registered && bus->socket_ops->retry_module)
+		bus->socket_ops->retry_module(bus->sfp);
+}
+EXPORT_SYMBOL_GPL(sfp_upstream_retry_module);
+
 static void sfp_upstream_clear(struct sfp_bus *bus)
 {
 	bus->upstream_ops = NULL;
diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index 915156743701..e5ddd62318bf 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -43,6 +43,7 @@ enum {
 	SFP_E_DEV_DETACH,
 	SFP_E_DEV_DOWN,
 	SFP_E_DEV_UP,
+	SFP_E_UPSTREAM_RETRY,
 	SFP_E_TX_FAULT,
 	SFP_E_TX_CLEAR,
 	SFP_E_LOS_HIGH,
@@ -111,6 +112,7 @@ static const char * const event_strings[] = {
 	[SFP_E_DEV_DETACH] = "dev_detach",
 	[SFP_E_DEV_DOWN] = "dev_down",
 	[SFP_E_DEV_UP] = "dev_up",
+	[SFP_E_UPSTREAM_RETRY] = "upstream_retry",
 	[SFP_E_TX_FAULT] = "tx_fault",
 	[SFP_E_TX_CLEAR] = "tx_clear",
 	[SFP_E_LOS_HIGH] = "los_high",
@@ -2823,6 +2825,10 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		sfp_sm_mod_next(sfp, SFP_MOD_WAITDEV, 0);
 		fallthrough;
 	case SFP_MOD_WAITDEV:
+		if (event != SFP_E_TIMEOUT && event != SFP_E_DEV_ATTACH &&
+		    event != SFP_E_UPSTREAM_RETRY)
+			break;
+
 		/* Ensure that the device is attached before proceeding */
 		if (sfp->sm_dev_state < SFP_DEV_DOWN)
 			break;
@@ -2830,6 +2836,8 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		/* Report the module insertion to the upstream device */
 		err = sfp_module_insert(sfp->sfp_bus, &sfp->id,
 					sfp->quirk);
+		if (err == -EAGAIN)
+			break;
 		if (err < 0) {
 			sfp_sm_mod_next(sfp, SFP_MOD_ERROR, 0);
 			break;
@@ -3091,6 +3099,14 @@ static void sfp_stop(struct sfp *sfp)
 	sfp_sm_event(sfp, SFP_E_DEV_DOWN);
 }
 
+static void sfp_retry_module(struct sfp *sfp)
+{
+	mutex_lock(&sfp->sm_mutex);
+	if (sfp->sm_mod_state == SFP_MOD_WAITDEV)
+		__sfp_sm_event(sfp, SFP_E_UPSTREAM_RETRY);
+	mutex_unlock(&sfp->sm_mutex);
+}
+
 static void sfp_set_signal_rate(struct sfp *sfp, unsigned int rate_kbd)
 {
 	unsigned int set;
@@ -3189,6 +3205,7 @@ static const struct sfp_socket_ops sfp_module_ops = {
 	.detach = sfp_detach,
 	.start = sfp_start,
 	.stop = sfp_stop,
+	.retry_module = sfp_retry_module,
 	.set_signal_rate = sfp_set_signal_rate,
 	.module_info = sfp_module_info,
 	.module_eeprom = sfp_module_eeprom,
diff --git a/drivers/net/phy/sfp.h b/drivers/net/phy/sfp.h
index 19fe29d844a1..de0b89f6fbca 100644
--- a/drivers/net/phy/sfp.h
+++ b/drivers/net/phy/sfp.h
@@ -20,6 +20,7 @@ struct sfp_socket_ops {
 	void (*detach)(struct sfp *sfp);
 	void (*start)(struct sfp *sfp);
 	void (*stop)(struct sfp *sfp);
+	void (*retry_module)(struct sfp *sfp);
 	void (*set_signal_rate)(struct sfp *sfp, unsigned int rate_kbd);
 	int (*module_info)(struct sfp *sfp, struct ethtool_modinfo *modinfo);
 	int (*module_eeprom)(struct sfp *sfp, struct ethtool_eeprom *ee,
diff --git a/include/linux/sfp.h b/include/linux/sfp.h
index 5c71945a5e4d..7fd4ebf1c74f 100644
--- a/include/linux/sfp.h
+++ b/include/linux/sfp.h
@@ -550,8 +550,9 @@ struct sfp_module_caps {
  * @detach: called when the sfp socket driver is unbound from the upstream
  *   (mandatory).
  * @module_insert: called after a module has been detected to determine
- *   whether the module is supported for the upstream device.
- * @module_remove: called after the module has been removed.
+ *   whether the module is supported for the upstream device. Return
+ *   -EAGAIN to defer insertion until sfp_upstream_retry_module() is called.
+ * @module_remove: called after a successfully inserted module is removed.
  * @module_start: called after the PHY probe step
  * @module_stop: called before the PHY is removed
  * @link_down: called when the link is non-operational for whatever
@@ -588,6 +589,7 @@ int sfp_get_module_eeprom_by_page(struct sfp_bus *bus,
 				  struct netlink_ext_ack *extack);
 void sfp_upstream_start(struct sfp_bus *bus);
 void sfp_upstream_stop(struct sfp_bus *bus);
+void sfp_upstream_retry_module(struct sfp_bus *bus);
 void sfp_upstream_set_signal_rate(struct sfp_bus *bus, unsigned int rate_kbd);
 void sfp_bus_put(struct sfp_bus *bus);
 struct sfp_bus *sfp_bus_find_fwnode(const struct fwnode_handle *fwnode);
@@ -635,6 +637,10 @@ static inline void sfp_upstream_stop(struct sfp_bus *bus)
 {
 }
 
+static inline void sfp_upstream_retry_module(struct sfp_bus *bus)
+{
+}
+
 static inline void sfp_upstream_set_signal_rate(struct sfp_bus *bus,
 						unsigned int rate_kbd)
 {
-- 
2.55.0

