Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860669;
	b=X5tHN1QjfgFiCO0U+zYyYur2ydsw5XzLMVLM7s2Ogg9Xc33ulstW2k0udA/FfeUEvoc7
	 kDC25VTlHA9ApbhVA8FnYZh2OX/SQfLefu/RIcSdUeHTb02+RhqGeH+5QUFwUgTYU05Dr
	 1UdXc3zogw1yfP+lPZELwZ39UkVr6u9zZqTHAhokvJ43v56TpxRLR/T9243/sAny9aayX
	 gMh20yzG2majN9DIqTfK1risqZVg1xVSmB1P6Loeo62JG2pJ2UcRc1ljgs06wlwcaBLnw
	 4lT8s202WJ5p964h5AN0VTTdaX52+LRuNt2r+USRZA8Nm4G/87KjLJMjVQS/P+OA7aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A/ifxuW4O77zhizWYs4s7TYo5l85bgiog55/n7sd8K4=;
	b=5d/hF8nu+/7YOmgRTt5+rJah/NV23zeadnxmM0zLufFV/FwJm0+BJsyq7zbYECWbAfM3
	 EFuR+VOeiK6jJdmVU0/lgS5arOJNlnmOru15RWRKXuxAuDGVuAq52ngLUtHkfTm67dr+p
	 GhKyV2RnibXAOppZUAHaRVgSz82YPrcQ33GuyoOxo2jBfaQ71Hh+VeJLNUi99Nt4YrYEi
	 sSe3Eh8UX4YGbUM4KzWxfTYkZmqM/2zSAKrto1cZBqlk3zM9egPsK7/ycuAlQi/G6t/Qb
	 4nGu7ubrj/Pstqgb5Rcqynh5dkZz7YaX6kBxyBJwZQACw+6UL9eD5Pgq5OtvqQqm67Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+jJ9ijF;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A94606A689
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46A94606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+jJ9ijF
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa42d64daso2982601eec.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860667; x=1798465467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/ifxuW4O77zhizWYs4s7TYo5l85bgiog55/n7sd8K4=;
        b=V+jJ9ijFzLxEIuvnZy6eM/KWefuXUP/QC/I2gQoZV98iegp3GbiBFflKzWucs8vlVQ
         urMGXgSB6UfBR89e8GesF6L6tJJPAezUyxcXl4KG5G57WZNHL5hrv7ehkbhj2Ed9BaYe
         wcGx8r8lJXW8wx+RE9BVNq+7CqgnfssCz390oaqrqP48wnNTWG4mhfrHzq62e+MibF9x
         MHlKMknUWOh7UZJqATybFCs9azahlf9YB3zRLJqWBXl2kU85l02nW2wpfpJ2Xjac8TWB
         1GuRXGv/XE0MLBPYWWzO4KN/gQwfuX/9phSy1rV28zRSQv2NSN6XAevYOLnj+p6hxQer
         xZqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860667; x=1798465467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/ifxuW4O77zhizWYs4s7TYo5l85bgiog55/n7sd8K4=;
        b=lN2WpDLyZFE1EP3GSyMf5CcuqN/3hSxCnqN7JRtPFHRiLi7WhomtopBkSTCdbncqPc
         jAA4pw7V3CNJwgKUDG1zf53+BEdgS8Yyc9rjJDyO4n+s7TAD8UnanV1G7OdS2mYiVgW1
         iCF+DJe1UThh4YJbDmXd7eCGxUeYCkKJice+QYJna7fRr8vI77YlUeWChIyF8b1IrcCJ
         4JPGuUpHd5bOZyGIPhZjS2iMUwAqy/q2UQqNCK2Un95KvbcwwhD3fLRCGrNLypTqoP8c
         Ry/5eJtR23+3jwe6FmARJG/FtWbv86a4auK4sHk0iFE5klcICkXbPzo7V0ZtFbPstE8z
         2Njw==
X-Forwarded-Encrypted: i=1; AL+hErFnwwp4WvzCuF6gOFJD/5PC9TXHME8v/736F93YIiHgyv/j7E/hbQydjsEOpU6N0sFa6TBVk9K+sVs2@vger.kernel.org
X-Gm-Message-State: AB4q+uHKnh3q6Q9BDxAmPwp5IMQIz8wflCVW8K7qIL/C85ilHTnhJFI6
	IgY/GCsd3hIZE7U2hQLkoYWnGo6UwuPEggOS3ZPROlXAYHYQ1uQ7RAVl
X-Gm-Gg: AZFdTZfAFOKvsuSi7cDWdUst7hZthuVy2BIemFTUT2eSeeqJxg61QokzilR4BPDLg32
	s9NeSSMh2lTKQlc4C95s4VibjFbkRRGaaJR/wEL83951w9sQBNjsXSOj8/5MdVu7xSSaJeAhCkV
	AxVSFnFKPMkwzdN6wn1qJFTDg5RsTio48IZLYz83DdIUakvufW6cprKpFsJPBLNeSkRiirFHNd5
	cGNnFJ/ViiYTUfV7hSGY4eO0ZJXBVOpIDkfbkluvkozrFjDtiMTPidAAZY8rce5wzkMvQpZLYS5
	J1U+341ThDhDjf0ANzGEuaMxj+FKJGoFFucFL7RyT8cDe0WmLxcKw9LUtjtALHQrU/Tufbjs8jS
	pb5vvKoMRDsAJDjnTmsvcjfLrmuZcKBBGYM/x++2MHa+b0cD+Ywwrurj9GxQ32oNEAJUbOtJsCz
	BuZvHewVL5/2bClM0WLcNg2QRZ0dvk52cxwl03nHI/YM7CL6HM3JJ58QM6jlZM7zJqtftNiL+f9
	Isz3QN1GQk/nKwPh7C0lX1+9kgUwkCKye3+rnn/gz7K7S6AKv3zn6i1FjQpCc/uvoZF1R1Cb7mS
	FKLqFODYVaYlNjDvqqDzczUsLzk+1KiZFQKoR+3gmfpbJ7sb00NU1xs4ZmjQuGQm5jcwoJDOw29
	vIwf9I1/F
X-Received: by 2002:a05:7300:d508:b0:38a:cad0:620 with SMTP id 5a478bee46e88-38acad00ed4mr2446539eec.17.1797860667314;
        Mon, 21 Dec 2026 05:44:27 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:26 -0800 (PST)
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
Subject: [PATCH v2 01/18] clk: mediatek: Skip common MMIO mapping for PLL-only controllers
Date: Mon, 21 Dec 2026 22:43:45 +0900
Message-ID: <20261221134402.3672780-2-akkun11.open@gmail.com>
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
2.56.1

