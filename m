Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499042;
	b=5LJZGOZR3CfGbMQntca0q2EOX6Fod0WNhHgg9lTwvBt3ZfImD/CBOZkT6SpxQmoC035t
	 VEsRVoQVv0HcE6L64H8sWx08DyaVrA1ccCbwZPTNJ5jWnbh4EJwOhHPCU0G4ukg/Wl8o3
	 BgShgDfha9+s4dlkbhofizIZoUCYTuZBNjl5ZdfaL+yd67mGtpPrslEY3HYgm7bC9oBUm
	 pYUuBWzPlQqr4ELkFiwgZMIo2CeNiNv4r05JVsBD7DtwqNEL09ZiLZJarI/PFx4BgrTnh
	 hGdbirAQ4L2WjKaBsMF9cgXVly6U6efASe/x2o2RtVloEHZuYuKbn+5TdeEPx4j3WdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1YYZVh6G5TtZZdiIVp7DyU59y1SjPkP2zEjhxfmQvhc=;
	b=zUCqcRhEtN8baAgQisNpCzRRthFritejboIIY0nozG6/imYBpUUSvhnXHf8TqR8XSR+n
	 +GA7qZSbqV9zUDywftafxxyF+Cq9vMgiH+3gbSlWOwazHR7lASu3zg5iPNk8RmLV8x9I9
	 Purj8T0aelEdiAQI2xhAQya5W9Erj0mzTlNK5ffbZ5iQFlZ9unAuz7bp9aPC3n480cuzi
	 HcaKU6R1WHgE1psH/1JUvcjmKUum4TuXWwRluBRy5K5YhDWRiSi9UqsXlqQEdgYZqqHWw
	 TrJzZUnzH0PT1fnGeLUro03FZyZ7RdGriP4vqYOrfJLQasChVzKubeZkyzYYelLFrEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nmCb+M+c;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FEE606A68A
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FEE606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nmCb+M+c
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so3107685e9.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499041; x=1798103841; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YYZVh6G5TtZZdiIVp7DyU59y1SjPkP2zEjhxfmQvhc=;
        b=nmCb+M+caVnLhuwHQ5ejcSvQek+DguYLHSGTNuPmIXcm3a2aJu+Bvp70VlAlrG5o0E
         yVApXH2bsP/jXW1pxuBepGbR/xnuKNKhRVUVKmVfbWCLO7l3BY/KoiW0ogCn8qZZ5PVO
         pWoS7m1CzLailw9Xkt0ukN46sLgpf5yn8qxYxBG4GbejkkAVy7qa7tWjNwf9vs6IOrDn
         86wxUvDLoJ0q6peFhcC5edsAlNUP5NcRIRwmXFRRvQa2AYIPKwSdKBTbZIeZG0QcSkcq
         JKX5bdFz7BQZ3qsX+mKYOo6iQ+QWZQSXe6nYvVm7ZjLtDXbMLuya9HSu+LZNOXhNpyXN
         s4kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499041; x=1798103841;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1YYZVh6G5TtZZdiIVp7DyU59y1SjPkP2zEjhxfmQvhc=;
        b=xivqF9TlTvyNhzmQ9FkjF+P5HdySmgmTv9IQ12wWIZSeLDRpEY4jMt8D8H1SGzrrvm
         C/XW7JbULkYecWZIJqkgyZg8cBta+txr3DXJM3fcEF15uxQMA5txhi9quj+9gEgRqYMw
         IlDnYyrDc4FeHAoLNN5oIrJGnZ0XjsTyNjDmcje6Vi639rcB6OkY21DbOB2IRHdXPPFo
         3i/0WP42hn8qoVLGU+uKnSzLS5TRQeCBrSte/ZA4iYcJsvmttcTtkYxCOP6WZbcu70b9
         BNmMXuR5lEz54AqTt5GkHFiN8D7RTemcBQZ1Y8KAlD14mhnffr6NChaurFw2zuKh8rjC
         EskA==
