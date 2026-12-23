Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031100;
	b=UTHOVErwssmO+9Qqtsylbs3Qtcm1MV8T42jzaTwtlg/AfJ2yZRHjmZPPSh9RO4fMzhiR
	 rVPczH2bKQdyYJEcwEGPxNkbKLt7WwevamiUEgvqLByympFRFcMH7Ozrrqrw5gRlYrwtQ
	 R/F9+CMiQ+bHYO3+BXrAGcWUzDL5wyF8Pe6RnaV9XcgiYuTaHcy3CGAEK1ZPu0//cguqh
	 uZaymwJ2y3wWlpbD3A3/OStG2ta7YeddC7ZPuWYSVRpRR5mQnChjTRtaUHNRKlk3ZbZp4
	 01Zg2i+NeLT3vs6nyZy+7rHCUjd2f04YDMvbhsDYd3gpnxsVC+mAECzwccK95LcVlfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fde0Tnue97WANPv3CW9JJnoUG+25bTsJAAcE/wEKOUg=;
	b=FnbgFICzmeTNg0cIb56qZX3ho3GPxh5CTtiG809rt81a2iDyyUjOrFZpuYShHPJ2lPdB
	 gywDlBUpbA3yszzwAOq5HAqmQH+8Tu58Wb+l8PWmn3xiyc4sAV9aq0oGZjkjru4lNxNT9
	 fn1uS/Ec+mSf/k4v61rAX3vuYAgLdIS28nJXFyBS+11ZFiSYgM06sOGl7gErXo2cibhpU
	 UQnHd7Y6ORu828Vc7MEW/BENp7A+F6lFi0qMx1tXMn6VTxSSEesy68tjJaDEnMZDkj8Fx
	 xJX62FwpwIZQez+g6TPxHObMhn5h88sBUqVT6fchE3hUU/RjiPJ72bPv2FS6f+sgtQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i5o5yo/h";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425D3606A33B
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 13:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425D3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5o5yo/h
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1045888f8f.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031098; x=1798635898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fde0Tnue97WANPv3CW9JJnoUG+25bTsJAAcE/wEKOUg=;
        b=i5o5yo/hHM4OiSkf2rhAhQ6Kf9wsWAo7D8FB77HZHFkfIkEYzOWtC5TQtSx/IBMwiV
         kb2LLPVLTyvooaUDHFA/nVfejw288pqAtAeemi4/n8R39DBQjsd+V8gLT6J75m646eQ4
         0bBxBuQw65hgsXWb9udbjecxSNSCJo/qW2BZ6Q1q8EdYXium2h5M7rteBBt3zGqbTWW2
         qWdlnIDToKWQ3zrNkh6SWH3bQ0kFDCfqyjbwuKeXjiyKJzWjBKdm6Yg/tUCPxlQh34PD
         sxPQbbjHFu+HbTNJTlkbxrNPM7Bcgc3VQnwBlEVPEZB8Ru678z2un7ZcSf70d6B/t8dx
         ZiXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031098; x=1798635898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fde0Tnue97WANPv3CW9JJnoUG+25bTsJAAcE/wEKOUg=;
        b=HUR2geBo0X9+jaPOKp5f1cDgoVkN+NsJE4RIndxO0DAq3UFPx7yAss+gTd57gSD5kF
         9My/z2BaMRfBnkG4jFf/bMUkKIBr8ZHH2twM2KfBh6sc3VzQZm+HF0wcARet2tvFhk8K
         5WCbH/+J7uXQ4NgQGpAVkhU1awz0QIQHo+yiPH9XONMzWbYZg4/RjdtxP5H6c4uzyrFv
         xK7dXMnK8BNScyN7bwkQvAH7QBKhJasLK3mV4rep1ry2gNmn4axAFHAU+bv/IS2EsRB5
         Oo1ih7CmB/Iso2boTZPurX8A9j3MRhUL6+SnHiBUR7YCD9bYdNxmciajj7PdBZsu6E9U
         zQ7g==
X-Forwarded-Encrypted: i=1; AL+hErHIXPKPp27FyezBrXYnX8sigBv11U6NeujlOqTiNsAqGQnF/Rg6VVIEYgYJCZnvxmKk1YYs14nK8p6H@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ1904Kr071JEIAredCEdfevzSOkagIKUQr4BIem5fe8iX5dtN
	ArnkLubXBCYTx2qD/wnEJ2WsiWp5V6vJlps8i++Wan9VWskIWJsPJ+6T
