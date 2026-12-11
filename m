Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000424;
	b=tDnGklw9060583X3gwjN6TUsIMJ92IJ8FQjMN5TxKmrbVUM+21bKynmTLZZ5tPle5He0
	 vH2tTsr1iy+HXL4hk8BK9quLaB3TThsUXx2VcZON/qZX9cnUzP9RIscfxtvvSllRL3GJF
	 1fce+B148pIAUXHTwerkBeTArJMJ2slnkBhMsswAJEkyW2f9AHwmFRXfOSQoUNwB77uS0
	 V2+1jJGX5kiGomGxuHFVQXDfchfFNS3pFTalDI3oq3u+SJcYS3DnFIWCxKNO7L4tRlG9N
	 wAhowLg/Nygwct/z/zaBWUJCknZtQB4pkrkAIB9OPDw0yE52WcEzGToTpJ5Hb6u2Tmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000424;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mTi0ctf777cu9uyq5u2n2IQQzCxyAaRy9R63TLW7GJk=;
	b=eP6gOCI3MSc/mqPt4wfdm8Eepe3YgmYRRomLq2JZPk0OeJxyt6E0e/pHLNqeRulmwnZe
	 SxdfSoQ+ZF9sI4AuNCRgMqqSGr8SQIdwNL8a28On3iCxLYOWSqwUlNEAKmOd9J6RvSaiP
	 lN0fzGq1y5qY+H97nH9Z9IVEYp4+iQ8GbHpxOX6ZnMb+prS8N1tfBDOePtxpQ4XEr6o/m
	 FboQUcPRKO7Clw+excqiNDJLDs/HluOslW9LTk4+sGZA6D4aafg7Bvn6dK6nnBJq93RB/
	 ci0avA1SBEB/lFGK5IXg3C1qJzbkQYWdzzWyTaXRQcAozIvpmIZ5QA9/lSTNsvwkQvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEyhDhWG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333EF606A32E
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEyhDhWG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F2231F01567;
	Fri, 11 Dec 2026 14:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000423;
	bh=mTi0ctf777cu9uyq5u2n2IQQzCxyAaRy9R63TLW7GJk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VEyhDhWGygM5DpZhoDuS2EbidimnyIbfRlIh2JkS4aGvKQXjKNosp9I61D4YIckhn
	 ro+3jtHsCBi39IQWAvaXHGDisqRaQjd5tZokx9WQKm5WQ6MP1AVJI9vuizuGsnX1OT
	 djgx9XBewE15+W7sM9V3EyrcjhuGB+oeXJ6h3FG0jOYVwon8mZcnZNzHDcWO6r9fVx
	 5u5G6KiL056aj9VbbOBIf52wOcGBB2lnYgbSZfeH8GlOhPJTrbig0I4bx6YSkGel8v
	 wLsfAEFkwngbHn0Uj7gmDnqKfYE/7hmYCxwjjVd0i08qDTuoxzN0kly9rMgzlI6AQb
	 KScX33ftpBDqA==
Message-ID: <sashiko-outbox-263727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iio: adc: add AD5940/AD5941
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Erasmus Mari Geronimo" <johnerasmusmari.geronimo@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211142812.852-2-johnerasmusmari.geronimo@analog.com>
References: <20261211142812.852-1-johnerasmusmari.geronimo@analog.com>
 <20261211142812.852-2-johnerasmusmari.geronimo@analog.com>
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
Date: Fri, 11 Dec 2026 14:47:03 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] dt-bindings: iio: adc: adi,ad5940.yaml missing dual SPDX license
- [Low] dt-bindings: iio: adc: diff-channels encodes driver limitations
  in schema
- [Low] dt-bindings: iio: adc: diff-channels items lack per-entry
  descriptions
- [Low] dt-bindings: iio: adc: adi,ad5940: untyped not-const
  diff-channels items
--

commit fa33431e5c6453bb26e43f9d802bb62767821428
Author: Song Qiang <songqiang1304521@gmail.com>

dt-bindings: iio: adc: add AD5940/AD5941

