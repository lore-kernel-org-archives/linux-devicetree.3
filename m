Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536409;
	b=EUPR39pL2v7ybrJeJ041xq5fDDba/ggncqZGeEKalTYUExZ66uxHKYRBJyi6TlMDCGK+
	 Navit4lhfFUeD9+lniLo/Ha71p4AqJJw6WtrdcDkeWzSF+GEsbrqLYFHe2xLS9f9XEfvm
	 Q8n7Z4TKUgtUQkCufx3g8tg7GOx/Dwp+ZNbXVC7Q5edTT1ftn7Q4v5+X98rX7ttkUDWlq
	 oRNehABTtygbw/sZmSfMg+MiRbOZH1QsCqGevUY6bU438VW5V9py0aXHecoQiH5wdCzKz
	 lvxq6ncLGBdYDShAosKylz5X07JIl2hW7ly0/hzG6dE4KOrtpfOUvhCQyZp0lRfyH3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5DQBcOF7A7ynwX1SpR5nUlE672CehbgG7nwCKSJK4zM=;
	b=mCI/HWQef+aKJTZ522YIKQJQOV4iZa40107ffqW8u4/tcG9RZVN+x4gYLWyTHenakqFF
	 2eQQEb/CwMADMkeLwBb45ZshSPvB5bS3pSjN8EQduSXX9AjfGFWt21oSBcskh+7GiezO2
	 E1EXfKynfTnm+6IbykSPzeXLG+7e2q0WwXtYT8WBgdOWUfgLdNBNwgOcFXVm1PQy8QrgJ
	 2cMi42BdTDYO2OPkFOYoXvOU1Ks06a6ga90W1D0B1E1SBkwWd6tFD0suo1Y5oMKedxJXU
	 DSuxRXfsS/sDkledVsYTLa0e278QAods0qUQFQnNRI9IfWhZSoKS27hTVyr+njQdouA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HftK9mJg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B06F606A682
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HftK9mJg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9DDE1F000DB;
	Tue, 29 Dec 2026 09:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536409;
	bh=5DQBcOF7A7ynwX1SpR5nUlE672CehbgG7nwCKSJK4zM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HftK9mJg2osKZXg/m60JEsvr7/aE+ghfgGfktdLi8ioxJtOyagSKMIh8zQulJDCk2
	 maX6bLnX+mPJ77HYl1zFIKUxKN/0C9uJwsqYI4o7cmLRo71DL5aiPoW6+yNlscMCOj
	 WCOTBOWMNGT7Ywu47Qfd+IpeUFXEIFFgdoNaZiEqBgIECDnJwtfd5tJp2CSuAnC5JW
	 EJUj0dLVkgIjZDGQH2zipROAs36RHw41V9w/Cpn5+Ge7+mRtdxtzaS7KKPY6xZ7ePM
	 dDfHA4+4mh8mF+bXzsL1Utw3TuWAlefdlBgMa9OGa4STvAUgNxqv47H0id/Svf9kuY
	 IDbwezXSIsB2Q==
Message-ID: <sashiko-outbox-291322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] dt-bindings: media: Add OmniVision OV13855 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathesh Velayudan" <123v.mathesh@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261229091725.345469-3-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229091725.345469-3-123v.mathesh@gmail.com>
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
Date: Tue, 29 Dec 2026 09:26:48 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] dt-bindings: media: ov13855 example uses &cci_i2c0 instead of
  i2c node
- [Low] dt-bindings: media: ov13855 introduces deprecated
  clock-frequency property
- [Low] dt-bindings: media: ov13855 0-based data-lanes collides with
  clock lane 0
- [Low] dt-bindings: media: ov13855 uses deprecated pwdn-gpios property
- [Low] dt-bindings: media: ov13855 YAML file lacks trailing newline at
  EOF
- [Low] dt-bindings: media: ov13855 port/endpoint schemas omit required
  properties
