Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916896;
	b=Zc0lCvJD2zkDRPILHSx+88PijeDbeXGiKxmGew/Vzf1+EFPe52vAkmGgdd2cwHvtRFRW
	 a3wNO0yLaylgXfs1ER94bvu29DmyzljnoMjIE9UlKV1yRulRfWmgeJiMZpSJsEaDDb5s+
	 iNI1aB2G9DfHkrJn7NAFrDSR0LrOvymCi0U2Q/k0QTNUmhUqpZ2nErFZ6z4h7ZY7JGXv6
	 yw3ql2wrvZ8Ry6W1pZ2tFM8VhIqyHOx8eh2w4sVEqeuE/lB21jW0vOYBbGELtQ50pJlLj
	 cYsucTSXtz7oEtwtGL68VbRp7g5oWFdonIElldJTS87TU1XZBrE0zgHR8h+a2GgyUQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G82EvklR22dnZaUW7TBvHQfvJZ0TQEaBz4S0NIMhNw0=;
	b=1bP8lSLsZcMh37sc9f2u2KKG4eQBYR6LTAk2XICtda6p5ms+MoUE2/CqnfdDb19AvvmA
	 MkGEx2pltAR1w+RJkxAruN2tFwvTa3moytAQ9aIJAEyYmsbD1PcQJWZcU/l/GmsF8zbSJ
	 93B1lvJs1+6kx/dQPeviM+TiII5Q3mOLDiGTFdRHoDoJoEPtz8FBUMh1R9PJjkuUICwYY
	 43Qq4Z0R9izhKe/XVE58H5vbuN2QqfaVqSe1Rc84K/NGD/DbSdZ5y01USr2paMyJUQQFL
	 OLcE52OwMQrKdcqVya6qOOG8o3paQi5OK6vRxRHuIgLV75u+xvZttto5AHes2qylehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YxEiZrt/";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035E8606A329
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 035E8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxEiZrt/
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386d1859e1cso3492642eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916895; x=1796521695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G82EvklR22dnZaUW7TBvHQfvJZ0TQEaBz4S0NIMhNw0=;
        b=YxEiZrt/dk02dhGh8dXHyQgGC6LHd9/nCNQOu2qpme1PzLmdYUqVgR7qy4y6hGWWqi
         SxgcdfJ3+w1MhF/Fzir2WOOmL2Enl5TzePIMl6VZUriVe48hfsmkKHAcyFjhBYfD8l+R
         3JtbmB2kzxjA4QVPCUjGqsOwLMzPNHddYK485j2XWsnUnzUEBCsh8OneVN6TY7iw42zU
         w6b1YcDdDCqf26zBrdCOu51AVpc2wJr3el4+x006vA/g2y/tM8S88kVd6Oobdn5+ct3a
         HGu7P9Z+7RT24OMlBusyxmFWK0uLY9C2KV6h2d5hZ+yZx0jPJM/YxDZDHbBivqGeP9xG
         Pu1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916895; x=1796521695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G82EvklR22dnZaUW7TBvHQfvJZ0TQEaBz4S0NIMhNw0=;
        b=UFAqtBAxcdy3TrZ4Vg4ZQL0hAEWdm/2uHV3ZiH6ZaEvZagzAPuH9EvSZl/HIFhxStI
         2GlW3NGVTwVTvoCOpe1RvQlEfQFDubKz2oU0TBwozNaIIQtNwI25jbnpOCoPUqsMZk0R
         ofrl0yZ9t/FmQXyzKknwX7F70oaD1ZrMQ24ddFNY6wYh5FRuwzFv29kZgDPn6tVstF2G
         1RnnEaR5wUNOW6+lsZysTHbWba8rzvXfaAd2C8H2qaUn8A1I3H1M9JLny0OL4CXVqhrk
         7sFI4Rov8Wk6gzhUQ0q6qCNxT/jxSGSce7ZQXzxIj4oWA/gx+GSVBAW/yrIhiVYduBpI
         gEEw==
X-Forwarded-Encrypted: i=1; AL+hErFQJtGGzL/AnVxG8MF2G/pzb4uu8XsTyMPfOIEAnx+eEoqLZ7WWYcMeZvpW21kdKIgGveWyYrzF2YLB@vger.kernel.org
X-Gm-Message-State: APuU4Z9UsDSOFbLCA+axTUHAtojAkojC4025IGhBjyI416VZMDqnPAHo
	TR7kEZbFiElCMUu6AYnBPGX301dCICmYzANPDIJN8W15v/OGqcUQ2Lq1
X-Gm-Gg: AZFdTZcWfl17QZ9UrfgFq2cf9S5ZQqHHIVXp2YFNQxqyMYloxQ3jnQE9wziS3vVZOHq
	ZxPYmnqnNmjDKQ6IXmktN45MePdy2Dygt/dEbFzW8O0rhRpms+Drqlb4elAY5MpVNZTbGxcJwoM
	6/vWTIxmEyFwioWfCc2ai8QBHk0fotaYFRfltiemxgP1Zdf+vbs4kxNUIrdz0KDrFhRmuxJhPgs
	vIczelM2AtwzGDeAn7LMkRPRUQ6CE5IiEWhudDb06TAlyCDHkTbsDKK9/TbLj1atkJo58xoPqIS
	LIoT7xU6IQG/rOdx1y6egxiDvu0vz/FBO2NavB9WzbSYcMPPIP9Dy393gOZixsFLEGiy3KMjxG5
	KpYiQ0EHeaF7ezTybI+PZBEjR94QxeZsWdTirsfiiPqhSL0Q63Gu9Qe8+zeBIVb1Fk3Jr/8/xsI
	p1cFMR0PlfCIPEUR+paW4WppFYZ9dFwxEsD/KD1AwOH379g6ss8VbBqjhRLF5VPbqyzFJdnNiP1
	eMmisk7aVObrQhDKdlV3NEfl6E6QSESAXlay2IfUtZYFRL6tUljevDsa6h2dMRBhTN81cLxR75P
	GqaA7iA1ux6ngqA7mB9sbmwZaEaYW8QOK1G6tdxg+A==
X-Received: by 2002:a05:7300:e003:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-386a75c4cb3mr21212141eec.15.1795916895248;
        Sat, 28 Nov 2026 17:48:15 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:15 -0800 (PST)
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
Subject: [PATCH linux-next 13/33] clk: mediatek: Fix MT8135 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:25 +0900
Message-ID: <20261129014745.3375923-14-akkun11.open@gmail.com>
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

Migrating the MT8135 apmixedsys clock driver to the common
probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing an out-of-bounds registration due to a missing
dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 3dba20de43a0 ("clk: mediatek: mt8135-apmixedsys: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
index fe868417de48..2de7ed9b1510 100644
--- a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
+++ b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
@@ -11,6 +11,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 
+#include "clk-gate.h"
 #include "clk-mtk.h"
 #include "clk-pll.h"
 
@@ -47,7 +48,13 @@ static const struct mtk_pll_data plls[] = {
 	PLL(CLK_APMIXED_VDECPLL, "vdecpll", 0x304, 0x31c, 0x80000000, 0, 21, 0x2b0, 6, 0x0, 0x308, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixed_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.0