This commit adds a Devicetree binding schema for the Analog Devices AD5940
and AD5941 analog front ends, along with a corresponding MAINTAINERS entry.

Link: https://www.analog.com/media/en/technical-documentation/data-sheets/a=
d5940-5941.pdf

> diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml b/=
Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml
> new file mode 100644
> index 0000000000000..a6d37d42dca1b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml
> @@ -0,0 +1,173 @@
> +# SPDX-License-Identifier: GPL-2.0

[Severity: Low]
Should this binding be dual-licensed as (GPL-2.0-only OR BSD-2-Clause)?

Documentation/devicetree/bindings/submitting-patches.rst expects DT binding
schemas to be dual-licensed, and checkpatch.pl warns on a single GPL-2.0
tag.  If GPL-2.0-only must stay due to the 2019 GSoC port, using the
non-deprecated GPL-2.0-only tag and noting why would help.

[ ... ]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: adi,ad5941
> +    then:
> +      properties:
> +        interrupt-names:
> +          items:
> +            - const: gpio0
> +      patternProperties:
> +        "^channel@[0-9a-f]+$":
> +          properties:
> +            diff-channels:
> +              items:
> +                - not:
> +                    const: 22
> +                - not:
> +                    const: 14

[Severity: Low]
Will dtschema wrap these not-wrapped const items into a 2D matrix to match
adc.yaml?

adc.yaml defines diff-channels as a two-element uint32-array, which dtschema
encodes as a 1x2 matrix ([[pos, neg]]).  Without a uint32-array $ref or
direct integer keywords on the items entries, dtschema may add minItems: 2
and maxItems: 2 to the outer array, rejecting valid adi,ad5941 channels.

The example only instantiates adi,ad5940, so dt_binding_check does not
exercise this branch.  Replacing the not/const entries with explicit integer
enum lists omitting 22 and 14 avoids the ambiguity.

[ ... ]

> +      diff-channels:
> +        description: |
> +          Positive and negative input of the ADC mux for this channel. T=
he
> +          inputs of the temperature sensor, the high speed TIA and the
> +          excitation buffer are not supported yet. The low power TIA, the
> +          excitation amplifier, VBIAS0 and VZERO0 inputs only give
> +          meaningful readings when the block they belong to is enabled,
> +          which is not supported yet either.

[Severity: Low]
Should the binding omit valid hardware ADC mux inputs and document current
Linux driver limitations here?

DT bindings describe the hardware independently of driver support.  Leaving
the temperature sensor, high speed TIA, and excitation buffer inputs out of
the diff-channels enums rejects valid DTs, and driver-status caveats in the
description will go stale as support is added.

> +
> +          Positive input: 0 floating, 4 to 7 AIN0 to AIN3, 8 AVDD/2, 9 D=
VDD/2,
> +          10 AVDD_REG/2, 12 VBIAS_CAP, 13 DE0, 14 SE0, 16 2.5 V reference
> +          divided by 2, 20 AIN4, 22 AIN6, 23 VZERO0, 24 VBIAS0, 25 VCE0,=
 26
> +          VRE0, 31 VCE0 divided by 2, 33 low power TIA output, 35 AGND_R=
EF.
> +
> +          Negative input: 0 floating, 2 low power TIA, 4 to 7 AIN0 to AI=
N3, 8
> +          VBIAS_CAP, 12 AIN4, 14 AIN6, 16 VZERO0, 17 VBIAS0, 20 excitati=
on
> +          amplifier.
> +
> +          AIN6 is not available on the AD5941.
> +        items:
> +          - enum: [0, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 16, 20, 22, 23, =
24,
> +                   25, 26, 31, 33, 35]
> +          - enum: [0, 2, 4, 5, 6, 7, 8, 12, 14, 16, 17, 20]

[Severity: Low]
Could each entry in the fixed two-element items list carry its own
description key instead of listing both positive and negative inputs in the
top-level free-form description?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211142812.852-=
1-johnerasmusmari.geronimo@analog.com?part=3D1
