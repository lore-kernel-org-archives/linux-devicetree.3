Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916888;
	b=Au0sj2jWZ12MN0KzWczjXQQiAnHv5fw+BTK1NJytG1DIOnxbXIWWyY4mqzfozD+lL1Cr
	 FW6fXITK4/y6OnjFc1gZzlUKztW4Oc+Ly09Mbo/NPF83QzcsrRKud8V0gXahxBtfmhtX+
	 mY6qSr0vKJAKM1tJ2cFKr4SKH2RJACJybfWrL2xHyLh8obWxjSUEVCeQFLANUeFMEW99/
	 OCJngt19gXpC/wdUUjvIhm2tqMW8hu4h6bnPEHmNUQREqiDCyyC9tr/LmxzYXQE9oLPXv
	 WVI9wR9gMbA/y2G25aA5aaIBcAQ2DAUy/ASKU6SszUT30MKaPMxsXSEIXZNPYR2qwwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
	b=MS7Y0aGM9eDaI9Ic+AcNyiQRB46rjO4zTKhT7CHCihq+kjENr9da82T6xukgCFexGWur
	 1z+oozRPrCaUu/+Kqp4y4SslYY4zgGuWKjy0JD0juuNPBviOyn78l9duSpDOLpQSiqx6j
	 vhj61IWl09xsHHX0KBe0RLBJOw0zcMTHO5WNm19iMazgOJRp6qOVhw7NQ/uc/kpg9wGWx
	 pov4rCqGaA0qtN353eKEDRkrYsignAjw32lxrkBIUfNrSYWo9ZEai4WOdoHODws7mjZyM
	 2s2gUBxSVRneEGVGGfPS2xyDuOi/RQNOLEQ9ESogpBhDV08J0P+pKkCnqMW6jVZLddA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEXHZuih;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0615606A329
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0615606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEXHZuih
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so8727485eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916887; x=1796521687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
        b=aEXHZuihUgEGA0RiOYFLAMd/kgJAq4YYp7g3kSKRbGmVm4JgMhviQMEx9LMKkoXV0C
         5YAqbhaT1fIU9+ofG1/ZWOLzyXhxrf4wcZ/W2aarBP2AV1IJYZQdti9FYOyLajrUA0EB
         sr14jZqj06vFhytehcpUReV+h+wdtM6PO/HIy/gcLdlYwHq/DlK+Zqq7tJkzBje89FKC
         QlI7Xu3LYe1ix2bMMr6zLlpcIUMgQrQ5ZN93W8FV16/B35Ra/4YD4Upjhx1pJzTybY/c
         4I+N/QJRXCbPTDNlvAeL7b7c2HGM4rgCFiNDQ0bPXFxR6hfF3AZtdaUgfYq2VZG6C15w
         IPlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916887; x=1796521687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
        b=v9trPQltuG6iBuPAi6lwplZynMzP+uqenvtEyflKuyZAbjUHngVeGS+3GNg+xfK9Ms
         BVZRkfyNYNDtUzKraUCmpYDKW7hWq/KpR9+i4fMTXz8tUfsXuIx5i/YfdfZRrG0eeZXv
         tVE8YXLAfZyo183Or3T7+Zu7jyLVnTqSxvGHlWnsFdtO7m1IlJ6vPMe6brVUQRY8UGX9
         GSwO7ztTE0S5d8GVf8T6w7IgI7Ym0gFl8HH+LZI89Z6E65F3IxmGpHTsFIfb7kmyFZD7
         fa6kpluCzZ6bG2RSAFiOTLJQjaaYldqRlLPaE8PqY0QvTARdTBYFaOk1yzXogPTYcS7G
         zSdQ==
X-Forwarded-Encrypted: i=1; AL+hErGlb8Rbhpep4DdWMHhkjP6+JIP8P4fx+AltHTw3YfwLyRg3RsRRTmDmW8TQarDBdHc+DtZWQJSwyAKM@vger.kernel.org
X-Gm-Message-State: APuU4Z9WFbReXAQ3jcSRQgTgMZV5jevo/XKrTnox/mdLiWNMnuEYbmcs
	kmD2JUJbQ8agc5jHwrwGk1Z0vCErYf5RmH3F/xa7zVPKLB8fh8oAth7W
