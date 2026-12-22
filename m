Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956352;
	b=PU0EhIfor8DTfydHq/+fxscI/JkpfQX5UNI6o+M5cvuFyDLKVOyrnG294n5r2ouRRTfH
	 v2UsOHz0aNPqRx0+un81ph6V2RfN7uiklC+DgUHfTpUAgBTmkajhn2gNKFhdr0905BK1T
	 tgryGh3nvg9QaY1sAJ5WaFWQVC1saXyfQjh0x7hxdCW4bNoDY2C8ixdKzjkZIZC4kh95Y
	 P/6DFG0Uijc34QXvgpABf46rWhZaABJ9h5QFaArPZnPjo5yUhTxPJ1QHQbttCGM7zdtem
	 XpULJOOFXKBSEKKaQGao7wZ8Oqof292dtuSMih2gT3VKnJBeHbVxg7fhPd6JK7CK+uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JP7cdiYl4NvOkD5NK2aI9PeZq+A5wFvRJxPk7H7IPq0=;
	b=HNF++46dUiT9O9RChVJOFrHzn4jUnx7a0HRBVGG+olpQUiMZToc1b68ieZoUdjI0j4j6
	 0kcjSs7SLsJEWp3MzA5hBhovWxFJmJ/DXuBKbahWjGgxtIQZDNvAf5/f65KYMM+Lz3LVf
	 XJE1VMeyukpKAPDcywHJv8vWB7a/bbzRNy7eudfxUYjx1aXKY7tSfAecS7lqqJV22SxkD
	 eKmPKrtLpzubc4eldQNSTuvdrp7mBppCipFWkusy+AruFw0cZEQo2pPe1BvFtQSSf4wVE
	 h2am432T874dPiBuVARcVtBDcVDSQD9VFPpf1xd46Jb0ia1DBMYlS2FldCrXjbFCVnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJwFUKbc;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF4B606A338
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF4B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJwFUKbc
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so6957485e9.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956350; x=1798561150; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JP7cdiYl4NvOkD5NK2aI9PeZq+A5wFvRJxPk7H7IPq0=;
        b=pJwFUKbcxKmgDlDZy1O9RH7JM0jE+PUxBVNtSXsHPDQ66Bn33Ha1I/8MdgyLfB3riZ
         njZlBC9nhzAqpJygXo02ojDB8+gKI2SE0QUizi81tVOIganJOERHVxXAk04IVf4lEoi2
         JhiEWz8m4UM3JRZnBmJo492dQfS9M1/LwaepuKMyd+1kAVX78y3IHgHXXnjUtCfoMl+q
         gdhupV5xoYKiwyfgv9mHajTRhBARNg46aMRy8aIrlFu5/MkuJDRwuypAVdNCEghMChjf
         kA4kguj8KwzwwupVHiwVt2R+wKAj+wY+hgukV0T6rGPy6EsRqecUTtBudD2pClK/0Qwk
         X3zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956350; x=1798561150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JP7cdiYl4NvOkD5NK2aI9PeZq+A5wFvRJxPk7H7IPq0=;
        b=Khyg5we/XbuU3YjIhOV/KANwCfFO9BOmb40nddEda7yAg/8yrVtk5hVJo12Gdc5p0A
         unFxjbqpUOiAtIoADJmlx7eGSfz2ZX9R7R/lqs25tvVzwEa76eJlLffe3CuDF0rtDA4w
         MYICN2okJqoXloo9IMal7j/JOukidh8jX9IefGaA8BaeEiKo/1+HT6WGtufuIIMrDukf
         9Lzjkkzjwsl+LstCgu4A/87HxzeX8JlBkKYBY5sn2c8mRWnij6I+MUg/9tNnZTkMM3SQ
         6NGl2aaMzD/S4Ufm8swRXSZe2+58xrexU7HD5syoNljpscPwmmPdiL6eAwWyuZxKdIht
         5UTA==
