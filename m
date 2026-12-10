Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920202;
	b=r/pfIUJu9VMKKnH5fYs+d1+Ydrimc2g1am/CDXWCkox/IfKnZGCv75Lci3POSZc+LkbH
	 aa0+zRUbtcickbWmLuixPN/ZaM+yf8k6pdw0cswhIFD/lkCc15bxp8GPJSJPZ5PN9ZV3K
	 KDOjQambyRCVNtU7ykt3b5PHeeh+5hUMOaraCNY9GEm94Bdz5DBBRPRhaRsTBrSiz3fEc
	 wWfAtj+9uB11Wa0Ke5wrQQcrhPa7r2x0jlydGicZAF3HwjlI7OOhAo62/R0xqdZBC5DxH
	 1pwE4sBJMk5MEi9SyPEokfXivCJQvSnFOEPCF35aHYGcAyMyieYSkrzGkjMP4Kw5hrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920202;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X+uONJcQODjI2H/73h2RNyKa82lOY3ALdu+FC5tJHBc=;
	b=dkpESmekiEiJ9AQvo/0OeFWA4Q77GBlKfDL2eZ/nyus91a8VTHa+rnY40ULahWeZHZnp
	 NRl/y8rNvbJuvIfGG+aXqSQ4JAG+55LpahIuCzdPQtkWpqA8HKeubOP1lAZuRReJKYzTk
	 2PM2hA2pJ49u0SWt4mhnjNvH5PiO3Ryr2YO/JijegWqf9Lc5E5i1uxlgIcgjVQHpHvxra
	 hr4q8plA0RjQxkY4ZMTCT5MvRRkSWWTr9DwlXMXfH9AkqTzv5PZdksg2suUjs3CSQeK9+
	 qy8chfuJeiAT4+r6vxEXCUGesdTpBqbcCLnHO2xtOdY26tt8adq9Ouu7fnFb79ceTzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ffoir/Um";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3908606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ffoir/Um
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D3BE1F0092B;
	Thu, 10 Dec 2026 16:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920202;
	bh=X+uONJcQODjI2H/73h2RNyKa82lOY3ALdu+FC5tJHBc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ffoir/UmdvXZZJD60MKKg0omj9JbK1iJP8rx8CXF3f7sCTbOP7zwes9TEOyvzjkJ1
	 E9YgrvYPURWWNkhQHrQydRObmZurZEo8WzWkTNVLskeHR1WCFEJA0pi3ck5zzUEgdn
	 ZB9SwHPebl2q29TJDuSqypL57FhCBpF8U1TH3rIx0Wp1077m1jLkPz/WyGsHRdMXma
	 dVqgTRY7tmNlM49MhQs63kmCMrmW42i1FbeUISiO6gRszohlFw/aemNrpg4PcFiFIu
	 lAQaxCw5jUJMWR2NjKQ2RCayMuBUGuDfiJvGzXMMBDIWzNayno7bjCKKaMbpuQlN3I
	 58gh2S3mAX0bA==
Message-ID: <sashiko-outbox-261607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] dt-bindings: media: i2c: Add
 vision-components,mipi-module-controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Leitner" <richard.leitner@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261210-vc-mipi-ctrl-v2-2-3c9b6ee2c497@linux.dev>
References: <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
 <20261210-vc-mipi-ctrl-v2-2-3c9b6ee2c497@linux.dev>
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
Date: Thu, 10 Dec 2026 16:30:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: media: i2c: generic-only compatible omits
  specific module IDs
- [Low] dt-bindings: media: example uses 37.125 MHz clock with
  ovti,ov9281 sensor
- [Low] dt-bindings: media: unused labels in example fail dt-check-style
  strict mode
- [Low] dt-bindings: media: trailing blank line at EOF in YAML binding
--

commit b7d7462c6696e5cdaf903ef10e5bbf7e36637942
Author: Richard Leitner <richard.leitner@linux.dev>

dt-bindings: media: i2c: Add vision-components,mipi-module-controller

This commit adds a Devicetree binding schema and MAINTAINERS entry for
the Vision Components MIPI camera module controller.

> diff --git a/Documentation/devicetree/bindings/media/i2c/vision-component=
s,mipi-module-controller.yaml b/Documentation/devicetree/bindings/media/i2c=
/vision-components,mipi-module-controller.yaml
> new file mode 100644
> index 0000000000000..feb40edb2389e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-=
module-controller.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: vision-components,mipi-module-controller

[Severity: Medium]
As reported by Krzysztof Kozlowski on v1 [1], should compatible include
module- or sensor-specific compatibles instead of only the generic
vision-components,mipi-module-controller string?

Documentation/devicetree/bindings/writing-bindings.rst requires specific
compatibles, optionally paired with a generic fallback when the
programming interface is guaranteed identical.  Deploying DTs with only
the generic compatible leaves no way to distinguish module variants if
hardware or FPGA differences appear later.

[ ... ]

> +            #clock-cells =3D <0>;
> +            clock-frequency =3D <37125000>;
> +
> +            i2c-tunnel {
> +                #address-cells =3D <1>;
> +                #size-cells =3D <0>;
> +
> +                vc_mipi_sensor: camera@60 {
> +                    compatible =3D "ovti,ov9281";
> +                    reg =3D <0x60>;
> +
> +                    clocks =3D <&vc_mipi_ctrl>;

[Severity: Low]
Does the 37.125 MHz clock-frequency work with the ovti,ov9281 example
sensor?

Documentation/devicetree/bindings/media/i2c/ovti,ov9282.yaml documents an
input clock range of 6 to 27 MHz, and ov9282_parse_hw_config() in
drivers/media/i2c/ov9282.c rejects any rate other than 24 MHz with
-EINVAL.  Using clock-frequency =3D <24000000> or a sensor that operates at
37.125 MHz would keep the example valid.

[ ... ]

> +                    port {
> +                        ov9281_ew_out: endpoint {

[Severity: Low]
Can the unused vc_mipi_sensor and ov9281_ew_out labels be dropped from
the example?

Neither label is referenced anywhere in the example, which triggers
unused-labels warnings from scripts/dtc/dt-check-style in strict mode.

[ ... ]

> +    };
> +...
> +

[Severity: Low]
There is a trailing blank line after the YAML document-end marker, which
triggers blank-line-at-EOF warnings from git diff --check and git am.

[1] https://lore.kernel.org/r/20260916-daft-relaxed-mouse-9bfaf4@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-vc-mipi-ct=
rl-v2-0-3c9b6ee2c497@linux.dev?part=3D2
