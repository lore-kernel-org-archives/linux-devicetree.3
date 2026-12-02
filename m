Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206261;
	b=HtRgLgEH3yxaux2pLg4wadkJk//Nu/AyfcGhfbcWHbu+5yiQPhKUL6v8ZNflQOMSn2gu
	 vAzVKJAHg7dwbwtzFNK33tknEGLwlQO7+s0KshtrUhwKqcIE6ZRap00mphOfAG6DFMBh+
	 kSIvCv2R/IwHrKRE2SrijRukF/j0io78j8zj++S91Z+LrPMbR0AwrIJyIzH0po5U+GgJy
	 23MJTGa3E5XLyU9HAovaFOXDdZQXp0LnNHI6VpLF1hu6wflq5gWPfkDKMXzVH1QhJKB0F
	 VWAML/GxGokk2/GdorZmIV8/kNpe1tdQv3MTMhetgtpNix5x1mPiW7vDrtgJeqJEoEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
	b=u+Bw/QJPGvkfxAfXVSs0ssmJf5fau+pAuMKAgkNSrcrVjzO72Ddk7ln4fuKbOcOc4MIx
	 CRqG7tf/oNoS0yxtDO4ivo967OuuPs2tU9gdZ8epixzokxTmOgLhU1srZ9olNIKheEAzg
	 w7VsgeWbFs2uw6DMR0ZGqvJdgVp48R6iRV4+tY1m67K5uprlvMGAgYPF3kwpExkcVAzYW
	 CsxcLRZi66vfC3JX+G+ZmF+7ati9SjNrUS20E6txB7neQIwoWTeI/ZDzi5X8LrObd5tnX
	 LOjm7HJ+Df56QCecq8fNRjUQCc6a15FbK+k93hoYiq5mDmAXyh5yo14ayXVvEOyyw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSPXHaeL;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DF3606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSPXHaeL
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so122599635e9.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206259; x=1796811059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
        b=jSPXHaeLtJCvMo1s7SC9TCkf+t2M5AaAC8medPkrBvhlMruNpaHA5amBjLL/SGhV3J
         B9XGcW16RX/OPtW/Bz4ugpGW/oCvv/l3lvlFu9F/gI6bu9rQqbF6eWuOiFLrHy2Jxjzh
         OcwUkt4rX66HcxWlChlKriWfbDRQJYHN60jLJIuDJ/EIhDGuRhjLGbXFjUzUGI6MuNLD
         lw4xReH4J2AsHImiZ7bdUo5SUdhlQYXYohzWj1mrcPJH9Shg/F6PhHrHs+eaGbBDCeTx
         jEO5XFJyI1x8vMTE0CXccU62K5RxH276M34H669tWR4c+zUC184trjIrgRVNlOGzTVrn
         oing==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206259; x=1796811059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
        b=VJ+lk827TLHXEa+Qge/z/Yagp0wOJGiKraUJMGay4vn+QncpatZBQ/YuiYWocbzO7b
         dZ1TQkKKWartSvEYQ/29dVt8aZ8VCsI6kA+hGE/YzJ73zu06haFqPG3JMaNZlTddOMwt
         dLu6qHfXP3OJSHcER1j1E+R0V93Gql93PHeaBCPc1SZI4h067w7gQDxInOD5JWh5QWN3
         AV5v5dTjdjzcTSlrubKgviYRIXeRzg04noR9i8iIMPv/ii8FypbyOjinrNgLaUoWNTYk
         IL1LcagBoIIdksI/C+ZT+SCiILZJ5f1cLwCYbzQcEXazqmpS8mL+jsJ9wkVO6ORy8DL+
         BhDw==
X-Forwarded-Encrypted: i=1; AL+hErEyc99N+66RZWiWR785d6hQmg43X6j5kKXjBGG0fP7EgXEelK3M5JEmG+wzQM9Z/XJ2IBxJPHvIQdyD@vger.kernel.org
X-Gm-Message-State: APuU4Z9zCV9t5dfF4OPESpg9wqBgmhDH+4iYUQyXu/FkKweU7w9Q7cx3
	EBT/GRUqT9O16yWMayzz+3ovgZRX4e250UwAqKzjcG2AWDYjWDyr6328
