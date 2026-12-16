Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419793;
	b=nz2Uztj7iy8QPFQyFXJfQZcHsR8y61pJTKNlU2fwa5DbrXRITuwnNmJfdTj5UwrT6Bre
	 moPpdk/ZuzOdwofm760YdSoBTmRjPsLLvCbx672U0aECvlTyEIF1OtP9J0uuO5gH2Z6B9
	 9dULIwMsRnrIQHj2yYFCljMX1dLVQjV+ckJusIhBJKCk0o4NNwPM+1Todf2obNPFHgHUq
	 kuQJiDgQCMY34iXSfBcHxyVDSDlpaFFirMbOBOqb/yhibDsctGJTR3utd8wQx7ZaPNUHS
	 NXaT+A82urX028ZMaootaRB6G24XSrgJxk3rQ74upnriXzDvsaJV8Qn6Kbhv+gBkosg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
	b=twSsPSkY6iointTpNg4V6Z+oipXTXD8y3jP3WDA2tdYAWjQSqubXwGbterr4WOOzp4Tl
	 TznjG/1xdpy0iGmS4F4XxYBev2uDw2p0hjM+NMJUYP4BL6NnM7pIu1FFNYccPtDdb4Cbd
	 3TXblfrjnWE5nrYelU36D8T1uwSlKpeN1AVpcqAL1xa+yc4u5tgj+doF2BpD+9MevsBaS
	 SFGlN0riplLSgjDlZ5sXswoJy/11orCj+KWVruPMIgWsf6JAJoG3VDGIAkiKAPCUua/fW
	 cR/0JJB6arpMZYa/+2+8H6Po6CrWu58xki5EDiTsfD39OKA/yjrDGZajkGzB94oznGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T7ZefJ4v;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7538606A327
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7538606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T7ZefJ4v
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1101345f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419791; x=1798024591; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
        b=T7ZefJ4vrLgMZ3X6XiKx8RATiHBCd0n6xT3BLPWtAX6VvlNrledMv7dGoV0OyhG4Ya
         bvL3gh+WbYKJIBiYMOgH/OpSn85E9QGv585eec+yP/g4h7dVFf/HtzfJemJ38q7V1Qgy
         Dq4qEX3aw+EOM4ClYH35YptE5u06yArob69G6hRH1WYEthCzUCQ6xlT94ULAPKNhNPIb
         njPJMo2a7BPat64gw7nai6dQEC5q05OInNrAy+rev4Uq1ctrBmkRqSt1OtAyet+/1703
         fbNtm38xtSGvloGAQfypL40UuEN0MrqG+dVy+l6oujvgTwKETfz7jF8P4lXWJKDFBOWS
         JH/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419791; x=1798024591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
        b=W5MSJkO/OAl8k/V9+NKwKs+QXrqmOEEvsIK0qEnlarGoyADuhgfGmSeuvynBrUcxXu
         J0tEbHljYFhqMsv3GtmhEPnxATonoa8qzxhI1n8b1vcgrcdsVSgD+hyNezf/P4QTuAza
         KXTOpc88rTCUDIf0oLvcc9VMU05O8Ad3+9embmSVr6RVu5rqcVhgpCpQdKpMX49X3TUb
         HQR3enPLogG9FaMndOsvUvZPeRMZvv6uzEjMBrQ1re1sQi7xQHJ7/swaV9ayLE/O9Jjs
         ++35J7EijaaXtoed9cxYmzj37PLf7dk9XA6psFtnc5GnHNohGSFXvD5OfP+0rFvkEB6v
         4bUA==
X-Forwarded-Encrypted: i=1; AL+hErHjjQzQHYvNimjX3+k3YcGEsrkAiy30hh/28nQmnWSll98Z27SMxaM4sVgZSs4awitvLIN3A4gWmSOV@vger.kernel.org
X-Gm-Message-State: AB4q+uGa5Kqt5VTcD1ZRCXqWsn41NwttLgXLHZohA5lZX9aBWhP439kH
	zMLeeslAn8Xjbs2wjooh4pcc4Y1s/oAPzsL27EJequf2gC3d3+SbW357nPiJZpnHUEI=
