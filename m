Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860715;
	b=JHbmcNZTo1SHRJ1jWQnb/Wwg6uUsXFzLnYT73dbN0/549Q7A4U9BqyhLCzyIOgjZw+wc
	 UJEv9/TCbcKXnjb4UcnRTCsfduLFyYYC4KF5nJc6r7zcVpQKZpuKE8caYdEdzF5UqZjJM
	 At1Xpkp1E3ooSYvmEIgJhDfbxMRwZw3fmAA7kDcwchriwJRfYI6lHb1pM9n06nCmiFLBI
	 Y9EuY20K+1OptHtmQ4i++YEYuT8Jhasu7eeSSxPSiw7VGDssEEwqSJkTIh9nHb/+7POKi
	 GCifxwmpJLXCFOADdCmTy6RipdNcAD/c7uWBDwepjmC/1da894g57Bk2peg0JV41y5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AvKARCAFAPSg/k3MBHpWTEwPwO8872JAzgSEfJcewaU=;
	b=2Vs4Kp0mZl6CDG+L9zOSAZ+qoakfJvDcZ2gjRfAgUwgOSMdVH5hPKY19gO1e6im7WMT5
	 OYyFo+4SroBNpeW14FN857haB2nuyNY2LvTL8CIeO4L07NE3pTrOtZaItthgfBxF7hhih
	 4op4VGWcOTPv8S8E71DsUwJ+a/jH3pXbN73GH92QoESm4NzNNkWPF4ybqWFDCRDWAzsPp
	 vt45S25I9x3ut3xT5dSLdY2O+69ev1j0q7TW4FPURamdans7dskd/3wKX/aF0rTL2/0+i
	 drg925s21Dni/TGfXSfqsid2A5RYP3CekuwtQo/L9ZMvwnbB97K6jMuMtmDreWRtuUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDzT5AKZ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A16606A680
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A16606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDzT5AKZ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab327ff1bso101424eec.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860713; x=1798465513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvKARCAFAPSg/k3MBHpWTEwPwO8872JAzgSEfJcewaU=;
        b=aDzT5AKZCaw6KGzNx9G6QyBEJSw/jsmzXe2gRbhX6gNRPDavvsHMkRSGiv7oM56+XT
         PQft1tMiP7MH7BMbyjKig4GwAWKM4n+68edzymCHM9Cr4aBai4MLPdEriQB7fF0W+T7U
         Iq84zJ9RjKyVaRzrsEDLALMIggwUbH2JJLAKAj5aaYM76pXjodNXjZsJXK/CX0/H4lEi
         +GuxrOU3ONAzy06rnyqMhlaAcoWNFtLfDghUqqUglVgWlGW3dWVVloCyGsFUBVqPHtkd
         6W4z7XUcxam62dFHgcs716JTDqS0FmJ3T5l1to14TgRtQ83FQ+O1LkYMebuP0QVH6kc1
         TmIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860713; x=1798465513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvKARCAFAPSg/k3MBHpWTEwPwO8872JAzgSEfJcewaU=;
        b=dSwnYXiREEyc4iGCfTG2Fe82rnQnJiIEhXn7R0pv0MstAswROqmlqc9rBckFAsKaL/
         DYJmNYLNX+N3Ezubg/9NMdUtSecFFwf7+2lga8V0IrunZM7IU4zIj56WyGW7tqAQmoPb
         jEuMseJxh4+dO649TiL3zPXnJ/z8HEs/megNl/MNTMHXcMunvn+pJ3fujM9fzp3I409J
         wmNhFEDIOwvvlsZEzUd+jXwRnbsqgxknAnM9SnWmPUY8u8YykIWU6luAKXUvW0J6CbJm
         Prxxazs4MUowAJgCGJ5nAvDorwG0Aqbv1MQY42LLrobEuxUhAqwf01r1RNStjhuQZmBH
         zPcA==
X-Forwarded-Encrypted: i=1; AL+hErEObA4Zc83U1/cf41sBFThIHoMvvgf3w/z9Qr9xVGFNvVc/k3bDSqKTLoz+dJvVs4U6/toqrKXfQUC6@vger.kernel.org
X-Gm-Message-State: AB4q+uFyokoRslmo77R8nceSi+ceBzPu5+s7K/i1iWQcc/8U0ZWSK/aB
	lAvWp/nMd2ufM5S25PKaWtJqNOo6T5stUnLyRsjyLDA0FKCzPrCCSXOB
X-Gm-Gg: AZFdTZd+wVYEtd34UKHHlJe3yzVE4lOLGHTPJatxwC/71Y6VoOXyWqehlpDYwxZlILQ
	LNKENwCj/CtfDxrD0SevaR4DHYpOviomlRzAwfWCNLVF9pay62a3kEM6NNcrsnSJB66jLCvTjBl
	xkZE4OfQBVOmtcdonujOHWCqL5/SOzb5ItOvrSUwup7UYE4ti8rZYlCLpz9LDX6Ivnb0+Az9hry
	nQrhIHVWAYo4A+f9an7qz5I4PXYBb0DdMqZPU9QSDT78rrDHuZwVBsNqeMTkqHCzoPFQxt5vTh0
	Agf8a3UptOsjqDiMWfY487eZ0bH3nuIBqQ+f6R/HiPKVPl/c8XhyZGQoy3i+jJ+sMCCSGaDz3Z2
	fu0OGGPO+cVSBXblsgKH31HbmXL85OvGpxQli0m2NJM4IzRHIaYsYnvJKzyJipWXhNLzbTl+K4n
	otONT74pynIrT9P2/jZ9WuyWJyaX44vmFI2IgQHuT/MCDMgRqPNCkejHvrtDYZGZW7eXntDdqy9
	XC7EYgAYovkadD3e6z0zLFHeQhMFlWQjTESCP/frnVCgVSPp8L1oHXLKexR2jaKhPGcpM74Pk28
	7MJEHwNMoP4J0toXQ6v6AzvSRHPJcgYHsnf2xvTsmEhpw3A+bkhfRKNllHzZp9s=
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr31151eec.6.1797860712845;
        Mon, 21 Dec 2026 05:45:12 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:12 -0800 (PST)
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
Subject: [PATCH v2 13/18] clk: mediatek: Fix MT2701 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:43:57 +0900
Message-ID: <20261221134402.3672780-14-akkun11.open@gmail.com>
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
2.56.1

