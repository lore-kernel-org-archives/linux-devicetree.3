Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624499;
	b=Bs36JOwm2GbySfZHqf8cyRH7OfXunFge+HUhJ1sjODWJ23JI3SDDAVYmn8BWHlKFwh/p
	 qyNhvppz7PLnBIN6xqaw+56N84xRch4tCeRhX/YvVbOTml/KiYZ/y/qbCT4QJYXI1d+Co
	 gsjFYIQWiZl9KEWe37R9sxQXFz3VxWZs+YNaqte3B8OxztT6/Z3cnFll4xkNzbbp590nc
	 /AdC2EWRmzfI58lWON0mD/C4XC69MuUyGW50R6f43T1gg279igUW81RcJJjrx1ppYwB2Y
	 Ne/K+bGRRr1eI+X/Q46EgE+vB/KHZmzyyZEQMfCRbkG+LEoO8frPgE5HPqDm7gyxF8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qP731NtQYEQ7V76rN8JTp6aNGNz0plUxVY7hvTDYeSI=;
	b=Ktc+TcSWf9GaHFAj20rP+eRcHHlCL1rDBCYWnhuKbmj05ExaPuTRlrN1UMM+rXQDhnmn
	 nsTLpE2HXXAy0WnsPhL66589ht4IPNGS2c0XtqY2QJ3Ad73pd6Nv2jN13xv51C8RKlvJF
	 myEmIlTPLYb9XFcv5Iio3BGpcRhzOECuDIfuPb7gBBmKD5R7qhHfSdxfce3/7G+BlhKY4
	 CsIiwBUS2hH/2BZyzInvG5lriD59O/WGuOFV+Gii1z2NEC1G2OC5t/bHkVZItlisazVCP
	 wTdO+JR7YiLOFhm/16aPHuu1HtuNISgpVa35ausd1ljr6MFzT/+G1ughnV9YwSPtrIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFhey635;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBA9606A6A6
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBA9606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFhey635
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a358881793so1515772f8f.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624498; x=1798229298; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qP731NtQYEQ7V76rN8JTp6aNGNz0plUxVY7hvTDYeSI=;
        b=mFhey635GG8B+NezDjB3Kzp+KvHYwWpxuHg2lqprOOFeqqI5mUuXToswve5RO8/+7w
         oPIPkpMU6203MVDNPhR8wsU7TMr/T4WxaF6q85QWpcxxfhZSvI+IFytzaPQx6JwgR94u
         GH3nO8q/NyUR/ts07NWhzVzuo/VHxd1po00qkCs8UQmQd/fGRaoYDXl74msygJMZ/xv+
         Gb427rOfnMgByOBAF3lxDDVESEnYvVupyNkuKt8BdPisExrXd0j1+4LvbKzZ4z9/A7Td
         AemLQBvHkpjR4+NIvn0FveBVnySOXVD1Pg16RVV1vhweOXUGCNWDEmK5mAdUJuAgqx5n
         3/tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624498; x=1798229298;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qP731NtQYEQ7V76rN8JTp6aNGNz0plUxVY7hvTDYeSI=;
        b=AFJXz9gmyUoXJO64NTFAx87tewLFTAsuWZmV9RcOJZ+tNeujVUXdW7km4CYlQgMj0c
         xeqr6nsSK5cgUq4aL8nKsu1bJ9SIv3zR/wHfRcM2E5vgftz4ulpit2HoBgsX5QyRBoFv
         VGKlGb/mrUbSPeWNEqeKyARYohL+Fr85u8keTeW0p0dElpUGMoag+JLLar5HVDzfimnb
         u2LbblUyFhn3ryNGNFQ5ya4e80pFOqcWKdD9lJelnm8CS3qT1r/Xi8cc8harxnXw1O6a
         M7PgSnUBLBHDDPKhJdo5RM5Tpkn7z1FIFhtIqo+v3s+sS6ZoBCvqVLeXiqCZEQrt0Luo
         G9vA==
