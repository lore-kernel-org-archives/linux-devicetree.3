Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007009;
	b=MpiAiWbZbLmIIEgYXFoSY3sZFph7WfxpNJOijNCon+8wYRb8e7BbhJDNgvTXcyKEFHIl
	 FH1w/VGzdyOdbzc4PGV1+H6uRwmwF+m0k9oATGmgIniZAPRJJjVNNtnwAkoyKzU8yMI4c
	 y+GdjgQHcFZDyU1eWWOStu6fIVBDyKAFdSSqWr33CF134eGQRgOx051PiqifuK+7W8ekb
	 G8PVTqqoedVTpddbWBPYGgbDdZWvxr/TbrEHXFNiUjLIm2TKGPNVA0XdM3SgshfEYKH3m
	 bcC5H+QlkpIfqDdmz26CgsjYR1UK/qgkoNppYhXL85qLqy8/KO5AM+Q0rGwflHW98jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7fJsF/zf2G5fKwulQiTzt5VViB80Y75Y9xS2/oVM9HU=;
	b=qFt1+PzokY3FPK1U9us/znS4pEb8E/4sj2JcI4uIGqO+qWTexkvGMTaqqOyohs1a6wYx
	 zU3hTQAkO/msuYb/OTonJef1fpsEK+5jZq2XtZtC/BlGDNT1MC1mMRPi6ruE90RukXyyH
	 jxZ4EAlxD/usAHzxi47USaOyfBNq2yA7GPSvLGabN+/6FSE2LdLm2C0/jLjpdVJuYbFl2
	 EPz4UYv66tEg50xaP8pxKoVdyeFTkvu59vfOhg1qRzb+cGHHdrk0QUo2mNssmxjPsgDUW
	 6aE56QlGnvT9ZYtZpcRKHQ7smYv141DW+MP4pdlNJb/IXDuPv+rOvZbpGaRZvzAW0MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IYy+Bf/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CC8606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYy+Bf/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D0E81F01563;
	Fri, 11 Dec 2026 16:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007009;
	bh=7fJsF/zf2G5fKwulQiTzt5VViB80Y75Y9xS2/oVM9HU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IYy+Bf/HxPCB7lN9DpYqADsiIjfxwKdYt3/yv89swA6B1tu4FCkLhz3XyoAugQ5UH
	 yBJDxV00mMtib0dqPvM3b15BTYaZMDvd/KOqhHDTzfTq4YaB+8B5USH1KN0/TfvpRg
	 GkDu3VzhApxy/MOfdH4ky1N5RnKO3lA1jhtjbcXCa321cNLD7cIwUCJ6N3LQJl2IgE
	 iEop9Q7yIisJf1aAGGrfWldTtYYJa+05Gd752VqVQy/EzEDibEgmScljjzguRI69xM
	 D/eD3a+4RS61CPT9CUK1VRLNGGyuaI+ZhwlW0AeLMnMieTNttbsx9KQsMwepzyozrr
	 pDiQ1I+hRFedw==
Message-ID: <sashiko-outbox-263975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: st: use the LTDC kernel clock on
 stm32mp235 and stm32mp255
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211161237.1651668-2-dario.binacchi@amarulasolutions.com>
References: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
 <20261211161237.1651668-2-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:36:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: st: CK_KER_LTDC switch may regress LVDS on older
  SCMI firmware
- [Low] arm64: dts: st: missing Fixes trailers for LTDC fixed clock
  commits
--

commit 55a9093c629e047077513b9d45c3fad785c05bcb
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

> arm64: dts: st: use the LTDC kernel clock on stm32mp235 and stm32mp255
>
> The "lcd" clock of the LTDC is a fixed clock, so with the RGB output
> the LTDC kernel clock is never enabled nor set to the pixel clock
> rate, and the display doesn't work.
>
> Use the LTDC kernel clock as "lcd" clock, as on the other STM32MP2x
> SoCs, and drop the fixed clock, which has no other user.
>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

[Severity: Low]
This fixes RGB display output on stm32mp235 and stm32mp255.  Should it
include:

  Fixes: 84b78bc2cb14 ("arm64: dts: st: add ltdc support on stm32mp255")
  Fixes: 5ef22cf564d5 ("arm64: dts: st: add ltdc support on stm32mp235")

[ ... ]

> diff --git a/arch/arm64/boot/dts/st/stm32mp235.dtsi b/arch/arm64/boot/dts=
/st/stm32mp235.dtsi
> index 7a87c344a4fe3..11e6d3b055357 100644
> --- a/arch/arm64/boot/dts/st/stm32mp235.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp235.dtsi
> @@ -7,7 +7,7 @@
> =20
>  &ltdc {
>  	compatible =3D "st,stm32mp255-ltdc";
> -	clocks =3D <&clk_flexgen_27_fixed>, <&rcc CK_BUS_LTDC>, <&syscfg>, <&lv=
ds>;
> +	clocks =3D <&rcc CK_KER_LTDC>, <&rcc CK_BUS_LTDC>, <&syscfg>, <&lvds>;
>  	clock-names =3D "lcd", "bus", "ref", "lvds";
>  };

[Severity: Medium]
Can switching the "lcd" clock to CK_KER_LTDC regress LVDS displays on
stm32mp235 and stm32mp255 boards running older OP-TEE SCMI firmware?  (The
same change is made in arch/arm64/boot/dts/st/stm32mp255.dtsi.)

Commits 84b78bc2cb14 ("arm64: dts: st: add ltdc support on stm32mp255")
and 5ef22cf564d5 ("arm64: dts: st: add ltdc support on stm32mp235") added
clk_flexgen_27_fixed because ck_ker_ltdc forwards rate changes to
FLEXGEN_27 (CK_SCMI_FLEXGEN_27), which did not support changing rates.

In drivers/gpu/drm/stm/ltdc.c, ltdc_crtc_mode_valid() still calls
clk_round_rate(ldev->pixel_clk, target) and returns MODE_CLOCK_HIGH
above pad_max_freq_hz (150 MHz), rejecting even preferred LVDS modes if
older firmware exposes CK_SCMI_FLEXGEN_27 fixed above 150 MHz.

Even below 150 MHz, ltdc_crtc_mode_fixup() overwrites adjusted_mode->clock
from ldev->pixel_clk, leaving DRM vblank timestamping with a mismatched
clock rate when CK_SCMI_FLEXGEN_27 cannot match the LVDS panel rate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211161237.1651=
668-1-dario.binacchi@amarulasolutions.com?part=3D1
