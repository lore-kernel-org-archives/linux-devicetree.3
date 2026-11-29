Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916891;
	b=uS+pBTAk5THyiLJ/nAHDo7/K/VVfmaG4TwRYrrbhEqRqjCSSfiUXxFfrRihfM8piwhsP
	 AHGgucAFgBVSfsEMJNbIflxpqYQgo/tVjRPZxwAaYp8NrHZlRUJpi0guqaDYKyWN8sJjR
	 m82IOSsniNYExhN79ENM1t+d6ynthdbAq5sOC2F0PKZGu86xXMG8y7KHFQhIGUNv8zpUB
	 hwgmfsQcEsJOzKaVkl9CGZ83xtwTwM9wSIzX38iYLunbCquxwLEbssOXoWZHGYQ/u+MMt
	 Rogg+axRbVpmkUuHQYDtG5hp/fRCFoA8ATM3yAjwbLBqHQJ9HNWqOvl+xvW6yXgYghA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MEo77P1wmEaBOZtR43gphlNNoqawW3uLumQKg64gN0Q=;
	b=XlfbGv0FMX1Ob43UIPRst5mV14UJ/jBRJJ5wSVBIX1rbuZ6frmj9/+u+1QkIg7Cco84O
	 SP8lV36VvHDyJ06eVA620naJtPn7p1+VejlowmwS/JiXFBEdVFh6xzmUE1HA8Ml84T5oC
	 G5t6FNNaScU2IVHJ8oRj4Aw5rubDPPjE8TzYh56jaeI0+Y34peq7gfiQI8vzJWIUSN83d
	 WduZGNA1YmSrnmKyZEteP+t7B+fy8/8ZCQdSR0aF5jGhP8BHJzk+Xs3YKWcEWBgIN7WZK
	 +CyHqRE1G1JPnmMsMa/mCV2j++leG26Jw7QVMqZ/zRaWSA0zhl1JxuIrEVPAo9IsYww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrXvoNzo;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A88606A329
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A88606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrXvoNzo
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso8514748eec.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916890; x=1796521690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEo77P1wmEaBOZtR43gphlNNoqawW3uLumQKg64gN0Q=;
        b=jrXvoNzowVucd24r5R4OPUXlyL+FOitcq0q3dEoZBT/lfT+hCsNOklpmuZyOFqSH2e
         Rnwlhs4/oAYibK5DegZmdeJ+6BO+h4xiogrUbjKKw6197nHpyDZiaxqzaCpsLSL+yqKC
         GJiD3BecVLBPZpoRIa7O5C0sKo7HuTzb9yuYsfp978u41DmoYW9EF7qzHLjfsBCwxAYq
         U8X6SOcvyoFSeiooeQYs6cHocLZ8i1gKhQ4twy7zsXQHOtrPS8tjzMsUviZqCJ7S3JWu
         s/TSjbglRW8Swc/Rlo8kl70gcl4WOZSO2NMNc2AawuIZMyc3PYYqMZKRssz7k54lqdch
         68sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916890; x=1796521690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MEo77P1wmEaBOZtR43gphlNNoqawW3uLumQKg64gN0Q=;
        b=SzzlDlfyx4uKioFGfjaPZyh5ztofoli6E3QkPu2NA6P42cPu+dOqMyoph9Jdxs4x5s
         FuGHF1uVA/XzGXOo6JsRC7X+7MCVE9zytxUeFkEMLJi8STbVp9HVKYED6bRjMMSXRUAQ
         ceoqfO8FjtexFz0ysSXZEkfEe2xCRh45lQmsmirZjZ0yvAjAk0Iq73n/Wf3O+511W23D
         ySikdQ5teAhNQAK4h86ZCtSIrRrycQtbRvrulxZb528RkyJ9CQnOvPnAlBGRDL9gBab6
         8bxl/MDKm9jYsJOZE4FFBuiYak6lsP0NAJ/xVMQEbqwzf5T+hyYoRVPcZ31EYzKqkkAO
         2eEA==
X-Forwarded-Encrypted: i=1; AL+hErEBR7lNoBRE7OScQdNAEzPt6MdgT0lnv60Mmc/hC2M03IRK7e2b/2eGnqRPFX4G4LomB8lWTWWAydpV@vger.kernel.org
X-Gm-Message-State: APuU4Z8jvnXoTbLZk4m65R+q9vALTxe6dlnaxAkBwGlPElUXgObNDdcz
	R/jMX8bmaqAp1Ae4Y+XFyBPozeIHnVi8stJMcWORG5oP17XydrHSQ80w
