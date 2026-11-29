Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916893;
	b=5qhvhvBlgZPNLdVHas/gQGku5I+WUWgHxOflHEHotp+Q7sPq2O3BRsvrLio/mYzs+/bl
	 QSGnWEucw51zUMUY5ugxMEa1BIzRN1be88QouPKFJMrGcCiuf6Isnq3891gNnQ2juJB0d
	 Sl1EW4Z+fdwG7zxAIfzOINpPztVEMn3mE62HpNS8i6PSuQLvAVtFmRJznFVB9Y0L1xC06
	 o6kU7Ws+eLW6X+7k6wfnqh7YLkfL1nzN4U5k/W9oCGklnACGZCabPWialkrHPVBJ/E2qR
	 xu87+AfMN58w9zvAr1U3CWETzgjGpCIlaIyEJJZlxjdpk9NCqhPp9lbyuLxGvLJx0PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZQtG0QmyOJE3+rkqayKRFor9yR4Io/p7ewJ8MUMi2Z4=;
	b=S1T/Vd1cWEj6QehFtn4Q0FFBbrKKRgXQwq5pjvj83gBpMRi2rOrDQUH9wMFekKd7UicS
	 +HjQWgC1fat50+uodki1CyCG3FjljA+fkvdSeflotsV07/Q8EcIlstYwg5jYZZtnkg5Py
	 jKANbizmhgUgwIZ6FZhs8usZz3xkoC7Big70CFDdTFJHxhpKZoSfBSnORD+BAuJKmC2c0
	 GEWgGfriZ3oOM+f9ALBzuE+GfhdpIsVbIrgJCCM60TXDOQ1LW5NQBrOZi9sz+PnDBi9Pl
	 pw8EAqYlj3W/W6KZ/evbGCo43cf9Y8kkFOYfcoaIrH4ITCiEpNJ4W6d6e+z38ZekgWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n3Qh/8+0";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E68606A32C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E68606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3Qh/8+0
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so8727578eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916893; x=1796521693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQtG0QmyOJE3+rkqayKRFor9yR4Io/p7ewJ8MUMi2Z4=;
        b=n3Qh/8+0G73sVCsSshnTlB3O8TTTUp9F6WmZNgeHGM9RpgpDPATQ9btN5jtNqYDFMk
         Vq0onOxGkH8Tdahuoz1JUlrOqxt+hWqoI450vxggg2ktAbQbR6Ru9gfMqD80+U6lweug
         yDtflf2lb1OEesg4Fi2ByQkeXxI/+HhK/QhJ/F22td4SX3rFKjeYNqdKL8L5Etxrv8fM
         nVcnR8a8oclWnr+U/UUw5huiosljbxuuwp3+RsTCT2YwqFzxm19t02uUVjEFLu/luhkg
         kWwvW11+2ki6Yn68EN/7HqpuAaNCAS0PDGqn2JAtihAPKomHzvs4TNXDLbqeTjaThiQs
         KfnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916893; x=1796521693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQtG0QmyOJE3+rkqayKRFor9yR4Io/p7ewJ8MUMi2Z4=;
        b=oaJWMFrWjNoHtQ8oCGtVGJcXQOhWbiXBeYBhtcGUJrLI1+Z3HvvBcnVB5qCqqLK9yM
         evvauW4LlhnFu1siP03nl7DcqeCUmR+mwnM51rfQ6BYXcijI0wP0ydj/wwejkCzmhauC
         k9JNzjqSYkeVWH7RzA9/6UfD7ItAZIHwFNxLKJ2X0Nx6DlhQW32xv8hJrToSHWBdycYf
         18PItLir6rFZbfAmBI5MfXcDt1MO7U/GNN2Skwi9wRZiXQRU3Y8OIk7oHoGYNNnzDjvl
         18B7YxlE3HjR+Oj7kqTEfh3/VTnhodLwIYRAa+z0u2SXjobE1NmBWQHYT6PNRIri5Ska
         2KVw==
X-Forwarded-Encrypted: i=1; AL+hErG+0Zyp4PZJId6ZCh3RGPSBV3gIvtWahexFMLI/0mdNgATKBisiKP8MDTm+AtvB/e9N2mcOD3eLMOoy@vger.kernel.org
X-Gm-Message-State: APuU4Z8pEg747WPwBgS8f8sEiLT3RgWY9YTwsQg4Ci7Uh+rGiUt3IKZm
	4VZwUJryIov8zyC+qcjKPBn6HQBHzpuNhJ4kfxGrNIZ0ctf0Eo1DwTSK
