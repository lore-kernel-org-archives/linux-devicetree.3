Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906119;
	b=As6fv59kK+dULu7/nTC6TIJyTGGf8D5/XkgJWV48OkrHSuSXRQeF875xShOnjVsvGJMk
	 +TXjkHqQX8OpRg+dWMbC6tDg1eZPoWxK+RUz187wkQOrm5fF5bdKplXt1ZDP+08NTPjrN
	 5etQdW9IPkB8ty0kKzH9mgT6+v9PSRJMcVZulfWGIY1lMOsXkZz+lSZ1NNl+SclKBVo8F
	 qen+rCOUqRxg+RUUomDIzICEGOEb3lOt8vZQbJQwDUiwixysHL1PEDUikpX2ccHJbBYcM
	 /Y4WqAKVq54oKm4DLMAWE6g6HVN5IEzgpnEa6+uRT16i2wA7fAFXm6kHMaXHHV2GKcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
	b=ZhYBpaBXD8JH7dlcD42FclxyOPPMwC/lIl2bnzdvCzQwWE7gHOPZ9UTAgDWRFtZlbuLf
	 SLtoAt8gybMSHiN/wvmBG6a507aYv68YMPbHY0vdsIG+I+XcsK2CMUBDEuTrswikr9+Pc
	 514DMAoYtxGzp3WBiT9GWLzZRqzyVHR0Prf+ltxVjpIki6WMkfiBkk4shDHpWqUJ+2Lze
	 tvsx7adLJX7a/e0zAg8f5YkDotteYiT8C4NQC0Zko3Rs3QQ1Mahm6r8E8UZomBLNt2t2D
	 T/CjB4cPptrFcMalEHe7eO85yPI0ZO1oxjBV4yWzmhcA7eKLSjQTURxPwkIMdouIJYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mprLPGNz;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5DB60A263C
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C5DB60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mprLPGNz
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso15960055e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906117; x=1797510917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=mprLPGNz9wo5ZV21x9VFUUPdCrIA99VFmtUc5b4xqFUKlSfRmNAQhGmJGeHosa5LdE
         887jluXnEw5JHy6fouP/7pB35v9UPHxMc50tQv+ENYd1kyMui8HYPbkZ6MyUh4rI1gPT
         F0BQc0Z7tkIqfblGnTcfzbwt6RWSS0wzghM4cfCb76L6EXQStzyjTa8ugJP8BdllRIp6
         TyBD7Kv2aIytEEIjoNQtrnMwqbkK8YbodDgbTgrDJOYoVA1Crn3b9q10wlTcUNUmIB3f
         DImn1l7J5pSZH4bx4oRd6Uo6/WDJr7RoVVncBtqa9pwUlRjer3E7H9zUAGhawPFMXKJh
         Q5nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906117; x=1797510917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=w2RDual7IDyRBmYrHco/4IAWrr+vkhSjDS4KZtHIPCbpUmoFQlZdtQFHA4vXZ7bVU6
         0H9vGrV3mx0dOAyubBfWufB0VGgm+vuznG+XM7KAmDuDDaBaF6R6jT5YdNIiNCrLHrxg
         8RimOBWbut1mqKsFUr4rX2PUI3AFU8zOBiqjbxw8Uqh7a2uh8S/dqnPa28NBwf2Oum0h
         QX5llfObRbYf1tFc9MusH/rkpPRbORYkRxgGXzTteFQ+1SG51uZpKUu/qnH6HQSDirhv
         5gJd4fvwjKHmwpekPaawH9uOZMnpSHecuvHQENKWoa4SeoTshH65lK+Ep3F49bHcZivi
         DOJw==
X-Forwarded-Encrypted: i=1; AL+hErHStCf5hYDEedRIWSf9CbD100yNS2EA2rJ6S4V5IlsEekAek8NtSj119hg8iHJ+5owXg4jCcyGF2muX@vger.kernel.org
X-Gm-Message-State: APuU4Z8X/rcu7hymMiDQu3dp/6YreiTcO/sLBrJvcsLUPluGjd74zf/H
	NrHrF1E2QCwE1E9sc0qC/w8WWKcJ6PLaq82WEGZ7vGgdNUNg6b+PW/OH
