Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204060;
	b=HHrC9HcnwIe5mL/1gVYVO9V3b8eFk3B0w+kdCZJ+RLHNrhQacALgiHibJj5NMF7cKRH0
	 bSH3n9xf82yEFjLyBCiJNSnzXI0AKM29mmwwyw13Bykhr/OMMmeScNaYJGmXNGYzG0xxb
	 z28gGBdtVOieISp333CE4C+7B871+ujNQXIx2VYNsaH1RaMcydLjbRg5ucqAKKDAOuG6S
	 rJOu4c1BZgDQyZn0h1q9JligSeI/C4X1je8sQ26/gNz1iEIzS7w/Uvlp3T5wVp/IE/NoL
	 hRLzZ+HiwOiYWB/NszhtCGUv59IxbL9Ph/wE2uivmp1tIcRt9GQiuGcdEJevJjyf81w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JekV0SfUx3WXE2uFoy3pjOt1pZVRbTjtKrzjKH7pfoo=;
	b=wIwi8WKRskWn2jY33prsgeMmb4InJRzJ8kn20fgc9RdlP7m7jbacKEDFplInL6Hm6Paq
	 5FObCsqtAAsgH8gdP7QQb9xViJCHL7Hr3vg0bGr6nDaP+1hAOFeeNGiVyJNRMMmURrJRp
	 ryIc40fCQfFblr+Ohuur+y1oMQ5JOadg/hgDLtmKhTFicS0kIA/tzA3pmy7GN2rV8f3kg
	 q193f25hZ8zYb0+xbkMIk903Y21NAm/vQ+Tbm1FfrjAuMi67FjIo57GsPaFgVNMzOOdkZ
	 0IkL8gtcpqKP1GRBFM132ZdpBpIbTA3ESG41zBKAK6Y3Hcaq2Ygs2qPtB/35wCqcryQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueTwZEzo;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1817F606A68A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1817F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueTwZEzo
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso122200745e9.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204057; x=1796808857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JekV0SfUx3WXE2uFoy3pjOt1pZVRbTjtKrzjKH7pfoo=;
        b=ueTwZEzo9e6auTPUB3VYCU8iY1/mRWMzbxefVTcSump/zd6tk4Kiszg+K43OKFdvIm
         o5XKrO3fLKsrNfeR3cC9x8bflFNT28RIT84EKiIFjE3efa/9UDlxOqXXiQXuTWRYmYGe
         n3avqwES8bnhpomvc7L3sYF5HzSjz12n2SsCazspq1snhDleGyKJSQWhGYe0qHgHkF8V
         rj5qbY6bg0sK6+TmKIzCqN9rpPafpr20L/oiZwBp6pYKpOIk2Q73UfATWLCa3yll2buM
         PP9ULkCO/6Hb048yip1i43d9w2Lp3wrBRKi8u1s4yteH+F9J9Ij9oXmjv+OVKSajbsQX
         qIjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204057; x=1796808857;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JekV0SfUx3WXE2uFoy3pjOt1pZVRbTjtKrzjKH7pfoo=;
        b=rgVjXEL5fHLb/SpSctQp3FREM1K6asYGryR+MpD+RYbNzOnCWO72yMYUCvNNFpzb7w
         l4uUNGIGR2/oqqWiWZzz/4quSzhnYMoXn1v50sJMmkfOLlRd7bwMLtApLhEHSuknWg01
         Wa/ZLzDeqEsDPC/pYxFJkyj6ujcdrFr8OVCAFhnZUgtWK5aPHb8GvEjWqeHmfOuD8UsB
         RsmbuaJy3QKe3A+c3Iaan6BsRe1LVPcs9y9Qwt+cCPl8Ul+NHu8n/Fnp9ELy24yEsrMm
         M22nUuraf4xayyhdJeSw3NGp9kCtpChxtFjW+3a0omrwFJB1tQBb99bWF3/ooc2Gzzse
         VvjQ==
