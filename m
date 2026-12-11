Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005564;
	b=kmi90P/GgVhbp7vjr7xlqRkbDPkzwS+0Cd6gMPssiJm7fvq9KjR6HjwUYnGGakPDKaXE
	 NgnivtlfxBcWAbZcRb+K0d/miSNE6sjABaAO0TbuiemQ8HU2NT1Gj22gGQRlggRlSBc18
	 doB6OZt/VTlEfZCHmfWTFYdmNUjUOZPvJJ+Agi6Y1y6tSerj0KMncuCMqkdQ3ZHejblL9
	 fetCK5boe3YxHm81EdfotAo7ubMAAI6jhAJpkCAD/EMn3WE7pz+b7MdCBQ9hzsJwOFnqq
	 MR10oH2fF7hkwpDPvkKd/y+ty2rWiFSRkh6GmJUHSRGDUCZZTgCs65vCTWoLkrLwBdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QREmowjWx/skeZQ0ROGFLN/TaDVL5uybXEVJgEeQ1pI=;
	b=lPZL41RDh9QXiLwuQ+PFDtPzWMT9/StUoRyQkBvE3zLuONKYJN8e/LW0g43vh6mJ75Aa
	 zz/NvXkSCNwmDgcZ5EiQgHmE8QCXo/YRoiiwIrYzIy0UJFiE52ck6MRUC1dHcB2jNzPaL
	 mepW97x2ikmQGj7O73lNrxrVSlbXJI4IaMCTqc3xicyZrUWPYfcgj8tjmmClzT8qhPyrz
	 2MCQzBzIV+MlQIA5f2xaQiZ3goKJRpn69u0z5c0AXJIT8XzKY9EaCcVKfK/+hgKf311BC
	 zhqyQrhf93Ifjf0FiMW6C87RonkUW2+Y/PYSIWDBHhHh+3twqGa4XJfoxloN7/6jd4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ayj+zjNx;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5CE606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA5CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ayj+zjNx
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc20334795so10294185e9.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797005562; x=1797610362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QREmowjWx/skeZQ0ROGFLN/TaDVL5uybXEVJgEeQ1pI=;
        b=ayj+zjNxA2s6jvUQsyrc+iKpDBIWxCfuRHiwuENGwBTxjP09eaGpBw40pqbEWwUgTt
         FaSZCMcBM9vgjOsuwguQTAtbi21nptNULaSAlioOo2haIq3WCpPvyzYTqDBbnq/nuV9o
         SNhidmIR6tma7eFakliCw3+BKvan10l2tAO4E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005562; x=1797610362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QREmowjWx/skeZQ0ROGFLN/TaDVL5uybXEVJgEeQ1pI=;
        b=Y0rMjK/z5KD2PH5VgomvqWISf4DLBuFCrBR3zaUNqnHgQUD17bR2U503RIM9CpnUu/
         AWSnicienxNpoLPKjIvz7DbokGUHzQay7Hq3p3u1LoD+60EbAos8R8SsSsF/ecjCgc5c
         nEM9Q167ChlczwiJESvNSaVsmJHiPJetPTGlY7sTGixPvCStBy2Ee2oQOdQWmCUo7Zlv
         UHb8a7rE+g/2vkACG+clI0vdaa08teRpo2dB9Zi0Z6pSqeKg0SJ1m7tmPdDUjuzNcY6M
         /GXGthFCGI/GIIaQfdP0szqwd0SYrlpJkPbVSOqNAOR71GLeqihMYxHlhOCtZOE/m6P1
         g0fw==
X-Forwarded-Encrypted: i=1; AL+hErGwVeuEPFA1S6YzL9ex2J2CTkOA/3IPQI26dGw96DSPJfi5SdgM9VBekBZi+pG1xLwNTU7bnZj70dgJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/obyTeMxJJsXVGWN9PstelvTJjwQqbWTy5rNtFvyMLxIfkQRcC
	mytDHEd3uVYci0Rc6R01KSz8g5m70m2SdctjbgXFkNsvtzH3S3bH4j+6/9pIIedzo6ZNRLj39a7
	PyM/s