X-Gm-Gg: AZFdTZfMmuQo0PiPCb+SdL96ikqQ+s8HjPIZyeD9g5N+MQHVe9TJ+529s2sJ+0COVTF
	KqObCjAzZJikico7td0rrZz2HMPiNANR7l+mCLQq7Uet9L9KNxykPfJkRU565ClxfPbINl2f7Uo
	i1m9HRBVOkuKtbWfnxiwMYnfMJDRgYH70gtXPYSn5aNIa3Yv+nbwJLYA+OsxW4QMpfK/cJS/UZA
	aVgqatEBREY7aRBhPFc60xcZq2S4mq+jJq0yG67sHVnEnJmpFgp6iI/4cMaVydafuZ4Iy13GoQS
	rSvD0oZIc8smPwvXSmi1HIvehYbq6wL0pBSwftdCqql8LfSt2zj5Da40Snmzbdl1erdX52Tmj+c
	mdtNKToiojjpl7EXDDg+Ar6RwvfMOUZZyCmr9Ww4iS+o/CmkeG1aUWkEM38eXoEYvNk4cN0jH79
	DRVmZcfqbEfROlpZDqig8OEc5Z40zepFYWYR7yV78gzDGwoQzAn8oRmI8hqJ1LLoxHcT9gLVupU
	T+gZt62UW2Okov6KuvhkzInTsSt2gNgB2XrxOEhkEOMtY2NxGBrNP6FGaYVQcnwyNptaAPX1d6O
	c5ZdmZiYPlf9xh/FhhydKKeiHqI4RMR9dlFyND72HA==
X-Received: by 2002:a05:693c:42c2:b0:386:bc8f:b603 with SMTP id 5a478bee46e88-386bc8fbce1mr17126222eec.38.1795916892547;
        Sat, 28 Nov 2026 17:48:12 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:12 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 12/33] clk: mediatek: Fix MT6797 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:24 +0900
Message-ID: <20261129014745.3375923-13-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Migrating the MT6797 topckgen, infracfg and apmixedsys clock drivers to
the common probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing out-of-bounds registrations due to missing dummy
slots for ID 0 and several unimplemented clock IDs.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: 2114f670b8f7 ("clk: mediatek: mt6797: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt6797.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt6797.c b/drivers/clk/mediatek/clk-mt6797.c
index 1934420375e8..feffb90e1026 100644
--- a/drivers/clk/mediatek/clk-mt6797.c
+++ b/drivers/clk/mediatek/clk-mt6797.c
@@ -21,6 +21,11 @@
 
 static DEFINE_SPINLOCK(mt6797_clk_lock);
 
+static const struct mtk_gate top_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
+	GATE_DUMMY(CLK_TOP_MUX_MEM, "topck_mux_mem_dummy"),
+};
+
 static const struct mtk_fixed_factor top_fixed_divs[] = {
 	FACTOR(CLK_TOP_SYSPLL_CK, "syspll_ck", "mainpll", 1, 1),
 	FACTOR(CLK_TOP_SYSPLL_D2, "syspll_d2", "mainpll", 1, 2),
@@ -380,6 +385,8 @@ static const struct mtk_composite top_muxes[] = {
 };
 
 static const struct mtk_clk_desc topckgen_desc = {
+	.clks = top_clks,
+	.num_clks = ARRAY_SIZE(top_clks),
 	.factor_clks = top_fixed_divs,
 	.num_factor_clks = ARRAY_SIZE(top_fixed_divs),
 	.composite_clks = top_muxes,
@@ -427,6 +434,7 @@ static const struct mtk_gate_regs infra2_cg_regs = {
  * We mark them as critical as otherwise the system will hang after boot.
  */
 static const struct mtk_gate infra_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG0(CLK_INFRA_PMIC_TMR, "infra_pmic_tmr", "ulposc", 0),
 	GATE_ICG0(CLK_INFRA_PMIC_AP, "infra_pmic_ap", "pmicspi_sel", 1),
 	GATE_ICG0(CLK_INFRA_PMIC_MD, "infra_pmic_md", "pmicspi_sel", 2),
@@ -584,7 +592,13 @@ static const struct mtk_pll_data plls[] = {
 	    0x2B4, 4, 0x2BC, 0x2B8, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixedsys_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.0

