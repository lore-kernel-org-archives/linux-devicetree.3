Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938936;
	b=wMEi5V36XoKWl7ZpOrUbNcA4t8y0PbZ1cSlkznS5iay7AmUiOaFfaAKH7YHMaM6tLh+3
	 du9cYcef4WBTc4yBPABYtUb3p031KyYCDuBaXfzugUSJErvTSKvC9Nnr6s/AID8FcGOGd
	 Za8WK1REdE7+TYmsYkX5pbHOugJuxQDe4xjCHmJcNWho31LTnBEmRiUrJG56mp9OxN8Fl
	 pPMErRLE6igMk2Ra6UrN0Uwn1v6ydYnv/lE0zHYJs97ZK7JnfuE1fh4slByTpygI0Sqng
	 aODF4q1jP78GbO6jjmcgzQ6Uaq7WQiAXU7LJHCWgXdlM+cTydS9oTYtONzjdRVGeeLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=T1Rqaprts2gCAJuqOV/kwPUbmvGE1c6fl8dRlRHf1ok=;
	b=CRwJ3VKBFsFMVu4bJttQ+dlDp2JLaG318ATmMREl04uRXlhcqTmCGkL+rNdsXig2bRJ6
	 OWulCFI+FjQJ9MpwyArhnTZl+iGI0xbLTskpp0LsPSjFcHbjUMsJdK6b7T81MBHRT5ghd
	 cdd/eP/gNfrm3pGwWb3r4zrJMNlO6+a6N/8/2Gg73GNBf5frVFXUT6CNhQhFI5YoPEmGt
	 qHJOTq2hf8XsMa2YqIBWSxK3N+P3SL5acC50lBV9S4IGvFyNfXKJ9lVHEgIrVqtIgvnq1
	 O95crUK1bFKr3sXmPjeNqdTw1Hdka6Pbvtl8goZgEQjh2J2BnNYpxTHu0Z2+Orf79Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qi9Tdlxm;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89559606A698
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89559606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qi9Tdlxm
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so5664775e9.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 03:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938935; x=1798543735; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T1Rqaprts2gCAJuqOV/kwPUbmvGE1c6fl8dRlRHf1ok=;
        b=qi9TdlxmF5QGExD3gEshAh3balIPppahiApwVTOHVIZa3ejWMvs08OBB2BbQVymeet
         afLSJw2Ggh3D91wTHWJQOZKqfLbQzBn+BeKRSsKp6UupMXL/X9lg4/3eiTrJfu/MfKJ+
         O3fBQpooLe8Os6EL7jLRoOakxxUUj7yn0j7zhI9xTVCbULoqq3s3yCLK+lgW2Tlv0w7v
         OxCKCfHD342NcK8ffPOp2m4EO1zMG2vZ48WS/uhppNBlLEj6BkBbjo05B4Bmgv+ipiJj
         8STpRWai/1i/hC2PC0bSVloOuKu/xxljPtp/zXKADUkO+xAQf642pPkY/s/YKpEQRyYk
         9p/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938935; x=1798543735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1Rqaprts2gCAJuqOV/kwPUbmvGE1c6fl8dRlRHf1ok=;
        b=wJGuxk5PkX9dXA8vWcf0AAWbJgdyHMVRVI05NKrl/b6wFOd7EwZ1A12WpiP3N8vfgF
         JyfNqVuhdrMKcECtVRMYpf4FIRzLVP3dKE/tUBlquWpnOoEktI7ecsGni8EAjcnnZzBt
         Cdz4/rt46iR5gIWiTnKpR/QbowtmyWjs8WAteCFREh+Ibm9MOPrEBFH0pmxxAP5u+K0h
         xhFdKpHBgv2mBnPS1J289gUWVySayfnCj7EdabNjPHGOYtEWWZrZNx3ftyM/P/uf0W3B
         mafU9v6Kqcblg0Kb9h5gK+LZ9p8KT0oyuJnoK12fwKhjwtj45Zz/ypfSyCsHSon1hrwm
         13cw==
X-Forwarded-Encrypted: i=1; AL+hErGuXSy1nBPnxIw+rXkQDc4hSi+8rcC/0QUtNa7MpRo4iZs3C8EwnCzq8DFj6eKh5ZMtLiG8Fv9su2K+@vger.kernel.org
X-Gm-Message-State: AB4q+uHR6xTpEA+Dn4pqp6i5nZ322QRV+F5I79Ikv+P+C8bzldkGRaXP
	DAkM2jvpk2GnIp48mQFd/ES+fE+A93fL7JODJc17Pp7pPboweKWIHmeq
