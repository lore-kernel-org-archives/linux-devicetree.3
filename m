Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501702;
	b=5epqSCS6HkAvFR+URNZ08wx1oSwBgED9G2qCpgFYE5N6rUC0t7bojHSmXTuodR3IoyLw
	 KCnumev6spiR8RgRxf5dKptLHIZG4STHlzkC2sHh/Y9nZd+u2ETrkII23CdCA9nKSRcsm
	 iWlNHu1CH6Z/diHh3HVWIaBELi2EWVPHiFuFUTjhkouN6dny8ILajskX1Lt7ehCNtId8V
	 3j63y0+focT/Q2Fzhde3wMafG++nvi5whbePzqDirtcgruluoatDtSq94sGQUU9AydrwU
	 kBue5wyUD/6KTnmLFiQQSSNZBRRmVfMtG0Qjayapjg5sdZ/3wUPtockOCKLK7v5Od3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
	b=BzkrOFWAzBiYstWe8qbTk3qpMpOIYn7ZSRRq5tIbcCRC44nwnM4xSUO9YgmlXlGNfRRM
	 KT2FqQ9ZTvRh86GDUWYnmgfvtpLlCcqA45tptQaa8ESkK7DvfJRgyrG9wMItCivYpVcgh
	 561+7zZLYzGW6piCSSTU4O45tjUEOQu3A5sfkrdTIxLYTg8Qea9CRnGtOJ3UAkJfYTYvc
	 OsP04Jqiub/dXcd3EMeXYDOAXNJNNNzdDpoLg+HKPG5pLAQNXyOASxYG/P/C5SGTdA/w4
	 FKcpzNcfuFz1m2p0RKqf1r5Uhi5QA9Fu6ZmWT/kk6YgTSOdSwLWJUdQnKJZ5C//U+Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K677VASo;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AB5606A68B
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12AB5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K677VASo
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5037805e9.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501700; x=1798106500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
        b=K677VASoKWhscQFKV5P4nXPovnACm6YIwZJblzIceW3XJMggsSIR8F5E6qRSAKuuaK
         OnC35Y+p5k4Rh5r/XHqHWn2GdLemeDkPa64xwDX77wsMspiHyrh58epijQKbXjwK+Ynq
         Rl5NBaLF7T+rzxgsjAt+JhPBtPDNREyXwSZEPmzICq2GyaaCbXa/JF58VS4qRI4g8pjB
         +cQuWMHcJq47e04XKFCabeE2A24nhqA3xOnReIv/zBeYUElUzp35k7jRysEhqCFxep6D
         pte0mzA0i6ZcWCyMTYE+5SmVM3d0zaea7oKXo6nvrwPAT3U6+9YVEcQ7Ds5PWWNgXDhn
         RQjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501700; x=1798106500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
        b=B8hShog1+3hcTkZyVPRA7BMaYT2Q5Fi8JPJqiAUL23mP4z/xgIA63sqy0/WIPg7FT9
         loro4uZM54o829jWZ901wMf0+4LICmUvMCjjhgnKmxj8gDq6zkiMCevLbaRws7JcMBy0
         siJKDCYBbxGtzMq7rTDszW6mjXG1xJZigybmUS0I9f8PiLqbn0wUfViUnY35hx8S3mqX
         FkFGlFIdAfGGkrzBcWxaZXyEMM12HClyN6qrAs3ExNPys7dWJG7Kx+ZK6c8xDkBRsufv
         I1DQjcAZpnVdFkLzVq/QPyHbREjEzZu/w50CPZ77+C1+w56XQyLs3uo7gdeQh6UTNK/M
         UbfA==
X-Forwarded-Encrypted: i=1; AL+hErFjKfL+zbVhBt35sbeN13s6k+lW0StS7jj3Qo2Z5CxEwW7rD2qBaZse8ZuNsG2zmSuvXKhDm6mMMU1Z@vger.kernel.org
X-Gm-Message-State: AB4q+uFI/6gDNh5WZ5aD8sRk5Vyi0mHPAHFRcpR+7Qwxdal9PoYlLqgi
	9We4L0863RorPhlUF5jdWkqjw4Mh9b6pE2HxBZFXAn0bb3kGU3ZSXezT
X-Gm-Gg: AZFdTZdH4akLAb+sPS/KvGbC4YtOV4xD+YC8pTM/qvn3B4l1CCLhqi2w/xTxp2OJ0pb
	ex54KXvOCw1JL9hXp0c7uq6JrHvZf2oYPObwoBGY5Ui92MaYVw0OmRMCnDPSg4CsLBa6tNwnSdb
	dpG/tNyKb3KakJ01JYKbjiZFxaeLT7uvvhr9x71c+LgNQqV5VO+EXHMYjl+9yP4QmCal+DhGSsd
	yzps+ec04dcEMqcodoqAPO7cTBeX+hX+HvK98/TLqFRl4SWjdHh9hcjbbdbSyQ1NdJYH3rQVBHM
	jSY0oTQ4acwaAftRNNANhDhNBBLxtftx/FYgAD65cgaJ+MGHpddRY/MBYR1jNSjyolFl5wrv7xR
	80K6+TSmnezml4dSZx2Xje+SjtOYwfTSfCoo0rLka+6ujPMUD14DajkYM6Ip/NlFLJRbv+xFQ5o
	chmQfrHzgFi+1LMq8+R13cIujQxdvJ7SEsHQ2GfBekBKJsNmoRjU4qzhYLMGMdaiPqZRd3bjdOH
	szONL257/CTpl+anQjpveKa+lMdnC+aYq1Ct7/WRra+vV/dvAPJhtuWvrcazOUJR6mC2HpHaD2S
	M/H1NA1pTuYceIDkF/vtSI+h0GvoRo4HbR8cu9+t41WWBG3cNk1uysAwHahmZzZ09y/+INRG
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr23181715e9.6.1797501700418;
        Thu, 17 Dec 2026 02:01:40 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 11:01:30 +0100
Message-ID: <20261217100130.2445917-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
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

Add the "allwinner,sun20i-d1-uart" compatible to the six UARTs, with
"snps,dw-apb-uart" as the fallback. 8250_dw then reads the FIFO depth
of each UART from its FIFO Clock Control register: 64 bytes on UART0,
256 bytes on the others.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
index 13b1e57166040..ab023fd1b26f8 100644
--- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
+++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
@@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
 		};
 
 		uart0: serial@2500000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -334,7 +334,7 @@ uart0: serial@2500000 {
 		};
 
 		uart1: serial@2500400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -347,7 +347,7 @@ uart1: serial@2500400 {
 		};
 
 		uart2: serial@2500800 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500800 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -360,7 +360,7 @@ uart2: serial@2500800 {
 		};
 
 		uart3: serial@2500c00 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500c00 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -373,7 +373,7 @@ uart3: serial@2500c00 {
 		};
 
 		uart4: serial@2501000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -386,7 +386,7 @@ uart4: serial@2501000 {
 		};
 
 		uart5: serial@2501400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
-- 
2.53.0