X-Forwarded-Encrypted: i=1; AL+hErEotPcrVJrtc4RZ0ssqCsCrQkiPlXWdjcbvbs2kbNKJQh+ox3yJtjAOB+iqKXcojZpMRNrGTGktwoiS@vger.kernel.org
X-Gm-Message-State: AB4q+uEgZHD86nAHaG4kzPrFHLz6fFpgie307VA9pNUHXcUX7ZORDpDO
	NB6yksvEczlcZIxe6sWMHIIpk3SCCI+LWGUN6OhUv1Yy07adIjmnlXFn3kbmcCc5ut2BdYP3yVm
	XGwYR1JE=
X-Gm-Gg: AZFdTZd75D94dHudcLlRPM54KNEMEr4sf3VOVATr1UIZgI+86DYEHxSUkOBWCa26dmY
	F917LaHyknJUXsz98fJ5GCi7dgn6h7LbvskMYUZo6Uyi7QrxWD1aHmeDLoTKe4pr56AZp47URbz
	lGu+CZjM/JxiQ+R4d/E52K4ANPWfT2g5k4Q3zaQUMuOCz4axXPJda1el1vyFtOyGbsekoNLw4OV
	oe4bN6LsizdLe1YOq0aDbhbcUskpwAYpcqoWk/gWbS+zT2VrNkLeJ1+ZFXH26inairIliDpOujv
	Lx+Sxn/XNCxMQvPtnC+zCH/SWKqCpum/WcMWEA63FLjpIhU+huIJKSjWI5958XWItHXrA4a9d3J
	aYKGZ19FSToF2j4i/wDSEn5hHjgEdzP60dRu/RitEvJOnDooN6W6Zi1M/DQVDmbbUv8JMNnKOav
	rFBu8dD1J8/+GTvtnvEpOoiJucbtCMG3wQya3pGnTZsRmn8Q0kiH5vnYqKcXCzUE/Jg2qIGDqBk
	OVNX8dEMJo33BkTbT7jvGYkL7VEOV/b9LG9h/jEYVwmVOrjF5x3gBrGqxdb/+LjL/rOkd8U6TXh
	Vfr1WfKmkPhYhhHWeQSTgq9/uyYSML6HCXNoxPOGvIpkXBpFlNzp64vUO0eRJxM=
X-Received: by 2002:a05:600c:1988:b0:4bc:3399:c9ad with SMTP id 5b1f17b1804b1-4bd9e0badfbmr22131705e9.13.1797499040721;
        Thu, 17 Dec 2026 01:17:20 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:20 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Thu, 17 Dec 2026 10:16:23 +0100
Subject: [PATCH v2 2/3] dt-bindings: timer: arm,arch_timer: Allow ARMv7
 timer without interrupt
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
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-2-2e3365a99012@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
In-Reply-To: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
To: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
X-Mailer: b4 0.15.2

On Qualcomm MDM9607 the architected timer is present in the ARM Cortex-A7
CPU core, but testing shows no corresponding timer interrupt at the GIC.
The vendor software uses the memory-mapped architected timer for
interrupts and does not describe the per-core timer.

The architected timer itself is functional (CNTV_CTL has ISTATUS asserted
when the timer condition triggers) and the system counter remains readable
through CP15 even when timer interrupts are unavailable. This can be used
to measure elapsed time and to generate periodic events for WFE loops.

Allow the standalone arm,armv7-timer compatible to describe this mode when
no interrupts are specified. Keep the existing interrupt requirements for
the other compatible combinations.

Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
My thought to make interrupts optional for arm,armv7-timer instead of a
custom compatible was that the timer itself works as intended, only the
integration in the SoC omits the interrupt. This is somewhat comparable to
a generic I2C touchscreen or sensor without the interrupt line connected
where we need to fall back to polling.

I'm happy to make this conditional to a qcom,mdm9607-armv7-timer compatible
though if you prefer.
---
 Documentation/devicetree/bindings/timer/arm,arch_timer.yaml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
index c65e48a155ab..34364b78fa18 100644
--- a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
+++ b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
@@ -108,6 +108,15 @@ oneOf:
   - required:
       - interrupts-extended
 
+  # Some ARMv7 SoCs (e.g. Qualcomm MDM9607) have a functional architected timer,
+  # but there is no visible interrupt in the GIC. The timer can be only used as
+  # a counter, so the SoC must have another working timer to function properly.
+  - properties:
+      compatible:
+        const: arm,armv7-timer
+      interrupts: false
+      interrupts-extended: false
+
 examples:
   - |
     timer {

-- 
2.54.0

