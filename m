Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619028;
	b=ymvl2Bw8LJwr/5fwkQagURwKtDEzJK58/eHdRMHmgwijMABZsU3E77G2bJJWHlsFtJJv
	 eu0+0FtFpHlMZPQhh/agEw3TbM1K1vsf/Zat/NaxYElFCTSgJ5xjnJOXi6XXvoZT2dIUB
	 em/0d8jHF/LbTsbcgeot4erLd6t0rl8C9d41IOPoc5x/hkXpWXgFuzZIclIsNYFV78Qle
	 NhkzSSoafsiIExzioJXFuA7B0un7CFkhe3Z9NsCiENix1hubw2FcJBcLLvGyi5aW7lNrJ
	 CjZWI4yW4uwpHFEjCP70A0S6gMUZ9uoe0Qte+pYM2JASphGY2jsvDOrtwanM7urWvQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=hatxQBx+wWupw1FVr/uPi1oM1pNwLw7o8VKi8OwBLwQ=;
	b=K9J1icHZYiVKZC/qyr7IRUnyT7Xb7jUP14j81yj4VvZB7rBeIRaSl5h7ApdsNg6267fJ
	 9jROfuSQHYNYNGyatyGlr2cGeW3DvxUF5tsKNw+JaYY9F9/KQhUDhTpAWHus4oiZP05a8
	 hhkvcYUeXnRVhiIA6+Xx663GLiCh6KvC4g3lOi/9zaw4aCvS0LAtu8waMp9pEhU+kJ4LY
	 UZ06VuZXa7TticpmoVRKymIwtQKtw1VtwhYb04+W6WCPZR47xCPK8+g+0lS+vZWwCWqfs
	 vZIiCDXEUabDzZ19ZedU+AvZSVt0doB7F6wS65BiwOujx88qJBIzuiMdf1YYgvVBdtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pl39vL54;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A81606A691
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A81606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pl39vL54
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so47990885e9.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619026; x=1799223826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hatxQBx+wWupw1FVr/uPi1oM1pNwLw7o8VKi8OwBLwQ=;
        b=Pl39vL548PwPShWwfvOzwYCtW8Z/J+VSZkPiq3/2YrrKUDDqAMFDdHe2m85xWI9n/W
         bgutH7cmGl24CfBTGWUdmNmv17wqKQh+hfmU8h+OJW40xH4LRAMkN6+5MkdA5zuRbU5g
         XQOLW1LsN55UY9LpWLfwAx2bDBezvAjjsMwUUZTJcI86qu0FjbtN0r821WYlwEFEUqY+
         bXwW4Gm05W5oAdoxGIlukTDzIXqw1jXeTaLsHiMGe00e2IqeKmM8H6imP5BZ9R8UMXEP
         6WM562q1wZT3gIDQVWl/IWojPK94jbdPIKASTYVjWoGa3/s5oC3a7nxrFiqBn4OGZPoK
         1ueg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619026; x=1799223826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hatxQBx+wWupw1FVr/uPi1oM1pNwLw7o8VKi8OwBLwQ=;
        b=k4+ZbDQZuThJLQ66vQ/ir3Fvc6yAoAyVNICVqB1JEZ3kBMEhG2qDIrJfmtFKm/3IWA
         I6zssKp8DZoGlEcfso3LmDDZHERhK0ffceW7qbhtCuRKG0Jo5v56bvrbmIOi4OAbqZth
         kA92MTRF5EuhokRSzUfaqfQI4lkHqSmiTyeEEAOPcU9Fz5RdCFjbxf9Ajg/faG2yXbRe
         B2Wv/DaVkjziH2inQ2mr9UgWZBPsOTXtv07inZpq4h0d7gxr4gvH1Wg6uLWDetd/advk
         RXFcPm3DF4VJFmN52JFyD3knkn8u+1Jm79hqVXbuhduWMHbM1eJ52XsINRAdUgBKM3NU
         hC0g==
X-Gm-Message-State: AB4q+uFixjkm5HK52D8B/rIcv+5ASV9XjSoEu7TCd4e5cxw4C9I7O+Wh
	zkp2+qY5F6Bgk6/ZShz+Y3/jZYm0cWaCKi1U9MDMzf35ORv09pWj9OnV
