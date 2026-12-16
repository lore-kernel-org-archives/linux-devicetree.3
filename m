Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419800;
	b=rT115pA8yz4CtWVVdmMfVyPoq105Wxn/AThxN8D7dTOY7MGELedy8wH5zFosWujTVdPF
	 JqPFxzEqzb8Q7GivgFSGH9W31YWXBI+W+c+eQbj92OWHYbEObhSk30NguQhm9K9Shr0VQ
	 tcx3S1kZExXtByT2Cn2FcAYkWaDwyan5YoB9wNkpsvOFPA6mp7DwiuNugBbC2vVYGElS0
	 iYGzRdi4e2doLiAeN6QrKP6hehMbAwow43T45mZkD8sM4tUaOk5VR+CjDlTWD7aI+0WH2
	 hu/4oiHjIO6Uh9I+STvKIfdXlInej0puq5frvgL4qbct+kg3AtsoPXB2uz0nilH7Rhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iqaHzaexDEn7uu1cbhh2B4R0XJu70vLuGaaQU59tnXw=;
	b=w3yK/EwA1zJRgFAXm5y+FV6AaSiaiZWC7q0W9FfS9XiJTamMY6b+meNLSGX09LbSsHcd
	 JpMqCzv1Lsz5tKlIUj9J3eoUt0SP82ZfjwXzeIxWxJOZZ7D0K6/CHXx2rdgNZfPwcfhqw
	 dhKsiOl1vHzBc3HigsK2jm7/s1GdK+CXUr1DVZncAUHm07p04H+E7424tSkZMMsVjI6Hf
	 o7PcTvSzbC+1EIcPSw6yneUr1oCSou+HAFzY873Z2WErZGkZwxyGneSPkMgUgly7/GdWX
	 mSBPnJrBT6h0JfFDyxUgysrsuLWUNfGvqdO7Pg75VOoiML2mJt6xmDPBkMG0OI/ocwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gnUk4nkD;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E44606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E44606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gnUk4nkD
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1281393f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419798; x=1798024598; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqaHzaexDEn7uu1cbhh2B4R0XJu70vLuGaaQU59tnXw=;
        b=gnUk4nkDQC63oxETuqsvRaPFlt/DszDx3DC+2Y1hVnl4AmeIIDZqB2sFqi1XGCbTmG
         g6JJEQWhzKonH1/ok5M0ikNveGwcNXhfpku3BRYJWZNt0XoEify7RUhtm6iDZ+UQkYt4
         JwAZMEU6uULdnZSZCWsRpqDqEQ3ypGaUA6F7IJXmBZbZZPLXsZ2aUl3mUYzsmI59s0LL
         HfMxTo1UyaopVWZb5j6MduQwFz4uRRY10GV3ovAxjekkG3K/b/K8BPHiBS48zjQ1uYET
         j3qLnPOrMDRodaAKbiByU48vSh9zaV3u39fbAjB6fHeAXwerNXNxTxO1xRqAB8jGsvWD
         SkWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419798; x=1798024598;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iqaHzaexDEn7uu1cbhh2B4R0XJu70vLuGaaQU59tnXw=;
        b=ovisqI+nAT7qg6sd6QaxP7nldbt6N9p95SXWmXIj3AMHqarpENFlt6+Xhurmuwr9es
         xsXnPzKsDmSAMnj7+JchKsppP1X8iOA6H8pN17X9IQzB7ps3QRqFwEcLKmcU6o0n/rlA
         L0v8rDnl4DFt3jzJ8Dw5ordyby3GC+cB48jKMldNe8HextZfCtRqRJIgotcfg/DvXJFq
         Zo2F3G1NVHAfYL0Znb3rx8jbE9mU8G4yZTbIl9Kc6ruxwtQC4d7IlYNdp8qn4go8WJao
         qZVxMPLFTGgn3VdND+1c03yrxgdlz8EyfW/z0D+48m+KUOYUeKrwJSldDDOrZx67TS8n
         zNBg==
X-Forwarded-Encrypted: i=1; AL+hErH78zIBpsJ5rOwx4fS8XNppLkO+MXP1yg88wB6iMN1zh9NFcZn1ufkkBNr9tvPIT+c8ZaIdz9nx2Kpu@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ38mwztpEQ5/BbrpRLSna3j2/r+98g7dUGxavxE1+gwPgAZ+L
	v5ndY3BwrorQWKsld/VBNhn82+/gqKR4+eSDlvc+APS++9zjd4O9ZA3Hx9auQiRHgSs=
