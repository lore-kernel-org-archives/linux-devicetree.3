Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096714;
	b=w6R83QjaVbbi0d67Z7qIyuzpJtINZrY0qDlgh2TARvtfLHi780FMqGR5t45f+DjNuns0
	 YpOBKIefBU8fns/0SjCe7ezyNcmZdApkCTmyZXHCi062wMEB62KVKu2XVheyYXaVL0RhZ
	 NSWwhNGGrb7v1YQh1qYk32Vtsa9sLYyh1iwiqt5XOZptOjlTVWngmLS/Q4mHFuZmVDo74
	 KPZM323w1vItLzuHC9IuCi/t7Xq2p3zOfNCn+KRZ5BsC/HXWh/Aq463txwNuoWmLsCy5V
	 wg9IalaAuKqehNuAc5V0O23ZoaFnwPxSmmYNP5nluW01BFIOhi5UBFXZRNe59rBJMKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6gCrABJtYQJCuDHT9GJbljjJYdQs1bEw+qyJ3h1KHck=;
	b=RHuQ35DSWDDmCrmZTn12LSQUZT0bGqpmy+CMkcDOnzUVAEG+XphiYi7UuUQZHkethENk
	 A7shLlVEWjNuM6iBr2Yr+Nmhqv9KERdEv7e8s+QZaoj8Sk+NhKvvL0gYdQOYdLGNvHI/3
	 C9H2PSbCqzZtQTrxZywyeZCtSVPIhe3BJpoCX0BrnNJuRo10ZNOgPzsL12YY7gefMK6Wt
	 8gWEJ7YMe8dx5ZpGZa7kspgDjC4jLi7p5VPE9mDv3mHbuShS+jfG6kExQs7IlzFWyisu0
	 Nqvu8q4T93ZkMcOyryPOtvZExH9FWFC7L5TIMmfl2U5Hbb0jGAzjekuvdZmLkw764bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=M0+bYL8o;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA71606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=M0+bYL8o
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso127276f8f.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798096712; x=1798701512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6gCrABJtYQJCuDHT9GJbljjJYdQs1bEw+qyJ3h1KHck=;
        b=M0+bYL8oMxn0fv2FnXe36g8k/6cAERRuEvHhsqx7EcjSwXBqLB8MgTZ9uPlNudm/+Z
         kzvR2DkRAUTWqu4ISDyXprJtxlcrz+5H3QJR3vqchzTKLNaaj5fMtYkKghWYTtoVxers
         HNHyN+7ukJIEgAZW76p/xF6GLTcQWCviDwiBKbWkW50LBVq+iNesz6quooIAF7mdkEc+
         fkcna2RMpOaqHfWOUk2l6lGfPnVwHvQJJcoFam3Z8XBe0kQOxToeBTb2QILb+clwu75Q
         hMeGIE4qCsQ3vo4ayt8OWPaBA2Qr4B6EulGfMuGKOXHxhV4yTKnYwLcFTV1ZOFQBo0BH
         q3mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798096712; x=1798701512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gCrABJtYQJCuDHT9GJbljjJYdQs1bEw+qyJ3h1KHck=;
        b=W12mMS2mcezcYeJQNNBvdiYjvsZQKH79fsqDqHRn3xgsNTMAw1Lsv9HW/YnEV0wfcZ
         PR00J3oQcmnZEOqLCgO1EVAzURloX/jFQUfQIMFd23eXE/Wq/P8Sm/phd/MrotFDDK14
         kKV9okQi5MRZ4qXwVbgt02blF49vtvPxWKm9vxk8KUfaF9HRU1hxkIddTvWB/vtrbj6b
         QmD6VagiNvTna2mM/r3y1BqrE85sqrxz0WEuQq4noP2hTqfI8RNjRsX4AuRHnLt6IIua
         U3j5qkSJeNqMagzWUqsh9fUtuSAX/BwNRAO03bAGMDieB0b9qnSk36kc3Oih8R/9eF+7
         cJbQ==
X-Forwarded-Encrypted: i=1; AL+hErF/oBoKgmnFba5nZ/2nWrzEZXcWVNHhvYJN4raeHPK7pd5949Cwn7R9vN7OmnIYXVEd9mpcVr33iX+G@vger.kernel.org
X-Gm-Message-State: AB4q+uFGcfNKRFnRW0535pawkqGfvu9/YsHu7/iABzlpoktXJvfGQfvY
	FQ9KEHLV6DLA8zaxL8DwM9x/pnt+eTKhzeGwzeuPLSyIfcwV8G+v2YWFB68WgoiJijzC8YMZkFl
	qfAfI
