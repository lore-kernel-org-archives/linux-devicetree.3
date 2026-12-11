Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975662;
	b=gt8aJXxfhXsHxOWx1+4TVcooBCMFRstQtTz865Z6HWkXFHadckWbQzp0Q9zIMlUwDf/X
	 6mxSty5BsfusHgeY9GDeYddy0Kiq84SVoHfqeoMYUFmTa0S2q7TrlYrJDLPZCVQmmU0g+
	 5NUJJfwZk7AziOxXE9COmNXiFmSVG66dB359armB4SC8eHxV6ftsftjGdZewE7wJNH9kz
	 CNzxPyVO+AgCh+30JuaXudUemMICxm28OHV8njg1hZp6WJP87Ek+whyrxisOi5PXpGDH3
	 LZIW9qSIJN42rxExCkhpwRdMXJTdHtO0Kxi0uwEs6R1ycMZUqybyKlpAtt2J6RIhgpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZvW3cqcyjubruVc0q+AvwBiFgwWZdhKEG4RzwQZKjnI=;
	b=t3smL9NP/eEAdcWIFwj5Rxsrh2VCoPtthx7uzktCew/3dkgomaWhIAO1BqIbSNDGIE2t
	 rrYkEo6UANQ8D0xwL1I/m//M3RXvtALlw/Z4XjeaIhTTGTYWmMWRlZD8qCsNmPEkwsPNV
	 4UdYyhKqY+oiDpUjbzPcgHGD6jHWpK2VyrwFwRTCX7rSc+jBH3lTNvOarbELY1UW7CZYk
	 KdTM9oBEvQeq6xiKigXR01IRk796wl3rdPBnFJL82oH6kkdMsp1g3viTggNcezHFGzXf0
	 W7h77mCdNn732ilO0LtSQHA+m26Ri5eDGnhcb9bgJoifyMTn2mYYOKcEuv3RMM1XgKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CXi4Id0i;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E4C606A32E
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E4C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CXi4Id0i
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so6182875e9.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 23:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975659; x=1797580459; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZvW3cqcyjubruVc0q+AvwBiFgwWZdhKEG4RzwQZKjnI=;
        b=CXi4Id0iD9xcxMwKHXyQRbPQjwt2NlnaMY9faaNa7CJcWplvtJhHS8L0NQFTiSxW2P
         UycO3uYIEZjjDNVTNmci0u3PehrBiHzbd3RvhgFQm8xG1fT/YRH8o7HYSwutgUceterH
         edfOgjI0zVxdRy0k1q7ZQG8QDMaA/R/kd4AYOudHEhhYoWVv/L/499ew0da84zYQJUcB
         Qkkr5Xy6ytkW8p+E1vTZarVYtiZHHM397vwIqR09fFYI48nx1hyDfKayp3bCx8fHFw4A
         WCmuHuBlmKY+2S8yyVY9eusjgyHjZktF4ZfgjATXmJreKVOjrYjJFdU1BfhqsSP8u19q
         gPjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975659; x=1797580459;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvW3cqcyjubruVc0q+AvwBiFgwWZdhKEG4RzwQZKjnI=;
        b=e4eN366T3ifuBt2ziEiwzm1Alq7VUmlyfgCzHSgnDxnB0qsNcad/guSbbANf+vJgsg
         vg8CxmfPBCoZcC4O64tVYuMPJTTLMyyzu4+I0zscZkmoPurvh1tkIQeIOFFmtmSvLZzk
         onwmJrVdA/tGlrkE2RvnFScnhKBjgk9IE8I/xkZDW6/+K9IuLTH6I9WvaxibFGkd63dd
         PUdL+YbWlqaBhYPCUFfW9y7VHjaYR5d0YW7glchx6NTypcQR4y88TaKd9sHyTbb0dXX/
         pmNY80g+PKfL2STtN6j7WumO25El0DliCHGl4CFa9hZWjZKxyeo14wugkemYB/d81y/t
         qXow==
X-Forwarded-Encrypted: i=1; AL+hErEaAQqkgYotJc1UO36p3oFxzhX7qtB6CXWUby05fB2mBIlmDBfVfB0TZqW68aCA6vdPP6erNad0cFF5@vger.kernel.org
X-Gm-Message-State: APuU4Z/URdApiCvG+BWrFCe1FR9dfHh3jAxmHKnEIfETjnkREtwNNwPb
	YW+LRoyIdiDVjeZc2lBQ5Ukb8nRdYDxjshf4BJHjWXPF/mkMkjRojE+Y0iw53kGnn9k=
X-Gm-Gg: AZFdTZeAPjjaAAQ/5mXUPPhcdDpbvCrO3+qkVa0ow7AUGBTkViwVEThVtbsL9JZ7otL
	Zdz2s/JkNZLsKhlHC6N9feyzFHnA1dt8xn+oT1EN2tt1T7ribJTRIaFFhWACTrzjKwhNva14LmR
	XLf6PALPRoGJH7ONKDLT2dfjp73TfjOmsClgEg2GKh6+QytZAo6fg+mSpdeCVqjwbGaKBjXwkHQ
	QeZG6lWT7HSalkHz0d4Q8rvh9omcGBBd7QmBOdWD1y9FjNHpqfYcpGMIABg3QsvgGqMAMuLMnuX
	EOGW+mxWFcXwcbybTX+dJz9L+KIepG1x434YSw8MpdLZ47xjRWIZg3YScX0RoHQJGzFpLQWOqRr
	Oc1cS74XbO0Sk/qcUPwjxvPCme7Kn4OhaNfSE1p8QoajhlPOhcdmjjWCWXAewxi0+DjHoLwMFu4
	e3srSY5QbILctN0P/z0xC7O3OapYb9h1yRNWWWFpS2TJ35e/czWmXy+gt27CeW0Fku/6KX2c/5I
	yoCSpSKWBo+1ogDff1dY0f7aLEdC6gg/H8/pDLOPpOYlRuUuSvub1RKLsaIo0FMI+u0z+KWupJA
	rzKA4kVoLr9fs9eBnHBWLfG/YEjzJF2F1OhrJDI+55GitAKUp/vIKp3cWqXTLiISXBP+U9gRn6t
	g3VShSYZuwfhvrVZrZtF40aZaOIrVUzY=
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr30387295e9.28.1796975659620;
        Thu, 10 Dec 2026 23:54:19 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:18 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:06 +0100
Subject: [PATCH v3 4/4] arm64: dts: amlogic: s7: use the real UART B pclk
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-upstream-s7-clk-dt-v3-4-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

uart_b lists the crystal for all three of its clocks because the S7
clock controllers were not described when it was added.

Point its pclk to CLKID_SYS_UART_B, so the UART holds its bus clock
gate instead of leaving it without a user.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index d692b77acd32..80ab60c0eca1 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
+#include <dt-bindings/clock/amlogic,s7-peripherals-clkc.h>
 #include <dt-bindings/clock/amlogic,s7-pll-clkc.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
 #include "amlogic-s7-scmi-clk.h"
@@ -217,7 +218,7 @@ uart_b: serial@7a000 {
 					     "amlogic,meson-s4-uart";
 				reg = <0x0 0x7a000 0x0 0x18>;
 				interrupts = <GIC_SPI 169 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&xtal>, <&xtal>, <&xtal>;
+				clocks = <&xtal>, <&clkc_periphs CLKID_SYS_UART_B>, <&xtal>;
 				clock-names = "xtal", "pclk", "baud";
 				status = "disabled";
 			};

-- 
2.56.1