X-Gm-Gg: AZFdTZcjo8aCDh4Q5/wIRy2VJY1gVIfxKR/SMpck6AYm/aZZSVzp0V59KyEccoLf8im
	ZhnNHjXtBjRfFUropJpHjIovZxn+nRZREm/+ZVbx/NUhj38R36MLd4XGOF1GhavMd3XE2Kgkrme
	OwUFDY+5wBoh0a8KCi6Y06FZcvrTWbTF18s4QuhCXufXjREwPmCI0lkNRWfJxPCsOkV6/N2bVEm
	3OszxoqSaN66jMXT/C2+CTg7jdDr/NPJ2x0ivydabIXshbkMFWAwBumd4elMknycTrO8O68JQTg
	O53VfEkScDWAgEZlCedWcCmQseFN88ThiU9PYuMH1yHfYIFxovdylgdMwzHmlXtLT7isdfr2hoN
	N1Ko0P8fKIXl6WTcKocTbScwuoS2YYKVKYHG5FUgz8LQ71iviRMzy1cvBxy25ezbRRO2pJS9C50
	UU8myP4Pf/t2+EZgLkz9u9EE6V/EKMfDrbmf9wzjpUisxU0hG+rIK7RpHOtSK6FInYlWVZF9Lb2
	JLifnYf6EsWaAUSV+4TKYx8NsjWtu45AgBsP1b+6mY1V6V4q6mFUPNBE7GB6S0S1G34UC4jkK9v
	cgvo2FHEw11Xl3pWPRiRhZR/DDAh9qQM5S7PkWKVVpBYE6VFX7d7crrpSEuPybL5ze3EYrF5l6M
	HVN7WozCGhcs=
X-Received: by 2002:a05:6000:250e:b0:4ef:d2bd:724b with SMTP id ffacd0b85a97d-4effbcc6ffemr9825521f8f.30.1798031098581;
        Wed, 23 Dec 2026 05:04:58 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:04:58 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:23 +0000
Subject: [PATCH v2 2/4] clk: renesas: r9a07g076: Add GMAC1 core and module
 clocks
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
Message-Id: <20261223-eth_t2n-v2-2-be26813350cd@bp.renesas.com>
References: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
In-Reply-To: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=1661;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=bGq9WYs8oUwE4P4N9RdDZYKOjdkj3mzyaEcOFwUN1TI=;
 b=aI7yacZi9EGRhR6ePvnSjdeO6ZhNVtjomXrLmcEKdeN6rRH0lxBLFqLb+GY7kSUGZdY4zhbsH
 3FJNZRua78XAeuVIGVWjwnr/P49/NpOlg/GdDUyl8xxQNtEGFUVUXbp
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the ETCLKB core clock and the GMAC1 module clock (MSTP 416) used by
the Ethernet MAC (GMAC1) on the RZ/T2N (R9A07G076) SoC. ETCLKB is derived
from PLL3 divided by 8, and the GMAC1 module clock is parented to PCLKAM.

Extend LAST_DT_CORE_CLK to R9A07G076_ETCLKE so that the newly exported
Ethernet core clock IDs are covered.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- Rebase based on [1]
[1] https://lore.kernel.org/all/20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com/
---
 drivers/clk/renesas/r9a07g076-cgc-clma.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/renesas/r9a07g076-cgc-clma.c
index ec2d8a11404b..c70414c464fe 100644
--- a/drivers/clk/renesas/r9a07g076-cgc-clma.c
+++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
@@ -28,7 +28,7 @@
 
 enum clk_ids {
 	/* Core Clock Outputs exported to DT */
-	LAST_DT_CORE_CLK = R9A07G076_CLK_PCLKM,
+	LAST_DT_CORE_CLK = R9A07G076_ETCLKE,
 
 	/* External Input Clocks */
 	CLK_EXTAL,
@@ -111,10 +111,13 @@ static const struct cpg_core_clk r9a07g076_core_clks[] __initconst = {
 	DEF_FIXED("PCLKAL", R9A07G076_CLK_PCLKAL, CLK_SEL_CLK_PLL1, 16, 1),
 	DEF_FIXED("PCLKH", R9A07G076_CLK_PCLKH, CLK_SEL_CLK_PLL1, 8, 1),
 	DEF_FIXED("PCLKM", R9A07G076_CLK_PCLKM, CLK_SEL_CLK_PLL1, 16, 1),
+
+	DEF_FIXED("ETCLKB", R9A07G076_ETCLKB, CLK_SEL_CLK_PLL3, 8, 1),
 };
 
 static const struct mssr_mod_clk r9a07g076_mod_clks[] __initconst = {
 	DEF_MOD("pclksci1", 9, CLK_SCI1ASYNC),
+	DEF_MOD("gmac1", 416, R9A07G076_CLK_PCLKAM),
 };
 
 static struct clk * __init

-- 
2.43.0