X-Forwarded-Encrypted: i=1; AL+hErG5+HLRDruwua65XYC+0iCkADTwE1ARWwq+BO0VmHPjg5ray/5nt54R9DHufhpUSx92HV9rQA0AYr0r@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q3Ji1o3XrCffGpM0ALOGdpEscAh6DLe5bZM9asuZRGDxKSFK6
	YHLaKZyc9zNuFf6IfYyt6ACHJWdwpKORCwH70oNj2M8COaA/13XlbqJa
X-Gm-Gg: AZFdTZe1zuzXhIdAbQcULFfxKGs3BspuoG5l9nXeIFBpVmWEgoseoy9qh1zXbQBrcIZ
	rfVnba2dMhEou4vq/7DwUvf0DsPizOe6wXsS1x1Gg2DbkiwKHPHJN4Eq2APGwVe6fGBKttoeQvA
	ugXV+68gete76cmaIXlVdZBnZHIiir6on1OqJjOVYxIarUIPdBPkhH5vWdV6wOLtsX2w/QF3Y2b
	dpAB03unjCSeyDEmIGrGN7GwDLon6K2bZa00TKoBvBK0AQhtdhiZ88JIUyYaVP9lnMiXWdZpVfr
	ViisxPuFvPb9Q6G0foXeVN4Ewl2B2uEsEo0Ba/lL7kjk5niml3JkTs26STqeH2/k4xbyiLlse3H
	jgMrbH7c/QnCD97/vZB0kcHmRgTBMOCr/CC/i9JgeCvOTv9ws1WpaFw/z9mTDfM3L+UDMC4J7YY
	whs3YIyFQLjyZjdo9/thpuHtK9HTLC/YmH6V2GM7yp0NiI+cheDJ0XkLFa68S1hnRMmD6pu4YVD
	OPTsM7dPzzNELtZ981vSxqvnpcFLVvSBwdnANjkDTyJCX0lPKA5oTBHdYhsCsKXPJU79wGS1ltf
	o5cM1hH1OdUyFMGgK4szgxOU858OCKfX8CvZEAJAF5AVTjv8WMvoNd5BAiaHmBzslyZJvS9Ondh
	sxP5lh0iYlfhPuMihTSRWJu8DChe9GIszhPywr1JTe7ciIvr06jvHHdRbxOPDwFEitjNSLbCYZv
	M=
X-Received: by 2002:a05:600c:3b88:b0:4a1:e672:5721 with SMTP id 5b1f17b1804b1-4bb8880789dmr894563515e9.13.1796204057483;
        Wed, 02 Dec 2026 01:34:17 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:17 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 10/15] net: dsa: rzn1-a5psw: Make use dev_err_probe()
Date: Wed,  2 Dec 2026 09:33:51 +0000
Message-ID: <20261202093357.15693-11-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Replace dev_err() with dev_err_probe() when reporting failures from
devm_clk_get_enabled(). Clock retrieval may legitimately return
-EPROBE_DEFER, and the current use of dev_err() incorrectly reports
such cases as hard errors.

Suggested-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Clément Léger <clement.leger@linux.dev>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-15-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added reviewed-by tag
v4: https://lore.kernel.org/all/20261104182105.1102555-10-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-9-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-8-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 drivers/net/dsa/rzn1_a5psw.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index fef107c9627c..679242c1a8be 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -1238,15 +1238,15 @@ static int a5psw_probe(struct platform_device *pdev)
 
 	a5psw->hclk = devm_clk_get_enabled(dev, "hclk");
 	if (IS_ERR(a5psw->hclk)) {
-		dev_err(dev, "failed get hclk clock\n");
 		ret = PTR_ERR(a5psw->hclk);
+		dev_err_probe(dev, ret, "failed get hclk clock\n");
 		goto free_pcs;
 	}
 
 	a5psw->clk = devm_clk_get_enabled(dev, "clk");
 	if (IS_ERR(a5psw->clk)) {
-		dev_err(dev, "failed get clk_switch clock\n");
 		ret = PTR_ERR(a5psw->clk);
+		dev_err_probe(dev, ret, "failed get clk_switch clock\n");
 		goto free_pcs;
 	}
 
-- 
2.56.1