X-Forwarded-Encrypted: i=1; AL+hErGXI0aL/OX7IAubHRrKgDGSA1d1gQ/jtAJU+1RQWHHBFY3bwz93QUY53fPtBYNB25TBh1n93NE4R3bZ@vger.kernel.org
X-Gm-Message-State: AB4q+uE4PMgMAoafZZxyik1v1sJmsTGTbNUFf1RKetYwgkG/i9uyGG7i
	6QxXRoO3HyK13qPPJjHKBO+LqFVBIjRW6hASiUgOa2i8/TVs1Q+4jsn9
X-Gm-Gg: AZFdTZeLCiAsGLtBZfx/JnAjTJJuZCAI+v0q+vfnQpzlbeRJV8OWcTphtK3A04lhro4
	atFDYY2xQr34Nlhd/gMu3ydcQ+miRep+jfXb6TcF2qtkHZiSNciC1+XKBSuzir2C6wwZXpP7QBv
	r6Cj44RjKIa+OoIRmikPa8m0XnqlH5pJYDjTihYMeZ5GS3jFrTsnNw3vU5VG0Is300sG7UNV1TL
	bl0fiPW/Ozh7O+LtJcEvES/ckBK6oYlvY193DTvzC3euiJmgjyLr8vgZ2WY/YLL19dJCiMfec0u
	yJLA60tsK4sO7frLBzCJGDv+YpPiZr09ZUI/L+9SWW8wyCy9FupXyVaf5GJYXdEWYqQaT2iwKiO
	DuzgZgGA42KHypJarFge9keK0YSz8XvQouNWW0y5oVVtHOwzRDiAQiUNUnYvvPjMEH8pQE5sgCb
	uTZhUFDw29soOr145JpUi18YadCNUyRySzMDV0QNFLEy1IR7vE6WzMbrLPlUd9EGumcOMzqWHRk
	Ii6I9AAf8vh0N126mX+IifoS9NJtKLXQgENFGTbYdkTzNjl7i3yz0HlGIFL/nmXRylmzua6f4Uo
	UqbsaTgle0DypaNmZmPK/+9Licat3gSrYH1YT09xaMWqiMJXPQEPZ3lrFEcb9ziHdopV8wgoOqG
	T7z6CWd5IlPCYWzMA2YyGw6hO
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr50849075e9.31.1797956350225;
        Tue, 22 Dec 2026 08:19:10 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:19:09 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:08 +0100
Subject: [PATCH net-next v27 12/15] net: phylink: add .pcs_link_down PCS OP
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
Message-Id: <20261222-phylink-generic-pcs-v27-12-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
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
 h=from:subject:message-id; bh=X+4gR1RVd93yd64aIVxXCir1k0LWLbpydYUTxvCAlfc=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLCI2YBUWsMOpUdzr6PRbs+BwlyXZ6Z/rNOj
 mIezUlrJs+JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwgAKCRCsAB0Jrb/q
 14igB/wLbtvSsgYqrhbuK9SKTn2UVO1xdSWI8vWmIT3pYXwMVgldDVsOMxqITMJ+3lZKHiKtu+5
 Z9s06wgy+oRajra+XmkK9X33i430DYalq2Xk5gUBT8TcVnh/5+bxnw+lz1ZZljU0mdVtUyuU/vf
 cGqsiXx+vAv0HsHl2aRxqNxFgq3XnuiGQ1AlQeqtisJAWuN0mdNRUQqMGZTLaKweI7XRdpmDEw4
 89n/Ehr1imQc0NBbVhYamn/KxXunaZPDYenGs5v+vtz3hBfc1YqVs6/+vm0e8pIG/6hdB4rqB/d
 wSWnAfXwu2+m0l+7kBu5HabObEvlu2W0hbZY/ciDztin/oRe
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
index 2e6a43e279a2..c8493cd6f295 100644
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
@@ -2058,6 +2064,9 @@ static void phylink_link_down(struct phylink *pl)
 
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