X-Gm-Gg: AZFdTZf0uLRGdWYfNXcRyKUxvvOUPSC+JmmLzuiUFU6GZg7LIR53dCx7aQOXeZlsJBG
	8SJOPKu4cXOv6I4+Y4M5tpw59XSI+jBNaJrQiFAq6vFjXilHorH+HuBSG4f2AQFn/VN8Wdtf4TD
	TLFdhK7vJrcdlil+UzDC5DeOyojvD3egHwZvP1fjmv1tryj9l/SIkrW8YAZPF28MAoWqx4VUEiM
	KmQf1QmPe/t4A5ow0TUMpZwv1VHBYxv+dwzJYowTowW9kQR4pNbLSPFsQ+7veWwomdT5G6Wz4f1
	n2GiqJTNktJSentzaqvIT0FQ3k9w2bbO4zuyFxGbTsaAiCJSiMRfe5zje2Y3vJn2oRsa1HtetoB
	leH5bKrTj5ntqScMKQNb3Wd0Xsyy9rCuM7AVq+D6EtTgtMc5P2FuRCK/8d0/0c7+Nn67wmAMVvL
	y5SoxFIFPYf8bTkFEyga+P6GAICD5ikB/Cv1cHHquQOhZEXGDsgWwoBPKrNb8+ptBgHPVCW4iaB
	kP+m1Y/yCRm+ufQufCzFO5MDIuDaaAtNvN8BbasaAuMi7+yUjyEQ7i3y/IFa9PhS4sq1AdT2an0
	PyvoNrNzgqWs+/mt9kKe9FV/JtdjhHHVbE1YsIsOvbuXg2nfIAO1Za9AHTptT7p/Fh1duok2lsL
	4XsJyuSOS1Xkj
X-Received: by 2002:a05:600d:1a:b0:4bd:c6db:18a5 with SMTP id 5b1f17b1804b1-4bdcf80d1a5mr28232835e9.0.1797938934927;
        Tue, 22 Dec 2026 03:28:54 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:54 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 22 Dec 2026 11:28:53 +0000
Subject: [PATCH 3/6] pinctrl: renesas: rzg2l: Add XSPI POC support for
 RZ/G3L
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
Message-Id: <20261222-xspi_rzg3l-v1-3-0dce0df2eb7d@bp.renesas.com>
References: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
In-Reply-To: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=4553;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=od2wsTt1aTFeNatJ+Qg4pnp9gsbzzNUXbao32wVIyYs=;
 b=YdfMl/kOGCVcDO6LC/oHzhDCYgHtrP7Cv+1pmvB4rnN+drgHVI0C1h9mIV6DoRkSCIYUpwkn7
 DkjMYMlvcJIBH9BlT5WdGsJFNoMVfFRtNzOjv+tzxdmKXUGgIQ9CFGA
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/G3L XSPI interface pins (PL and PM) have a dedicated I/O
voltage domain selected through the XSPI_POC register
(offset 0x300c). It supports 1.8V, 2.5V and 3.3V.

PL and PM were previously handled as a software power source switch
(PIN_CFG_SOFT_PS). Switch them to the XSPI_POC register for XSPI
function.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/pinctrl/renesas/pinctrl-rzg2l.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/renesas/pinctrl-rzg2l.c b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
index e7369527f995..aa78de7b1a09 100644
--- a/drivers/pinctrl/renesas/pinctrl-rzg2l.c
+++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
@@ -71,6 +71,7 @@
 #define PIN_CFG_WDTOVF_N_POC		BIT(21) /* known on RZ/G3L only */
 #define PIN_CFG_IO_VMC_SD2		BIT(22) /* known on RZ/G3L only */
 #define PIN_CFG_IO_VMC_I3C		BIT(23)
+#define PIN_CFG_IO_VMC_XSPI		BIT(24) /* known on RZ/G3L only */
 
 #define RZG2L_SINGLE_PIN		BIT_ULL(63)	/* Dedicated pin */
 #define RZG2L_VARIABLE_CFG		BIT_ULL(62)	/* Variable cfg for port pins */
