Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860722;
	b=DrpJckqs6fioxVOKJ6ys1AJlvUI05RGDa8pSjX21cdacEJCHdUmpO+Y5w5gMWRICzo2D
	 hlfnYL3F7tZQc7xKAc/wELpTLxAzbSgbrWHyhMMiCFGRxPkfxqfymbVTNSuYq72e2/Orw
	 ZOpiBbuCvvfHKMwOnIo3zEqbjaqzGemQ+K8FIRKHx+JJFZuTR15U9+/BTtoWe4ryd2xfQ
	 Q3nHOs6STJFUuRSg53JzxvbR3K3ziJqdHS8cvKidz8aDwUM3yuKNKjRTTWYnSku4+XKgv
	 ED36WtT8NVqVWavYb2xy9BV2UOq6BiT/8zSwjYNtaJXOMqGb8EaRTlgrwsqIbpjQjfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
	b=AlHknzi+vZvxfCDRA7D5xmU5vbyOIB/5u7Cdbd3iiwCWpd51IPVa8hILZC7l+ZrpB5qF
	 nIJ2KHluL2G6lpTR1/mZBV7Vx1bJHDCLNSinogUbggvrw6NbQCjZGeC+pJmmwLgAFHLdN
	 0reav3TEBkzs0uuZJXOtqQG79LiCUeHOLNyIodTSHTo5HdtK5lUJHym49rwLocKrOskm1
	 C8Fy3H0PCtKrUo3Rmgm0nylZdUozINo2mSWwu5Brj57ahOVIWSXVrU8JrCSSi6ZpSrJG5
	 songc4QR6XP9XlUJCQySdoeZ519CDS20vZcHbUH5odQbESwVYakvaiCWKAFFrwWYWqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bM3IxnTC;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4B1606A69C
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED4B1606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bM3IxnTC
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so8966220eec.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860721; x=1798465521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
        b=bM3IxnTCOa7wkN6LG3mLcVmLKZd2jbOdnxBJ7TQYS/N7NbikbDtlOLyXEEFLuSJoR6
         AfcToneF5r76pcuBq58Jm7EeEm2Ts5eknVLBYkYAYCWWIDh6kesJnwc4OmawU2wSfE+1
         puvlG03mSPPBwDHbU6SAVWC8QQ3jQ2AjvN817oyh2pSrarqgrjhAzz+g1iTI7dvaraFq
         mLY6bMYwYO7nc80JaeTMpt3r+hUgpHSuWdezQ8nsxK9UXjV38b+AXjl4OixVsA9uy6b0
         0xAagDKd1v++niOkkHdEQ28MajwVvra9Oouy76PMn7SNb2BjQrwGiXowgJS2yQ0jNwfW
         LEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860721; x=1798465521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
        b=YoFqNFj7+OIhIdCWEJ2F7vuIp4UCRXoOnRuEGaS56tbp/VqNaMH79dRl4IGmNjW+xh
         eXjrttVgDYEer7+8fq9UEBjcs5WnCQPUYGCn8j+OvtOBUWKNZQ6Vm83MLb6mprbixGDB
         I/dQm+kJ0xR0ZMA3aWQX54oQMJchTQC7MEveBZcyz7sYrpxvqlptrilMKXqYzF382c2V
         eMFeXg3u18ufMZ04UmmBtovF+PeyIpAp+AMLQOvNcWkEhR7PrkStJ+YzHOHjVm14fNpw
         BdImql1Pz7Lp3e5NqCcCACFrmemjnXPZLODCj5g/SYIv9UXE3ZPU1pK18bKT7x6NlNaS
         /PIQ==
X-Forwarded-Encrypted: i=1; AL+hErHWHYRYkbnm7qJ9Jkk3PSoRGdiSb6uL8PBksTp6Ai+87DPqx2CD9rczn8A74kTPVR7InH/NP4SymC9m@vger.kernel.org
X-Gm-Message-State: AB4q+uGXSVriMTVbIheI3YByJpRDbLYSBbbB/hve6+7Zs9fpSeaJRV08
	pzkhL2SuFZovqiy7zTEr72aKu1To+frFGeMaGElIx2VHzV6xRbZ3HTIj
X-Gm-Gg: AZFdTZeMf9I6bK6ZRxGL4MrkEeHIRYkQwVr44thGOoWtHIEL6pqJTxxkrMVCIBR+BkB
	UFe5KFhA2UlBnqjaptUcHWp7awEW2WhHwB3B24H76CxD0cjUimzsmjcNjuSTEcKu0z3nae8Cz87
	XiSSNfs3KYxPn4sj/K4rbbCzI0TWZm4TpSik2SnTvbJmYjfNLp84loZpLXo3WhVcPHqObBzjsrO
	u8WEDe+8I8kLy1GKN6IVqKgJD43W6YZ2aEQ1dpMh767wQdKZF6R7ettc59d6vfrDQKRTlOKdqNa
	IQ0rf8ZocWoo4DHirgeQsxdzVBm8VbhR9tysQsFWN2DxRIgNpPu+wUg5R14AosFuxOPf48GisrD
	wLlOPsu5juuTNK3cdUXWNThWYwGAxPMPyu+7JHSKOHk7IygtJrIEfk57UNLwPU+bt6ElQTiG7dt
	O4lHSPJ4BXXgYyscaVIgzrf+QGwZiZgTsHQuBmtKpOP65s+Q1WnNwSMXf4naMw4qCPPUHSzvsf+
	qKq6NR1IOa/hLD4rjocJeNiQpfwZWXB1w/jyFQtXypdSiINqAZvRfIB43pHXTyM8aJfwaHyWKxX
	vtcpQFsvALxq3mXxogCz5MPo0NCdWOaHOHyGpCNvZEThJA/D8gSMuRoFo7D4pkg=
X-Received: by 2002:a05:7300:72cf:b0:38a:b4f3:1e48 with SMTP id 5a478bee46e88-38ab4f325b4mr5380990eec.2.1797860720909;
        Mon, 21 Dec 2026 05:45:20 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:20 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 15/18] clk: mediatek: Fix MT6797 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:43:59 +0900
Message-ID: <20261221134402.3672780-16-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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
2.56.1

