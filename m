Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737796;
	b=WCIs1O2MdtYax3HcpqNYt20dAIMiY4hdEfBykBsb7kAlkBUCU+UJ4NL3mo77gbTawG4d
	 hha2J3IYhmnd6ahuGX8Z295dl38IR838aix0gCJ2DpKyPsK8AlQXnKNYS+QUdNCcZacBt
	 scTNzx2GPzpdYBe6Nfng4i1wIqeuWL0BBh8uZGQjHqnD+Dyr6gvb6NgA5tjqiKMUs2b59
	 urPT7l4oTccNVkR1TKMJnjpfwod8KzNz6RoeeksqFiAFsLZgAdkr6IBEEotGFs2mXnWyE
	 NLRjqk6iMT15tI4AY6xoBmN/iwjCayviI5OHyyus+mHxHVON1+ChJ7PaquF2N+oRCAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
	b=M0YASuvwxPIUh8GnSfpd3up/ivA+UsmNziMElon02Saljn7BEiGc38b1MknJBh4i3sVR
	 HpSw2/+XksL8lbDs4ODHNL194RJRYpOEj8FNxPEfQPU+oAl/4vsjP244l+Vwpe4pHBgVh
	 TNNxC/2QDLtFA2yB0uox88i0yDQi+k0RHslLnLO3twl7vJwlCwhiDshmtF07AuA+d+aWe
	 2/zJiZf5DFarhL6jFFnQCGmeqWNLjGKt2tz8VnHdjLt3O8fUi9GGmrjKQ/xzilzUAFCN0
	 45fAmIuzaUmIM4dls8stAvT8BmA8rh5RTMM4YkrbLe/IyVyeZ0KR/VTasCx9BUXaXDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suxqIcqe;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F418860A5BC6
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F418860A5BC6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suxqIcqe
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2500957f8f.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737794; x=1797342594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=suxqIcqeUNg33QDmfa/S6k9t3IS7h5Na5A7ZtdF892E+/pdSntDkb+05GVZwwoT71q
         FDpaGumlPoFaDkUvhlPM+4hUAPKfE73oJurLq2p6jHfPeRMtWZGZ+wIrTnnBUAQOsxIR
         kiIgRB35tK6URWRso0j9ZN6KZ5HB+5GwcBAKM9mOD8PkpsHyUlhs2+MozMPodrxKaCIz
         3BMwl8qXcc2HPCnuT+iVNHTqaFKaPFj1ikmguhilLPansDq3u5+k79opPw/PDCIuct6S
         Ac/Tj2BLqM8VPzHtP9FKe9T6fd3RsY7eQ9udKyBo+kPZO0/jSUlOgnOvmnFOYa/X5eDy
         KmJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737794; x=1797342594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=gnNtQLebPyBi4yKFWLzjxOvu8ATfXiM6yLfiFiWxv/Bq8Ws9P+SVzTrvtfOfvMjy7F
         J6BXKq0sR8nf4izvaGOEux1gDnAmYxpPK8rEp0zfuFAC2VMKPqViQ94OGqj0klBD4qX6
         +hCrZv3KbAe2oqBwZJkDRfdOP9NlA2NqqHs8cRKoCBgTs8EC8WF6vFW8TBv/VMs85tiN
         2FtUPZxitgpWqEztv5l6HS5Gd+t+BuhzptV4NugpabUyhEfPmUmPXI5IrB2pTL3UIFdb
         L8g9jFl8hl2gQ0bcW8u1O8ihBqOA8RHVqp9NlmssYfA+eL8qMmZ7RMKQlHk2I4Zk3Go6
         XlbQ==
X-Forwarded-Encrypted: i=1; AL+hErF+SiMj6mR+CcSfXQay1MpuqP56PjvPBQY0nUNs6IcsGq5emWiG1+SMax/4z4QrGsAPOL2ooa8ezMPO@vger.kernel.org
X-Gm-Message-State: APuU4Z/qxpoyk7KHfLYdzAu+jv2SBc35tlHUBYxsxQRo+lHUe81waZsq
	jyap9xqCAzPE19S0mptUMsNedQu8DmjIEDT3PSvhDfrligWC5ho3E6B/
X-Gm-Gg: AZFdTZcGWwXZzoN4CjPcPzQ6CT8K0cIJ+5oxd/CzYBHoXT9J9OYZtxJ2ebswaxlse/o
	CAYlL/avPrZ4SX/llC7Tb5oI65+6QRpfBJ0rAlrZxTmQ5s/+P+CRPbLWtU+7rClK9snVxdwreI0
	7SQpphWPduPxSBbSwruxHnq4BUpsT/yPk9fof2gEsxNK+gDDfWwz91p/8fulCBhC57EHhL25dud
	+Hx/c8VAvaqevj3vK1nETCUqAvk7jzXsp65R7nwfHP/7HBMHfqm7M1YNwKh/4kCcsK4wnKdMRZy
	yfaWWjPH9pJA5M1uNJcDtJ9CxVZVjO0KkI8PnzcWiQ/eDZMFCfrybZO9APPkQWmHyQMe0xZT32R
	Iq5t1jBng8n1XNVTnZQnq68Ht08X0H2HG+0oaKxVGleZ4REsa5/wRJ0Jg/daHsTUHpGOcAA7CBv
	rIPHwJv+DVI89SrFcjxEq1g4x0JfYJLs8K2BSW51nd1PfjzU9lu2tOd5dRR7ESukns80xiUTfGE
	/af/fJ5Z0vbRbo6XpYj3D+tc7V/0f8/dXLzxNom+5EugDwicL7UFn0/USmPZcymbiDGjTHnseKy
	bw7WuygRl0Uh6SRSmFO9Ztt+PZm/2tOX85eIrOfyJiwwhveWoTUrlrxdVSGIalfmu1t8wIiFSxM
	9gG3+qi97yNUdSALFTIQ=
X-Received: by 2002:a05:600c:848d:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bbeb8d50f9mr278124595e9.23.1796737794315;
        Tue, 08 Dec 2026 05:49:54 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:53 -0800 (PST)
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
Subject: [PATCH net-next v24 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Tue,  8 Dec 2026 14:49:06 +0100
Message-ID: <20261208134922.236684-13-ansuelsmth@gmail.com>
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
index 1a0fa33c4368..a1bca2b1d087 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1382,6 +1382,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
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
@@ -2025,6 +2031,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index 9ce66b034437..d53319e67f77 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -531,6 +531,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -558,6 +559,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -693,6 +695,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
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

