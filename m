Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906099;
	b=vBIgEsxniJ/KERnxUpVqCUZB41wsyJfgzpADotwfXZoASQuIyJPZcQwEspQ5Y8chDNBN
	 0IUL+6K+SMDBM5lQhRtnVlKh+h1cgNwqOYZWKX4cK3YeM+ttqO8Y3UE48nUhDajjVOyi6
	 DDH1A4UDCdhQrvQ6u6SBB1o6wJ6QymQSyVI6km8mYrCGwmupmKQIIJBS9p22Z7/6B64Ds
	 by50ShYIWFS0Al/+ZDW4Ki/+EkVaDPG4XfsYWjUqMQ5bl2h9uEE6awc3TTyQ1wSOA14MR
	 Dl6/G+eojAaohwLCLU8Gxw655+1oD+39edsqJS6OPBMl5QWc1lECJCFv3LhMwhhNRKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
	b=hLaYs9cDAIM+Ce6vCwh/Yi+OtAhAsQa0OhNv1LgEzDYWJnfScggSvjXRf8aQ1344Ov/P
	 /7sqqfkCGdfF1FinxusYGtxwyQwuMJBQfshTfQmI9e9XsHAsbT9duF0C1iMwu5lZjCvuQ
	 VH3rOG67rSsVprw3LVi7j3KIB7UQe865krRHsdsiquqcd5T8/dPf6hp5hkkz05vNs3PVL
	 P0AAlRWBGEHkgffmcJVVLCbc4XRMsucduSflJp8FLNiXlTYQ6PZO3gWUT4GpM8I9WCPBF
	 nMnVxNndtejxpFX9B+C4onc5DYqiCsfxQ/1sd24IFvgYNWcgi4Sxh3hNVv6AXo7DzNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPMfmE+4;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45093606A6A1
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45093606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPMfmE+4
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so534833f8f.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906097; x=1797510897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=DPMfmE+4I+EprAlG70oDLi5Ydo5NUze34r2nDrKP/4vKEjfODSTFFPaBgY05aIf2Zu
         hbELj8E8bw5lgV0mo4kGk2Y3O5nIVWklY89qzUspeqeobZOXOZPJQfg0ZSd+rM2OrGTS
         jBsx6bLxrHIAZXJ7NukMqw/mP6umeu1SYtpH0S1MGcKJqGxyuNG2pkc9G3uU/TRnU19g
         6UFGQfbwA6zndLXcrr/myv4KUzUTeaCrI26AYUGZ6tv88aWXOAX3pqpRNyKVJrUQkNSP
         Bbx0cRPnN1QGerw1MMlxolhioQOSYdeDNMdlCGCb6KeSYHbqvkkv5KIgxoie7szGnrQN
         101A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906097; x=1797510897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=tiLpQ8WRL5Uq0xO/MfEzRdrjioYDJmk0zB9qC2Pi+12+FPyKNN3l3OnCJmePJl809I
         XajEdtfMS3DADMwBktebvBzvP5ngU4LdS13FffEsEvrxuUQn0umWnluOKgPyFf3wGtZc
         OAqNSakhvjYOiKbu83Bfm3iOOtBBO8uRDM5lwj0yx5m/g7FRMMiKtS/aSpm7VgcbMjYA
         E2QbvJwIs+Vqe2421hG5LIumd+UzXWViE+uMaHL3HypUyr1gDIGFLuzOdIM2H5y6O7TB
         vkTGTZydI+MrkyzhGWapVubWoiQp5oscCQp0uzGETjrJKUFKEDZFlo7Lk9hnPIE4I5Nr
         q5LQ==
X-Forwarded-Encrypted: i=1; AL+hErFc5m0IxrsGenfOCjXsqqWVx5ZNpifAM7H0axIyKcCGQPg8xZrPQtkrKwiCRhdlHXCSdW9ehTyEWE9z@vger.kernel.org
X-Gm-Message-State: AB4q+uG5K/BsjFCZsSQ6qhBGnJbRbZ8WQYRZDKziV2rCAVgmOdlLwc2j
	QAIKCpTTOwek98vYmzLiv/1AlyB/E1tBt4OCek7kETkQOdTsRZ02Ne6Z
X-Gm-Gg: AZFdTZekJajafJr10P1VWd4bRmDFY4kVHSAPrQqWQ7fXMFvdeJxp0K5vahRFBdeMhUt
	nGNXir8V89UmBkBlwGGtJdAKQIwNEf7d+Ii0Sjic0cXUM2RR5Z8evywWrWSql1kVLt3L+HtIL9Z
	OYOqk2urrmnv3nsnBm/wmEUHYHJtcB3VRtXlzRImup1UxDcrioEgi0dKaBVv/TN3VhKw0BIkan9
	9bSneSfPqvA902u6NX+28fGpQtkC76DHFWYMjxNeuA8zIKjvwN+O9DAtz21T6ZA5yzYzqoGWwsz
	XRWnn1RjvRucAfGv+AHazywd+6tAc/wcn5/PZu3KXiIirv1ORabK4MMhvXCmNk6Az5JkO6X8HlA
	2EnM8DIw2n0Zz0rWho7Mwd+iY8ChrLIBmSwi+HaCx+pVwWgS4XV0xaI8CJhJPvdFYHX3Frr7s9L
	LIxkMGK+OuPLjx3YryUoJHiSMqAPf7kmvgLDAa/viCcvKM7G9yQzBQh9Xs1ffWt4e3NZNNPg6Y1
	InfZJ8xtnKJyLPk1iomy9Yh3cyj7Y/Sy8EhweCMsCAmyzAk0bQKSVvbHAsoxIg11S3aNYVLfic9
	mAuNrEsHlnFaFA6mies0StPznPstCcZO7LyQgCQYKHaOlCqHdMMCaX/Gew/+7eYl68733kaVJm4
	d4BuRi80iugYluNdH67DQTXTSCX+qGuf9wQ==
