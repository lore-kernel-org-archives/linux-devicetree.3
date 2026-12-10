Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911484;
	b=pTvurBxPsYN8ua6IO4RUpUe8iNbsY0MZ7/PkPg2VLVI/7GaCXj/baUUSEnt4NNCbnXx3
	 EKuSSttcTijUKY8Z/vHFjSBcFDLfxekZa73kas51b7pLCI+mmpg3yxm5bcJ3c+nQ0Nk/G
	 PpZvSYNV9Ag6WK7sKq1fwastqFM1UPmwSMmi5vjhOZKwipoUFaeJ4Pr98wZXgQr2qpU88
	 /y9foMrC6UnGGPg/cCWXfY8gnVBkjVLvqfiITZcrArcogNM4eLU9aqhqdy1MEe+HSYL4L
	 lcGeC+2eH++NVCB51M9Gzg2jj+tjADfhbnWzGQ791+Rqo5RWoZ+0wG7Y8Ca+3sM4ShQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+wLEegnbTDbWIWudqnbi1oJtb3bKzBQULaOv2nBJ3cM=;
	b=rGzG4DuOmVJNhzT+UN2HXEnAExPRKCsJddIjzqH5hmDnIY9F0ekhGp8hXmzqerxGpujt
	 UAnqCPlPycz+DBuzV/RQ0sZpvRtO6EfO7vs4ywm4EklQmxNNfs2blt08o6XSwpoyUVqmR
	 fKjDRfL133z4oFFzizPW+IYAITHKOBJEulWX08FImkmXVTlJYAH2ZkV9i7vsCqetZ3JVx
	 XdnyV4sIpTmwi8qRzr15+2rR8uPFRelC5hlqR1t81Mgdvb/ohPhI2cpHwJpOrBE76t0Hs
	 eiFRT76uPP9f3FUuj9XBMQWKDWswq5Z8gfNyTcbEI1TihKCx0m53YKxeiZW2jiyzsZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T5KX0WV/";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D09606A338
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D09606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5KX0WV/
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so7707605e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911481; x=1797516281; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wLEegnbTDbWIWudqnbi1oJtb3bKzBQULaOv2nBJ3cM=;
        b=T5KX0WV/E7S0SohL5KhdXwVGmW4Y9gDcFDmyqoEiSU6R9zM3ZbCip39mwvvN2jlaog
         eac9fIfJCV3QbiSqO038coup/FkNevJtZt5YjnruRWfAfbwp4jY7aO3qhXfVACj45mtN
         EEcxT766+tZFZQlEWWQpv+Bh5/vA4mEJwWbguE0iiSz5gP0ao5NjFwwdc9tSd5tCVoTN
         B2Whf8zHAz2NQfAn7Z+GV3UbDnaFjvj07rEjGv7vq45w93x5d6r8GQlAVkvKMy/SgW+m
         nJSeQ3xBF9BmtkVPtlQ3WqhvwZ9ugDgVkWoNygcDT6xzb4bC17XWc9+itMb3OBeUuGG7
         2Jqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911481; x=1797516281;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wLEegnbTDbWIWudqnbi1oJtb3bKzBQULaOv2nBJ3cM=;
        b=B5tHa3155VQTtnOFR3d5EW1D8F4z36x0Tr257Rob9e4OZpi0rWgYy6yApNgG3TgStl
         9srsThJN+fQjBeoaozS8d3L8djkfr9v8z+xag2TKV7KwSDAaq264K75knYo41LdX0Gdp
         sO6EByOqRciotgj1xblPhnwMQ9FQQIqEiDru85cx/WjVIVSUGtfNUNMRFZfYYMZNQLmq
         jT3KhhjLXR2tZcquzVX8D3Aif3f0UfEDJWpSkTMr2i/LE52YQ6jp7RS6/0jPKhZTwMps
         S81GWs6UENAJwcIvfL1oD26cC0rRDVM42Pc79WRWvBWNnq5Jh6a0N1+obW6LX1prNdTr
         dm9w==