@@ -258,6 +259,7 @@ static const struct pin_config_item renesas_rzv2h_conf_items[] = {
  * @qspi: QSPI register offset
  * @other_poc: OTHER_POC register offset
  * @i3c_set: I3C_SET register offset
+ * @xspi_poc: XSPI_POC register offset
  */
 struct rzg2l_register_offsets {
 	u16 pwpr;
@@ -268,6 +270,7 @@ struct rzg2l_register_offsets {
 	u16 qspi;
 	u16 other_poc;
 	u16 i3c_set;
+	u16 xspi_poc;
 };
 
 /**
@@ -395,6 +398,7 @@ struct rzg2l_pinctrl_pin_settings {
  * @other_poc: OTHER_POC register cache
  * @qspi: QSPI registers cache
  * @i3c_set: I3C_SET register cache
+ * @xspi_poc: XSPI_POC register cache
  */
 struct rzg2l_pinctrl_reg_cache {
 	u8	*p;
@@ -415,6 +419,7 @@ struct rzg2l_pinctrl_reg_cache {
 	u8	other_poc;
 	u8	qspi;
 	u8	i3c_set;
+	u8	xspi_poc;
 };
 
 struct rzg2l_pinctrl {
@@ -487,6 +492,11 @@ static const struct rzg2l_pinctrl_ps_desc available_ps[] = {
 	RZG2L_PINCTRL_PS_DESC(1800, 1, PIN_CFG_IO_VMC_QSPI, RZG2L_IOLH_IDX_1V8),
 	RZG2L_PINCTRL_PS_DESC(3300, 0, PIN_CFG_IO_VMC_QSPI, RZG2L_IOLH_IDX_3V3),
 
+	/* XSPI I/O voltage domains, must precede the POC domains it overrides */
+	RZG2L_PINCTRL_PS_DESC(1800, 1, PIN_CFG_IO_VMC_XSPI, RZG2L_IOLH_IDX_1V8),
+	RZG2L_PINCTRL_PS_DESC(2500, 2, PIN_CFG_IO_VMC_XSPI, RZG2L_IOLH_IDX_2V5),
+	RZG2L_PINCTRL_PS_DESC(3300, 0, PIN_CFG_IO_VMC_XSPI, RZG2L_IOLH_IDX_3V3),
+
 	/* AWO I/O voltage domains */
 	RZG2L_PINCTRL_PS_DESC(1800, 1, PIN_CFG_PVDD1833_OTH_AWO_POC,
 			      RZG2L_IOLH_IDX_1V8),
@@ -1194,6 +1204,10 @@ static int rzg2l_caps_to_pwr_reg(const struct rzg2l_register_offsets *regs,
 		*offset = regs->qspi;
 		return 0;
 	}
+	if (caps & PIN_CFG_IO_VMC_XSPI) {
+		*offset = regs->xspi_poc;
+		return 0;
+	}
 	if (caps & PIN_CFG_OTHER_POC_MASK) {
 		*offset = regs->other_poc;
 		if (caps & PIN_CFG_PVDD1833_OTH_AWO_POC)
@@ -2445,8 +2459,10 @@ static const u64 r9a08g046_gpio_configs[] = {
 	0x0,
 	RZG2L_GPIO_PORT_PACK_VARIABLE(5, 0x33),				/* PJ */
 	RZG2L_GPIO_PORT_PACK(4, 0x34, RZG3L_MPXED_PIN_FUNCS_POC(B, ISO)), /* PK */
-	RZG2L_GPIO_PORT_PACK(5, 0x35, RZG3L_MPXED_PIN_FUNCS(C)),	/* PL */
-	RZG2L_GPIO_PORT_PACK(8, 0x36, RZG3L_MPXED_PIN_FUNCS(C)),	/* PM */
+	RZG2L_GPIO_PORT_PACK(5, 0x35, RZG2L_MPXED_COMMON_PIN_FUNCS(C) |
+				      PIN_CFG_IO_VMC_XSPI),		/* PL */
+	RZG2L_GPIO_PORT_PACK(8, 0x36, RZG2L_MPXED_COMMON_PIN_FUNCS(C) |
+				      PIN_CFG_IO_VMC_XSPI),		/* PM */
 	0x0,
 	0x0,
 	0x0,
@@ -3806,6 +3822,8 @@ static int rzg2l_pinctrl_suspend_noirq(struct device *dev)
 		cache->other_poc = readb(pctrl->base + regs->other_poc);
 	if (regs->i3c_set)
 		cache->i3c_set = readb(pctrl->base + regs->i3c_set);
+	if (regs->xspi_poc)
+		cache->xspi_poc = readb(pctrl->base + regs->xspi_poc);
 
 	if (pctrl->syscon) {
 		int ret;
@@ -3850,6 +3868,8 @@ static int rzg2l_pinctrl_resume_noirq(struct device *dev)
 		writeb(cache->other_poc, pctrl->base + regs->other_poc);
 	if (regs->i3c_set)
 		writeb(cache->i3c_set, pctrl->base + regs->i3c_set);
+	if (regs->xspi_poc)
+		writeb(cache->xspi_poc, pctrl->base + regs->xspi_poc);
 
 	raw_spin_lock_irqsave(&pctrl->lock, flags);
 	rzg2l_oen_write_with_pwpr(pctrl, cache->oen);
@@ -3930,6 +3950,7 @@ static const struct rzg2l_hwcfg rzg3l_hwcfg = {
 		.i3c_set = 0x301c,
 		.oen = 0x3018,
 		.other_poc = 0x3028,
+		.xspi_poc = 0x300c,
 	},
 	.masks = {
 		.i3c_set_poc = BIT(2),

-- 
2.43.0

