Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391689;
	b=YqdL0kXFCuUyL+QWCTe/NNO2GLVUHtWdtoLaKuuPeC8O2ALYvnOwQctklueFxElPYtdg
	 PXCAIQJlTll7bLUSvYfBkNeWD/Pp+jXJMSdCMlIL/oSRozOJ9K9j6pO5yUQvUvHUnREua
	 uFhlWX/xcFdIBoM2bLJfF994cOEpuW3rQftvF+QGczN2zxMgcsTxrcJryIEC64+tcxdEE
	 dnQKF0e8v9qAuOBGqeqnd2kMXnX5FXxF8peIcIN+Tza3HXGWbuIHYVRQHNNdAlIM7/OWw
	 yQ0TgZNuyGXZ0RbvLu6AKepiVo8kZHiqwDlYu+/gjL+AYwRogNAuOhmWSUvFje8uzng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zdu6bCDwMpKi/r0N2uKyYlaqCDyUqRB8Y+4nIrId6uM=;
	b=1AqhoHIFAU9fnpeGtvlGKW00oe2gHcFtKZYWnrVuJvnK0dllsvVdtnPfJVTXWF1xx0FC
	 3bQI787YIvoKcQTjlfBCsKsot526w6oeZbsv2J+oVp75Ty+nNgfrCJhZ6pNKwMcId2PkY
	 C0SS5OUI2tE0DhhqpYFeay2LleTMsSrEhzUW/m9ErG/hezHT8+CA06+uGVQOLH8/9f6ww
	 PogHUXksizMry3FpGhhoXK41SRuJ6tqosdlVDjq6b5BLfepAbOkykBpDPl4D1JdWEDlRI
	 /UfhxYEC0yJha2Z9on/wAS/vR2YaHYbgty40JrBYnRRn1LhWPbS8aymqi2IEKmcLCIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luEwYLOW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5393A606A332
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 13:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luEwYLOW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE5D1F000CE;
	Fri,  4 Dec 2026 13:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796391688;
	bh=zdu6bCDwMpKi/r0N2uKyYlaqCDyUqRB8Y+4nIrId6uM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=luEwYLOWv0AKKAbEJiSyOm4LaQMSE2IV8Rfzf7mi5xEDF5m+KNyfvpVBCvql18ysB
	 +wOkh4WddC3aMee41jRrzQ1cImxEj908T4eqFo/Nv1XwIxIgp8Up/agiW8DwtgNGe4
	 6jRs2KnpG16Wr9eY0O1C/icAfRAu1PKBYW7vVWnQcI3qv6Eu8TKOSMxPw+9shXPARh
	 HHQ51JKQcuPD/xI5LVHKCmk1VqMF0iudBpU24auwHrgwG8SyOzL7LHzjGDrmR7Vk4a
	 JDhfuLup1rXIVGYCf4KLvBUTDAwKHaDCSd8TDDGfqo/UzIrum7D9/W0JU18QiFPBol
	 Kwn1if+ThONiw==
Message-ID: <sashiko-outbox-249886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: media: i2c: Add os05e10 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bhavin Sharma" <bhavin.sharma@siliconsignals.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261204132832.130979-2-bhavin.sharma@siliconsignals.io>
References: <20261204132832.130979-1-bhavin.sharma@siliconsignals.io>
 <20261204132832.130979-2-bhavin.sharma@siliconsignals.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 13:41:28 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: media: ovti,os05e10: missing
  video-interface-devices.yaml ref
- [Low] dt-bindings: media: ovti,os05e10: duplicate schema of
  ovti,os05b10.yaml
- [Low] dt-bindings: media: ovti,os05e10: unused cam_out label in DTS
  example
--

commit bd32b1864e36dd611516233af8da64feaf69cf5c
Author: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>

dt-bindings: media: i2c: Add os05e10 sensor

This commit adds a devicetree binding schema for the OmniVision OS05E10
image sensor and registers it in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,os05e10.yam=
l b/Documentation/devicetree/bindings/media/i2c/ovti,os05e10.yaml
> new file mode 100644
> index 0000000000000..d5b361940f055
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/ovti,os05e10.yaml
> @@ -0,0 +1,103 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: ovti,os05e10

[Severity: Low]
Could ovti,os05e10 be added to a compatible enum in ovti,os05b10.yaml
instead of introducing a new schema file?

All properties, supplies, clock, reset-gpios, port/endpoint constraints,
and required entries here are identical to ovti,os05b10.yaml.  Merging
them avoids maintaining two duplicate schemas and matches other
OmniVision family bindings such as ovti,og0ve1b.yaml.

[ ... ]

> +additionalProperties: false

[Severity: Medium]
Should this schema reference /schemas/media/video-interface-devices.yaml#
in allOf and use unevaluatedProperties: false instead?

Without it, board devicetrees setting standard camera properties such as
orientation or rotation on an ovti,os05e10 node fail make dtbs_check,
even though the companion driver parses them via
v4l2_fwnode_device_parse().

[ ... ]

> +            port {
> +                cam_out: endpoint {
> +                    remote-endpoint =3D <&mipi_in_cam>;

[Severity: Low]
Can the cam_out label be dropped from this example?  It is never
referenced with &cam_out, which triggers an unused-labels warning in
scripts/dtc/dt-check-style strict mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204132832.1309=
79-1-bhavin.sharma@siliconsignals.io?part=3D1