X-Gm-Gg: AZFdTZfkueg4ITVzUDyEh9LkMyN3g97EKNqUY57Ap9/InyAwRJNuxIP843kQYZGokUm
	zcgY8C7JJytZe+KKGxKhQjESlQ/d8p921nUqitlb+LoUd2Rv9P9PoZrjihdX5pQXbxgYgveyJnJ
	7VFMe7nT/dRFKW7qryeg9pPu57IU3adcM2TvBD88iSylVlTfIX+3yRdGporSrwNSga+HYqH6Xrx
	llK9SNVFkOhwncBFRVwwSBS2ndxWuwENa3Be7E7w1TtbCrrjMKEweiEWtemo91Bbc5T2HDAQ1se
	Y2WoFUv8AageQc1LcvGdHnbtCJ4Li2ZqIqmX4MAQlLWFyfI0ef/Oyntz2R81WgLk7qIzqjfqV/p
	LCPtAJCIJAEHjlQVS7E8rPi2MENvm7MaVpRx6+JZs0bIcNv6Upb7cKZdsdwPYuhxH5nTly95gw6
	n7nLarlNk1PhvdhjkEt85U56f4YHJynEQZyXgGYRpSQ+FsYKoYQYU+YZMrKPPYnnxg5UzJU9LCl
	r9FLRk4a0e9MCvyu4oQt3Z+XdJFhbfaBms7SugvXTg5vMGS7qMBINLictBCaAjJKiEBXUJBoql4
	6c44B3TToOufKRWnfsQNuWljitAUpgqsr2pindbPCe6uv+YPLT3plhbuLdlq+ukx4ukmhO0tOaG
	EgfTmae5CKOM3nu3l3aHhPJMFfzPI98k0dA==
X-Received: by 2002:a05:600c:4eca:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bc0ed409d2mr103785085e9.5.1796906116974;
        Thu, 10 Dec 2026 04:35:16 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:16 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Thu, 10 Dec 2026 13:34:39 +0100
Message-ID: <20261210123444.1105789-13-ansuelsmth@gmail.com>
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

Permit for PCS driver to define specific operation to tear down the link
between the MAC and the PCS.

This might be needed for some PCS that reset counter or require special
reset to correctly work if the link needs to be restored later.

On phylink_link_down() call, the additional phylink_pcs_link_down() will
be called after .mac_link_down to tear down the link.

PCS driver will need to define .pcs_link_down to make use of this.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/phy/phylink.c |  9 +++++++++
 include/linux/phylink.h   | 12 ++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index e5483d3d72b2..031a63e9054d 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1396,6 +1396,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		pcs->ops->pcs_link_up(pcs, neg_mode, interface, speed, duplex);
 }
 
+static void phylink_pcs_link_down(struct phylink_pcs *pcs)
+{
+	if (pcs && pcs->ops->pcs_link_down)
+		pcs->ops->pcs_link_down(pcs);
+}
+
 static void phylink_pcs_disable_eee(struct phylink_pcs *pcs)
 {
 	if (pcs && pcs->ops->pcs_disable_eee)
@@ -2052,6 +2058,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index adc2ad06f6a6..f765e56b6ee7 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -535,6 +535,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -562,6 +563,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -697,6 +699,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
 void pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		 phy_interface_t interface, int speed, int duplex);
 
+/**
+ * pcs_link_down() - tear down link between MAC and PCS
+ * @pcs: a pointer to a &struct phylink_pcs.
+ *
+ * This call will be made just after mac_link_down() to inform the PCS the
+ * link has gone down. PCS should be configured to stop processing packets
+ * for transmission and reception.
+ */
+void pcs_link_down(struct phylink_pcs *pcs);
+
 /**
  * pcs_disable_eee() - Disable EEE at the PCS
  * @pcs: a pointer to a &struct phylink_pcs
-- 
2.55.0

