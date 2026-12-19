Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712357;
	b=JK/5U8gc1tP634owI23/Lmk9xgQEsTPXu3cJX0iE7tphhfjz2ZbVB8hoVEuIE85IwbJz
	 fpNWGoxg73y+0p6OVubaOZMEc3fk3Ad/3Msu6rnvYc9/5A0o/+ffky71iRh1M8DyzWif1
	 EhpxpPLTjlwJ0AZeuDovL52cuaN1Jd0XaeEWFqZhfzSnMCPsfiD+/fxPxxWUwpU7i53CJ
	 TckwTVGFkdfmSU56D84HU5D/jY1doz7ZJJchYqxHw5mFzTN5tYoAe4GMzxXyfOQBcLkUs
	 mUfdTttbeYGVdB59s4kxAzZM/W4a6CdqmtRCW+uBC6TdhWlIEUDSTUOVpIVlwvDx7dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
	b=FBT5PWCAnYJDiiHBOlbeXS7NGn2MSD0d7ZzxJ0wV/F7eaJNdJKk/N1Vstqec1iTwMZHg
	 p5m9mouUirbHxo4ZpPsFlqX5JBrGhuY8fOYdS56x6VSMZtyveM42RaG/J9NLV8/ACZ5MG
	 CjJopwIGHEFOFNCe4fvdxJZg6qNGshCnpVOij0l6nyfY7dnAjIP+i2jWZaT0tcZd3ubcy
	 1JC3410q2IHrj3ACAXyfdVlGvrNPkMd0nzaOn7jth6x5kXRB337L3GOUojPeZfjw06xsK
	 mW/Fe2VKQoi8WSFeIYMxGktkVZw1o7dMVgQHyYW+uuPw+FswJ6FlhCAAFUU5jT67F7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epIZUygG;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5B9606A33F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 20:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A5B9606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epIZUygG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so28100935e9.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 12:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712355; x=1798317155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
        b=epIZUygGl5NZ3OSGsE53ZxXhXchlEXzyVgwngkYRLsXGdLqA+1aVS5rXvY+JVHKq+v
         NzwYtHq8wabQIQfglk4Oiv07/2gn2PT1AhrLTXDH7s1IpGuhXo/2guYksaIbTP50R1h2
         bCYwGc6mc9XpA90hIyS2blipsnrFRlD0xv6aTuu2MjZsCO02RyeT40f/FmcHj4j6cpuw
         Rp6fHn8WXwetNcR/llCbgc8MF8OT1Z70ILiA2tYIoR9pJYiQBjq/txPCbIfA3WVuylkW
         luzTJp4Xn+qYFZdn4KYxP7ODrYrfLN9aRCO4KqbTz0uEwI4SPxhxkdhe3h1cQGdEEzGN
         PW5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712355; x=1798317155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
        b=wZC9Te51Pc790hARpmZOsQCpMhrqfeWlEJDp0TfL1HA1xenpL7IDYngQ2pPCXurk5E
         KEB3pREecXDEfGVzAP5qR4APRbSa3wu/lHWqlElu1ZXUUjexzIv+i4evKyoV+mQ4dIcf
         vXS400ExZfw76uzSYjPUuEYVJD1U7XiTIpRyWuPfEKu7nH/t0Ak8WhkFi+HeLpl6ZMyc
         9V/+0Aaznn2fsxTJftW0hQaQzfbC3j7uwdJ6csDHN6usUNJFmjjb48/oZAXnWSyDdgWk
         qOHM13kYtfXmgwv9p2VplFg+XsYllsP2RJ3Dc2tLHAsrCmfAim8owMuO0ngVc8zqnHF6
         nDUA==
X-Forwarded-Encrypted: i=1; AL+hErGyoA8+EvcRucpLm7JSmN3mSz6tYPNzT7ymF2YRenSkVSCiiRkP/vE0l9EAiHO47Y0n+9x7lv3BlowU@vger.kernel.org
X-Gm-Message-State: AB4q+uFG8/or2tH/A3Cch9ktQ6YXFKUkVfXy7e2uQJExCBQhmVZjGw9u
	7SiWnLS9iJ9ZIFuPr95FPnmWvDVtSwaxSfrjPFRyXwhH7coyEV7jqmVY