X-Received: by 2002:a05:6000:1849:b0:4ce:4963:cbdc with SMTP id ffacd0b85a97d-4e04737d854mr10512510f8f.17.1796906096649;
        Thu, 10 Dec 2026 04:34:56 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:56 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 02/15] net: phylink: keep and use MAC supported_interfaces in phylink struct
Date: Thu, 10 Dec 2026 13:34:29 +0100
Message-ID: <20261210123444.1105789-3-ansuelsmth@gmail.com>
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

Add in phylink struct a copy of supported_interfaces from phylink_config
and make use of that instead of relying on phylink_config value.

This in preparation for support of PCS handling internally to phylink
where a PCS can be removed or added after the phylink is created and we
need both a reference of the supported_interfaces value from
phylink_config and an internal value that can be updated with the new
PCS info.

Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 479ae87d2daa..d45fad53dc19 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -66,6 +66,12 @@ struct phylink {
 	/* The link configuration settings */
 	struct phylink_link_state link_config;
 
+	/*
+	 * What interface are supported by the current link.
+	 * Can change on removal or addition of new PCS.
+	 */
+	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
+
 	/* The current settings */
 	phy_interface_t cur_interface;
 
@@ -636,7 +642,7 @@ static int phylink_validate_mask(struct phylink *pl, struct phy_device *phy,
 static int phylink_validate(struct phylink *pl, unsigned long *supported,
 			    struct phylink_link_state *state)
 {
-	const unsigned long *interfaces = pl->config->supported_interfaces;
+	const unsigned long *interfaces = pl->supported_interfaces;
 
 	if (state->interface == PHY_INTERFACE_MODE_NA)
 		return phylink_validate_mask(pl, NULL, supported, state,
@@ -1818,7 +1824,7 @@ static int phylink_create_sfp_cage_port(struct phylink *pl)
 	port->is_mii = true;
 	port->active = true;
 
-	phy_interface_and(port->interfaces, pl->config->supported_interfaces,
+	phy_interface_and(port->interfaces, pl->supported_interfaces,
 			  phylink_sfp_interfaces);
 	phy_port_update_supported(port);
 
@@ -2122,6 +2128,9 @@ struct phylink *phylink_create(struct phylink_config *config,
 	__set_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state);
 	timer_setup(&pl->link_poll, phylink_fixed_poll, 0);
 
+	phy_interface_copy(pl->supported_interfaces,
+			   pl->config->supported_interfaces);
+
 	linkmode_fill(pl->supported);
 	linkmode_copy(pl->link_config.advertising, pl->supported);
 	phylink_validate(pl, pl->supported, &pl->link_config);
@@ -2253,7 +2262,7 @@ static int phylink_validate_phy(struct phylink *pl, struct phy_device *phy,
 		 * those which the host supports.
 		 */
 		phy_interface_and(interfaces, phy->possible_interfaces,
-				  pl->config->supported_interfaces);
+				  pl->supported_interfaces);
 
 		if (phy_interface_empty(interfaces)) {
 			phylink_err(pl, "PHY has no common interfaces\n");
@@ -3077,12 +3086,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
 		return interface;
 	}
 
-	if (!test_bit(interface, pl->config->supported_interfaces)) {
+	if (!test_bit(interface, pl->supported_interfaces)) {
 		phylink_err(pl,
 			    "selection of interface failed, SFP selected %s (%u) but MAC supports %*pbl\n",
 			    phy_modes(interface), interface,
 			    (int)PHY_INTERFACE_MODE_MAX,
-			    pl->config->supported_interfaces);
+			    pl->supported_interfaces);
 		return PHY_INTERFACE_MODE_NA;
 	}
 
@@ -3961,14 +3970,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
 	phylink_dbg(pl, "optical SFP: interfaces=[mac=%*pbl, sfp=%*pbl]\n",
 		    (int)PHY_INTERFACE_MODE_MAX,
-		    pl->config->supported_interfaces,
+		    pl->supported_interfaces,
 		    (int)PHY_INTERFACE_MODE_MAX,
 		    pl->sfp_interfaces);
 
 	/* Find the union of the supported interfaces by the PCS/MAC and
 	 * the SFP module.
 	 */
-	phy_interface_and(pl->sfp_interfaces, pl->config->supported_interfaces,
+	phy_interface_and(pl->sfp_interfaces, pl->supported_interfaces,
 			  pl->sfp_interfaces);
 	if (phy_interface_empty(pl->sfp_interfaces)) {
 		phylink_err(pl, "unsupported SFP module: no common interface modes\n");
@@ -4206,7 +4215,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 
-- 
2.55.0