X-Gm-Gg: AZFdTZeKNW54l/bHQTymoaNNymXArDe9FSVoZApPRdkAB7zN7LOzeKyPt7D5WmkOCF2
	OB9JIaxG+YNqphbWmRPlIKBGaMJMeQ3h/3OAOzprNoLrFnBWa4OeQuEodPW+0buB2QiG9rYt1HA
	PEaaP/0rxF40AcwpK2SNupVvudsMSr+fIjocJ8mDFErDH/EwikseyS1nA55vnOAIN0QRkKQlmWo
	poEMtlxfpmzphiIE7AGhbPO5sxvAzsVyWp1mdXgXBpn8cP/08RpxpZj3keChWMG2qT0UKf2pF+u
	gTWgmSZwogfKHaj0Ua7mzKFRgdjhlYPaq+oXGX9eBky3rPYlVZfGFZ3eIbIh+0GY74KuQzbE0Yu
	TnpThcE9BEiKcXotDS4z2ssQOrtgwxpP9DSFjIdBlwD3bunLfDnijYgHQAsvCIosHB0QSAjWBT1
	idIlWQnwHtULrRvPbSE9QMxINL2a1KVxsbIKaAvPYz6R9/udWEMXhcB/qE7BzTswvDTC5s/BJpw
	rQhK5Kfe/epk/upUCobqB8Sh7wB3FToLJuf1dMtrw23yQG91WdL4wRkHq7HKAlCstRoXS/F8iGi
	8OOPxfCwHeeIkAce7xkeah6KDzeVq2QwE2fzga1FlQ==
X-Received: by 2002:a05:7301:182e:b0:386:1901:d994 with SMTP id 5a478bee46e88-3861901db11mr26572854eec.5.1795916889751;
        Sat, 28 Nov 2026 17:48:09 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:09 -0800 (PST)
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
Subject: [PATCH linux-next 11/33] clk: mediatek: Fix MT6779 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:23 +0900
Message-ID: <20261129014745.3375923-12-akkun11.open@gmail.com>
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

Migrating the MT6779 topckgen and apmixedsys clock drivers to the
common probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing out-of-bounds registrations due to missing dummy
slots for ID 0 and several unimplemented clock IDs.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: fea303572802 ("clk: mediatek: mt6779: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt6779.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt6779.c b/drivers/clk/mediatek/clk-mt6779.c
index 45a9e5693658..61c23e1148b7 100644
--- a/drivers/clk/mediatek/clk-mt6779.c
+++ b/drivers/clk/mediatek/clk-mt6779.c
@@ -17,6 +17,12 @@
 
 static DEFINE_SPINLOCK(mt6779_clk_lock);
 
+static const struct mtk_gate topck_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
+	GATE_DUMMY(CLK_TOP_MSDC30_2, "topck_msdc30_2_dummy"),
+	GATE_DUMMY(CLK_TOP_PMICSPI, "topck_pmicspi_dummy"),
+};
+
 static const struct mtk_fixed_clk top_fixed_clks[] = {
 	FIXED_CLK(CLK_TOP_CLK26M, "f_f26m_ck", "clk26m", 26000000),
 };
@@ -1114,6 +1120,8 @@ static const struct mtk_gate_regs apmixed_cg_regs = {
  * apmixed_appll26m is the toppest clock gate of all PLLs.
  */
 static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+	GATE_DUMMY(CLK_APMIXED_ARMPLL_BB, "apmixed_armpll_bb_dummy"),
 	GATE_APMIXED(CLK_APMIXED_SSUSB26M, "apmixed_ssusb26m",
 		     "f_f26m_ck", 4),
 	GATE_APMIXED_FLAGS(CLK_APMIXED_APPLL26M, "apmixed_appll26m",
@@ -1218,6 +1226,8 @@ static const struct mtk_clk_desc apmixed_desc = {
 };
 
 static const struct mtk_clk_desc topck_desc = {
+	.clks = topck_clks,
+	.num_clks = ARRAY_SIZE(topck_clks),
 	.fixed_clks = top_fixed_clks,
 	.num_fixed_clks = ARRAY_SIZE(top_fixed_clks),
 	.factor_clks = top_divs,
-- 
2.56.0