X-Gm-Gg: AZFdTZcjligdWhoVuFZQxia2hFoME4+4sGf+ehFY3k+TywT1//oN7NPbTOeqsVtqXwZ
	aRtEfxt3n+XNlzSeWxzd/6TuYGIgfPcaKrhU6vPMg66S70J7wZKLZhUkrO9jPCi/qqEu4o+jdkq
	iidxQZAjLx+9IkBrpBrEMLpK2syI1PKP7a3loYSuQBILSFNZTUqY7HfmJ2t3AeMw6iQsbLzSvG+
	7nnmWnYL/+HtWAvURFJ42qLVamsNaDSFHVO9M3/fMOJWp8qwDJ39j3UzApVo698tbDA5BOSCbU5
	O4W01MAu+uQMoICfC8JfVmAPBnYEnpNPmR+2lLch/5GZ22+UoXDvaGLfTIGVYU25y6da0l+cMos
	m4kN+yVcCzkp/gBB1acpLiVg7HSbsS2tv2Hnr04ADkge5Ta6zYbBHC/F2oVK12sXUMC3ycxfbiJ
	q6MUL0ujJrbDI/tVljMGEP3zlYPeWRWQs8u1V5kY0/gjoTVeT7DThJqAvMM+nIdIrP4mZ7kGMo8
	fS7ehWBJCd70yEfMofQ935T8MdcIHwJ3HGObFv1uPFjHZlunyzO76+KvqeQeeBbYnYysezUzQBd
	KJW0S9LR41laZFixtjoJ+ctB5Y/NNkltQ+mchPsdIyM4LAdXKrpNyOcLpVzZgETm3xnEHbVwqXs
	cAgIx0zb86y3YMzen+SkF73KL3Wa1C+O4E5YsK7lmZhk=
X-Received: by 2002:a05:600c:474e:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdb254e359mr48938425e9.17.1797712354882;
        Sat, 19 Dec 2026 12:32:34 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:33 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
Date: Sat, 19 Dec 2026 21:32:04 +0100
Message-ID: <20261219203215.343285-2-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

The audio codec embedded in the Allwinner A100 and A133 SoCs contains its
own playback and capture FIFOs, serviced by the DMA controller, two DACs
feeding a stereo headphone amplifier and a mono line output, and two ADCs
with differential microphone inputs.

Expose the FIFO interface as DAI 0 and the analog codec as DAI 1. The line
output can be wired single-ended or as a differential pair, which is
described by a property.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../sound/allwinner,sun50i-a100-codec.yaml    | 125 ++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
new file mode 100644
index 0000000000000..a4e0aa56a3eb5
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
@@ -0,0 +1,125 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/allwinner,sun50i-a100-codec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A100 Audio Codec
+
+maintainers:
+  - Alexander Sverdlin <alexander.sverdlin@gmail.com>
+
+description:
+  The audio codec embedded in the Allwinner A100 and A133 SoCs. It contains
+  the playback and capture FIFOs as well as two DACs, two ADCs, a headphone
+  amplifier, a line output and two microphone inputs.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun50i-a100-codec
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Bus clock
+      - description: DAC module clock
+      - description: ADC module clock
+
+  clock-names:
+    items:
+      - const: bus
+      - const: dac
+      - const: adc
+
+  resets:
+    maxItems: 1
+
+  dmas:
+    items:
+      - description: RX DMA channel
+      - description: TX DMA channel
+
+  dma-names:
+    items:
+      - const: rx
+      - const: tx
+
+  "#sound-dai-cells":
+    const: 1
+    description:
+      The cell selects the DAI, 0 for the FIFO interface and 1 for the
+      analog codec.
+
+  avcc-supply:
+    description: Analog supply
+
+  cpvin-supply:
+    description: Headphone amplifier charge pump supply
+
+  allwinner,lineout-differential:
+    type: boolean
+    description:
+      The line output is wired as a differential pair (LINEOUTLP and
+      LINEOUTLN) instead of single-ended.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - resets
+  - dmas
+  - dma-names
+  - "#sound-dai-cells"
+  - avcc-supply
+  - cpvin-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun50i-a100-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/sun50i-a100-ccu.h>
+
+    codec: codec@5096000 {
+        compatible = "allwinner,sun50i-a100-codec";
+        reg = <0x05096000 0x330>;
+        interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&ccu CLK_BUS_AUDIO_CODEC>,
+                 <&ccu CLK_AUDIO_DAC>,
+                 <&ccu CLK_AUDIO_ADC>;
+        clock-names = "bus", "dac", "adc";
+        resets = <&ccu RST_BUS_AUDIO_CODEC>;
+        dmas = <&dma 7>, <&dma 7>;
+        dma-names = "rx", "tx";
+        #sound-dai-cells = <1>;
+        avcc-supply = <&reg_aldo1>;
+        cpvin-supply = <&reg_eldo1>;
+    };
+
+    sound {
+        compatible = "simple-audio-card";
+        simple-audio-card,name = "sun50i-a100-audio";
+        simple-audio-card,widgets = "Headphone", "Headphone Jack";
+        simple-audio-card,routing = "Headphone Jack", "HPOUTL",
+                                    "Headphone Jack", "HPOUTR";
+
+        simple-audio-card,cpu {
+            sound-dai = <&codec 0>;
+        };
+
+        simple-audio-card,codec {
+            sound-dai = <&codec 1>;
+        };
+    };
+...
-- 
2.56.1

