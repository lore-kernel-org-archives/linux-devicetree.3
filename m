Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911503;
	b=l//dBwfkpOF+3YOfiUAlnid6hvycp+3YbgY2N/vdEk+UMqreHjdab0hRKWYPMF38kwLP
	 PQgUllb+vpnM14A/eAUZEKXb/craGIobRONU1lnN3qLRyvEEDZO4ptXqKeR5rsKqIdLDW
	 MGgxtTN3SH8JuvRI28hxzl/iC8q4LTq4wWLYTl5qGrda7tWN0ztjopR0arc1fIqttnMPi
	 eppAUHdji/qeZY//DBlOf9kA0ymuhKIt8ysv5q1bco0PauzlQ/ahukN8asFpxKw0YbigO
	 FhM1D6fKl/Q41jzD3RzmNh+muKzic68kGE8rTOQ2u764btIJD57GM5O8XYcp9KJbFOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
	b=C5HtIRsyCh2HjqdzcsC3kxumrZlOCCAwK7gerOaH5Sb/fzHKUo0DYXpR2hCK20l/8kKk
	 7AwPAGrkvuK+CCzxgZl4igiJvqMH2mm1Dzq38lrPlnvPVJghyLtEh2Y31s1zWLIdeRgWp
	 u7gDBnTwqKlS0ULoSrmNGBg64Zc6ITzQtSzyczbJ2QXsZoswSewuF4pDiGhXBSMe6uwn8
	 CbXNlIFzThqEVGzRyYOR8MMtGvz/NkRIn/zNb65pv4348h8gvHm3vGFEyM12cTNFoHQEH
	 twkeq6xN6aMbwdrf3q0/GqknDFYWNVBcYSl/ez8E96PyMt7GGJOXcWps96U5Pv3IcKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvRO0+sh;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3339E606A691
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3339E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvRO0+sh
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1082so4896135e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911501; x=1797516301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
        b=HvRO0+shoOw3V/9Zx7i5TJnC6ZQ917B9M9jEcJLD6H6IDI0iyL6HQ9KYNujvR39S0m
         XbtXrJREeaEc1eR7pYLMMCdk09OKYYd0L9QEiFEWPsEbyxa16qvCq3cik3MKjYyrHMI5
         na9JuEI7Ei13uRAcLorefPp5yfD5WuhEj7TPXCH/HZ32REIKBWhHFiq0Yf+EnsHKzLQd
         8CULKBZ8iL4zSGerPDbEjqyCGI0GdYh59IGAbuy/bisZ0CLQn3dQNcNZO4SSasjByGrc
         DpEju4Rl2Iv124573XUtVL/Y4AhSTcQ9cibBmaUnsnjZrp+lQZAVJiJbflonzbx0LLiv
         CvEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911501; x=1797516301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
        b=vTLA5DjruuMFkEJkZOfsbAvK1nJMEGPNKo79xoZi62pMRcvZYdGNpNaS4rHTENiime
         kc+WSZGFS8RQVUXJQfn0GlpN+CDYrvYEDeMqcbkKgXhjNbp4QdGk1QyQeaZ/TXHKyFo9
         x37MArgswtiDLgQSKrjRVao4fH/bpi3tecp4DGBghJokfi6VTmlgidPUmJyLR2yLdqoc
         BqF1p2enKz6OY7Iwx7tWTuV+yl3KVGsr8nCaekn8P6BXU0HmLVaRzU3YQtX2oLEdcIj5
         btYBaldBLK09upwMp0q4mX+4cPliP9DRgUDKj/bIaV9e91DZZctzCNRch1yP2LMLfmGB
         eZ7g==
X-Forwarded-Encrypted: i=1; AL+hErEbEIj+ePWLrJgngi6lhigB0RCc/bD0W1ypaC9FvY1jRbD45lSm3iTweUuQ9+FmzWEiML8bcbA6+eos@vger.kernel.org
X-Gm-Message-State: APuU4Z/ghV5Ql46ke3HGoY6H78jZatL/FITYVCElzKYHEgusOUk44jpZ
	MYqjTyE2BRXirWEd0sq26JolUfMv+78WdLdHFWgc+tZgYizIyUDhdOR2
X-Gm-Gg: AZFdTZeHe337mbHMVv9tlLCyES/yS+xh6jgZI4gFznVPxmsbqWn7uYgNEATR6GV3Ld5
	jE5isMnrrZp6nQCaixHn1ql+J6nIRbIS8tQqmwSLLnB0aeHGKyzDgKsm+Od6APTVde5oey7A13H
	cigVFUK9A1bUyCPL/6ZmRpDD+Z6mPretLR+4GPGZxjGTlpCcBk7Hxe/Ir8x+zW970yjdfP2i8Lw
	EFopwsRu7p5iGYuj104Q6Uu6E+3mrV2a4G4v42bWNW25b1xnCQ0ZQ5JSfcZ2IQkDT0F3XW4aQwv
	9wqo5yW3p9dQcCXwI95svdKX7YaSdwt0pju4D6MLv4U47VePlHm3NzwLuqbnHnuBT0kbtqfWgwk
	E5V8O5qon5Xmosg6SL0JOGEYA6oePceTcFsBtq8br1073RCazaWCSBh8WIB5dp+8RGEPUFcxJ/R
	3tf0tLgF9LqhSd6A+e7AHIw1w8yKUIROckpf2CQ/dUVF7Ucn+XbVwJexhMR7vt62jvQalrUDO9O
	EJzc0t++JflN/JjqO9eYpgZ6xAcw6fwY12/kP1tfxT7+d1nOJx8zCikxdSOAPH3WZsI1Qd9AJDY
	U6jMoYks1Zw3KmBh1qcNYFXuxKgU4lJyvbnYkaN+VhVFKqgbKa3qLN02E82A7ps0fsClSp20JoJ
	tOVFyYeORR6dIdzxy7t3Xz6fPI0OEfGUL6g==
X-Received: by 2002:a05:600c:83c3:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc22df928bmr24538095e9.20.1796911501358;
        Thu, 10 Dec 2026 06:05:01 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:05:00 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:29 +0100
Subject: [PATCH net-next v26 12/15] net: phylink: add .pcs_link_down PCS OP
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
Message-Id: <20261210-phylink-generic-pcs-v26-12-5d6de3c16e33@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3285; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=aQeZO4TWGLmraFx5Q2cjd99vVZoOzEiMTNsUI0vlsa4=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFxmefNyzOP3fziI3+oBSoi8LzQz4iLYysSl
 m/IpjuOE8qJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 12d8B/9n0Ik6asbvbO4Q8N6R2Ip8qUwE3aI62v6XrENavgbkBq4lSxMrqMv9LshgWXLcF3sIT/W
 x6X90IhXonM1G2Jz5fVVQxXwmudcqFpzc/b/WweaMqqk6QWtrNM2JdXwWzYrYEzH+0xz/Ex4SDk
 Bn95OlZQqPTIYJUoOrJ6Py/Qgv/vDvYE48xOwf1irD5dLmIOy0pRu8S4gQIfK779+1F9Tw0kYtN
 C9j8Wdegvy6jkuTerFQGffZepjHhITFodT5tLEE9mSWJ1mGjy0zNNZI8l11D7AeWSsPos68tTrl
 JdjSmHb8d/8S5PUxsFMb6pLCVJ+nsl1h4xIeqJxGkBfkceBv
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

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
index 0991f0f718c7..d17e41b06b78 100644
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