X-Gm-Gg: AZFdTZdVOjxDHC0TqkLU0HimjzQ5diNdGMxTROod8A909dPjLHeoECZF36jMVPuyk/k
	KHF88/DIBeM0EedqKp6MNzDRW1CZjcdul9zw6kBtEapFVbkEGWHLVi0IjbiJe6fIl17JQyxzZhL
	f4ZfAfOHeoxz3Zuhr5Xa95/K9ZptUbGd4yIgXrEScMB5bcjUY+fS0R0/ZirXawNpYmrxBrvrV5c
	DbK6u4btpZiyBzJf8pWii77Fj0MVhELqd7sC8kKO+Xpc406p7LRS5PPef3Fu+fT/Q8QcatOKBCK
	kCgyKpM25jaVg8yXuzTvjBBu//HohkKJakR+nq2o5tcArKfN+CVwdxw10Bl5RRJnj0Kf+5ujhBb
	5vPSCstJmsmPZmwfCRFBw404jDujIX+ETUWgH03ggE1POa/tosm/FOhXjsTgX/0jdHjYzyIMp2Z
	9cHOEKZ1PpefdOij/SUwAr/yCZa2ig94BtKVlemW+AvOfoXAf7L8AghM3g8/+OQjhX8cSLLDw/u
	8CZrXI20qzyo7hhlwTZ8Lvhsf2nyN4DRjzRdcRA9PH6fvOMz/Op0jdqunkEJe+tnLdvQSL27S1n
	nusavIrQGR7E0TpIeObznUrfLYJCeaD51vrczRgRAsAjAsWe
X-Received: by 2002:a5d:64c4:0:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4ea7a791e04mr3275780f8f.6.1797419798538;
        Wed, 16 Dec 2026 03:16:38 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:38 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:25 +0100
Subject: [PATCH v6 7/7] arm64: dts: amlogic: gx: add AUDIN node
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
Message-Id: <20261216-audin-v6-7-8589dad916ff@baylibre.com>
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
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3120; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=X7Zh74NXo3niJ8L4QUD72uqNubbsMRjqTfQmienAoyY=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxTw7qt+cEIxyNV1pF2B2eu3bDXtFZth/Oy9mGVqve
 Xr3gxjbjlIWBjEuBlkxRRaW6fd+F5SqPTROOFkAM4eVCWQIAxenAEyES4Hhf+idK/Jfc3lmvj+l
 ZlbDIZWXX2j2eFb5BY2zIoISXV5KBowM21x5Fjy9ustKJnVRotkapVTlc0YtoXw90z2v77VwcbF
 hAgA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

AUDIN provides audio input support to Amlogic GXBB/GXL SoCs.

What's missing after this to get capture support working is to connect a
capture capable codec to the SoC. For example to test these changes an
NXP SGTL5000 chip has been connected to an OdroidC2 (GXBB) board using a
custom hat board.

The following additions/overlay are required on top of
'amlogic/meson-gxbb-odroidc2.dts' to make that hat board to work:

    #include <dt-bindings/sound/meson-audin.h>

    &sound {
            audio-routing = "AUDIN I2S Formatter", "AIU I2S Encoder Capture";

            dai-link-1 {
                    codec-1 {
                            sound-dai = <&sgtl5000>;
                    };
            };

            dai-link-3 {
                    sound-dai = <&audin AUDIN_FIFO_0>;
            };
    };

    &audin {
            status = "okay";
    };

Then, from userspace:

    $ amixer sset 'AUDIN FIFO0 SRC SEL' 'I2S'
    $ arecord -l  # find the "FIFO Capture" device
    $ arecord -D hw:0,<N> -f S16_LE -r 48000 -c 2 /tmp/in.wav

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi   | 9 +++++++++
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi | 5 +++++
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi  | 6 ++++++
 3 files changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
index c1d8e81d95cb..76ce1a561ab8 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
@@ -436,6 +436,15 @@ watchdog@98d0 {
 				reg = <0x0 0x098d0 0x0 0x10>;
 				clocks = <&xtal>;
 			};
+
+			audin: audio-controller@a000 {
+				compatible = "amlogic,gxbb-audin";
+				reg = <0x0 0xa000 0x0 0x400>;
+				interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
+				sound-name-prefix = "AUDIN";
+				#sound-dai-cells = <1>;
+				status = "disabled";
+			};
 		};
 
 		gic: interrupt-controller@c4301000 {
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
index 5c2fe9dc4f80..4dee8ac71dae 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
@@ -84,6 +84,11 @@ &aiu {
 	resets = <&reset RESET_AIU>;
 };
 
+&audin {
+	clocks = <&clkc CLKID_I2S_SPDIF>;
+	resets = <&reset RESET_AUDIN>;
+};
+
 &aobus {
 	pinctrl_aobus: pinctrl@14 {
 		compatible = "amlogic,meson-gxbb-aobus-pinctrl";
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..5b7c1addd30e 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -100,6 +100,12 @@ &aiu {
 	resets = <&reset RESET_AIU>;
 };
 
+&audin {
+	compatible = "amlogic,gxl-audin", "amlogic,gxbb-audin";
+	clocks = <&clkc CLKID_I2S_SPDIF>;
+	resets = <&reset RESET_AUDIN>;
+};
+
 &apb {
 	usb2_phy0: phy@78000 {
 		compatible = "amlogic,meson-gxl-usb2-phy";

-- 
2.47.3

