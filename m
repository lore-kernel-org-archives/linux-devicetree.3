Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345994;
	b=W37wWm0ii4iGvI3ROM0Viovr9U4+huWruIdRF85t+ByOYyQIMwxcF3MYFReELmNJrkH2
	 cCG56he8Xvn2P+VT/c6oorr4a5EIgUxi5QJgU5h0CvKzlBS/HPp0fmU6hHWFTrpexT8/5
	 S2V/QUIQum8ZnlIud3ry5b1BHcFIbc+Yq0M4KIMDQpBiM8UAXN1MplcGVajX4hMCDgv20
	 5Fee5TMMFslK4mhPzg/HxSVrtEq1/88uYCCFxL014FyBTF8ZZ7lVMFT4ODss+q4I6uEkn
	 zWiOBmePu+tH4aHVtbqQd7+kuJQz2MkStcThN+TM3AcwFEk5tDqgq0SHdg+lEoiU3Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
	b=QsT6wfk+369hOoxyRthBa+adZvJeupIvWr/vD+Ou7bRt6IRg7aQ3Y0vCN10WAG9et8q0
	 mlcNiw3Hda8ibMuhUGZeSvds3a2vHBdUFWiJlIuaHImLEf4Jl3h2LxtzYCvNpmgbofxti
	 GPVBc5Sxwj+vnM6ne4jSsqSvSejsgj9VPDvc1pf4o9dnHJs+RxieDtyKnNzNbfkFgueKr
	 3RTKTfAEcfWAzwVgL72GSnwlywfCOso6x1sYNBcDuf/7rD8xSiHyhTb9liSUSiZUkwAdq
	 HMfvPnpOzDmcCXhejb1qHx6v8L8rFRffXTBZPp433WfboJT/4n/BbQKm+heELL4iHYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Zdi/hXHn";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614BD606A332
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 00:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614BD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zdi/hXHn
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f02f04a426so1422155ad.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 16:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345994; x=1796950794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
        b=Zdi/hXHnfh2cvJz3rGfS4mavCnXZaWiqkqEIRwvUUhwXAtz8QE0Dyib6bDVn25xPSH
         cp+cQc9n8gukF7Kn/nLiqvR0B4kAKTFlf2VIiRROiEO03Q+xMrOcmE2tfLD1MnT8ziQQ
         dY2u8mqm3ycCIf8K3e+lz1ralvhVKZ6R79XMA4hHSZXugWEZbCDxp/cH7fkN+UI8KsyS
         bYe9/LUV/XbwYpYkebAsmhV5Umz6CWzlCzr6vcaCNTpFlb5UYpAGQ2z5dPkhqRCa+wLC
         fPhzzvfabMRXxXgltuqrtH2tzdVKYhu9AWvhNGcNzDJc6Pnu9sFw+Gd3T+zEmy6z+K5x
         yJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345994; x=1796950794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
        b=Y4HWbovs4a3q3wflA9BW59XcxnHnbjGx/uicECmTi/uFsdP9dVa7gOVJ8vQdGSITtg
         dfMpGF4mUrlxOUriQBNt26NjvCxn1/TRgkyfioggUwJX0E2qj4fWThIf+NdpWmuOhkQB
         fkqcyZfuzRBRWwCG2R2n18M1Vx3qbA1uHQGMKLaG3vJpH7uclXqzkxxFoF2FMm62XB8A
         CFMgb2Kcf0GZ3q47gJq5cOxR33olJVUyDwZ/1+dXFonk6bpnOX/NqFYWfpadO5e2vYej
         nWVnnlbNrbu5GnuIJZQJlVgc2kcNwozCi8l/z4Czp0dkqP/CuXfVaWT6ZJts+aynhpM5
         uxew==
X-Forwarded-Encrypted: i=1; AL+hErExCalqZ2dTOWSu/TP5ccIu/xf5LFBzZ66pSPOboY47jQvwaw6/Owszr5WS3OmS9JW+67r+b4jOKmFO@vger.kernel.org
X-Gm-Message-State: APuU4Z8XalPcutJlXZYNywaeuOvr7x8u+z6KVZaj5IKR3nu8YQRGOSui
	laIezXdhfMI9WiCGSh28LMe43z2IrhVyoTwMIvb+1CTe3aqlrYIidbuY
X-Gm-Gg: AZFdTZdXsSgQfbyMGKIcdyPiHcvv40YpsNPC5k+iHEhXBezxbf3roPs1DJij0iA5jJK
	olDa7OMn/WkqBo04A2D6jvJefSK5VvJ9YtM7ijoWUTllQREASeK6RBrHmKLB2hy3gZUZ1e1ew1V
	V20lWspyZe1EVqZAIcZ4KMSVMnK1xpawWWsqHvwrUN13LXjsgpIlXXjQkNylnXuf8Ycle0i8NZU
	XeVJlb7emVrJ+s7XSJzM7q9SxTzyVTU2F3qc6oDC19gfT6lpMvxIxg2Yw1fNi8Rjc0NQ5Z1rmYP
	BuaYLMwwQeVEKlun3Zy7hmABttXjXvGbEE8lmRJNGwytsjcWCdA8PY1Od3oFKky8MhcHpqAYMde
	HaUtaje5gzuZmYTf0yOQJOS3yuyRhG/6goVLA/rcDB3ZizsaOkg15oFl6eVSPQSJIttqItcgXC4
	LSn9pvPfqPGlgPmecalegZdXGZr+uicJ1qNzRHrHs63R7WQ92Fb2gMAAZSVvNGHqNtLzdXNHZ83
	cL037v6nArCwKSIhQT11IDaSrFAbOHiFziPpsGN31L43Jg/4GE982sTKxGBkvob024jXEkTA9SA
	TsN0K2TmZieY9ln2enRCBCvBJXKw/g2ch/lwmg==
X-Received: by 2002:a17:902:dacf:b0:2d7:107c:917b with SMTP id d9443c01a7336-2f1b9bec464mr3476935ad.0.1796345993684;
        Thu, 03 Dec 2026 16:59:53 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:52 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 5/9] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Fri,  4 Dec 2026 08:59:01 +0800
Message-ID: <20261204005905.29740-6-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82..bea5ebb5ac 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -331,6 +331,14 @@ config ARCH_PENSANDO
 	  cores for a minimal latency/jitter datapath, and network
 	  interfaces up to 200 Gb/s.
 
+config ARCH_PHYTIUM
+	bool "Phytium Platforms"
+	help
+	  This enables support for Phytium PE220x ARMv8.0 SoCs,
+	  including the Phytium Pi (PE2204) single-board computer
+	  featuring heterogeneous FTC664 and FTC310 cores and
+	  integrated platform peripherals.
+
 config ARCH_QCOM
 	bool "Qualcomm Platforms"
 	select GPIOLIB
-- 
2.47.3

