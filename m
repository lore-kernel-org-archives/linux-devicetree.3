Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916927;
	b=vG31iyQIFCywX5xd+MZWELbbHtf3hAiwdBbD7ZHw8CeiIq9X9gK2EifQGBArUOGiP4Xo
	 gwRclNQga1C8D/FBbqXA+XTkTLDLzO/M/ceILZ+ovtikUuwkhlSOT1gi7DFAV3ifYAt8K
	 Td5oGkidqsRtWXeGh2OiOTeMPJyoFmdEUAB5Qpiue45D7IR87qHxYm2tuZRoUVo776tlw
	 8S7z3euUKrTUZ4FvUyqGP0iFLsXEiwm8wB73p++NY0fqrCvkcc8ScOO8y0pPXlWUsNSga
	 i/aCy5zP1TZ3pX3tvD3rvrSVPKwV7A/BQicHUVVNOZAz153xmgtRnQ2ZwmvlryDeOlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/1whsI6bqQYG1r56GnK/W8+6juPf8VKKwKRD0SrozN8=;
	b=ng8G8weoWs8I66AjA9KYDGUxlMvS2G99VXOoSFxNwKghxoFgLozitg6vHbSWDKN3DRFd
	 2eW34gbwFPxplvuDr81NR5KQjXFvyHD2cH1m1soaYtwmeU63bb7i8PtuHTqNai/r8gMRo
	 K9boFheVV4cHaqlKL2jfjASisf/PAb4BFasHJxv5A0zw0+quJ7Luhbt7cSqeFBbWYBpNl
	 IanauuEt8SG16z2TVu/WPPpbjVpUFVrhk4UWWFgEeTaFAsSbLa85KO19SPPsf+4RgS66Y
	 hENI3i9gZkAuoglGRYlWRA3xbbva1nB5BR2MbenocXNNOOmjZpd/giIbmrTs2GhS5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wL8Je2hp;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7560F606A329
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7560F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wL8Je2hp
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so8728069eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916926; x=1796521726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/1whsI6bqQYG1r56GnK/W8+6juPf8VKKwKRD0SrozN8=;
        b=wL8Je2hpVT/+5nRxoKye0E3XEMx8ZILhScWR4z7TyAuWu29Z3/XAaV5SRsipqhLBXN
         UOn7/wegsAykKL+k9ILrkZSONkfu9N+PI3jTfRbzqHVbVXpUvgJTYqH3kZNDUJfWfYvP
         2V2P+kSvAJdGf1lmr2i7MVF0iw5bKKOWWXiuIHsUcbwRVzrlMAG0MSY24UKOP8vN88XE
         MLFbb6vqGxqBb/h2eWhOrI9DFnLprK/o/nSLDRJW/9Y4FGqbjly5ybQ0cEYALziBWCsT
         dlREA46eXU4X2PfavmWxsC0LCx6OdfcjzFdYCC96DT0jPF+Pl1wjNp2kB6qJMeTtfxDL
         S0RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916926; x=1796521726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/1whsI6bqQYG1r56GnK/W8+6juPf8VKKwKRD0SrozN8=;
        b=B/BfuAJ1PqgdJBOGrX4Y9zvFafQHeUVj6eZAIOfYH29+nAvL95voQcHZAYCOsNXoxc
         rZ39ILwqaZDpxXmjY6BRtMpmr8RhrqLrMsG7KAZKa9YhA2lulDogr4dY+Co1q87zHYqN
         qLQ7T08aZCdZlUqiefAqhuwFm0lrd6vT6DxF+RUXxr+VMsnwTlhfJFs46jaOrRHDaOH7
         8AesLdASMfByxJjv7oK5z+BXWG95k60bj1sR4AfMecAaSsxO1OhpiiluJu/fgNjAzu7V
         HHYA016W2TIwVN0DlUwwdsbhn98EghbXOAc1Mz9gfRZgwNyaLRhZBGqG4SO4Yj7kJaq2
         /xhw==
