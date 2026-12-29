Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536373;
	b=A1IaWeQLTKnU5S5uTGr07AsLgN9M/y+aQPkXqEP1X4m51VihfTpQVgUHrNTwJjrEgoAv
	 LW9G0ODvOo8qxIL90Y8lGh1VbBQN+Z0d79ZBZfWTiaY9yf3ExHhrjOaZec/cuDVKshYJs
	 HAkC0Ik2ALU7PEODyf49RKAcnIVIwyB7Lf8PGTfclClV9/GtSZ5CzfDVW9Q4bLxe7qYN0
	 6J3zap+d7Hx69CRK0x7eWW4rLxEi/OosD9BzWkoFQg0KtNn+8KY2OvrWny2V0kRGVPfCu
	 ChlZsDJwbdva/xNZhDh0r5chswegMnUuga4SOWtVKxtYs8K3W+wpyAEjc2q0g/kHoBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MxKpzOOyRkSOyNcb2fCr2VErFjaaZF+ftSr39ElRGx4=;
	b=ZD33UqUG0WfKH5xujVFC5fQ1Yw1JmqNNgkjEJTH0nS3lEh4ZVVNHqIKwKHWUUQ2A+9j8
	 J7cjcPBnUoqWO9H+/Sm6EDnyEtmyEVPgmVcR5wVUT9fHWF3BPOf5zXYmnYBcOTsLFUuA8
	 tW+v0mH7JrZZ9xPINC000bZ/r5oa3T3Ca3Tk1me12NUyGHd7dhqNa0XFaJGzyMKDjYQog
	 MEe2LFW1SfmTewCyNwJGe159/7+CVKTrb93PAk9yuwtzV72v4HHWWDC7HhhWLthHXhcpH
	 AqU5jvCm8mfwv/QfxLAa4X5CNJjqs3ggXgIkPVRAdY4MruoUDxLzud+E2K4pTW051Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EetPfeno;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA976606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EetPfeno
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022B61F000D9;
	Tue, 29 Dec 2026 09:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536373;
	bh=MxKpzOOyRkSOyNcb2fCr2VErFjaaZF+ftSr39ElRGx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EetPfenowUtQppf+qFTdr/kOXntkf0MCl1l5sHKXg+sFZWL9y/sSNjCrynbcW6GTB
	 Vld5MxCi5Je0iTNoRBh2AjPJG0bVgw/IWSMZ4QDCHVCIq8CJeK62+2/7g71FKiNAet
	 SK+3DC+zCoCttjuJH+ohKBalIwsUOFE9mGYno+1FgGYVmzISHy4rg3LGqHVARaNX9g
	 cGrNL7ngjs56sg48KKmm5OSEm2126ksdNRvijM2Iqlw4FCsRXsxo4FaDqxHOpUhYu4
	 hkHTRNnuqRqnq+aFbiAxtZXYb3gVxLg7Fkm+V6Hef3V97FgAEKiwoyKYJbfpnwl8U0
	 p+fudDKxHiaNA==
Message-ID: <sashiko-outbox-291321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] dt-bindings: media: Add OmniVision OV13358 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathesh Velayudan" <123v.mathesh@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261229091725.345469-5-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229091725.345469-5-123v.mathesh@gmail.com>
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
Date: Tue, 29 Dec 2026 09:26:12 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] dt-bindings: media: ov13358 example uses undefined &cci_i2c1
  reference
- [Medium] dt-bindings: media: ov13358 defines deprecated
  clock-frequency property
- [Medium] dt-bindings: media: ov13358 defines deprecated pwdn-gpios
  property
- [Medium] dt-bindings: media: ov13358 uses 0-based CSI-2 data-lanes
  without clock-lanes
- [Low] dt-bindings: media: ov13358 YAML file is missing trailing
  newline
- [Low] dt-bindings: media: ov13358 duplicates ovti,ov13855.yaml
  verbatim
- [Low] dt-bindings: media: ov13358 port and endpoint omit required
  properties
--

commit 4fe97ad59db271323f1c53ff9abf85ba28396ccf
Author: Mathesh Velayudan <123v.mathesh@gmail.com>