- [Low] dt-bindings: media: ov13855 example defines unused rear_cam_ep
  label
--

commit 2f52fdc3c9ba5203e75d8d7550372c9f46e978bb
Author: Mathesh Velayudan <123v.mathesh@gmail.com>

dt-bindings: media: Add OmniVision OV13855 sensor

This commit adds the devicetree binding schema for the OmniVision OV13855
CMOS image sensor.

> diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yam=
l b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
> new file mode 100644
> index 0000000000000..cefc3ecfbc24b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
> @@ -0,0 +1,118 @@

[ ... ]

> +  clock-frequency:
> +    description:
> +      Frequency of the xvclk clock in Hertz.

[Severity: Low]
Should clock-frequency be dropped from this new binding?  Commit
aa1826696a55 ("dt-bindings: media: Deprecate clock-frequency property for
camera sensors") deprecated it for camera sensors in favor of Common Clock
Framework properties.

Since clocks is already required here, the example below can use
assigned-clocks and assigned-clock-rates for the programmable SoC clock
instead.

[ ... ]

> +  pwdn-gpios:
> +    description:
> +      Phandle and specifier for the GPIO controlling sensor power-down /
> +      standby. Optional; when absent the sensor is taken out of standby =
via
> +      the mode_select register.
> +    maxItems: 1

[Severity: Low]
Should this property be named powerdown-gpios instead of pwdn-gpios?
Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml marks
pwdn-gpios as deprecated in favor of powerdown-gpios, so a new binding
should not introduce the deprecated name.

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
Are required lists missing under port and endpoint?  Without required
entries for endpoint under port and for data-lanes and link-frequencies
under endpoint, an empty port or an endpoint omitting mandatory MIPI CSI-2
properties passes dtbs_check.

In addition, link-frequencies: true under properties is redundant because
unevaluatedProperties: false with video-interfaces.yaml already permits it.

[ ... ]

> +    &cci_i2c0 {
> +        camera-sensor@10 {
> +            compatible =3D "ovti,ov13855";
> +            reg =3D <0x10>;

[Severity: Medium]
Does wrapping the example in &cci_i2c0 break make dt_binding_check?
dt-extract-example places each example inside a child node under the root
node, where dtc rejects label references and cci_i2c0 is undefined.

Examples also default to #address-cells =3D <1> and #size-cells =3D <1>, wh=
ich
mismatches reg =3D <0x10>.  Wrapping camera-sensor@10 in an i2c bus node wi=
th
#address-cells =3D <1> and #size-cells =3D <0> fixes both.

[ ... ]

> +            port {
> +                rear_cam_ep: endpoint {

[Severity: Low]
Can the rear_cam_ep label be dropped here?  It is not referenced anywhere
in the example, which goes against
Documentation/devicetree/bindings/writing-schema.rst and triggers the
unused-labels rule in scripts/dtc/dt-check-style.

> +                    data-lanes =3D <0 1 2 3>;
> +                    remote-endpoint =3D <&csiphy1_ep>;
> +                    link-frequencies =3D /bits/ 64 <550000000 275000000>;
> +                };

[Severity: Low]
Does data-lanes =3D <0 1 2 3> collide with the default MIPI CSI-2 D-PHY clo=
ck
lane?  When clock-lanes is omitted, v4l2_fwnode_endpoint_parse_csi2_bus()
defaults clock_lane to 0, so 4-lane D-PHY should use 1-based <1 2 3 4>.

The data-lanes property schema above also only bounds minItems and maxItems,
so invalid physical lane numbers such as 0 or 5..8 from
video-interfaces.yaml are not rejected.

[ ... ]

> +...
> \ No newline at end of file

[Severity: Low]
Is a trailing newline missing at the end of the file?  make dt_binding_check
runs yamllint with the relaxed preset, which flags
new-line-at-end-of-file as an error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229091725.3454=
69-1-123v.mathesh@gmail.com?part=3D3
