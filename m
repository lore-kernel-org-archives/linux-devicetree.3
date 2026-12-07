Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668323;
	b=cWtIOGpKrWik0neWTP5QQpEoKpPLmz665giUZv9/+prn1ok+mRRVFz+Usk+d2EizCjNv
	 TNG7btfgx7n2yalIOLZcpKBwwX811IP36Z7PFWR3c6eCZAGfCXXPDP/hLBRPDqaBXBVdv
	 /urGIjQzUPOtMk8vIKWB6XiXjeiAT81liG6ntO7mU8X2+TM3/JT+4wyYEzFGoC3byVxxX
	 DrZzv+TcT4VFJPXywdG9SoqmPoBU9zYvxJ1sKk2uLsxFNAl5MFns1rYGpH5Erirefrbtl
	 VQhnqeYPRA6JIe80RWiSzPgxnB/9t0IvY9zKLUDIrAdJnNm7VnrOpdx1JwNmsnPPUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7w4/DBpjwgxcg7x8uEp3/P0BWrgus7axc6SwBqGETo0=;
	b=tk3osWWtfDARRXHfY7UZxFLWWsp9NDCS5bT+KK3XWmKjLYLhPNxGMpbSDb48HMdbtnRN
	 WW34U/YJRXgJAUQNgEEd95J0CBONypWCbArpoQdMCNpo0YOK5vGkMSAfsVO9sG4ndbYWq
	 Da2HLa9yHuEXFpTVPoiTltIRK0/cNf8sR1kHpMF8lXU/Aw7fli5zqV02Y1iB4KwuqiBlh
	 7AKd7o6HAAg39t4nmXGCOlkP6lyQAqM0PO1mgVWjTQnOjylVqGsNNkyA7cdSHYUFti8xC
	 DRK8VDE4uLjW2YnqGOMPoPJOEUcit85tTYMbez5Y/Y50MhXaWUh48kOkzS4e6w0fvFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfFTTpRX;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E978606A6BD
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E978606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfFTTpRX
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dee593f18so3855767f8f.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668322; x=1797273122; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7w4/DBpjwgxcg7x8uEp3/P0BWrgus7axc6SwBqGETo0=;
        b=hfFTTpRXlRe4iUCYZEicVoMr04etfVrhfuK1Fa0jo5ykPQY301hVlUlygIX7qeX73H
         tJFlCAGIJEv4ZCOaHdC3GAq6K9uWtpGxNafm6O1OLZD+8zlywqeew0ZWMh0a2Vk3lKAX
         8TMPDBqOaRWWv6XuG6cChOFuEk5TeLIqH96qclPoDlaE22jQWR744Jj0unI43dm8ybyF
         6C3A7uMbZ6JfuBRkAu6SYdYtFB9L9hMmGbt+BOcTyqgaxIYa1gu9oWDl9adSxDsvDOX9
         tcG5cF20OLCpgpi+sNGDkpa5TETZNVneKhMGvc1romytRfnQslTFWT9LQB2J9wPrSMIq
         78kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668322; x=1797273122;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7w4/DBpjwgxcg7x8uEp3/P0BWrgus7axc6SwBqGETo0=;
        b=yzqV2B77mt1EuXOvT10sHFzHVvAcVB5F6H+gg0VrOYEuTMIcyX3tDSqHLA5vkithLd
         DCZhIaWs2k3pEDNOyh9JHKQi7Gs5TWmuj85jeBz6R66Tf2GJH0PGDZySuKp95FMwU1WH
         NwQgcSgSUnz7elTfPsnCv7uWC+4lmk0qah/rFE4R3/R8lWaaLzp7yV0OLhKXh5Le0ya+
         gALQruSTXdIzxQSRxvKH8XNwajkAXkemGBXjc4FKWEhoFilSAdnwPFhtg1vVqRzntNJS
         CQlIx49E22DYVgdZLiyfD4Px6g/hR4+deVx1VFHy5yHYB4bMhBJ3JRb14HvVXgpFjxpE
         YYJw==
X-Forwarded-Encrypted: i=1; AL+hErHQQHTXLNsRYEIv831vZbPpVt+Y7o61fBYdIqq+ykhyw97lya3bkhBPtQrzv4/67Np3L2+4utF0k2ae@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Qh4mJgCewGZ/2t2CmmXzReBZkszw9KbH1p6pGp9Y9nspIC9Y
	yvIbyA5pp7bqlAhh6GhM+OLjFF1BCHWSBpdMQEnk4Z2DZszwZ/5LzPWv
X-Gm-Gg: AZFdTZdWn+s3JCJfb9B5jpYjBo4TDzYa5NwieYXeAoTBIG5nSAQzH7Buy1L3rODbeSB
	tcnfKffNy2pbeAqZipXl1UnDU0tG7nVRilgxDxEHT31wxDU73Zfl+B/p2E5KS0d1A5RGA75T/Hk
	KlA2c4iNlSMQO25th1iikYSSUNqlrA8R5w5Lt3yTOMdA7MyXcOrV/DbymIuudjk207+qOAL6GrB
	P5CY9AUmhPT8zjKqUjkx0jh0Jetjy3wZoNGx4Wq6lBDw/wKPC+tOrutfnayNxLQ0LdRuS0IAJHM
	6dtrEqub8r5XvUSeVzrgl67qBdWVQZtLv96GRMgN+YhcbO8oDj62TvZjEIHjFubUc1WgwAhpnIn
	sDv/7c69PIM3kylSUjiaUeXxc8BvfMPJyraF/rCXAbJc4IprnPpF7vXlQ4TK8XglfbUWxLSLCOp
	gfbtejFkdXO/QEj1asFJHvv623LFj/YpSnwFLfTzQsfBWT1MCY4EaIPBKfY6zdPI3n3I/VoeO3Q
	O+eQu/e/m/CInCH+TPQjjm5S/Sxgggfz/IHSKVdK2cgxdFkp4k8gXdwwLM1uY/ZQoOYjR3TDSxe
	vuH5O9nAFJqDjgrYaq25Ag5QdQ3PumYtnA9YiI2qWMOwUGRceJ21HQuz2vfuwx7NCrJsXhos7KG
	Gs3Z8G1Jh1A==