X-Forwarded-Encrypted: i=1; AL+hErGkyM0HyKqmgrwwK6A5dEJIDQg/Hb92DFWUO44WFRpCUvxJRv0pR2GeiZD3sLFcmGxkhXEt7bW3XvgE@vger.kernel.org
X-Gm-Message-State: AB4q+uGQLtnyIskpIqPEsVFyG5Re9E/d2ADXcTGmBfIQw0zGCVw1fLeJ
	UEmzeuzA0S98A2xYNkhzcWORAsmvi/rPvfuBdQ++aoGTeOVxePXJOzXX
X-Gm-Gg: AZFdTZe4oEPdiIjUeqaSgWOSXd9BbRtexUkWBi144DEApCtelepxpjnuRORciqYqWPP
	nEP2LVZECSwqHvR6PtaAP+n0ERYjMRaO+s4N7tPDO/ziJjQ+dVuvmjoW91r2KR8G2jjv8JO5Snr
	yOSum32MQDuFbBtm7x6swVbW7ys0LT9wIQVO6TCHNPaW1IuDjWwV3po09njkbTAJowjSeGjZZN/
	NqmCrAq1YMxOK4KBQjdKMuIYkLViUqUMc/d0IhsobFNcJaJpsqQ/lSHsT9L+VC9P4GYrOBM/Sha
	Esh/HWqMENZXqFYWAzKJ1ussQ8oZyALFR9c8vPkAccbdNOCBXOlEIbwLNEp9ao9VFdRYJCzwRIw
	TA3Nq0hvFRGiKQ8BeFiuNx9redPouP5wuVy/b47taqoFnOxwrgf1HH2/lZ3kqXDB01Kv3htL/04
	H+0L9W1mjEoCtOSMHgGc8t8wfJOk3mx9XvCsv8PS17MSiwRWWiihoYDXX4PuS4H/ZeTVgqs2y47
	9+SSoaNyPPvd6+iOpniCcoMv5VQU2miGVfpmmJlTQcbFI648SM0oC4f6BmaUY5DO2XlSvQQZQP5
	c1mAQtPBwrXUP8VQuqLNHY1HOKYPxcGYeo1qGCY9Pv3gduIsHqq/9s4turco5oNXndEhaRt55Uf
	cR91oy9vHnls=
X-Received: by 2002:a05:6000:2008:b0:4bf:2f54:8389 with SMTP id ffacd0b85a97d-4ed70addcdbmr6320160f8f.9.1797624497772;
        Fri, 18 Dec 2026 12:08:17 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:17 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:14 +0000
Subject: [PATCH v2 5/9] clk: renesas: cpg-mssr: Handle RZ/T2H reset
 registers in second bank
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
Message-Id: <20261218-t2n_bringup-v2-5-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=4072;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=wvceC3GIAs3cDbqeyPL/+huRystJ9Vp/4q8WNsbKlGQ=;
 b=5OXxLNxejCG2GnJdTxU7FPrmn865dl1AUU/dzTw1e8227PRPMMR/EUySSTznN/oNzC/FlRTMd
 AhIaw/H64tXAc6zEm3brhv5PcOjPbe1H90t2FQhJQMRgsczlbYybDU9
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

On RZ/T2H, MRCTLI is located in the second register bank, like some of
the MSTPCR registers. The reset code always accesses the reset
registers through the first bank, so asserting, deasserting or reading
the status of resets controlled by MRCTLI touches the wrong address.

Add a helper that selects the register bank from the block encoding
used by RZT2H_MSTPCR(), and use it for both the module stop and the
reset registers. Encode the register block in the mrcr_for_rzt2h[]
entries, and add a dedicated status callback for the MRCR reset ops.