X-Gm-Gg: AZFdTZd1ACAGGJH9Mutp5v6jbdJ9KyK0k3vUbMS3AG9CIvsj8+1GnJNrrCYlxTx9Jh5
	+1m5bcCIfqvDrMxHkUbceBNUQRfjOwrFRBRsKzFEguoE/K0UXzPoZiHY2fqU0r/mCLhETua5w03
	DOKSXgtkwc8hd4lcSSCtqMmdUAuJXM467QbYGapNVUEkBBGDXUlUapWWKK4RDwyhpLKvmEwEwNZ
	3s6i8yn6U7ItyqKpFQL9tBN2is6MQceWtN71zpzzsF+Oy+1SV1Ph4N3Xhsfhv6srqN4xTjv45Ae
	k0XH9wNMmiI+pHGrn8ewAf0ZTEavKOs4qcb78YNFLrFuUJpp+dFy379C9JrEG1CuDYCOB5hXSjq
	krCHRpU+2Y0fbBGo7IQuVU20VAdZ5+6Yo67TYa603uRMJ3GNblj3ITqgeIFZZBPhyWNYnq0W6+Q
	Hs9zEX1mYZ+Rp5Mq5fuWabtjgDZsuK0dKy8yMP9sdy+GuX2gVoQlNlkf0r3b+RjCMlKZtZFT6ji
	OUeW9qWo8TAo3Td0b6qL2jbyXNa3nZrgxhT9evjgvDXP0AqHKQ3Os4uen1uJL7cy3BoZWoGp08W
	erVqFNtObQcM7T0izYzHac2hcFpSLVQ0hthcAO0JOJsWDIn2xYgU+KmJCY2TtUpsd6AwrS5pfqN
	CxpINSVOgetjy+XPUiIHKmorO
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr145250895e9.24.1798096712504;
        Wed, 23 Dec 2026 23:18:32 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:d26e:b19:d05f:d8de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm302108925e9.3.2026.12.23.23.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:18:32 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	biju.das.jz@bp.renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH] arm64: dts: renesas: rzg3{l,s}-smarc: Drop clocks property from codec DAI
Date: Thu, 24 Dec 2026 09:18:24 +0200
Message-ID: <20261224071824.468359-1-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

The RZ/G3{L,S} SMARC boards use a DA7212 audio codec. Its driver manages
its own master clock (MCLK): in da7213_set_component_sysclk() it rounds the
requested rate, and on power up (through da7213_set_auto_pll()) it selects
the PLL clock mode accordingly (table 33, "PLL clock modes", of the DA7212
datasheet).

According to table 33, each PLL clock mode has different requirements
regarding the MCLK rate.

When the clocks property is also present in the simple-audio-card codec DAI
node, the sound card also sets the DA7212 MCLK rate. But it does this by
calling clk_set_rate() directly, without taking into account the PLL clock
mode that the DA7212 will select later.

Drop the clocks property from the codec DAI node and let the codec driver
manage its MCLK.

Fixes: 24bfc042ba3d ("arm64: dts: renesas: rzg3s-smarc: Add sound card")
Fixes: 0d4ed954061e ("arm64: dts: renesas: r9a08g046l48-smarc: Enable audio")
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts | 1 -
 arch/arm64/boot/dts/renesas/rzg3s-smarc.dtsi       | 1 -
 2 files changed, 2 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
index 21fd0b3a47b1..3e81ffba20df 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
@@ -80,7 +80,6 @@ cpu_dai: cpu {
 
 			codec_dai: codec {
 				sound-dai = <&da7212>;
-				clocks = <&versa3 1>;
 			};
 		};
 	};
diff --git a/arch/arm64/boot/dts/renesas/rzg3s-smarc.dtsi b/arch/arm64/boot/dts/renesas/rzg3s-smarc.dtsi
index 272b6c3e6f22..ac8145168159 100644
--- a/arch/arm64/boot/dts/renesas/rzg3s-smarc.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg3s-smarc.dtsi
@@ -81,7 +81,6 @@ cpu_dai: simple-audio-card,cpu {
 
 		codec_dai: simple-audio-card,codec {
 			sound-dai = <&da7212>;
-			clocks = <&versa3 1>;
 		};
 	};
 
-- 
2.43.0

