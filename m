Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916863;
	b=rc2j4018vGebSmVhg6XUv5FzdzTV2VSNGk2gi10JhJcgY5ZYHldiIf6E9F54Hh6YxQx0
	 1I7PXlpTnvauGLPaih/wwssBK4xYPgk+/4rnpirkvvbfrwVyW9dnRVetNiGmVQ0u9Z0dP
	 Ptt9+kPzf3rrzo/dK+LoWlC/wYf1530++sZia/VAzQl6C3qCmXNvgIhOfX5cGwy/qXfIa
	 P8CIbICrt7iFNiR8byyztkgxxxsFSbfGWFbGlmw+wKW92VcDZ9P1HqHlt9rjSYy1s2KqE
	 hYW4b8LfuBiTdltmbvEcKt7x9RpgHGUHulJeaVUhvs6ZlAnOSucfV3gFsBg2ZFq/hGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
	b=NPmfMQxmll+k8y6WGXHiXBzi8KnbOWESMd5gb4XRKZcIn61h0O1+xCqWMSb/2oWKJBDF
	 nGrWoUvYklf79ZSmegnx8SGjg0h3PGQ1zCl2DJ9gffO/N2KAuBLeJeXqPdsbo53Fk6qfd
	 k0Q8+/V27WxeKVHLLUh6WJwtAWoKfTs57pbkZx8qTVWqpqtbgbE4q/N551YJv7hDKQtd4
	 bZolH7BdBZ6roGML0lEfMSn+DDYC6g/mUWHp9hrVxX4x0oInad1sbwv6OfgwToQ45pobA
	 QFvhCzc1rc5cKbDYBNPcpRrO54c9K/blKi/dBpfqe8v+HHDHB/fR1v/IN8hkBDMKWwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ynG7lU/y";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48B5606A323
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48B5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynG7lU/y
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so8727101eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916862; x=1796521662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
        b=ynG7lU/yhj3UyGpUweg9/wWLvU+8wx6IZU1s2QDJNYcyvFqjJ5r6FHfBGfAHM5zIoL
         UkQK4NQwgd4GFlh2nJXhcxRYpgA3wdH9IDFDWiPoD79WSEiHoMyv8WKAe3DMgneiz9Ip
         kdWGvMRqwT+cY/Ie3ziH7VR+/8k8LvRcTzjO/ye1ES7eMeT4NFbhjDg6AJhqJBFeU9uL
         xE2G5mGsy96tzYJLBf9ofmq8a/RQKsBMkSWKJBoPlXu8nIKHX6eaCM4UYpzVPxZBPN96
         OCaaK99kRkcWoZ9TMocJ9O/mLD5A8PCbz3NLwkIIXuBtSSSbuUtG19456hgFWuCHIMQ3
         K+Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916862; x=1796521662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
        b=vbWr/qTylTJxlzfZPo62/nBl2aTsVAEVx8Uh3fZpJgLZZdzv1tWnDQn7lSPqE7sxaK
         uJI62SVhNWu6/ek5cScRojur+ff0jYdfNv+Xmr29v2yKqQEdfLvWUWPa+ICsN5qZObJ8
         rDPo/jqkDyKmbUCsopV1kuJwEku1NZRHwa7ieJBUxsENf5mlfC6HScNAmPC4fEPppQo2
         7CVDlKuM/XOnCTPUteBE/ug1m44SqDLl75LuUvPhuwotADKb0XcGXncFkZPtOvL38kN3
         jf3u83E0T3uxoYtE1/9nicZKK0DPjpKqTikHQ0NbusNS/zoDLUvlcB7ltrUyQAZDIbOx
         OVSg==
X-Forwarded-Encrypted: i=1; AL+hErGiw4Jx7P73K7yXPP/U86coixPWAMSHYK1DgEZeRtOGJpdIqMgYzEWGrZKqmNeolonlYN8ONAOOnTGF@vger.kernel.org
X-Gm-Message-State: APuU4Z/wPBF+guWq6cK+nlW+jaUkNcFjm8bFyehHht7rDf0JDeSQUMyp
	HZdhqNsGWDs84LiGtmDarpJDYmuhT+KI/XfEqXQoRHADrMdp5pXZR+Qz
X-Gm-Gg: AZFdTZfG1IpxMUpQkdADftx/VarEo1JmWt73GoWmG8an8tgVNNxmfm/5Nnhw9m65Xrp
	zhdhcgP6ptqEzyrSOzj85NU2sam3tkqO7H3BNpbWEg/E+uaPghhpLM012VzojIxQFoMSTuMxp0H
	PozAg8km+wy39yX/byBzqeJ4WOljWNNvaMg9Of62/HrrDKtTgMsYl+oYkDcPZVcHoolgmIv1pBV
	dZ9qWJGPQILlEcrjBnbUSepGNXKe2tgNxq9i+v1LEubG4zYYf7wDQYgnsVO5P2Yy3oA+kHq2B1r
	w8I/h7rjKZlDUA8omkHzkAKLQPlLG4po4hxWMQbncw0TlqfiGH7WrLuzXuW5vKkzJBYbTlF9OTZ
	LiKC8va5K7xVgDe4YtfAJYoG0X5hgd/5L38whCtCmF3DTjdQoblFCSUuPan6iBBnx+zcZaqsgTZ
	c6wpap/3/SqE57uNNRCXpM0vfgACDOEGrb34DJif7E56KhxLrRO2MI2TCWbMrtqdSammDu5AMJx
	sPTnxr7UP7rSKIEPKDprsdLIBPleJUaJSkD8XfQY9KxoV1lIrA/PvuaxUBhh9r/hZW+v+EDm0Nc
	ycfa3H4PBDCquW0SUNtvLJ+Q+aI3Xq7Vm78RQUSvTw==
X-Received: by 2002:a05:693c:41d4:20b0:386:cedf:5e51 with SMTP id 5a478bee46e88-386cedf61efmr13533988eec.26.1795916861926;
        Sat, 28 Nov 2026 17:47:41 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:41 -0800 (PST)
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
Subject: [PATCH linux-next 01/33] clk: mediatek: Skip common MMIO mapping for PLL-only controllers
Date: Sun, 29 Nov 2026 10:47:13 +0900
Message-ID: <20261129014745.3375923-2-akkun11.open@gmail.com>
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

mtk_clk_register_plls() maps the PLL registers itself and does not use
the base address passed by __mtk_clk_simple_probe(). The common mapping
is therefore redundant when a descriptor only provides PLL clocks.

This change was mistakenly added when adding PLL support to the common
helpers.
Limit the common mapping to composite and divider clocks, which
actually use the base address.

Fixes: 5a5a9ce0c656 ("clk: mediatek: Add PLL support to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f5938672ba20 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -487,7 +487,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
-	if (mcd->composite_clks || mcd->divider_clks || mcd->plls) {
+	if (mcd->composite_clks || mcd->divider_clks) {
 		if (!mcd->shared_io)
 			base = devm_platform_ioremap_resource(pdev, 0);
 		else
-- 
2.56.0

