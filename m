Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916871;
	b=5P2Pv+rubxv2nNT8xt1562MUkAewGfiI6bC1R2gNG3kr5sGoxA7pDvyiDgd1tixaZE2K
	 7alBARZG6snM7w8HevZdjlEPltzzwEpWoxXGYiJ4s/Mn4/+sjqPp6LEOkxS8+ZCeRWjts
	 yKOKbvhDWXOnTnJE5fyH4zQcDZAE2PPHX6f5tFtDsKnZLworUcqn+wtjc83O+DU8dW4Hq
	 4Pl6DCwTZFD2U7RzG+CLa7gVjgbLV12QIzGpav/cZV7KkWu4X3vGTAUEnxM/s32Aa7CSQ
	 iCDP+kxSqZZG9HdXM4xV96sAFPympDAEadSoo336voAGa+ouDTG6cPayoRi6Kc4JlJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
	b=e5/mdaCkvVyPAJmG57dBTPn3MqlvwAVmktUWsmVlQy1aEnhPeJnyBfQtcyQIMwRJJMCS
	 rN8Kxa8oBiycK3pbuQoYolDXt4Xg4+Y9QjcRL4TGLyZEeM1xK1IqNwD3yt304qeY9Xfge
	 CUJn0uX0cjkM9SsuLfp5XSZVbQw+jSUMY1pkNCg3Ql9F/5IIJisng+kv/+zskHo8ctsZp
	 3iJ/NcldywsgK5v8l4e5E20WOqV264nyL+0OYwPaooZEKxQfvpU/oSRnFvZ0cnrunCMGy
	 zSGKqgXISid9QkMmctcHwLs2NJmnELre2FhI+20MIPFq0VUWxETGVX0wyZmHeiAZecQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzWDZk+H;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1500A606A68E
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1500A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzWDZk+H
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3866a784546so13040910eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916870; x=1796521670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
        b=RzWDZk+HVzvXelySWhaMfdJjf3JVHKZTRoU6JbjBUEW5yEn4gQkEgmbJaxCb18yWha
         udodoAgniuJEEuOSC9qnR7w6g0Rf1JIZptRTky3/Dpsjd9cSJRfmK8WNBsG7RFpJwWQE
         OjH5wzyy9D5vgY6V+WUV9rK+O1TfDsYYJxd3HdunFTm40JHzlOdqoVZzFl8DSVGu/APz
         b5s6nImSfQK1uwJK2K9OWUvkmmhF1x9ekNvgULjDJWVo+Mcjqu8ZYrWnPNXMxyzyaPNP
         tsN6F2ni7D1+1ves58ChojMbccNcjSJTxGPEZ2YaXLy2h0AgmwQT86Qyew/DEbvEVlN1
         cBgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916870; x=1796521670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
        b=Jax086+wpIEOp6kOdeIAx93rhVphwWXvvrGGTEZcR0n/9pbb9NBzScqKp6l7mpQNgt
         putbCqIzeYKM3q+XgYLnDWyW8Bpn9rllZOTuF8qmfD2TRI2qgQwFEfnn5XxTPl9FOLcY
         TQlw8wl/7wXH5Y6KjlOVSzSFQqWWveMj238a/Mll7FwH+TE6Yy0GlHPdBw2IAst5VQ8S
         AFmCdU50id1gr/5KJ9xKGyAAALzWAQvy359iNF3tlWUY/GFc/R04jPdejJ40RF4zdWn+
         qWfJr69NtQE6iYzeZWzlWmD1xUchzXD4I8iislO3g5CH2dQ6pTXmbEO/KvruuMns3Sgw
         gr0A==
X-Forwarded-Encrypted: i=1; AL+hErHIJKVlYmHOuJ9dSaGKOk/rE+Orc7NYCezDcspdAwvkdKvUYMYy4SwkeE2hwvWxKFFtN5jeytheRlET@vger.kernel.org
X-Gm-Message-State: APuU4Z8GSeg+6DGzJAG8VadXG7RFiOH7qjIEwVGdO12ctjyB/KVbr/di
	KN+OSFezr+7N7Zor86rX2rlNfhn63OQTpeoIUiDwGoiFaYGRCf2cydXo
X-Gm-Gg: AZFdTZeymHHvTr6Y7th+Ziv+jMysjbN+WkgTnDWYq2HP3qJtk0uIEJL9miHU+m1uNST
	n0RV6wAawPg6c5OANmm91JmAQRD0uDu/j+pd0nG9b6LJlxvxtfN1ofdEhCY37NfxZRgHSMCpTgM
	TYBl3QoQIB5YSrbbbidRz99s8GTuJZkCOic8E9o3ucw895pZ7BXqX+tatztGp/5to7uz6OJTzqI
	P7S5EARhOtO4Zka1lY6y6vcjdd/UpxsFEpaY3dnM9wTvcPI0a9he1CwEOT+qf8MiVq9r43gdYGS
	fBUofkGY/ywaebr/NLN1wNguGFHuNbapqVyTcrEjqjhW11dY4hQGAWm02mV6IRFRiv6AjoYLRdL
	9YoykrDBqohOwGcyTmWxPom5crl7JsAfyL9sZMnxhH5H3J96Agc2uW9CCz2qx7PHSGCrk4DXsHq
	FtJDZWz6EXhxltPcjv60vIojvARXgihCaaYtdCv5RzGcRAzUg6/rxMXUMYaObFRmQJCivZmTDtT
	ODbYZJxcGqDYByWZB7HfOQmgCgmyzycc0KSP0cpsK4dDrBsvV1sDmwSX+stmyoEpcw6u1uckl78
	l9PZnhvsUp5ZWm6RWeUjmZ9yYX+9TaqdafDvCtE6vXNDWIclD9f248VMMkcNHVc=
X-Received: by 2002:a05:7301:5093:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-386992b3f3bmr24948499eec.38.1795916870224;
        Sat, 28 Nov 2026 17:47:50 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:50 -0800 (PST)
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
Subject: [PATCH linux-next 04/33] clk: mediatek: Pass node to of_platform_populate() in common probe
Date: Sun, 29 Nov 2026 10:47:16 +0900
Message-ID: <20261129014745.3375923-5-akkun11.open@gmail.com>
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

__mtk_clk_simple_probe() passes pdev->dev.of_node instead of node to
of_platform_populate(). When probed via mtk_clk_pdev_probe(),
pdev->dev.of_node is NULL, causing of_platform_populate() to populate
the entire root devicetree.
All drivers which use populate_children are probed from Device Tree,
so the issue is not currently occurring.

Fixes: afcec47eb847 ("clk: mediatek: Add child-device population to probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index ab1adcb0085f..604d3a7d21b0 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -612,8 +612,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	if (mcd->populate_children) {
-		r = of_platform_populate(pdev->dev.of_node, NULL, NULL,
-					 &pdev->dev);
+		r = of_platform_populate(node, NULL, NULL, &pdev->dev);
 		if (r) {
 			of_platform_depopulate(&pdev->dev);
 			goto unregister_provider;
-- 
2.56.0

