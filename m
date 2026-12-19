Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695824;
	b=5Yd4XP38UxvgvAtF3T+P0ngYDB7noIS3NzTRsiAF/+YnpsNcgxX7nmEBHGdZr+7zB+6u
	 Td9QI2AN70aVFDAateQAVIobu6V3XIgRnTJL2GuVM3H6rhrsT1iDyWsvSOoL6uM0J0g8r
	 ClXOo5tmhONFUSw1ABYqDAJvJAwNFkF52q9m56osyhvYtui4dSAvSfY/bOJa4Gkc5AApg
	 JqcZ+2OY62/bjt1Y/4BzDofZLLJdElINLB+VKYZjf4rw9cJQ7egnaiBHzk8OI21iH/k6n
	 3Ay8UoYG87+HUBtf6tpr3xsWDs//QepkgmN7GjKQ6EAU4WIJIjYHJXl3URi74yFm6Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KBmumbOwTcMQ2R+JssvlCHA9cLWxzOW/lOvMXlpN0tk=;
	b=gSrpi3nRmspFKAGGBxdiS+MOBSFrlqj7OvuYwc8V4mg/VP3uZOUcWGr0dL2FkkRiDTv4
	 pPY8QpJoYZkNY+9RNdet/fpu/hWzgEs4dj0J3Qc1G19hP1Mx7FgLav71SiuJaI5G9dN/z
	 4VbymeU9ou1TzY/8nUuhED2d+qJGXdIQRxOexUoM6lvjJH4N9rA6fxpWJL/+GIOP7h4yi
	 Gkd6DEqz0YQTJkJfwdliddQ4UsdI6DHc908OaOklwnZrqMr+YXxCztJTYQAMhcQxdvAkm
	 3p8sEkpxWO7dn+LApUEMnhupXVp5+FsDqNPTGZkSytgqiWXdKsbEJGUslGRxU4b7g9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9zymMe8;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F234606A69C
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F234606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9zymMe8
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so22012365e9.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695823; x=1798300623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBmumbOwTcMQ2R+JssvlCHA9cLWxzOW/lOvMXlpN0tk=;
        b=q9zymMe8i85sipkP1wbXwptC4SkqYaTpY3JDqKq8M84pS7qudWy6VS60ymUGeLqq4o
         gs6ED7jLU5XRqCkb1HLVdRjLOz/43lxApkvLkzkYD6xfcIhbA7D15J+7x6dK1GlfT2IM
         Gem9VzcdtOuZNCCJeko0leOiFg6m1S9Q7EGd6D4Lt48iyzbar/yt6WYfQyyKF+oZ/cwC
         13Wy013cqO5tTVQ/xWKD7aiTreOqbkWwUvARpO+bevzCLUKAI6PAiiY8xYsZz3oVTVYv
         FJ2SJ34cyCmXJ/p5nVihNFffhmyOUJM7Mqv+82aPk5tCycZa+/RCQ2ac6WC3ylY+aDCi
         ED8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695823; x=1798300623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KBmumbOwTcMQ2R+JssvlCHA9cLWxzOW/lOvMXlpN0tk=;
        b=WIuOaz5TWya4bSvKYxn0LBqsBLEJD376r9jlDz6B6lquCxoYY1IE4QB04HWwiLCwvV
         LXHhFbCajiXDm7gyowKdccRBbyalAXqivIykUtn7e7779m/gVlqiNvTuBIZh9qogHk9n
         DRLz4b7iw6l2ETXsFVWw1uTnyvR9AISweWyHCjT5u6y+0OCo4bw6luGwFqIgjCJnl/OG
         xFOghi6kVQIZuUC5eRq9RuzxJGtCyXnfYcA3Jo2MKtMFTg9HRrqXcrPPLvBloZZyIvmZ
         Y1+tJWC/2pCPXW/R7fdcp/kw4dB0r/tmkzOkBEi/ClYpzrKtyLaStxIO+5XKfWKbS3e2
         0kKA==
