Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945463;
	b=GdfVqeeM+ciUmSr7/gxwTw+JNU+A9Vj3F1M7ocasVRRcr7OxbLvyoevs0vYOH1yVvj7q
	 PWvBigmIoptc7L/w7RwUTH5JP9LeXgjss5dsT/7pQxUMZd/stYEWVQDypk8NgzwvCjCna
	 JJOJ1WtMp6zCjfzH8rIrZy3GYknSSsiq1Qn+g03mfoNh3fO7ByfxJhl/IMeItwH0T+bIY
	 WcmuL7Qy8UeC+QXcejiYXKmvhIzA4PfPz62SrXTywv02NdB0JpMnpjg83cGoqWXWYpaUq
	 qtkmZo8i/1mX1wq0FIye0mCPZ/seYTq7pFBxL/9TkpuO5tsnEOhDguysZjb/V+XFgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945463;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bVRtQA2qVpIsgtLfe6Cv7Sxeo3I/OVXdmqLDZQVNWNQ=;
	b=RRWsF/YIX0BChmCOawR+nF5fWQHtHgydlgK4twWy5/FKZ+riq4oQFd7lENtpUKZqpkY6
	 3YgLVQ/Aw+/ov7GMexUlumXApH9DFAo7b5yE2Z0ih35qF3rbJISxRxt2w+Y3uLh4JkOHZ
	 SS0vZFbinDXRrPTm32DgsGh+1u310/tX09xs2u6X4LXbA9Hcpxdu+2ZbscyDmyyR2chf9
	 FsHfE0Z2L/PNXRl07IutB4h+CC4im0RD0uhhYw2zMt6yqoWpSDQasxgvMdKHUfrPocB/Q
	 3JX19ZZpOQkcPRfy1rqcWW5vwnVbsCsi6uJF7VnOkWEOcgHIE0H4bLGas8K5uIToPLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKgiQSdX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F83606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKgiQSdX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 331641F000DE
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945463;
	bh=bVRtQA2qVpIsgtLfe6Cv7Sxeo3I/OVXdmqLDZQVNWNQ=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=BKgiQSdXEAS2pDy0jySGc6b2Wo0QmFd3PnoyX+9SOvFu8atN6GCbR4wYxZ6Bvckll
	 3KzRBPSswN0W2Sjk/2xupYRloZDkF2/o4tZNb7Mf1ROKQrnqc/ZSRNUHPKiT+PZYHx
	 8me4bCnKiV7GbYKBzxn+Fn4WEQNyBmZEnV/WwcFY5RrIczhM8IWp2Ygr5BydV/ODeS
	 b5nVVpJc0OCr0ZDBOzOYGFZ0Fe5znyU2p+KCis6A6k4OmGCCE6y60M2DTs/uIiWxLG
	 ltiRbzEJT0UDoFMNxeIYCTi9PwaZ2JPOI2NOVgGwi54TspRea6f94TBrnmw40Vguop
	 Ryhb8XYwYuOKw==
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7dbbe2c9569so236672137.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:17:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEBiKYhAqeC3+H/90AWL4t+B2ZjIKweyl7O8AQ7DwD9SjrNPP6o0EsyF1AjCFBA/ioHm3kCYlYRZViT@vger.kernel.org
X-Gm-Message-State: AB4q+uGvF+U9MTXgJnRhnN6hlBYgsm30EYeq/6FQremXK6ZEz61+Oqja
	kaJK5TiBBQqRVrjYYtixnCSGp/iXfdg6p/BnBuwMFrGRea3/vwayW4O2g6Spv/qegXO52fWbfTG
	rY0Bx3hE3wssQy4nbvO3sfCwgX6umP3c=
X-Received: by 2002:a05:6102:919:b0:7db:58dd:b9cc with SMTP id
 ada2fe7eead31-7ddc00f7dc9mr536229137.31.1797945462295; Tue, 22 Dec 2026
 05:17:42 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com> <20261219203215.343285-2-alexander.sverdlin@gmail.com>
In-Reply-To: <20261219203215.343285-2-alexander.sverdlin@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 22 Dec 2026 21:17:30 +0800
X-Gmail-Original-Message-ID: <CAGb2v67KxcvjwX7t09qL24gO5owmhp6nKA04usqpTqeBu+XhGA@mail.gmail.com>
X-Gm-Features: Aa3M54pNFVgRE0Pkq4HPEqdc5M195H_na6_Nhf8vqZKTGf6nqpaR-jZwK33OtSU
Message-ID: <CAGb2v67KxcvjwX7t09qL24gO5owmhp6nKA04usqpTqeBu+XhGA@mail.gmail.com>
Subject: Re: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 4:32=E2=80=AFAM Alexander Sverdlin
<alexander.sverdlin@gmail.com> wrote:
>
> The audio codec embedded in the Allwinner A100 and A133 SoCs contains its
> own playback and capture FIFOs, serviced by the DMA controller, two DACs
> feeding a stereo headphone amplifier and a mono line output, and two ADCs
> with differential microphone inputs.
>
> Expose the FIFO interface as DAI 0 and the analog codec as DAI 1. The lin=
e
> output can be wired single-ended or as a differential pair, which is
> described by a property.

