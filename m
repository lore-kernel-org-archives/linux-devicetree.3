Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674741;
	b=WiOaKCsLA1ggwVqagmPDufyhJN3P17LmIFR8VpsqT1UZx0dhu8MODX/6R58vvJuOzAvo
	 esw3Dp2cLtcKEPChXm3So73anJb2fb+2NKzrUQxL6xKmuG8+htfXbgTq3MSf8hgwD1noI
	 mY938kJhaFZ+TVfdBunjksO1WPptnAi83Sw83gf6C88bNwolRDXHPYrD56Ifkp8KGF32H
	 NCC7khv55F5H0Ley1ylzc22xif14fgFp8HTRPNhl4MgzBafwnPTmvfDsTj5zcpad6TJ8Z
	 k4Jb1Su8KpL6VNCAU+AGlRtF2sH6GyXmU7EZsgR57JsQsn0fpw3LulhL6DO4cur/ZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WtIPeDc4l90mZGtAUhIZTTI1eMMG5aHZDrxo8Ipac7E=;
	b=2hvvjQiqtyiJ/BsbgxXyksuOPqFxy5KkNDoIXUdVSUYlCjZzLd+tRasGA3HKYy6INMY/
	 SQTPyQZfnfxllnzXTgYEYCchAWaqC2W1DbTjH3f1QgSufjlZn/xF6ZUnQPW9RB6Fx3JHw
	 wzMTopf6ygUNHMa70WrsHKZtgfxURSayOZuUu1tcMW3g9gnOu3r4p/4uk8XHrnVhIBfUc
	 rrMu4d2RHMRYoqInQJPBGlLoRFjUEVaqQF6TXsVX2TRzL6rF3if7Usez4hO8b3DNO5hQH
	 CXWlVNTBEibb8v/vGOQPDJMBuhSsbNkyh+LFQ4vA8IGfjHRCGA/vZLHl3M49q08rMsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWreZcf1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037F4606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 10:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWreZcf1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A52971F000D9;
	Sat, 19 Dec 2026 10:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674740;
	bh=WtIPeDc4l90mZGtAUhIZTTI1eMMG5aHZDrxo8Ipac7E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gWreZcf1U9UfinyGo1JGQHSAYk7XPp0jKLdjQipJMFK6Qyb3w8xHoLBsLrgFLltNF
	 hR5bOo3kW6tI70rGXE+OIzFRGTF4YQE7hYG0lyb4VEdGmA7kB5b0QyEu45IoXXPu7x
	 q5w14sZht8UA/cOJ6ylIKHgWI8RlNOiXxm3NR/se2Ba2rnpS6hLLiWmPdV1dzR2rEi
	 sE0ep9CBn2GdSy64tEdjil72021uV2bw0pGrN7AT/F45PiLXRBbb4QvmA54yREPDlj
	 +KPkkq3qI24Xx5Wwf6+oVEyJVbSwjAP6Sen57pIub19IllBRabr5iymxV6aGwmnnAG
	 NyNGFTi1PnbJw==
Message-ID: <sashiko-outbox-279318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: iio: adc: microchip,mcp3201: add
 MCP3302 and MCP3304
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219095752.9193-2-me@jakkapong.dev>
References: <20261219095752.9193-1-me@jakkapong.dev>
 <20261219095752.9193-2-me@jakkapong.dev>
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
Date: Sat, 19 Dec 2026 10:05:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: iio: mcp3304 fallback to mcp3302 aliases
  io-channel indices
--

commit a0e1d5c0c71e606bc24ebb3deeb2df962ec7f2b3
Author: Jakkapong Saksrisuwan <me@jakkapong.dev>

dt-bindings: iio: adc: microchip,mcp3201: add MCP3302 and MCP3304

This commit adds the microchip,mcp3302 and microchip,mcp3304 compatibles
to the microchip,mcp3201 binding, with microchip,mcp3304 falling back to
microchip,mcp3302.

> diff --git a/Documentation/devicetree/bindings/iio/adc/microchip,mcp3201.=
yaml b/Documentation/devicetree/bindings/iio/adc/microchip,mcp3201.yaml
> index 18108f0f37319..cf8e7b2bfcc89 100644
> --- a/Documentation/devicetree/bindings/iio/adc/microchip,mcp3201.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/microchip,mcp3201.yaml
> @@ -14,20 +14,25 @@ description: |
> =20
>  properties:
>    compatible:
> -    enum:
> -      - microchip,mcp3001
> -      - microchip,mcp3002
> -      - microchip,mcp3004
> -      - microchip,mcp3008
> -      - microchip,mcp3201
> -      - microchip,mcp3202
> -      - microchip,mcp3204
> -      - microchip,mcp3208
> -      - microchip,mcp3301
> -      - microchip,mcp3550-50
> -      - microchip,mcp3550-60
> -      - microchip,mcp3551
> -      - microchip,mcp3553
> +    oneOf:
> +      - enum:
> +          - microchip,mcp3001
> +          - microchip,mcp3002
> +          - microchip,mcp3004
> +          - microchip,mcp3008
> +          - microchip,mcp3201
> +          - microchip,mcp3202
> +          - microchip,mcp3204
> +          - microchip,mcp3208
> +          - microchip,mcp3301
> +          - microchip,mcp3302
> +          - microchip,mcp3550-50
> +          - microchip,mcp3550-60
> +          - microchip,mcp3551
> +          - microchip,mcp3553
> +      - items:
> +          - const: microchip,mcp3304
> +          - const: microchip,mcp3302

[Severity: Medium]
Does falling back from microchip,mcp3304 to microchip,mcp3302 break the
#io-channel-cells =3D <1> channel index mapping?

In drivers/iio/adc/mcp320x.c, mcp320x_info has no fwnode_xlate callback,
so __fwnode_iio_simple_xlate() indexes directly into the channel table.
On 4-input parts (mcp3204_channels), indices 4..7 are differential pairs,
while on 8-input parts (mcp3208_channels) they are single-ended inputs.

If an MCP3304 node binds via the microchip,mcp3302 fallback, consumers
referencing io-channels 4..7 silently read differential pairs on inputs
0..3 instead of failing.  Consumers referencing indices 8..11 for
differential pairs on inputs 0..3 fail with -EINVAL.

Existing 8-channel parts in this binding (microchip,mcp3008 and
microchip,mcp3208) do not fall back to their 4-channel counterparts.
Should microchip,mcp3304 be listed as a standalone compatible in the enum
instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219095752.9193=
-1-me@jakkapong.dev?part=3D1
