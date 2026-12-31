Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714275;
	b=TXrUA6ucQ14p9+8txNbdutz97ziUrfWOIDoxnrBXhtFFeGxiv91S3THiL0tctO189/xb
	 +oYDV985iqFpqbLRB6JRQKPUXd77xE4Zxz/7JeAAj+YDTIcWdVAZKp981rD/LWm5RaKms
	 EZ2lTKlHRahJriHEFv6bv0OiO16DmUH19cTJCX6BQ6DgYB6KNDoDcEG/ceDkw7KyAhoTX
	 T8kmBIxN3S0Zix0ZfME3h2mAMWDgLR95jK8uMaw3dYCTM8a9m+DKvKJQ8ywT3PD9qwiz0
	 7b0cikvhdSngmEINBMQmGmeV0DFH6bgNwZkJqeDV/poPWZIcCvMmCDXQiW+CeL0A20Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VAQ97vyM0H2qzkK8St5ri/YNn0b/aGnvbrwhOThxUuw=;
	b=Fuz08LORMJ3NowUek99+/HTlNiXRgIRZbu5mdhiCxgKi9UHjXp2KNmiPy6hGKao8SkLn
	 qR+KxYpg6yFyd3sFaIbHVhFNlzMCJuKT/gAqygTQtokrnZw1Wt7YWe7rgnWwVvWtNEML+
	 J6/n8AZFVL8uDn56q9Y1SwmDJ1L/5jO7bhmk8FjJdb4M+poVhatF3Ji28aqzTcTB0cITU
	 8TT07+XaqOYznC3afZp/JAORBhDz7Ze6ju66e8LeUbhJNYnRtBUuZ6XnK7/1n2K/V879a
	 +D2m3AOubn0BUfA9NDWgDd/Gmd8BvNMCiTxMV6sRFSGfHFuVVSlCd2EMt6C50n960iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oba+3vgv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3594A606A31F;
	Thu, 31 Dec 2026 10:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oba+3vgv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFA8A1F000DA;
	Thu, 31 Dec 2026 10:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798714275;
	bh=VAQ97vyM0H2qzkK8St5ri/YNn0b/aGnvbrwhOThxUuw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oba+3vgvpFLb43vUDhpWCH7eSl1rkMT7gpGFd0q5HdEY9G+eWLXAOwztw8HXVOOrl
	 A45Jqk4Lw0jeYL8F7z2WhGJf7cwRWcRxiwBHW4jYQAiX2lG8BNZDtKQz5d5IDB7YYz
	 bM/yuziReG4alwlpTjZlXWrSFtCRdYav3eVj/LFKai8LLUxNOAVUjm0CUSP1CtZMOv
	 XlSs76gqf/BkhbGSoNwuJgy8olNot2m7cIGHrXXJEP4AgqIApMqrClqoabnksNpliz
	 BhU7OjFvxke352oBliKl/qb3hugbVT//EirUn4u54PH5sEKvd7MZMXwZRGD/6NdFVI
	 WuyAM1RoT0kog==
Message-ID: <sashiko-outbox-293866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/6] dt-bindings: thermal: thermal-zones: add
 hardware-binning trip properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaurav Kohli" <gaurav.kohli@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-thermal_bin-v5-1-215c58f5d3ec@oss.qualcomm.com>
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
 <20261231-thermal_bin-v5-1-215c58f5d3ec@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 10:51:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: thermal: contradictory trip validity rules for
  thermal-hw-bin
- [Low] dt-bindings: thermal: minItems 2 contradicts one-or-more hw-bin
  description
- [Low] dt-bindings: thermal: uint32-matrix syntax conflicts with flat
  cell prose
--

commit 670fb6b2760ce9a9d71347d1888269e5b4531d52
Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

dt-bindings: thermal: thermal-zones: add hardware-binning trip properties

This commit adds the optional temperature-bin-millicelsius and
thermal-hw-bin properties to thermal zone trip nodes so trip temperatures
can be selected from SoC hardware-revision fuses.

> diff --git a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml=
 b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
> index 72e419124f982..4b8737cd6e872 100644
> --- a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
> +++ b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
> @@ -152,6 +152,70 @@ patternProperties:
>                  situation where the trip gets constantly triggered soon =
after
>                  cooling action is removed.
> =20
> +            temperature-bin-millicelsius:
> +              minItems: 2
> +              maxItems: 32

[ ... ]

> +            thermal-hw-bin:
> +              $ref: /schemas/types.yaml#/definitions/uint32-matrix
> +              minItems: 2
> +              maxItems: 32
> +              description: |

[ ... ]

> +                Only the mask format and the matching rule are shared wi=
th
> +                the opp-supported-hw property in the OPP framework; this
> +                property selects a temperature entry and does not make t=
he
> +                trip valid or invalid.  The platform thermal driver
> +                provides N 32-bit values describing the hardware it is
> +                running on, in a platform-specific format.
> +                Each trip node may provide one or more groups of N 32-bit
> +                mask values.

[Severity: Low]
Does minItems: 2 on temperature-bin-millicelsius and thermal-hw-bin
contradict "one or more groups" here and in the commit message?

Because both properties enforce minItems: 2, dtbs_check rejects a trip
node with a single hardware-bin group (such as overriding a fallback
temperature for one SKU).  Should minItems be relaxed to 1 on both
properties, or should the description and commit message require at least
two groups?

> +
> +                The total number of 32-bit cells must be a multiple of N.
> +                Each contiguous group of N cells forms a sub-group.  A

[Severity: Low]
Is this flat cell-stream description consistent with the uint32-matrix
schema type?

Describing a flat sequence of contiguous 32-bit cells implies that
thermal-hw-bin =3D <0x1 0x2>; is valid for N=3D1 with two bins, whereas
uint32-matrix requires each sub-group to be a separate bracketed tuple
(such as <0x1>, <0x2>).  Encoding all cells in one bracketed list
produces a 1x2 matrix and fails dtbs_check against minItems: 2 (and inner
maxItems: 4 when there are more than four cells).  Should the description
state that each sub-group must be its own bracketed matrix entry?

[ ... ]

> +                If no sub-group matches, the trip uses 'temperature' when
> +                present, otherwise it is not used.  If no hardware-versi=
on
> +                information is available, the trip uses 'temperature' wh=
en
> +                present, otherwise the first entry of
> +                'temperature-bin-millicelsius'.

[Severity: Low]
How does "otherwise it is not used" reconcile with the earlier statement
that thermal-hw-bin "does not make the trip valid or invalid"?

Because the schema makes temperature optional when
temperature-bin-millicelsius is present, a trip with no matching
thermal-hw-bin sub-group and no fallback temperature is unused, which
matches the commit message ("hardware revisions for which a trip point is
valid").  Should the earlier sentence be updated to reflect that a trip
without a fallback temperature is unused when no sub-group matches?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-thermal_bi=
n-v5-0-215c58f5d3ec@oss.qualcomm.com?part=3D1