X-Gm-Gg: AZFdTZcAKoXwfWIZFRl156p3PNCZb3uCusS9j3Yge/v49SYrgBkngkR4fL/EeCI4WaB
	5UM2YnW8BjcpFVfpfUIXjshDK3s78jukSu7K/Gy7gA0o33JVKrjUtmYcmF1Ll39aEFh11mglPq0
	n9+g2IbElj0is/cgpeBzE4EMJyRMQNC43NC3jhMo4KeBdCH3oI7Q/6ao+74HbJfgJRfEUv+wOem
	CD5uqw3zI9P2Dtkh7A7lDvkNstjec2Ww4HjgyGgDeFxSDzFlzZ/WcqWDY0K7s+ccdXWEnCgek/D
	xXD0QiXF6hR2hrZTo5Nn7wpqg4C/fa0vb50nBIUM9IyXMlphKbpjftDJ6qhcRA89jfJxWJ9LwAs
	NW+NHRRxMsx42quXV+ZFw8NubXPz8GIfndb06X1wt8TJfedcp2NLKt1eoqSIBVQH08pgEk3eT/3
	H6UdpLS8NxDDMRysSD1tdSm/OHNTUulJyXILBnzAG0CndixSrtiUKG26A0DpGLmGdf5P5B7oC/6
	nuqu89y+34/k3n+IYCFqwP574QWCRkgJfOfRh8LQ0lCf3mPSKT9ZA3/LTHjuUkk/KE/v+eOvVg7
	AeNNg33wgqCy4DeExubn8ScLk6rZ2EVQaM/lRRJu9vv4AeJ2
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr443170545e9.8.1798619026233;
        Wed, 30 Dec 2026 00:23:46 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:45 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Date: Wed, 30 Dec 2026 09:23:30 +0100
Subject: [PATCH v5 3/3] arm64: dts: amlogic: add Magicsee C400 Plus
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
Message-Id: <20261230-magicsee-c400-plus-v5-3-6e6472dd33ee@gmail.com>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
In-Reply-To: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2

Add device tree for the Magicsee C400 Plus, an Amlogic S912 (GXM)
based TV box.

- Ethernet uses the internal PHY in RMII mode.
- The SD card detect GPIO is unreliable (electrical noise on the CD
  signal), so broken-cd is used to poll for card presence instead
  of relying on hotplug detection.
- Bluetooth (QCA9377) is attached to UART_A with RTS/CTS.

Signed-off-by: Josema <jomadeto@gmail.com>
---
 arch/arm64/boot/dts/amlogic/Makefile               |  1 +
 .../dts/amlogic/meson-gxm-magicsee-c400-plus.dts   | 40 ++++++++++++++++++++++
 2 files changed, 41 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/Makefile b/arch/arm64/boot/dts/amlogic/Makefile
index 369c435f03d8..18feee7a4d68 100644
--- a/arch/arm64/boot/dts/amlogic/Makefile
+++ b/arch/arm64/boot/dts/amlogic/Makefile
@@ -76,6 +76,7 @@ dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-p271.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-xiaomi-mibox4.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-gt1-ultimate.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-khadas-vim2.dtb
+dtb-$(CONFIG_ARCH_MESON) += meson-gxm-magicsee-c400-plus.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-mecool-kiii-pro.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-minix-neo-u9h.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-nexbox-a1.dtb
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
new file mode 100644
index 000000000000..bad9e112975d
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/dts-v1/;
+
+#include "meson-gxm.dtsi"
+#include "meson-gx-p23x-q20x.dtsi"
+#include <dt-bindings/gpio/gpio.h>
+
+/ {
+	compatible = "magicsee,c400-plus", "amlogic,s912", "amlogic,meson-gxm";
+	model = "Magicsee C400 Plus";
+};
+
+&ethmac {
+	phy-mode = "rmii";
+	phy-handle = <&internal_phy>;
+};
+
+&sd_emmc_b {
+	/delete-property/ cd-gpios;
+	/*
+	 * The card-detect GPIO is unreliable on this board (electrical noise
+	 * on the CD signal causes the card to be missed at boot), so poll for
+	 * card presence instead of relying on hotplug detection.
+	 */
+	broken-cd;
+};
+
+&uart_A {
+	status = "okay";
+	pinctrl-0 = <&uart_a_pins>, <&uart_a_cts_rts_pins>;
+	pinctrl-names = "default";
+	uart-has-rtscts;
+
+	bluetooth {
+		compatible = "qcom,qca9377-bt";
+		enable-gpios = <&gpio GPIOX_17 GPIO_ACTIVE_HIGH>;
+		max-speed = <2000000>;
+		clocks = <&wifi32k>;
+	};
+};

-- 
2.98.0