X-Gm-Gg: AZFdTZcOpkitCJX76G6STfwCUbPvRYsXsPWCZjufzK6/4PBvuZjObAIl+Soi99mflY+
	HGcCodumt1SbcbzS0pqgA6l5kVcy/CTdeNS5r1FO0Q+vpmbrhpVVYmHg7maa0kcLR9XMN1Am706
	ipQkCLtswruuAYLgWWSpGcCsGlJZojlUcOpBNNjLoGo9Oe4On/WncOTTENYhcZCgGSRfm5yeltE
	puGmSy2Eg11lhOA0WpOvVRSYx0+p1lKNrgrvytvYZhsrR2Pr/eBS2x3e0STz7jdPBZ2USRpP4sc
	H02MLoZpDIkO1/xUzvRI5fwcPuEhF7xvgZvW495w2PIvFHlbdldNFguLau4qAHFM6QrgF3ljpxK
	GTMzjROqy9TrsTIk66+PYAnrxli+PqV3H/+Hk/8FPSNR4N5rc7vkA9Bo7bGJMs3QL0HDGNCLKr2
	ZlzoJ7QUBxKz6DB/md3RNkWoyVI9QnO9W7wmi5nWK/UmjQChdZSKXthvwj5IGNqXUJZHmw0kML6
	lVoxFGdaYCV+h2zkLCwTWHG8IVZ4EDq2qsoIrfjNlCKiG6s35klQa/apugQuO6uCC7Z6auJpBrN
	lMxC6AYLiG1W6PKLeVAmIYMIuIzT0jjCQYl7kE+H1hBWow==
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr739632405e9.32.1796206258824;
        Wed, 02 Dec 2026 02:10:58 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:57 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 29/35] arm64: dts: amlogic: use the system clock for A1/S4 crypto
Date: Wed,  2 Dec 2026 11:10:30 +0100
Message-ID: <20261202101036.116145-9-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

The A1 and S4 crypto engines are clocked by the SoC system bus clock
provided
by the peripheral clock controller.  Use <&clkc_periphs CLKID_SYS> and drop
the synthetic 64/166 MHz clk81 fixed-clock nodes.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-a1.dtsi | 8 +-------
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi | 8 +-------
 2 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
index 396260b7b398..1b064c556c68 100644
--- a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
@@ -691,7 +691,7 @@ crypto: crypto@6000 {
 				compatible = "amlogic,a1-crypto";
 				reg = <0x0 0x6000 0x0 0x48>;
 				interrupts = <GIC_SPI 120 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&clk81>;
+				clocks = <&clkc_periphs CLKID_SYS>;
 				power-domains = <&pwrc PWRC_DMA_ID>;
 			};
 		};
@@ -775,10 +775,4 @@ xtal: xtal-clk {
 		clock-output-names = "xtal";
 		#clock-cells = <0>;
 	};
-
-	clk81: clk81 {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <64000000>;
-	};
 };
diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
index de173f40e15e..c004ab7bbdfd 100644
--- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
@@ -71,12 +71,6 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
-	clk81: clk81 {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <166000000>;
-	};
-
 	firmware {
 		sm: secure-monitor {
 			compatible = "amlogic,meson-gxbb-sm";
@@ -631,7 +625,7 @@ crypto: crypto@440400 {
 				compatible = "amlogic,s4-crypto", "amlogic,a1-crypto";
 				reg = <0x0 0x440400 0x0 0x48>;
 				interrupts = <GIC_SPI 24 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&clk81>;
+				clocks = <&clkc_periphs CLKID_SYS>;
 			};
 
 			gpio_intc: interrupt-controller@4080 {
-- 
2.47.3

