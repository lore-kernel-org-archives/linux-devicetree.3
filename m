Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582738;
	b=nxODokVvX1gyvLxXWYIgMELDisyvHxLA47jWjC1rarAZYylvL4xZTYhOo8ai+KP6ZIZY
	 xjHORGnbgUCrNd3D4AHAnaJ6p1ROKnL9kIKwKSDylVFrx7iIeHzMnMPYOxXrDXx3fspRH
	 0xu7pyuRWMtzAHjITvdRkZw4lvMVqnYImhYfgzxAnKvdZ1uXLaGx9647KimrWdDYOhEnh
	 psHb8HlWxcRnBvHmcAzQHz0tw+wN8msTFvKdk+q6yuiactD/QPibsDGC6MSHYCUVjEYM1
	 9GifMl/MTCRgNNbmhxyDOCcujMn2ZU5giAi4/fwdddoXM0hcmnSK5E3V2zwe513qYxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ngJApmRQA7b/aDRmRYXxuz1ohzNdlT2NsOZW1rpCX/0=;
	b=UV2d6bJfX9EYtAxp2zxiRBWoLLM/1/GYOkaGE9nv12MCVag/j+qxE9gGfp/rNj5pDyf2
	 tqpJfRga+Fi8EuBMh6bGBv2/4iBLapwH79eoXYYj+CglhFs/zLz720nyZu7UjBXOBb7rm
	 iPVrC5G5R9WO+JQOTxyyWYLfoNzRygNWNR/yADYEVCOysiXbPyKM0H2fPyAqR8xaAGXPo
	 VDP6zTe19/3q+o/IcmHoBhroUp6apSMZ1VvFmZv+9RFSM5DKUjNSsFAqoBNDVx+Xf7wYK
	 COMo+GpM/qYqG1o4rZT6K7Hwf1yClzyq4qj7XTNUGPYWKgEW3r9Vy1fMRs5OnwvOeHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUUo6F0k;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A32606A681
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A32606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUUo6F0k
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so235672f8f.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582736; x=1798187536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngJApmRQA7b/aDRmRYXxuz1ohzNdlT2NsOZW1rpCX/0=;
        b=aUUo6F0kAzNICEtea4YIDgMFVlXf9/yHaQcLiHSwKXWR6YBcZLiC/Hl+7xmfsPD+x7
         Qqn7VrapKVgZIZSPwIN9Blx4zRr68WLBxxvyLV3eM+fGV7uwKwsfwNksOyPHoKZ5pphH
         Y6rMrqLgccfK5kUyAw2WPdS9Jafp0bljri2wQM31punQXAX0Lf/cB/FQjKu13S9j5j/u
         Dy9zX6d0O6vz3HwfoXXnmrbL+vF4Kixp0rR926tXia+8MQZtqT2jOz+Ct1Orjd0EvEI1
         +HXICSBmrsmxaml/Goi6Zvh56G+vB9QoT6QBgHTJCRQNe/JzD503DI7GRA6+gtNyETX4
         LOcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582736; x=1798187536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngJApmRQA7b/aDRmRYXxuz1ohzNdlT2NsOZW1rpCX/0=;
        b=p1X7Vv8NneE4SiOTna32otATjby6c59PDQec7xtUqWf6nWZbyI8ipjXYiFkrAa/Fnb
         TmGehnJj5Q4weBfdy7l6OBRJ5lhKX1fl2Jm4GwnO0GPctJESylSxd26UGQi3UeFirOzI
         fXBPLcWZ4kv/sAvLSWJuE+B01mjJVeFhrWiuRtEhgq5YfxpgkP8wy+AOFw4qpdmyrwWn
         mQ3f3VzmFcXdflx1/YfCWaVKCafhqM1AaXfeZRq/7HvDL75FB75XqCfjGbBKWjDc4X2r
         GAe6YH2e5M+U1xx1Gpwve7+uGE+lSD+MMtkyEViC8Pesnt5zdzoER3niY+iLUW8gcldo
         OFvw==
X-Forwarded-Encrypted: i=1; AL+hErGyMtl7dE2rcvwLQBzomNi9TRiKeSKeV0xOJZN/2WKAC3XOaMckyJcQFUVpV/D/f2B5nE8aawKHCkND@vger.kernel.org
X-Gm-Message-State: AB4q+uFiYzll4jeUYW43gPtz2jfiZw7Blwcsy3x5ZurJ1mlLCw3WmVxn
	R3w+H7A3YccFg18xzG/piJy0WAJO4c6Um1pLdcj0O+EsYGajRQOEczV4
X-Gm-Gg: AZFdTZdmQCgAXV5Luc/nZpHYA2oy363oIbavT2cbd+pelSqL+7OvyCbPo46grVPKxwD
	HuEiiirWfAzclt3s3DgIzYMAWMJG3WiA+JH9koKeoJBE7WC4cTkBUNbJ4Wl79l/EDzsdchuiX7Z
	EehqLe//XkAWWnidF7R2jvOFT2GUKkSTGOt6WFTb52QlY9hUzeUNHg3g81MkauC3Yol7YGGLTFK
	rwZmLCKJ+SPQOqqWzrxiQyCgjfOp088WnuR2SnprnCFdX4z6/erO27a+SeFP8wPWPyTvv3OZiMg
	8xzin1QXDlBpSNHtXf7yFNLR7yAwZPfgy2Qa3sBee7ji3cf7YMUxXWTLrqAAr073UnGGCy6qGOg
	1DxacPbaixZ0vhJIhgPJp/D0mSV9H5tukqCz3oTeoD1OaqhnisQoddxf2E+Qzgs30mqLCm6GFTl
	SntIspA98MeIyOZKfzgnhac0rhqDEQSim6nn2Y4CDyaoeZF5RABEv99PUg9yzwEb16hDagNpN2O
	CcRWoGnkEbxlWSFAjWkZAM4d9Di5K9JZugzeskPyeM+RV5PI20V/GS9SB8bOAWfQ9H0ptM8OBI+
	DvRSLN31WQQUOzUWcF6RZEsjWQcbwR98lpma/vXKS7jpcrMeXBqZMNrWmmug1D5BCOG/P38L
X-Received: by 2002:a05:6000:2dc9:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4ec1d0dd3a7mr8511347f8f.4.1797582736228;
        Fri, 18 Dec 2026 00:32:16 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm19556541f8f.14.2026.12.18.00.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:15 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Fri, 18 Dec 2026 09:32:13 +0100
Message-ID: <20261218083213.1748415-1-angelo.compagnucci@gmail.com>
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

Add the "allwinner,sun20i-d1-uart" compatible to the six UARTs, with
"snps,dw-apb-uart" as the fallback. 8250_dw then reads the FIFO depth
of each UART from its FIFO Clock Control register: 64 bytes on UART0,
256 bytes on the others.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
The compatible is documented in tty-testing by commit 1a0defaa83220
("dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1"). The
driver change is commit 031a3d6de3fb2 ("serial: 8250_dw: configure the
Allwinner D1 UARTs"). With that binding, dtbs_check of the T113 and D1
boards is clean.

Changes in v3:
- Sent alone, for the sunxi tree [Krzysztof Kozlowski].
- The binding and the driver change now come from James Hilliard's
  series, so patches 1 and 2 of v2 are dropped.
- Link to v2: https://lore.kernel.org/r/20261217100130.2445917-4-angelo.compagnucci@gmail.com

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

base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0