X-Received: by 2002:a05:6000:619:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4d1ec91ba67mr24185983f8f.50.1796668321635;
        Mon, 07 Dec 2026 10:32:01 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:32:01 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:59 +0000
Subject: [PATCH 4/8] clk: renesas: rzt2h: Add helper to check for
 RZ/T-family MSTP layout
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
Message-Id: <20261207-t2n_bringup-v1-4-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=3690;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=tysud7Lu7WQyogsS/ssCseb6yVpKVbGOH0XkQY0CTB0=;
 b=WaBny7KaAhMUTZfHUzIUJ8IEy7600N2oE2NNy7xLz86TZQWH4mx26t1oT9gVdAE+nZvNuaQiC
 Ubyorj/DEnJD9XcSrXUjBZea85Np5YQ30oDwWCk6rRqr8OjMNqWCYtM
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/T2H register layout is checked in several places to select the
MSTPCR access method (cpg_rzt2h_mstp_read()/write() with the dummy-read
delay). RZ/T2N uses the same MSTPCR access scheme, so these checks need
to cover more than one layout.

Add cpg_is_rzt_layout() and use it instead of open-coding
"reg_layout == CLK_REG_LAYOUT_RZ_T2H". This is a preparatory change for
RZ/T2N support, with no functional change.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/clk/renesas/renesas-cpg-mssr.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 42236917a830..e8b6da7f35b8 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -268,6 +268,11 @@ static void cpg_rzt2h_mstp_delay(u32 idx, bool bit_valid)
 	}
 }
 
+static inline bool cpg_is_rzt_layout(enum clk_reg_layout layout)
+{
+	return layout == CLK_REG_LAYOUT_RZ_T2H;
+}
+
 static int cpg_mstp_clock_endisable(struct clk_hw *hw, bool enable)
 {
 	struct mstp_clock *clock = to_mstp_clock(hw);
@@ -296,7 +301,7 @@ static int cpg_mstp_clock_endisable(struct clk_hw *hw, bool enable)
 		readb(priv->pub.base0 + priv->control_regs[reg]);
 		barrier_data(priv->pub.base0 + priv->control_regs[reg]);
 
-	} else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+	} else if (cpg_is_rzt_layout(priv->reg_layout)) {
 		value = cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
 
 		if (enable)
@@ -319,7 +324,7 @@ static int cpg_mstp_clock_endisable(struct clk_hw *hw, bool enable)
 	if (!enable || priv->reg_layout == CLK_REG_LAYOUT_RZ_A)
 		return 0;
 
-	if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+	if (cpg_is_rzt_layout(priv->reg_layout)) {
 		/*
 		 * For the RZ/T2H case, it is necessary to perform a read-back after
 		 * accessing the MSTPCRm register and to dummy-read any register of
@@ -359,7 +364,7 @@ static int cpg_mstp_clock_is_enabled(struct clk_hw *hw)
 
 	if (priv->reg_layout == CLK_REG_LAYOUT_RZ_A)
 		value = readb(priv->pub.base0 + priv->control_regs[reg]);
-	else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H)
+	else if (cpg_is_rzt_layout(priv->reg_layout))
 		value = cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
 	else
 		value = readl(priv->pub.base0 + priv->status_regs[reg]);
@@ -1144,7 +1149,7 @@ static int cpg_mssr_resume_noirq(struct device *dev)
 
 		if (priv->reg_layout == CLK_REG_LAYOUT_RZ_A)
 			oldval = readb(priv->pub.base0 + priv->control_regs[reg]);
-		else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H)
+		else if (cpg_is_rzt_layout(priv->reg_layout))
 			oldval = cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
 		else
 			oldval = readl(priv->pub.base0 + priv->control_regs[reg]);
@@ -1159,7 +1164,7 @@ static int cpg_mssr_resume_noirq(struct device *dev)
 			readb(priv->pub.base0 + priv->control_regs[reg]);
 			barrier_data(priv->pub.base0 + priv->control_regs[reg]);
 			continue;
-		} else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+		} else if (cpg_is_rzt_layout(priv->reg_layout)) {
 			cpg_rzt2h_mstp_write(priv, priv->control_regs[reg], newval);
 			/* See cpg_mstp_clock_endisable() on why this is necessary. */
 			cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
@@ -1296,7 +1301,7 @@ static int __init cpg_mssr_common_init(struct device *dev,
 		error = -ENOMEM;
 		goto out_err;
 	}
-	if (info->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+	if (cpg_is_rzt_layout(info->reg_layout)) {
 		priv->pub.base1 = of_iomap(np, 1);
 		if (!priv->pub.base1) {
 			error = -ENOMEM;

-- 
2.43.0

