Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860718;
	b=FTjQ5sf426WxTY7wverNvuLi8BtpDc7q1+i3YiQEGBtP2jjimEVTiMPE/fH+m8FBuwLD
	 UxvXp7wb45Cu1cUuhWAbgkYP4fayRjeJLYv1AXPLq0AbTmM3GZEJtjxNsgi8/r5vQFOQO
	 4h/jtpnm5EIMWrOV+Wr11EqLm6MG8GnNYL0mKafH/QTZSg5IORzdAUVDUWB3QyPSCqFPp
	 eG004jnJ2m5XKO17UEIrKQPqhEG7ZQ/miv7mzU4WGOYpZQQZtz9U9n3WRG/nnoIHENkdl
	 6eJziNVCzaKbP+R513Z63Jm5JlQ6Ki8BhCgkuw9HJwxmw/RDQtH8fJbsVivrQ3b8//w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VHJ1rXD9Zszjx06AqQze4ZY3d0VXOT+BUam14DyIsbY=;
	b=gNnyYm1iKWRCTli0PDMUWDycTXCQZuWDHeyIylPXkp6DrODPPbCpes1XQHvDl70Ay1X/
	 i/LMpPGaUf0FL/Ny2IkaOCxu0C3mLNfqo3l9dX85yK4B5Cfv4MQAUqM2q5PI1St5v+dqE
	 BmPzU400Cv/6ftSzVGGWoVOQ55nVu4559v1uLE7OyncL/vrquuAOc6FyFi8ymcxzfQi1y
	 7M7x5J5Jvbd6cJd7WGjCGp5BZsPBqYdm7QLMzz4lmUma3h7GfPIF4Cl9iS5SeW8T8ChcE
	 pg2JFP/EL1jmIrajjw+7fkiAPdUrb7rBWGAMpYHfAM3G7ozEudOalAX6HV9AOzoTFRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gi2SMJLn;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60293606A685
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60293606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gi2SMJLn
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab5b0184aso3051670eec.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860717; x=1798465517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHJ1rXD9Zszjx06AqQze4ZY3d0VXOT+BUam14DyIsbY=;
        b=gi2SMJLnEsPLvgfyhvpooLumUmnUrTqgO6ySV/bwvOlH9qoODbzxhv1FwyeIDEFpX5
         M5PoNtMkeEpVi4fDaHN5C9qq8BXjU5uwvhCNZTQG+qx1ZsbHvBCQoJb7l+Hw+Refmins
         CCrgku4IbhpC4QT4VIEexl/lCowd9zRDlY32e4Vo8SdTo6pLsUXh/ET+ARdiwRrpzwLd
         tZKmetzWHt7T5h0e7z16R+2Ipo1okP+2FnXiNe2lSSUOVHqZ44vGur523M8BPB9qDQ/c
         x8+ziWw5m7aV5IFVf8UK1ui3xo47o53wNLnnpdWDl4cmxTBDkP8+k8emGunKp8bQpF2V
         IfdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860717; x=1798465517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHJ1rXD9Zszjx06AqQze4ZY3d0VXOT+BUam14DyIsbY=;
        b=Ui2gvfRD2BdBQ4UJfcNwC6QamyRtLIrDeVZwhru7Inh3OeJTb3u0JqCwbfnCAkOAAN
         Q6OGwTmBA2OBZ3R3l3rRpZk3mPTwI8WG7izapO+cXn4eEI5Re2U4q4jCDxpY7cwfabSH
         o57YkFjw5ntd+QEsdqToU5nRxoHZQkd5EyvF0QtoZiedG4R4Rl3fAZvm7vEgJICbYuCF
         VvlFVlFfjaHenj8Vr0R1nJiYQvPNT+9EOtmwnVspag8NJT4EryBOjRxnM4LdTeBNvp4/
         KHDvoOL6mjGQY6XJFCuv07P9JB/397LJ+e32DjGEzPO0h4+wmydmD82E2YRRGLVxnxNF
         8FVQ==
X-Forwarded-Encrypted: i=1; AL+hErEDAu4K+mANBsUyg6lluy8s/qWGCi5ZK2Df3KxgTeFC0poPO3KOoMkJ0cdVSI78Xe8JVgXzNrbQolE4@vger.kernel.org
X-Gm-Message-State: AB4q+uHwBvL9O19itCK1VvSn27VSuDAb3CaI8HqbuKm8ARpBOSrxaZai
	52CjyPm5jMso08tyKiOZyJd3FszDWkoGJ6LSxZgj4Xe3YoYavtui4is+
X-Gm-Gg: AZFdTZcInqJqysKyObir6lkWYrBEfsJKTTIAoegx1UzaTpkha4Yr4DVJvaSG9MN3jt3
	SPGLsz42nec+JgtE64rtud1GaNZY9/mt04idl4aN5G2WjB2qg/eY7YkekqfgxueEq82yFnm+G1D
	QJDYR2ZtGAPXhX5pLc/ITrnszFrXtlLf5NrdDy4QKQlee2g3z8OidvLrmO6fu6OMoUP7zf8ztp4
	AIiF8fmAR5xC5j0pVbM1Knwsy7HGKfnHqqsQRkGq4uJuhqHYyE9vsVcgFVgOkxpKLz/Mnm3n6cR
	f2HEVm3jmJKAgyjrC4jQrGPw2qcwH4n7GJRY/4Xw7pzAhiqv1AZtRv7Ja85eE8+q2uoCv1UGpC1
	Mwm8/dXM9jbNZH+uqIWr8S2IiwgETXopsmgtneY6rks3NsibQvZajLmwyA0abQ+2yikxejEzEUz
	nZdj/TxdB8A88DlMwiyBXLRMbvktUxEG0JjYRtuQCrLCkEwVn8Hl9P3KVefx0CtKYiEFCARHNRY
	BqGCVNM1rKx6IZk9ijzphRVIlFZFpzAYI8fwwX2vVPO8EwMxjFCYqI1qFyRUx5aSGg0rthSeMOr
	dFYb2+rzWGHP2vKmeH7TSQC5rEuczDvImQ1NqssPqTULMFVO8fQZ7+inq38SsPPBp7E/3buncmP
	FKe44aBzw
X-Received: by 2002:a05:7300:72c5:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38a9a0b670dmr11183354eec.30.1797860717342;
        Mon, 21 Dec 2026 05:45:17 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:17 -0800 (PST)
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
Subject: [PATCH v2 14/18] clk: mediatek: Fix MT6779 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:43:58 +0900
Message-ID: <20261221134402.3672780-15-akkun11.open@gmail.com>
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
2.56.1

