Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700220;
	b=duT4H+LF2bnvZZ9kFHH05UJ+gkM+taAY31kYRWdyOuhC/mcsTrCeG3vM1b6t07bQ+uNB
	 jkFTLvHSGIGAab6rpiAVinOAmHwkr4op2tN1vuIPh69QjKz5Ue0FifaNdpQCm7we+Fs56
	 LIaZQzhrcK24IdzK0LXv7zcPM9e9znY/kARsLHpBBXOAl2no+iG3iFVpnP3KJjoJdB3iq
	 HIEAZ9dapR/w9bT7EwfYT0L4vtAX6O1izzwJEHCnDQKLGia2RR8QD/KLCJaUcCMrRy82D
	 XY2pwXkz10y4nJs24/NceZ5uZuH/891MKzCbK8B7Tuq7MaDaRi/WLTd+aPhS7ihbBgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
	b=WnnC1sxXrxKp3UqW2vVCVj+GHxyrf0Zmfm6hRa6shMledX0HQyg/1uSGbpTpV2YxLWGd
	 sa2YA8hcj5AsoYJnWqb6WuHGhmMy28quu0LPSmLdbTStj+XyeXiPg7pMZAjabCIvFUtSk
	 5CzTSO1sRlrf6Zn0ooiBvuka5dgnH0fkfDoaQ1jWxYqhaI6yqAUSgR/7llX+xV1mG1wWO
	 1kORIwXZIl0SZuJkaH2CjwrSONiocA1FFk/OXwkn68xD8nYN9QP+ovgetixpolKeOJJFC
	 zvMz8I3U6DUtx+CVm0phi0Qg3j4r+/p0JACAqWLg7dQ8HP18OclNUQVrRcz9Gt4X/ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+Pmh9VQ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB12606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 17:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB12606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+Pmh9VQ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso877533f8f.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700219; x=1798305019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
        b=n+Pmh9VQ8d26Ts2nubyxcBa52BmLpcwXAERhUvzVnmncMHr/3vay+PKePI8Tjn58BH
         98eoz6OTQgQFVUnGLOVuQPGAKoM2m0Pd2l353GTYZqY/LyMUYCq7yYUxkPJNZaOX/XzV
         zpR4PWLyjUNLiOdRh9AuU+MKzGGtrJLghSlkX/ZDOTZoCuFkhME/r6GJUB3V4J4K83rh
         ZODBFJESxGWj7YHk/NvCOkzuvJ98fFI3fs1TCt2NZ9St/QKbKA/qoaGf8jE8s/+St+ti
         vrEfBbOA/R0XWeSxfpWseYvgpnYnnbydoR6Ig31iCLJiDOUzIuAZ3Wzsh55hZJQl0OKe
         tE9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700219; x=1798305019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
        b=HSvm3O/jx1OzWj+XuO/jfeqtJe1TlzSL01qrWmLWhQFJ2xMIXTCTcOCi7B3pWju2++
         gsShK0Y2dMtSHXUDdp8pANjjsBMRnRV47vKAMdRhEuaJywA0OdhxHigY0vGyv6/K1IY2
         AuD+97Eoc5sCp8Lqlf1YrDUlVWl79mjeXIKQcQz/PrYCVakniykwb9Gny03lns5aLLaq
         zPb35IaHOvMQO8in5BI8y2i6t9IfaN09l3l/ntfZk9b3AOeXMaTxgBDLyUOArj6P0572
         5+scKyyyfIYUxYm7rpWkPzLSwh70GnsvMMxIBtfbYE+wgS/kofR2YBMyqI8JfklOXh4J
         +HKg==
X-Forwarded-Encrypted: i=1; AL+hErHXiOfjjzKmiUdxbGIsXaIwT91M4eVBoBNIM0uhWvUpg4fT91k9t6EVS2OOEElBvgV/lj/ao/q7Lxn6@vger.kernel.org
X-Gm-Message-State: AB4q+uHERCWBSYZ7GNmABoXUvbq/RT6+WOrVFhK855vDvKVeiG6o0I1M
	4kiR/5PIJRqxhNVp5WSVwHrL6pyi63hbTWyhp/G1gymeX1fYNheXktHi
X-Gm-Gg: AZFdTZcKSeoHZJSuGuoI4QIryGKFZhMY0aSnz78jg9K7VJ4CRobt4rxXG8ExYcbn5jM
	3xTiEXwIgG8k0N4wDPTFbVsbj9GFNfQ7NEN6ibKMCqq3lTkTeNUEXoxVjDkmySWJTX0ta9v/4SF
	eBze4FeEtDRiudYninCDY33G+ifpUZN+v5TO0cb5cKzF6YZJ4ubv9GFlFIxDSteXsvXV5fTPzR6
	gFX9qSFkp8cFUjIzGfO7nk3/N+UEX97EPA4bfEDumrmzYGc+NdhSNvYziydNrEIAnLJVXnHD/Wf
	xSNqXhbda36pr2449WC02qJLjXGu5t+Nr4AD02XFu+KcFkeMolr15DHuPxB3P30zozdtqQFqXoE
	PoSBM8+OgqXGrZJ1k68TNsvukqTNtcns4njOD6JHA4ETQCDnQSWtWfHfOWkrOxj6hGBMlcerdXY
	ZBLb7qXWet5iBN9LlM9h5HpNtU9yaOfU2YR9NL6bb0QBg/f0wAhJ4O49Mk9LxumNF8GhmutDq50
	1N3uxbs54iBlMxD640kBlwekHHuvXv6izLtK2s6xEwB8R6yg3mAa3WgyVQgHgQCqhwfnE0WLvKX
	xzn16n64UEcgdzByLb82o/9QYNj7DCMebFg9AnOm1JE8itEGeFDK1iM3na1lxrwTXyuJwt4BUvy
	lvsysGR0Em2U+z/RzSA==
X-Received: by 2002:a05:6000:604:b0:4ec:a2b6:1211 with SMTP id ffacd0b85a97d-4eee32f1c1bmr3782166f8f.18.1797700218817;
        Sat, 19 Dec 2026 09:10:18 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:18 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/2] ARM: allwinner: t113s: Add CPU frequency scaling
Date: Sat, 19 Dec 2026 18:10:13 +0100
Message-ID: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The T113-S3 dtsi has CPU cooling maps but no OPP table, so cpufreq
does not run. This series adds the OPP table.

The first patch is new in v2. The D1 CCU driver has no notifiers for
the Cortex-A7 cpux clock: cpufreq would change PLL_CPUX while the
CPUs run from it. The patch moves cpux to PLL_PERI(1X) during the
change and waits for the PLL to lock again, as the T113 user manual
asks. The OPP table must not be applied without it.

Changes in v2:
- New patch "clk: sunxi-ng: d1: reparent CPUX during PLL changes".
  The Sashiko review of v1 found the missing notifiers.
- "ARM: dts: allwinner: t113s: Add CPU OPP table" is unchanged.

Both patches were tested together on a T113-S3 board at a fixed
0.9 V: 1 hour with the maximum frequency changed at random every
5 to 55 ms between the five OPPs (30020 changes), with md5sum and
gzip checksum loops on both cores. No errors.

Link to v1: https://lore.kernel.org/all/20261218194924.2943690-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  clk: sunxi-ng: d1: reparent CPUX during PLL changes
  ARM: dts: allwinner: t113s: Add CPU OPP table

 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c         | 23 +++++++++++-
 2 files changed, 59 insertions(+), 1 deletion(-)


base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0