X-Gm-Gg: AZFdTZfLUX+EsjdlsP63e8ChCHq/+EI1rXsD6zvqM7QYwIL41Qch9FXXXOOBlbmWnwo
	gaJGAhdjOfn9ym2PneVEcflIzEF/q9uLF746ao0yEng0N+boBQXYfF/cGSKddC8tosN9F4WwFVK
	tu5eMbWM9HruodQJXgWrJ7jVWNE7b1yOPj7rFSQVhHV+2FxsSrBNqoDfw9U5i7VARMnL8ch9OeC
	Mb1rU0XC46KWBjl0Gnuv0tkIXbXaaipp1lBJo7KTSfBtOD94BtC9ASdbdjAMqfTjMP+JAFM2xbw
	EGSFnyMDkL9Oy5rAnnZAJe0Htnccfjf4W4zF6islqutXabAkvVzagwgOnUssXdBCrA5TPn3e/6b
	kau1EtFfmkRquVpNO16LTzBpadf1DJHsLM9ZVo8ImNYpQg9c2bClYPuvkIo1Q6P8u7RdhvHMGDT
	O/U+biRbj9r+fD/K5o/9WExgFV1QXgHw6iPCSikUESlJlpjoARN/NKqZaHAR1SRexpRCeimPMbO
	iOzrq5LS+bvihwtvSziyVIstue5Q/23XcqIhQ7kbagesnAc9APvOquJU+UbgFor14B9fVZqZRlG
	5Fa12fYqpVoj13ZEufa94F1UQm64cUlzVov/es5BOcVdHhk9r2cME+q+TA4MuWhpZUu4pGrNZvZ
	JtpeK4DfwzG8FQratHoLZ/6tIaHwzaLro3jriGAyQrZpJ7ogLyQIos5QHCvwkxcsfkY1k8qfPBN
	LcmHLeBZBCYYKlDNOqSjLX
X-Received: by 2002:a05:600c:8b8c:b0:4bc:866:305 with SMTP id 5b1f17b1804b1-4bc27b8ad0amr64364765e9.25.1797005562164;
        Fri, 11 Dec 2026 08:12:42 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-50-146.pool8288.interbusiness.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm6568922f8f.33.2026.12.11.08.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:12:41 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Yannick Fertre <yannick.fertre@foss.st.com>
Cc: Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Philippe Cornu <philippe.cornu@foss.st.com>,
	Rob Herring <robh@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: [PATCH 0/2] Make the LTDC RGB output work on STM32MP235 and STM32MP255
Date: Fri, 11 Dec 2026 17:12:32 +0100
Message-ID: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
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

On STM32MP235 and STM32MP255 the LTDC pixel clock is selected by the
SYSCFG DISPLAYCLKCR mux. The series [1] registers this mux, which is
the "ref" clock of the LTDC, but nothing selects its source, so only
the LVDS output works.

This series applies on top of [1] and makes the RGB output work too.

- Patch 1 uses the LTDC kernel clock as "lcd" clock in place of a
  fixed clock, which is dropped as asked by Gabriel.
- Patch 2 lets the LTDC driver select the pixel clock source according
  to the encoder it feeds, as asked by Yannick on the previous RFC [2].

Tested on the Engicam MicroGEA-STM32MP257D-RMM board on top of mainline
d06ce6f1eb5e plus [1], with both the LVDS (26 boots) and the RGB (21
boots) panels. Without this series the RGB panel never works.

[1] https://lore.kernel.org/all/20261211-ups_mp25_clk_syscfg-v7-0-f7b709d9eb76@foss.st.com/
[2] https://lore.kernel.org/all/20261028135915.2665857-5-dario.binacchi@amarulasolutions.com/


Dario Binacchi (2):
  arm64: dts: st: use the LTDC kernel clock on stm32mp235 and stm32mp255
  drm/stm: ltdc: select the pixel clock source

 arch/arm64/boot/dts/st/stm32mp231.dtsi |  6 ------
 arch/arm64/boot/dts/st/stm32mp235.dtsi |  2 +-
 arch/arm64/boot/dts/st/stm32mp251.dtsi |  6 ------
 arch/arm64/boot/dts/st/stm32mp255.dtsi |  2 +-
 drivers/gpu/drm/stm/ltdc.c             | 21 +++++++++++++++++++++
 drivers/gpu/drm/stm/ltdc.h             |  1 +
 6 files changed, 24 insertions(+), 14 deletions(-)

---
base-commit: 05d2d5c9c01b9912e9be79be0ba644104f3f4543
branch: stm32mp25-ltdc-rgb

-- 
2.43.0

