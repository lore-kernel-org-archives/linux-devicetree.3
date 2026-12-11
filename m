Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975657;
	b=FDVxWYVlhBNh67f8fBVWBiFP+pELqpKaanWrH2d3MrWSyfpCPhFNQYirqPxUX7UOD78Y
	 96BQixlZpqvD5SWjiYvOCmP92Boh4iAwXVntse6kyH9Dyn7vA5yLzdKDmHYjY+ElDB8Ln
	 hoeTzWpVDb2P0bY7XBcyIsqIpwjmkeRLpnpfIIriMCTkoXiTxZ/wN95dbS1wIyoYh93sD
	 V+9pEVrUSqhIHQvHL3EuhdWv2/+DzFIgrCGzmw6A9NMBSonElJS3S57tBsYowcerrsYbv
	 yPr77Ryo0WeEeFVXNKNl/mQ00HDLyKMke5mlpridgUkvKfwGDn8U1VPJ+XFQcvVmziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
	b=e42MSasvHACmMgmWAjlUUNDv1l/bYncu1drLPspTdCw2fsHVVFKQX2d3HeBajCOEvklA
	 79YqiRMCjn718iBe7m5HamMFDR0Hmxw3iVMvjjRiJnK0fGvV+Q0P8/ioP3gYo7TaXrc5f
	 GFy2sKdaGkDdLkKB7VUu1lgkzElFSxezgb2d0wg9Ar2u6mTYltkX0eHwzFibJH1Lf5IiQ
	 fOg3/zQokBctGYQqgxxT1xZHdGLQ0blR2OMSplznWlC5QFGIWJr4QR9puJZZMhCQBu6J1
	 d9KDcnyc1pacrgOxmuaiwfK+oUxXM4RsC9DaNR8YZtGK5UMAFZpPtJ51VbNn9/AzutQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bO17Z2lH;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5619B606A686
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5619B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bO17Z2lH
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so2429735e9.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 23:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975656; x=1797580456; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=bO17Z2lHHWP+U9Pok1s1bfkaqsoMJs5qwiX+quF1wy6z+zYWvvL5O5+SocBArBa1ph
         +AqgNPY76DFjFzQ0Z6JLK4qR/i7bKv4VJZGv13iGHwzHEqxDzV8ZUMk8WYcH2YbWuVvG
         zWrxVcAHhkWT6FVzjKfJb82gX5kAHLFCtkvugl5rlOCIwgQCjLa/g7sk/eBSh7fn2nWL
         i3N7jGE29ZXm4bNZh0S1T/BJPEK/RzTpIQi1fnu8fED902FLdq8iAUDAyCro1JY4A50a
         nxkwh5fz9ZMDKgEgV6hKBMV401u7Z3JLwDwHXita77dC2AdOnJeLscyN65+QpVoNDz3s
         EEhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975656; x=1797580456;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=WlIlWYmPQCM/dkk6gV/og4U4w6rNc+KGL46JEzliJu1d7pg2NVPJ049HIjrmwgBcwk
         1uc4MpBp7cvyhpCr8R88ddyd7msQXcXZj0z9RJKrbdNGKicbK+KfMPQB9BhS9PU/zVT8
         KLuqXzPMchtXK+8iGgQhg0A+blSXPL8sUxWJq5jaPlv05KecSTYhv59xw1xMn8L9DkxH
         2Us4QPyUQNI8SU1ZiT7p4Q4jljm100HhrDhIygZ1/n+Kdf6+Q5uW7UeTBuDvZPJ6FJSl
         axmeJN7+s9uYib7P4lc8MPhZEnfd8bk2KtS8RKfCj1fj+N3CG9w0v4cF53pZX4GjjiZs
         6XOQ==
X-Forwarded-Encrypted: i=1; AL+hErGVhoqZIMtOBawHBXcdBeUkfn2hVQ6ImkTk3WVykFRCUmkv0tg9II/cKGbsup1+yDhex2Bk9N4/Fvxm@vger.kernel.org
X-Gm-Message-State: APuU4Z+K86JI0o3Spu5dDbR3t9g6zoeFt48hrD1a7gLWHcASzCFHQWBH
	ByHlxNwTf9/8dQJ62LX+3/eOpQ8eygUXwOdNAMSTLMB0gO3urJGS5pB8Q0AOyfZPHzg=
X-Gm-Gg: AZFdTZfXD70FL3CEss8DxD9A3BJYUNOycTgN2bC1MxnPrn1ZnwQgkuacdCTRwMUj7q6
	mfSIu69QcUdjupyQvna4OgjaR6WI8/ADvUYgj2F7YPEpuUqfbG9pobIll46N9hQsj8L39INjtU/
	DmZfMd+fnAHAeoTYF5P+EELGSpt7aH6iPxeQllbszH9R69RcYcCSnSpKtEfX7pGgau7iTtWNra3
	dXMvpo1NDj4LQ45+7syTrJj/aB7AO14kl0fnBCluy+eSjexozk5i3sXjAbv/1H8dDZJPnzgYlFP
	GnIMt18QOI6qxQkcnRZheYd8s4r63P2M7VEZfblUt0AambOPpGVDOEU8vr5QMVWoQvmJbfJ4kWe
	8wgjFI39hli9Gxiab+QHD98gI07f5K3xGA5CpzJfMUybJQcRUiZSMV8BVzL6DRSZFNduXKP79fc
	2drDLF/eRod56r8i1myXiOKSm2HrHJUUGDFv7jXN7zxRvAMN3WVXR1aB+QMP4nSN5ZiR4Rw/K7S
	TOEmgYjf78cUw5PglD+FdT1iOG5OzTx4D3xci4HR3g19JPec+wvzEkHTsPunDYjEtIpsZr830RK
	7Lwxla1NzD38LBSj3mOVt7LpSnP+9Y6wADoH4jqXAXLBiFxIjies8lCRcJ1PEX226YsB5BsPsL0
	cFwlRqQhTgA/zHZsDqBJfNKOKfDV/1VjHRST0qSEED5ILjQQjkGp0
X-Received: by 2002:a05:600c:548d:b0:4a2:1a:a120 with SMTP id 5b1f17b1804b1-4bc279fdd45mr31758765e9.6.1796975655709;
        Thu, 10 Dec 2026 23:54:15 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:15 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:04 +0100
Subject: [PATCH v3 2/4] arm64: dts: amlogic: s7: add the PLL clock
 controller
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
Message-Id: <20261211-upstream-s7-clk-dt-v3-2-3ec9796b557b@baylibre.com>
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

Add the PLL clock controller of the Amlogic S7 SoC family. The fixed,
GP0, HIFI0 and HIFI1 PLLs share one SCMI reference clock; the HDMI PLL
has its own.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 69dec312e7d6..79bfa03ced9d 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
+#include <dt-bindings/clock/amlogic,s7-pll-clkc.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
 #include "amlogic-s7-scmi-clk.h"
 
@@ -161,6 +162,22 @@ apb: bus@fe000000 {
 			#size-cells = <2>;
 			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
 
+			clkc_pll: clock-controller@8000 {
+				compatible = "amlogic,s7-pll-clkc";
+				reg = <0x0 0x8000 0x0 0x1e8>;
+				#clock-cells = <1>;
+				clocks = <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_HDMI_PLL_OSC>;
+				clock-names = "fix",
+					      "gp0",
+					      "hifi0",
+					      "hifi1",
+					      "hdmi";
+			};
+
 			uart_b: serial@7a000 {
 				compatible = "amlogic,s7-uart",
 					     "amlogic,meson-s4-uart";

-- 
2.56.1