X-Gm-Gg: AZFdTZd/puep2DOQvj+m1imuRQF2lY6pICQm0s6GjXM7AbNqHTw4YVm3xhLvx9u4gNo
	uQ45B2C7pVeElSEmv24lWxqnibccu1dSJCdQVaUiEmcqz9KO3h17sRkPF+/AyL1hiNLw+nu+Xzh
	HcChtnpxHX2wV6gYnxx3Vw32BH//YTH6bRBN8ijsJyokBpltMm9cUKSjW+dVRMJXkoo/FHc5d0y
	J2AAU8sA16WrBn89aoweDIMJ6srZrq0ghYtP4k2x5S2uTY2fhlAOhC4A6v2b2vkb5Bp+cfeNAMy
	4jE4jghBRCJTu344kRZLvUQj+ByLcCQ/dw7kMcoFTTZevSev+xrzKmBxP+VKhE9qp6GhtdVpKms
	IOiMuWuGqDr/CJ/2drMd+8V9BWLuB7dTzL6zTGqaXG4K75owqMeczx702LCeDIz63tQ5GUPmmin
	V1YNyAdPZ0ASA47D5JLRPYzkLoe6FClpoESLCFNMB4vnFA94cmDWIKsP2kOQQtmEKECBY6ylFWh
	vEBbIowDoBH1zTCs6Kh/OyCJTJUvw6JsjhYtCKVPOA2HXY7Ky1ok/dK+WiRFJMuFV0mZnVsUUyt
	OtnE6a6SRiToHOa4e5FQldyonjerRp4LQPJEDFE7Q2nf+Qs=
X-Received: by 2002:a05:6000:288b:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ea5d283219mr3795984f8f.30.1797419791217;
        Wed, 16 Dec 2026 03:16:31 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:30 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:19 +0100
Subject: [PATCH v6 1/7] ASoC: dt-bindings: add amlogic,gxbb-audin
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
Message-Id: <20261216-audin-v6-1-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3684; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=ARkz2qe14kdTUIl8XiIJtusjVMgWCLZJUnJgvRR70lQ=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdzumdyCjOfvJV07/2j2raqd91+UzI/ay/R3wdsLD
 ccb72xf1VHKwiDGxSArpsjCMv3e74JStYfGCScLYOawMoEMYeDiFICJzDvByNBi+4bxALPG34o9
 P/J++jcHThZqafbcKeYtvS5r5d7kOX6MDL+c98wT7zKf8/s/x7F5UnsmKHJ9t7G/YFG71zVP7rd
 IETMA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

AUDIN provides I2S audio input support to the Meson GXBB and GXL SoCs.

The AUDIN block on GXL is identical to the GXBB one, so "amlogic,gxl-audin"
uses "amlogic,gxbb-audin" as fallback; the SoC-specific compatible is
added so that differences can be handled later if any are found.

Add also a header defining the indexes of the AUDIN DAIs selected through
the sound-dai cell (FIFOs and PCM IN/OUT).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Note for Krzysztof: I kept your 'Reviewed-by' because since the last time
you reviewed (in v4) the interface is basically unchanged:
- I extended the AUDIN register range to 1KB based on an offline
  discussion with Amlogic engineers.
- I added an header file for the DAIs.

However if you deem that you want to take another look please let me know
and I will remove the 'Reviewed-by' tag.
---
 .../bindings/sound/amlogic,gxbb-audin.yaml         | 69 ++++++++++++++++++++++
 include/dt-bindings/sound/meson-audin.h            | 11 ++++
 2 files changed, 80 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
new file mode 100644
index 000000000000..19f40ffcda4a
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/amlogic,gxbb-audin.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic GXBB AUDIN audio input controller
+
+maintainers:
+  - Valerio Setti <vsetti@baylibre.com>
+
+description:
+  AUDIN is the audio input block of the Amlogic GXBB/GXL SoCs. It supports
+  various input formatters (I2S, SPDIF, PCM, HDMI) feeding three FIFOs that
+  transfer captured samples to memory. The sound-dai cell selects the DAI.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: amlogic,gxbb-audin
+      - items:
+          - const: amlogic,gxl-audin
+          - const: amlogic,gxbb-audin
+
+  reg:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AUDIN peripheral clock
+
+  "#sound-dai-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - resets
+  - interrupts
+  - clocks
+  - "#sound-dai-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/gxbb-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/reset/amlogic,meson-gxbb-reset.h>
+
+    audio-controller@a000 {
+      compatible = "amlogic,gxbb-audin";
+      reg = <0xa000 0x400>;
+      resets = <&reset RESET_AUDIN>;
+      interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
+      sound-name-prefix = "AUDIN";
+      #sound-dai-cells = <1>;
+      clocks = <&clkc CLKID_I2S_SPDIF>;
+    };
diff --git a/include/dt-bindings/sound/meson-audin.h b/include/dt-bindings/sound/meson-audin.h
new file mode 100644
index 000000000000..3003e83c920a
--- /dev/null
+++ b/include/dt-bindings/sound/meson-audin.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef __DT_MESON_AUDIN_H
+#define __DT_MESON_AUDIN_H
+
+#define AUDIN_FIFO_0		0
+#define AUDIN_FIFO_1		1
+#define AUDIN_FIFO_2		2
+#define AUDIN_PCM_IN		3
+#define AUDIN_PCM_OUT		4
+
+#endif /* __DT_MESON_AUDIN_H */

-- 
2.47.3