X-Forwarded-Encrypted: i=1; AL+hErH3HkZzQnW9ZGZpjLT2Sn0r3HQwD5ABTRuBxG6hSbxSPX0RGjt6NE+z1PCDHkswoA2ietTWkSi3VKHf@vger.kernel.org
X-Gm-Message-State: APuU4Z9RlugLKKqcspWVXocTW+4MmF8aFyBwj2DEObJ6oHRdNAhwIJt4
	qsmSb2l2Plh58P4ku7InkOco2T7ujWH8hBvXQ35dRgBT8upqwnnDIOC4
X-Gm-Gg: AZFdTZdKfmeBtsljhAzhPNU9nSZPk71Ivg9tHBCjo0HJbtp+X3x6AybmFwLnaWxRDgh
	OfXTO0TWeZBilTW3zli+/9Dac4DjzdqgBXG9q2SaNIl+mujuRgKgN7qgai3/aBxRyKZTPPhGgNe
	nNMui2rKYbPWiYplcq03V+XEbVvl8QXBex9t5cG+6XZ3NBBbQzcN2O3UYJ2K8dBl30DqHIyRKPu
	d5xaPrYUFne3H2FfhfDRdujqZo86+Wv9t4unv7YbN9G6KeQO5QzbgKzwkeyZIBUlAWRneFHRPn5
	NFMEfpDHNX2aVOl/AjwN8tRHTZynKg5ETDGcmDM0ilZeOq5X1I0Emx7hPhlmYYkF14xSW5q4435
	nJ6G5ebJi0cPYa+oJ0M+nFMOb/kLNM1u/oVS+LKWnxNbEZvsiVBtqAl0Oisrh1kVMCfGEFJhZkw
	YtKWGPEbdT6tIfOHkrZuKTvfYfwTQez7dn9Aor2mJd1XhX9pXdHCYC7JWvu9DQoT22I205Qf3r3
	xnJtbGGxryHixCD0Vx/29I7GvXyRXGsfWlNe7RY3j5YcT4WYbfoJ1W8342+tbptPlK0C3M2D6dI
	GXiuw5mMMURBBBmkKoS5hIb7WqTlrv6JETFFSblnEA==
X-Received: by 2002:a05:693c:8951:10b0:386:b4a1:d92a with SMTP id 5a478bee46e88-386b4a1daa3mr19167968eec.1.1795916925739;
        Sat, 28 Nov 2026 17:48:45 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:45 -0800 (PST)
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
Subject: [PATCH linux-next 24/33] dt-bindings: clock: mt8135: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:36 +0900
Message-ID: <20261129014745.3375923-25-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_TOP_NR_CLK
- CLK_APMIXED_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8135-clk.h | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/include/dt-bindings/clock/mt8135-clk.h b/include/dt-bindings/clock/mt8135-clk.h
index dad8365a4da3..0693bd0a56d0 100644
--- a/include/dt-bindings/clock/mt8135-clk.h
+++ b/include/dt-bindings/clock/mt8135-clk.h
@@ -101,7 +101,6 @@
 #define CLK_TOP_CCI_SEL			90
 #define CLK_TOP_APLL_SEL		91
 #define CLK_TOP_HDMIPLL_SEL		92
-#define CLK_TOP_NR_CLK			93
 
 /* APMIXED_SYS */
 
@@ -115,7 +114,6 @@
 #define CLK_APMIXED_LVDSPLL		8
 #define CLK_APMIXED_AUDPLL		9
 #define CLK_APMIXED_VDECPLL		10
-#define CLK_APMIXED_NR_CLK		11
 
 /* INFRA_SYS */
 
@@ -132,7 +130,6 @@
 #define CLK_INFRA_MFG_BUS		11
 #define CLK_INFRA_SMI			12
 #define CLK_INFRA_DBGCLK		13
-#define CLK_INFRA_NR_CLK		14
 
 /* PERI_SYS */
 
@@ -181,6 +178,5 @@
 #define CLK_PERI_UART1_SEL		43
 #define CLK_PERI_UART2_SEL		44
 #define CLK_PERI_UART3_SEL		45
-#define CLK_PERI_NR_CLK			46
 
 #endif /* _DT_BINDINGS_CLK_MT8135_H */
-- 
2.56.0