X-Forwarded-Encrypted: i=1; AL+hErEl3OS+ukOoXw2UIqfIwq6NdJ3Kn0se78cMv9eXhrsSr8fo0rEYZUQ1k8K5/QDcHMS2n9LhyCdTIIgW@vger.kernel.org
X-Gm-Message-State: AB4q+uGY4ZxiL6ltPbPb++0UWWyjulelsL9wyMROY1jXA4hefWA8qr4f
	DixA9zHEdYc+zAg1rTlpORk+zGhZah4DIAH3gaGBvpLwegOcLPQgPiYN
X-Gm-Gg: AZFdTZepUxze0nHWXkxiEZEFqSki/I29HkRxPaqP97c5Gglz9TJhbLsfY+kq54VpkrI
	dsc3JM55MmWCsZRaqEOK5mGlBmDoJaw/KiPzZZyPxD7V15eObB70bhijW5SBWoL4y1EMPPReFP7
	7NHTWN/9PdPQzCRHIoS/5/YdXZYmWMehbJMRuCVs/Sg1YvDSjyQxXeD/RVlsUGg6jSHoF0Cp26J
	sig5y8Ye2QMlq+SmNYUazmJ9m1G4iaqRZYs6UShjUU7yafA4He399CxGnJ8PxZ90ZB1oLCV9Ewt
	trjY/vmWMSNoZrRtvbTC95CBd9jSh556K1lQldLWmJurQ087AUrMle9mTEBYWzUGvHpbRBZ9k41
	6DHBc2fV0vzJcTC6FAUuuI8si1H5hsWSFgiSH5wsgV9RY173jQgZGjjbWrqmMn4ErrVuU1xsJGu
	EQ4RsDjzr+LOUAl3VBQi8VboMV0lMu0saLJzeKBIvIQ8vbgDD2T2mqhBZPc09kCq44bOrYNwHZy
	4gBjCwcpjR3fXr4YI1W4hIierEORHVOpr3zEKz5PYYip1cORZUuEkbr5pMoahmMZczUaqeKlQ3r
	Mh1iErHuEoKWNPzAsKyIdObrRCury14KbA90ePMVhi3PTrYV3s1Kh3kPM+Tm+65MqaA=
X-Received: by 2002:a05:600c:46ce:b0:4bd:b317:22e4 with SMTP id 5b1f17b1804b1-4bdb31724e0mr32321875e9.4.1797695822746;
        Sat, 19 Dec 2026 07:57:02 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:02 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 4/4] riscv: dts: starfive: jh7110: Add the RTC node
Date: Sat, 19 Dec 2026 15:56:54 +0000
Message-ID: <20261219155654.97927-5-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219155654.97927-1-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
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

Tested on a VisionFive 2 v1.3B.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
Reviewed-by: Hal Feng <hal.feng@starfivetech.com>
Tested-by: Kevin Hilman <khilman@baylibre.com> # VisionFive 2 v1.2A
---
 arch/riscv/boot/dts/starfive/jh7110.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/riscv/boot/dts/starfive/jh7110.dtsi b/arch/riscv/boot/dts/starfive/jh7110.dtsi
index 82ea63f715..817898eabf 100644
--- a/arch/riscv/boot/dts/starfive/jh7110.dtsi
+++ b/arch/riscv/boot/dts/starfive/jh7110.dtsi
@@ -1206,6 +1206,20 @@ pwrc: power-controller@17030000 {
 			#power-domain-cells = <1>;
 		};
 
+		soc_rtc: rtc@17040000 {
+			compatible = "starfive,jh7110-rtc";
+			reg = <0x0 0x17040000 0x0 0x10000>;
+			interrupts = <10>, <11>, <12>;
+			interrupt-names = "ms-pulse", "sec-pulse", "rtc";
+			clocks = <&aoncrg JH7110_AONCLK_RTC_APB>,
+				 <&aoncrg JH7110_AONCLK_RTC_CAL>,
+				 <&aoncrg JH7110_AONCLK_RTC_32K>;
+			clock-names = "apb", "cal", "32k";
+			resets = <&aoncrg JH7110_AONRST_RTC_32K>,
+				 <&aoncrg JH7110_AONRST_RTC_APB>,
+				 <&aoncrg JH7110_AONRST_RTC_CAL>;
+		};
+
 		csi2rx: csi@19800000 {
 			compatible = "starfive,jh7110-csi2rx", "cdns,csi2rx";
 			reg = <0x0 0x19800000 0x0 0x10000>;
-- 
2.43.0

