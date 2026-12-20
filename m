Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758297;
	b=WzYCzIkVVS4QpKXFJze82Mg5p2JIyTddZZhMAp5QB7BVOPnPaW92iHW77UlROZuIvPJY
	 1ZOJokOokooolPq9WyS+FoYJzZ4Qyw4iOaQnbUCEZBy6qs95KqdisE6ephD6GM9ru5GwZ
	 hj/q+6xxuu0ylaZulYy9cpT+hxYggyWTm8qtVBhE+fteU+UjA/omj1SYyKcHs8P1W4D6i
	 yqZl20s/LjN3X89pp0j5cqQ+BBHB5kuKw5gx7y06SEDHwUCcIWnscKVOEfHJ60UNb8wZU
	 nLS/W+Nk+ZobMYFed/nJjtDGBSapfwY9t+NMmPrBaDuFaCCXIYPtT8NW6ByalDLv93Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758297;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9h3GO6XSn2TXCQ2AsalRe4onqcbGb3Bq7CZwLxbb68A=;
	b=BJRp7At4Un1sw4AvGsx7pDdAeTKAnDu+3GhT2unzADo0XuU1AiVSjQ7Vt8CO9lsVcmS5
	 VokBOQ/iuAgOfs+YvAqsAIMLTOeoOKLT6U5AoehyaRkVLnyrpx8yZ2JPdNw0X0mw2rcyZ
	 gnYtBmwEyF8FAvzPohy6twPczFixci2KfCrvs/wX/NmeuqAqTDaZvH4jhHYVvElbW0sNX
	 fhOdfj2Z2rPkhO+65t0AIGarmhlBxMcqELbr2m+aKxN9MiT4N4ORnhzidxjJjnYEbpxVG
	 ydkKF8R8Krb+7OkzDNP86bu7kOAEWyAkrK7gUnf/8C+jVczTSwHfyOKzpcPF5bUqy5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFmRhamM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C939606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 09:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFmRhamM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD07D1F000D9;
	Sun, 20 Dec 2026 09:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758297;
	bh=9h3GO6XSn2TXCQ2AsalRe4onqcbGb3Bq7CZwLxbb68A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OFmRhamMQfN++orISKUUI7M3z0zVq3zwA3AoIU9ybQ6gcDq8EzUzUusR0Mcf6/MmB
	 CLQYVbzDI1s/S/JG/0Wp/XjAyc1KoZ/OIeY+lbiOhRvkkpzPYtKyCfffoOBh8NRzu1
	 tH8yGidgY03SoYvVPElSJGjHezYKANH6PoXwAFIOi9PxeV0ldCLDF4rGaCAnWCcR21
	 tUWqYSXdDGV1C5hEXGRjN2jaaOmfzE3wF/ATTWvi0UAz4WUlesJH0e899coADqD3pf
	 YewA0bCuELUwy27GSJzQorkMhIwvT0w4oBESfqn0iUMNgI3+H7uLtm67rbdz5kqgfs
	 AEWK0mK8REtxw==
Message-ID: <sashiko-outbox-280217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] regulator: dt-bindings: Describe Samsung S2MPB02
 regulators
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-regulator-s2mpb02-v1-1-5159300e96fa@gmail.com>
References: <20261220-regulator-s2mpb02-v1-0-5159300e96fa@gmail.com>
 <20261220-regulator-s2mpb02-v1-1-5159300e96fa@gmail.com>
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
Date: Sun, 20 Dec 2026 09:18:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: regulator: samsung,s2mpb02 omits BB1 and other
  PMIC functions
- [Low] dt-bindings: regulator: multi-function S2MPB02 PMIC binding
  belongs in mfd/
--

commit 700364728e236d38c068652d23d8d97e585eb42f
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

regulator: dt-bindings: Describe Samsung S2MPB02 regulators

This commit adds a Device Tree binding schema for the BUCK1-BUCK2 and
LDO1-LDO18 regulators of the Samsung S2MPB02 companion PMIC.

> diff --git a/Documentation/devicetree/bindings/regulator/samsung,s2mpb02.=
yaml b/Documentation/devicetree/bindings/regulator/samsung,s2mpb02.yaml
> new file mode 100644
> index 0000000000000..c364a74c2b3dc
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/regulator/samsung,s2mpb02.yaml
> @@ -0,0 +1,75 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/regulator/samsung,s2mpb02.yaml#

[Severity: Low]
Should this top-level binding live under
Documentation/devicetree/bindings/mfd/ instead of bindings/regulator/?

S2MPB02 is a multi-function companion PMIC sharing its I2C address with
other blocks, and existing Samsung PMIC bindings (such as
Documentation/devicetree/bindings/mfd/samsung,s2dos05.yaml) place the
top-level node under bindings/mfd/ even with only regulators described.

Keeping it under bindings/regulator/ will require moving the file and
changing its $id URI once the other functions are added.

[ ... ]

> +description:
> +  The S2MPB02 is an I2C-controlled companion PMIC. This binding describes
> +  its two buck converters (BUCK1-BUCK2) and eighteen LDOs (LDO1-LDO18).
> +  The buck-boost converter (BB1) and other functions share the PMIC's
> +  I2C address and are currently outside the scope of this binding.

[ ... ]

> +  regulators:
> +    type: object
> +    additionalProperties: false
> +
> +    patternProperties:
> +      "^buck[12]$":
> +        type: object
> +        $ref: regulator.yaml#
> +        unevaluatedProperties: false
> +        description:
> +          Properties for a single buck regulator.
> +
> +      "^ldo([1-9]|1[0-8])$":
> +        type: object
> +        $ref: regulator.yaml#
> +        unevaluatedProperties: false
> +        description:
> +          Properties for a single LDO regulator.
> +
> +required:
> +  - compatible
> +  - reg
> +  - regulators
> +
> +additionalProperties: false

[Severity: Medium]
Should this binding also describe the BB1 buck-boost regulator and the
other S2MPB02 functions sharing this I2C address?

Documentation/devicetree/bindings/writing-bindings.rst asks for bindings
to describe the complete hardware even when a driver does not support
every feature yet.

Because both regulators and the top-level node enforce
additionalProperties: false, any DTS describing BB1 or other
shared-address functions and resources will fail dtbs_check validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-regulator-=
s2mpb02-v1-0-5159300e96fa@gmail.com?part=3D1
