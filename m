Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969177;
	b=HCNuUcYb2XLNxA5oYaMoPRCp7/PvcZhNZB8pXRWtuku9NdMQ0feFvXw8AxSlgUVLzrlO
	 2UGA3hWUM9ruMKq/xvZUvaus8gj9n7TBmO9EtgCDi73BRFmuhQkFYIFhoWYC7627xIP+5
	 OY7hQwl3Eov2qtvYbCy8Kt2THqdHjLICUveABa+87HIdNdRcDVnXG/CXH+4R9Kpouzilu
	 IcRym5+h+V2UZNTUOZ+lPG1V1hPnm5EVrfcnksUfISyAMGT5FYlw8DIuArVDVHQEPnR0a
	 /f3VNkRzxLsdZBXcU6lAmEeHBfTnUaVSCF2ST5/6CUE/oU+dPz+26FbHfR5P35cyN1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969177;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q27v+MfwMnc8O6u1EJKj7itoInqB7EZ5kUtqss0enwo=;
	b=yz5x0QS4n6NCOxxio0WKx3rxGkzCq3LkAXyJDKMIf9b6/YHbrVM4u0heHD/5p2VJT/Nn
	 bDymTolCTKjp+ea5e3Cd7P6O9143PMrnQMVfjZRWnpBaClY12ghtK0o75CHvXNZMsqlzT
	 EtaV+5tsD2qXFhZLTPXppvbSBbccPKBPpBuPZFzcU4Xbyjupk3E5LL5pyBnz6Pnb0dvVi
	 ZeZhVmpgl4RHJ4POuWBymBvq1BBjqLO/VHxGdgKpY/cPYW4FxhPWkIywH8jHvcCChNudG
	 IL6JQsT1lo3H6JMcTOlJsXiarNRB2sm4w05ycA1COINamc8GLnbPSkXeZYdDGVTQnFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiVFc42e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06898606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiVFc42e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 743A71F0092B;
	Fri, 11 Dec 2026 06:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969176;
	bh=Q27v+MfwMnc8O6u1EJKj7itoInqB7EZ5kUtqss0enwo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AiVFc42eG/MX7GDa0vjI2apZ0p6kB0ubXi743IvJCXnk2yKC6v8hlbiIyEa4E55Sy
	 g84s6O/iE4XBSbcljLZ+HnMMYknKxruDFKY2WgAUuKoU4qNkk6fZobR88Y8ksH7hvD
	 wMFesavx1+TZ35HkQDIba4OT5jEDBLNmDPl6GMGf3QAuc4XecId8rau29DmSgzmJTQ
	 G/jjN8/ohkGcVQd0RdkJvWqZBzurDNE7nMjQfx6zQWpozrMqk/Zh5MGXXIebH18YFV
	 PxHwACmw2KvxDEtQ8qPqljfBvZAIQhdddi9gggXdeshHic6Y+sGafDPp/97SkrG87g
	 wBDNOGTN26wTA==
Message-ID: <sashiko-outbox-262628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iio: adc: add NXP PCF8591
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-iio-pcf8591-v1-v1-1-916dc73e6190@qq.com>
References: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
 <20261211-iio-pcf8591-v1-v1-1-916dc73e6190@qq.com>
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
Date: Fri, 11 Dec 2026 06:06:16 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] dt-bindings: iio: nxp,pcf8591: mandatory vdd/vref supplies not
  required
- [Low] dt-bindings: iio: nxp,pcf8591: supply descriptions refer to
  driver behavior
- [Low] dt-bindings: iio: nxp,pcf8591: missing #io-channel-cells
  property
- [Low] dt-bindings: iio: nxp,pcf8591: placed under iio/adc/ instead of
  iio/addac/
- [Low] dt-bindings: iio: adc: nxp,pcf8591 omits optional clocks
  property
--

commit 9df0d3b0dcff0aea515d23e09b69a97a9fea688a
Author: Miao Tianzhong <3514767322@qq.com>

dt-bindings: iio: adc: add NXP PCF8591

This commit adds a devicetree binding schema for the NXP PCF8591 8-bit A/D
and D/A converter with optional vdd-supply and vref-supply properties.

> diff --git a/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml b=
/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
> new file mode 100644
> index 0000000000000..488d2f55012e6
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
> @@ -0,0 +1,52 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/adc/nxp,pcf8591.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: NXP PCF8591 8-bit A/D and D/A converter

[Severity: Low]
Should this binding live under Documentation/devicetree/bindings/iio/addac/
instead of iio/adc/?

The PCF8591 provides both ADC inputs and a DAC output, and IIO keeps combin=
ed
A/D and D/A bindings in iio/addac/ with addac@ node names (such as
adi,ad74115.yaml).  Placing it there now with a matching $id and addac@48
example avoids moving the schema and changing its $id after merge.

[ ... ]

> +properties:
> +  compatible:
> +    const: nxp,pcf8591
> +
> +  reg:
> +    maxItems: 1

[Severity: Low]
Should this schema define an optional clocks property for the external
oscillator input?

The PCF8591 can take an external clock on its OSC pin when EXT is tied high.
With additionalProperties: false, any board devicetree describing an extern=
al
clock wired to OSC will fail dtbs_check.

> +
> +  vdd-supply:
> +    description: |
> +      Supply voltage for the chip. When present, the driver enables it
> +      during probe.
> +
> +  vref-supply:
> +    description: |
> +      Reference voltage for the A/D and D/A conversion. When present, the
> +      driver reports the scale for the exposed channels.

[Severity: Low]
Can these supply descriptions be reworded to describe only the hardware?

Both vdd-supply and vref-supply describe Linux driver behavior (enabling the
supply during probe and reporting channel scale), which violates the rule in
Documentation/devicetree/bindings/writing-bindings.rst against referring to
device drivers in bindings.

> +
> +required:
> +  - compatible
> +  - reg

[Severity: Low]
Are vdd-supply and vref-supply missing from required?

The PCF8591 requires an external VDD supply and has no internal voltage
reference, so VREF is also mandatory for conversion.  There are no existing
in-tree DTS users of nxp,pcf8591, and leaving both optional locks in a DT A=
BI
that cannot require them later without breaking backwards compatibility.

> +
> +additionalProperties: false

[Severity: Low]
Is #io-channel-cells missing from properties?

Because additionalProperties is false, any board devicetree that adds
#io-channel-cells =3D <1> so an IIO consumer such as iio-hwmon can reference
PCF8591 channels via io-channels will fail dtbs_check.  Adding
"#io-channel-cells" with const: 1 would allow consumers to use it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-iio-pcf859=
1-v1-v1-0-916dc73e6190@qq.com?part=3D1