X-Forwarded-Encrypted: i=1; AL+hErGcqYfPRyhEixtZE8sJyXwsUX2CSnxKKH0s4lkl54RONXypL7yLi1IhAQtCIc8AvZA1FHLa2H/Pnxrs@vger.kernel.org
X-Gm-Message-State: APuU4Z+uYwetjYC7fHkROQ/aleiKlZDQUD2112Ips2hns1Dz3xwas3RV
	9qGdeU0DCNHi5cjdad+lkMNdHdZ03+kVt8Si1oiZyRhiEGZpFhNXsgVf
X-Gm-Gg: AZFdTZcShdrbaRtb8LN9O+GPqu+np0XElhYyVFhADjpcXriWsZ+90Twr7CwulhOzRJ2
	gr1CaK6krz10m+ai6CnwxfW6e6gwJI0rSnHirXsahSYf0zVHrsoNsRgBJkg1l3Fc8TRO8KTLYTw
	g/7/iv3J+UGQeTK6L9A/yXK0OF+HFizwUMWa5fAR4IMpsPnDE/XmhFkSAw/9fYX6Ygy5Dy0CmFN
	c61ABLXeZyeFaNCKRcn0ovGUZiGZL2cbwfCse8WOo18J/vnzvlVwi1mOYGV+TEYC/6riNHsd6kZ
	Jn19yI2HVXB8CMvuTy/ffFGau5BzWGw2uGG34qRg+1aAz+Vnakeq+VnInzo5r/lXfjIGorAxK1H
	KN+7g5tWP8AYr0SrNQ/ltfDXJuIEb/N7xy/j7z13gfBBzipd7nwvNlWEuUVNcBLqvZt1skZXkay
	qveCmffsj6DtnZKGnn5MfRCcnjCtbWmduuaD0dN5zAQOvjnMpj4imEychiy8wP2HIaYnpG6DYmi
	yo9vBQ9MFt9qhKTDNatK5HP2acVRQnUoK1tOnLikfJMRNUhbGBjJhZvHnBAjvG3ZeuS0obbcEPI
	yn4WHmNLppznvgHDQWzvg3ZZ3bOjMWy9tGp2KHLq7BJalxE9/Hnc4det1DFkOAixheMtvffgXpO
	ZCiYNLJ0sx6KJD/sIZAyilAyi4/PraFKJ7w==
X-Received: by 2002:a05:600c:506:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bc0ecc49a4mr72952125e9.4.1796911481409;
        Thu, 10 Dec 2026 06:04:41 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:40 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:19 +0100
Subject: [PATCH net-next v26 02/15] net: phylink: keep and use MAC
 supported_interfaces in phylink struct
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-2-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4584; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=Yxl0+Ae8EqqsJLfoutzVvEYQc3zTbGLx8bAXEv1rrAU=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFvD+O/Ge9uBvI9SENL+52tysSio1LP8zq0d
 4gTX+h3cB2JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxbwAKCRCsAB0Jrb/q
 1yIfCACnukwEWUzpoOHWe0QdTea0apyLQvvkajyNR0vj0Nj9GTIUxzkzYlkWvdkHmz3RcryS9Rj
 yEHlk8FHaPXF8d++R4BZUFJiKTtZsREEdiZX+x+7PEOAu/2T2b6XriRzk9NPJbC97WASi4BAAWk
 QzcFRuSY5LdzmUfjhpO6E6CRdX0I9xj1HlqOfpt58r2MH/cootjY4IFe1EUJqjFZRyQX+RRqXAh
 jekpPVha1bQr7Wrcbsuz8AHP99nf2En/xytoJAWvfzsgY4RoFMVXiS979L5nvDVeGsGa8wQBn2U
 FQE6QiiGfdlvJyY+mj64G9RYjrNhoqaZbruqH2xbiqnW1l9B
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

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
index d53b60ef4b1f..a4368925f434 100644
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
@@ -3078,12 +3087,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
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
 
@@ -3962,14 +3971,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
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
@@ -4207,7 +4216,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 

-- 
2.55.0