Fixes: 3b37979dcbef ("clk: renesas: cpg-mssr: Add module reset support for RZ/T2H")
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- New patch
---
 drivers/clk/renesas/renesas-cpg-mssr.c | 55 +++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 847e2b586f57..0946bdac6299 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -139,19 +139,19 @@ static const u16 srcr_for_gen4[] = {
 };
 
 static const u16 mrcr_for_rzt2h[] = {
-	0x240,	/* MRCTLA */
-	0x244,	/* Reserved */
-	0x248,	/* Reserved */
-	0x24C,	/* Reserved */
-	0x250,	/* MRCTLE */
-	0x254,	/* Reserved */
-	0x258,	/* Reserved */
-	0x25C,	/* Reserved */
-	0x260,	/* MRCTLI */
-	0x264,	/* Reserved */
-	0x268,	/* Reserved */
-	0x26C,	/* Reserved */
-	0x270,	/* MRCTLM */
+	RZT2H_MSTPCR(0, 0x240),	/* MRCTLA */
+	0,
+	0,
+	0,
+	RZT2H_MSTPCR(0, 0x250),	/* MRCTLE */
+	0,
+	0,
+	0,
+	RZT2H_MSTPCR(1, 0x260),	/* MRCTLI */
+	0,
+	0,
+	0,
+	RZT2H_MSTPCR(0, 0x270),	/* MRCTLM */
 };
 
 /*
@@ -236,20 +236,22 @@ struct mstp_clock {
 
 #define to_mstp_clock(_hw) container_of(_hw, struct mstp_clock, hw)
 
-static u32 cpg_rzt2h_mstp_read(struct cpg_mssr_priv *priv, u16 offset)
+static void __iomem *cpg_rzt2h_reg_addr(struct cpg_mssr_priv *priv, u16 offset)
 {
 	void __iomem *base =
 		RZT2H_MSTPCR_BLOCK(offset) ? priv->pub.base1 : priv->pub.base0;
 
-	return readl(base + RZT2H_MSTPCR_OFFSET(offset));
+	return base + RZT2H_MSTPCR_OFFSET(offset);
 }
 
-static void cpg_rzt2h_mstp_write(struct cpg_mssr_priv *priv, u16 offset, u32 value)
+static u32 cpg_rzt2h_mstp_read(struct cpg_mssr_priv *priv, u16 offset)
 {
-	void __iomem *base =
-		RZT2H_MSTPCR_BLOCK(offset) ? priv->pub.base1 : priv->pub.base0;
+	return readl(cpg_rzt2h_reg_addr(priv, offset));
+}
 
-	writel(value, base + RZT2H_MSTPCR_OFFSET(offset));
+static void cpg_rzt2h_mstp_write(struct cpg_mssr_priv *priv, u16 offset, u32 value)
+{
+	writel(value, cpg_rzt2h_reg_addr(priv, offset));
 }
 
 static void cpg_rzt2h_mstp_delay(u32 idx, bool bit_valid)
@@ -779,6 +781,17 @@ static int cpg_mssr_status(struct reset_controller_dev *rcdev,
 	return !!(readl(priv->pub.base0 + priv->reset_regs[reg]) & bitmask);
 }
 
+static int cpg_mrcr_status(struct reset_controller_dev *rcdev,
+			   unsigned long id)
+{
+	struct cpg_mssr_priv *priv = rcdev_to_priv(rcdev);
+	unsigned int reg = id / 32;
+	unsigned int bit = id % 32;
+	u32 bitmask = BIT(bit);
+
+	return !!(readl(cpg_rzt2h_reg_addr(priv, priv->reset_regs[reg])) & bitmask);
+}
+
 static int cpg_mrcr_set_reset_state(struct reset_controller_dev *rcdev,
 				    unsigned long id, bool set)
 {
@@ -795,7 +808,7 @@ static int cpg_mrcr_set_reset_state(struct reset_controller_dev *rcdev,
 
 	spin_lock_irqsave(&priv->pub.rmw_lock, flags);
 
-	reg_addr = priv->pub.base0 + priv->reset_regs[reg];
+	reg_addr = cpg_rzt2h_reg_addr(priv, priv->reset_regs[reg]);
 	/* Read current value and modify */
 	val = readl(reg_addr);
 	if (set)
@@ -856,7 +869,7 @@ static const struct reset_control_ops cpg_mrcr_reset_ops = {
 	.reset = cpg_mrcr_reset,
 	.assert = cpg_mrcr_assert,
 	.deassert = cpg_mrcr_deassert,
-	.status = cpg_mssr_status,
+	.status = cpg_mrcr_status,
 };
 
 static int cpg_mssr_reset_xlate(struct reset_controller_dev *rcdev,

-- 
2.43.0

