Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496845;
	b=NOOOivXdrvilAykJEPp6fXwd7CViO/CwyHY7VWvh8tCtKbLn9Q2XJB+NM4rEIy9fevbl
	 wRY0LuaNwP/fTEMfzRYTMtwP9qBdnYH+4RG/xnuojXBAPPri70V1ddJTgNFsupF02HJEF
	 dubnigTIpajaR0pCgl9fuK6aGbrScWisYyp6jcPU4aEjI7Ksmu2A0axzbCRiQQF1N1DUn
	 rXotCtGam1vKDpCf/btluqHDIsI+CvYGyOIlsVMEKEb/+jFn1oMc1ohPR3K8qm1/PBa+G
	 SuKaGA/kR5LAE3kMKM8/ck3cuMBnTnBrVWlini7O7+Mb+bUUkvk99MjzmJspoOZMXUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
	b=rbF0c7ArSuoCrEc6RD+G9YgEF9zndQUIYnmGM2KdleDF7sGeknMEH8xuCkOo75lv7CuU
	 Ux1yUqvIiDVZgyXFNORi94R/+WCqO/0o+0+vhFBgHS1jVD5eFZRAYDzYBFVWB6vK9VyDa
	 v8sS/U1E4xZxQ3TDrNMPrvxceyC03jhB68309gms6v8Z+l2eHkdMKwvnnJtj9HtUeEsYz
	 5dBGF7YENFcgyg7dLq6l48Kb/3PVRhBY2TLxBFLnDiZCYsg18zDsqJtsW8Ls8fjPBHu2Y
	 3PmYH4z8laHaGVM8oDpy516ePtZ9XjbxZsEtATAxvoFrnWJQDYbBsb2sBrkTwk+4upg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUPTpZib;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F24606A696
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F24606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUPTpZib
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so3871795e9.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496832; x=1798101632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
        b=oUPTpZibSACWLvRcj3XIdoqe5XYxIm4DrWUM+tfN2VRIpx/KpwAkMGktJaj2bWXtGL
         rCGPdB93KW3YP/fknnxMGg80S31L8PDHx2p/z8AGbIAtFDrMFYen9HFcz+a3wvtKUvFH
         rWpSCH+d36hsZFeYV0aeVeBol1K+UhgTi6CVUNVY25GdRk1NO3p8C6Q5C+xUatJ23NNi
         eJKT7sPsIdcHRMNkY8c3835H63FEleJKAgLeRWSslOU6wIhajlcgbCiCj9pSV4fniNRM
         sZ7pdWR5540JpJUEsTPwdAmuqB9t1FVGTjwuk5fW7Uo1mbnrmpwuSwqNB8jasOvUlWJV
         /7KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496832; x=1798101632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
        b=sc3BTxSNe11dpQ/vI9E0XKy2MYllgXgnXRI/ezcwjrPeGINpOs4lxl9nbQXg3rWLn9
         WbGdpSsuEoP6gJ5imFEodkTe/0ZeldCyeZLIglWG8QjuwCV9mdogeLuW00WLRJRXms9l
         DKUPZVKga/DCSoqe188zQog3UOmzs9AdI4vOmrrM01lOd9zgOFJrRD75z3LFvNodLI7U
         VvNdCyzhGpA1LpClE5hPA1hxW+ylfmIa5zzwXre3NM/y5/HqOtPufbm7Ii8XGkCbw58D
         V74HtPJmcBTX/758uElSFLpKyOUd+v4It1rQYeUn3TgC/F+mO3wuzmZa4/VGmp7qPVFI
         E2zQ==
X-Forwarded-Encrypted: i=1; AL+hErEc5Ga4hBfj7YOS5OsPzAEgIkZgZK630YBpd+P1ds6Gz7pwcWN/ek1hFZxcwpHpWvq7T/bE0CsRRx6E@vger.kernel.org
X-Gm-Message-State: AB4q+uF097dkFrloErz2UjZAgC1tV4vDD1h53B0R8sMwVozfT4SO0aG6
	GGgo0WXzdfYtR4HlPGLjluGvvKAsAz6dhT+4305ufowcYIy3YiObjsM5
X-Gm-Gg: AZFdTZfXAKyvDrVXT7H4pnqpSPN1sgvAzeUiBtde7JmVmgccIger/MRS8MDvmSyQOpB
	sofrwfquZO6Z81xMNTMgUW1E8RtYphM4yRrLnMdwlmKklNtnwts/aLG79jnMmzm8lHmH5iYayT6
	M6ukqrOUdsYIAUyYuuRMrL35Z++lEsebSE+tnkqtmzhCjRMkxtUR6bF52pgMVvlbWBEjvwGbX9x
	WZ82kAr739A3QJYOrFQjn31eRxjMnFX9cFXftKC8hMzj88tgyBpI/zXw0mwYRbbdKDrs/FMz7eH
	gzyjC+q+jUVyHePTmH+019k5C5kN/hq1ZtuGkieEqtI1J74svGAGBvlg4yyOVpllYzq9wvLmunI
	ZOvNmKrUR2uhM7ycgYVlcRG1NuPeKdpdVIsO/khAaRDnLJUOsnzfjP/O7NuS0ka63DJUD7JpRma
	fzg70HX59XsjPB0orRsd5zpA5/j3RBa+0j5UKpaEbEh32eh3Mgf8gdFEaBfXBOQFdMQsygY/pxa
	fWI23bWiodUj6f1IyC4ZzLJJo0TJKysp5DBKWYNYbUPvhNSwkpQxy9ZwGgSV5bb+YB/gGUSwe/E
	w94S28r7EZ2bSgFk1K9foJ/sRc0ABZbH8vhI3IBl5aXCakv542MtDsd2dE0Db6er9AS7tOv1
X-Received: by 2002:a05:600d:e:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bd9e0bae79mr16090005e9.16.1797496832213;
        Thu, 17 Dec 2026 00:40:32 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:31 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
Subject: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 09:40:23 +0100
Message-ID: <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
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

The UARTs of the D1, D1s, T113 and R528 do not implement the CPR
register, so the FIFO size and the features can't be read from the
hardware. Add the "allwinner,sun20i-d1-uart" compatible to the six
UARTs, so 8250_dw can use fixed values. Keep "snps,dw-apb-uart" as the
fallback.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

With 8250_dw, these UARTs become 16550A ports with a 64 byte FIFO,
auto flow control and DMA.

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

