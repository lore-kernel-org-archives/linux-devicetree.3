Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916879;
	b=WzlqF2zx6wVBb9sNGCwxLyR0SNLgvhqTJKQIgW5ExjewrtcY0YwUNdpYmUWMhXrcxHLy
	 A+7ANZT0GbeCBIv0G5dHbbtuhcKuX2iYrLQ2JbFVrYsqXYnReNIIQziYRQ7OalBCHHpGN
	 PgABoXVYnoVcSTfiYaTkhqYj1EENIIijcMQOAk8i3oxyrbMcCRfybUqKyFasYmXOu7NPH
	 R5BVqMk4NkwjleYTVX9xdn++jDUHXPQYVU5iki2/RhKeO2UzmT6udJMBtfAUV5I1EHF6h
	 HYrGV2LmbDDUvNT2imO3f+WpnWC0CppIHHZnlkl+Xi0ByXdjifwznblJ97EkgkXhx0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
	b=izFaQdau/3JJ43qdozLjDlRZQncvu9bIft86+oVCqgmut3HrvC8GRWB5JMy8z3geiEHo
	 hVtcuf4LMzrF/Y4HsITDyEXxj8QeEaebQu+JGCQ7B6lIywHhq4aGALOU3YXLXVhfG5oVB
	 LXNWgWBhTn7oAoYAo7REMo2+UCtNNyezf7uBxqUBiggXTL9614kCd9Mfuiav+tPBj5x7p
	 D5ZkurNfculjoaLXiFLBcUe+OBTJ8PUPeYhgXxwo5mrCw3RnYkz+jLqwgJY1ZWO5VkhUO
	 G5LNy46bAGuDA2lzRic+eo+IMQwSmUNj1p0qvZlFwCqdu1pILjPMk4v4zWgJhzBOAaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1emPG2v;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED4B606A330
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED4B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1emPG2v
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3716c88.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916878; x=1796521678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
        b=T1emPG2vU7Ec+05njdIz0fe/H1zD72Hq66yCJAMByNwLwXpPpPOrR+1nwlUDUuemn9
         JZVtvC42rOad2F6mFsr7srxGJuaEu1EypAZatlVWeAYjBjaPnhiMOCfnNkbnMHBBfuM+
         mJFzjT8q6PsAbjOS9pFFEL35N8BUF6pP5F9zgus9FJrTPHbaodfZsb8iwPUzokkOUrI5
         F2aAqQmkQtRztQKMBHtJb9k7r9n8AuGYB9qjetgzPpljWJSF/JN6W/0dwnsNpc62LKPg
         tf1tSmx9Bp0PWbQA9+N5RjXYc6rLTTxm0rOHAuLgvGt55r/Jc+6+DAC+LKMQdVAYTaIE
         XQhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916878; x=1796521678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
        b=WHawJ+bT3yNJ5wfN3IccsJoMbitYj9lkWqDxelLwdMD9NEM6Zhuw7TP7bIU6k4v5kH
         127cBgbGtiwJmo9/tLSkdce2sGdmIBD2DoXolO3+0Y7+8OtF7B8iRb2w4tMCKad7KIt5
         v1wO6vLi6Uhg7K0q/oeA4f13ckV3L6jMT8Iy8/ZpaECWURsoYpYEb4jmaT2YwEBEUSw+
         OT4QBxE8WLh6MUbIB2blcTYr0HNJNiMn3Ds+PqOh24QCg/LSh9EhSx15dK9R6beOrLef
         5A5kaqcDjEv87RFsAI26Bhw3utn7dtgUviHa8DH88aVfCwySw2pUfXXcxcPdxCqr3RpA
         uRog==
X-Forwarded-Encrypted: i=1; AL+hErGk/J77GkwoIXuWVaEGJRvctYxzqMEivJNLS46VlxJUrF4xB7Q9tDYMhWReAVdlK9GoLmliXAsiaPDp@vger.kernel.org
X-Gm-Message-State: APuU4Z/3oAyWKsrjxmaUi4ytxTdkkOPnEXZ7zoRBrcjXVHRzROx8tMcB
	UcZ6Th9lJjdIC80bCGU7/L+AkyzMkk40qvJXkLp39NlVq0eYAQkRmv67
X-Gm-Gg: AZFdTZeqT91KFXs5LyByq4SGQGXMXdiFrBG9Mc5cHbfIWPhermcbBCt8PQgwMLuZewV
	j9Z4tsnTWu2qFl4aqG0PZiSLq3wuZ6j5KaDdrmy8qp7ggyU7SZV0Mmco7bBs34gq9+h3aolyodL
	zjCsCIQ2bUALjmA8vj4eXxT6iqrW+Yp87q3dcxWL4RylFjwJnCSSiNw1R1WkCPVNLZxbzxMIZoc
	WtX9Ae36o83rtWXsW5jZoxeMT+iHNm4W34L++4BkwyG9jDHD6oNf2Lc11lhFLEFLLglZK7+9gU+
	TUVktRu2EkudgEpXoQWBEwHIEIvbHOCPNnlJ1QR988AsSxZxsMMOXqHh00RIzcS36Mh224qgLv3
	EYkhMXC6seO/YIhS+27bweHBTOp6DnE/8J+e6Z6nk1w1wZoVJvGokelCg2EDg7hFLdhHdqPkR1v
	Hhtva+fziqlNbCTspFWZ+0kwMN8QL6AydxKxfRO3NR3h8ZQ+KwGcgUCe0aeR6rj0paAFFGOqRXV
	0HP+Is8EjEfMy/OSDPvvnbIYS4xMOpZs78xDfY0a5f/9APERLspJdZ8v02KbfeDAxofuLEFQaCl
	nCI3lO3v34Tsb/Y+/5UfA22gNpF8v+hW1cxkssIJPg==
X-Received: by 2002:a05:693c:8084:b0:36f:4981:da16 with SMTP id 5a478bee46e88-3857073f5ebmr26975009eec.25.1795916878537;
        Sat, 28 Nov 2026 17:47:58 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:58 -0800 (PST)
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
Subject: [PATCH linux-next 07/33] clk: mediatek: mt8167: Keep muxes descriptors alive
Date: Sun, 29 Nov 2026 10:47:19 +0900
Message-ID: <20261129014745.3375923-8-akkun11.open@gmail.com>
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

The MT8167 topckgen clock provider uses the common probe/remove
helpers. Its remove path calls mtk_clk_unregister_composites(),
which walks the original descriptor array to unregister the muxes.

Drop the __initdata annotation from top_muxes[] so the descriptors
remain available until the clock provider is removed.

Fixes: beb47f194207 ("clk: mediatek: mt8167: Convert to mtk_clk_simple_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8167.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt8167.c b/drivers/clk/mediatek/clk-mt8167.c
index c88c41aa7fdf..d05523294251 100644
--- a/drivers/clk/mediatek/clk-mt8167.c
+++ b/drivers/clk/mediatek/clk-mt8167.c
@@ -519,7 +519,7 @@ static const char * const nfiecc_parents[] = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
-- 
2.56.0