dt-bindings: media: Add OmniVision OV13358 sensor

This commit adds a Devicetree binding schema for the OmniVision OV13358
13MP monochrome CMOS image sensor.

> diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yam=
l b/Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml
> new file mode 100644
> index 0000000000000..7875b8d88515f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml
> @@ -0,0 +1,119 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: ovti,ov13358

[Severity: Low]
Can ovti,ov13358 be added to the compatible enum in ovti,ov13855.yaml
(introduced in commit "dt-bindings: media: Add OmniVision OV13855 sensor")
instead of duplicating the entire schema?  Every property, constraint,
supply, GPIO, port definition, and required entry is identical between the
two files with no variant differences.

[ ... ]

> +  clock-frequency:
> +    description:
> +      Frequency of the xvclk clock in Hertz.

[Severity: Medium]
Should clock-frequency be omitted here and in the example?  It was
deprecated for camera sensors in aa1826696a55 ("dt-bindings: media:
Deprecate clock-frequency property for camera sensors") in favor of
assigned-clocks and assigned-clock-rates.

On Device Tree platforms, non-legacy devm_v4l2_sensor_clk_get() ignores
clock-frequency for clk_set_rate(), so a DTS following this example will
fail to configure the 24 MHz MCLK rate whenever the clock's default rate
differs.

[ ... ]

> +  pwdn-gpios:
> +    description:
> +      Phandle and specifier for the GPIO controlling sensor power-down /
> +      standby. Optional; when absent the sensor is taken out of standby =
via
> +      the mode_select register.
> +    maxItems: 1

[Severity: Medium]
Should this binding use powerdown-gpios instead of pwdn-gpios?
Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml marks
pwdn-gpios as deprecated in favor of powerdown-gpios, so introducing it
here locks in a deprecated DT ABI property.

> +
> +  port:
> +    $ref: /schemas/graph.yaml#/$defs/port-base
> +    additionalProperties: false
> +
> +    properties:
> +      endpoint:
> +        $ref: /schemas/media/video-interfaces.yaml#
> +        unevaluatedProperties: false
> +
> +        properties:
> +          data-lanes:
> +            minItems: 1
> +            maxItems: 4
> +
> +          link-frequencies: true

[Severity: Low]
Should port require endpoint, and should endpoint require data-lanes and
link-frequencies?  Because video-interfaces.yaml defines no required
properties, an empty port node or an endpoint missing data-lanes and
link-frequencies currently passes dt_binding_check.

[ ... ]

> +    &cci_i2c1 {
> +        camera-sensor@36 {
> +            compatible =3D "ovti,ov13358";
> +            reg =3D <0x36>;

[Severity: Medium]
Does &cci_i2c1 break dtc compilation during make dt_binding_check?
dt-extract-example wraps each example inside a synthetic subnode where
&label node overrides are invalid and cci_i2c1 is undefined.

Placing the sensor node inside an i2c bus node with #address-cells =3D <1>
and #size-cells =3D <0> fixes the example build.

[ ... ]

> +            port {
> +                mono_cam_ep: endpoint {
> +                    data-lanes =3D <0 1 2 3>;
> +                    remote-endpoint =3D <&csiphy0_ep>;
> +                    link-frequencies =3D /bits/ 64 <550000000 275000000>;
> +                };
> +            };

[Severity: Medium]
Should data-lanes in the example be <1 2 3 4> instead of <0 1 2 3>?  Per
video-interfaces.yaml, MIPI CSI-2 D-PHY places the clock lane on physical
lane 0 by default, and v4l2_fwnode_endpoint_parse_csi2_bus() assigns
physical lane 0 to both bus->clock_lane and bus->data_lanes[0] when
data-lanes starts at 0 without clock-lanes.

In the schema above, constraining data-lanes items to 1..4 would also
reject lane 0 and out-of-range lane indices.

> +        };
> +    };
> +...
> \ No newline at end of file

[Severity: Low]
This file is missing a trailing newline after "...", which triggers a
yamllint new-line-at-end-of-file error during make dt_binding_check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229091725.3454=
69-1-123v.mathesh@gmail.com?part=3D5