X-Gm-Gg: AZFdTZfsj/4BCN7zh2nkRLuv/zn6n31v3qJr1AQOVyYe2M6HSuC9zzQVhe6z5/LfE5H
	M8aN92SLGoTp1KvSt3C27uFfP3gJ0CHDnT9+SHQoOiGzp7dlPKHrqBNLXn+z+1ghhCsUuBfEAD7
	yfxh9dDvFlYLrfk6GEiXDkkIRV+J75YjEzlIWHY1N3vUpgWy+QpLRWi5YBhI6/4fVxJevgJhx/5
	SchWQQwxpXQyP9VETkQVSM50SMYxyj7HL/YH2z0+oN4z0/BfD+TCf+9a4k5aEabRrnyKLmI9pBR
	wvdpH9gbgwgOUdgrM+ezvGUQmAIHuz5ClT/zCzJCXD07kl/H6+JHGaQfjwM6X7K3RwyU91M31ff
	1DxfZIfFlMS1/s81jpyhU4KXevhhXWz5c895+TO5Sj/OtuI7YAUwdsF38sJLnh1hhjKpiGpnidy
	Dt0NPJHzelVZRzUoTcKy/J+/jcy2Al9STOHPfOua1JIi2NkReAe00g8EbnzdLsb4nKnylLWeDdO
	G1JZF5Oa3d8SW51EUsfm4oi3ChzJvavMpWV232s//rl4fjRpyWd9K2u9Ws4CnsPIGOvZQxY6Vkk
	gpnjVFbVCdUaCrw7Pyi5vQTRjqN3fujihOEiWknvVw==
X-Received: by 2002:a05:7301:240a:b0:386:cd71:b714 with SMTP id 5a478bee46e88-386cd71ce89mr13741108eec.35.1795916886856;
        Sat, 28 Nov 2026 17:48:06 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:06 -0800 (PST)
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
Subject: [PATCH linux-next 10/33] clk: mediatek: Fix MT2701 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:22 +0900
Message-ID: <20261129014745.3375923-11-akkun11.open@gmail.com>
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

Migrating the MT2701 topckgen, infracfg, pericfg and apmixedsys clock
drivers to the common probe/remove helpers stopped using CLK_*_NR for
onecell data allocation, causing out-of-bounds registrations due to
missing dummy slots for ID 0.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 73df452e1cfb..0db3af1a478d 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -638,6 +638,7 @@ static const struct mtk_gate_regs top_aud_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &top_aud_cg_regs, _shift, &mtk_clk_gate_ops_no_setclr)
 
 static const struct mtk_gate top_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
 	GATE_TOP_AUD(CLK_TOP_AUD_48K_TIMING, "a1sys_hp_ck", "aud_mux1_div",
 		21),
 	GATE_TOP_AUD(CLK_TOP_AUD_44K_TIMING, "a2sys_hp_ck", "aud_mux2_div",
@@ -680,6 +681,7 @@ static const struct mtk_gate_regs infra_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &infra_cg_regs, _shift, &mtk_clk_gate_ops_setclr)
 
 static const struct mtk_gate infra_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBG, "dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "smi_ck", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_QAXI_CM4, "cm4_ck", "axi_sel", 2),
@@ -742,6 +744,7 @@ static const struct mtk_gate_regs peri1_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &peri1_cg_regs, _shift, &mtk_clk_gate_ops_setclr)
 
 static const struct mtk_gate peri_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "peri_dummy"),
 	GATE_PERI0(CLK_PERI_USB0_MCU, "usb0_mcu_ck", "axi_sel", 31),
 	GATE_PERI0(CLK_PERI_ETH, "eth_ck", "clk26m", 30),
 	GATE_PERI0(CLK_PERI_SPI0, "spi0_ck", "spi0_sel", 29),
@@ -874,7 +877,13 @@ static const struct mtk_fixed_factor apmixed_fixed_divs[] = {
 	FACTOR(CLK_APMIXED_HDMI_REF, "hdmi_ref", "tvdpll", 1, 1),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixedsys_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = apmixed_plls,
 	.num_plls = ARRAY_SIZE(apmixed_plls),
 	.factor_clks = apmixed_fixed_divs,
-- 
2.56.0