It's one contained block, and the DAI's don't go anywhere outside the block=
.
There's no need for this. Please see

> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
> ---
>  .../sound/allwinner,sun50i-a100-codec.yaml    | 125 ++++++++++++++++++
>  1 file changed, 125 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun=
50i-a100-codec.yaml
>
> diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-a10=
0-codec.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a10=
0-codec.yaml
> new file mode 100644
> index 0000000000000..a4e0aa56a3eb5
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec=
.yaml
> @@ -0,0 +1,125 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/sound/allwinner,sun50i-a100-codec.yam=
l#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Allwinner A100 Audio Codec
> +
> +maintainers:
> +  - Alexander Sverdlin <alexander.sverdlin@gmail.com>
> +
> +description:
> +  The audio codec embedded in the Allwinner A100 and A133 SoCs. It conta=
ins
> +  the playback and capture FIFOs as well as two DACs, two ADCs, a headph=
one
> +  amplifier, a line output and two microphone inputs.
> +
> +allOf:
> +  - $ref: dai-common.yaml#
> +
> +properties:
> +  compatible:
> +    const: allwinner,sun50i-a100-codec
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Bus clock
> +      - description: DAC module clock
> +      - description: ADC module clock
> +
> +  clock-names:
> +    items:
> +      - const: bus
> +      - const: dac
> +      - const: adc
> +
> +  resets:
> +    maxItems: 1
> +
> +  dmas:
> +    items:
> +      - description: RX DMA channel
> +      - description: TX DMA channel
> +
> +  dma-names:
> +    items:
> +      - const: rx
> +      - const: tx
> +
> +  "#sound-dai-cells":
> +    const: 1
> +    description:
> +      The cell selects the DAI, 0 for the FIFO interface and 1 for the
> +      analog codec.
> +
> +  avcc-supply:
> +    description: Analog supply
> +
> +  cpvin-supply:
> +    description: Headphone amplifier charge pump supply
> +
> +  allwinner,lineout-differential:
> +    type: boolean
> +    description:
> +      The line output is wired as a differential pair (LINEOUTLP and
> +      LINEOUTLN) instead of single-ended.

I believe this is a toggle in the registers. You could model it as
a mixer control, or even expose it as separate pins for the routing,
and set the register value based on how the routes go.

I don't think there is a reason to have a separate property.

> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +  - resets
> +  - dmas
> +  - dma-names
> +  - "#sound-dai-cells"
> +  - avcc-supply
> +  - cpvin-supply
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sun50i-a100-ccu.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/sun50i-a100-ccu.h>
> +
> +    codec: codec@5096000 {
> +        compatible =3D "allwinner,sun50i-a100-codec";
> +        reg =3D <0x05096000 0x330>;
> +        interrupts =3D <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks =3D <&ccu CLK_BUS_AUDIO_CODEC>,
> +                 <&ccu CLK_AUDIO_DAC>,
> +                 <&ccu CLK_AUDIO_ADC>;
> +        clock-names =3D "bus", "dac", "adc";
> +        resets =3D <&ccu RST_BUS_AUDIO_CODEC>;
> +        dmas =3D <&dma 7>, <&dma 7>;
> +        dma-names =3D "rx", "tx";
> +        #sound-dai-cells =3D <1>;
> +        avcc-supply =3D <&reg_aldo1>;
> +        cpvin-supply =3D <&reg_eldo1>;
> +    };
> +
> +    sound {
> +        compatible =3D "simple-audio-card";
> +        simple-audio-card,name =3D "sun50i-a100-audio";
> +        simple-audio-card,widgets =3D "Headphone", "Headphone Jack";
> +        simple-audio-card,routing =3D "Headphone Jack", "HPOUTL",
> +                                    "Headphone Jack", "HPOUTR";
> +
> +        simple-audio-card,cpu {
> +            sound-dai =3D <&codec 0>;
> +        };
> +
> +        simple-audio-card,codec {
> +            sound-dai =3D <&codec 1>;
> +        };
> +    };

It's one contained block, and the DAI's don't go anywhere outside the block=
.
There's no need to use simple-audio-card.

ChenYu
