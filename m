Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536319;
	b=PyOnXpg43pcLprz6QcSZO7U5PW1lVXN5c65bEHTK1LTdxjP2bBz+tsQB1LEvPUJbtopZ
	 vd7YbyH1h62in4010UNr0hxFbFOWUmT/98mNSGbNLc3SsmrE8O14fJCUit212nxwSnVDB
	 QFp/1+JFEDB/sgZlwuPGe4/tMACzgri0qDtmHXqmJi5KYSa1DG05tlvQvgIUrL0pmc21h
	 +mOEsxnZyXiRslB5lZvzIbDJi6x6sjUVo5La6zO91kAjDAbzPOjUj9s8CC94dDVRhPdbj
	 dQlnYag12ej4wH7/3UGRKQFGl6+SNwRWiLkxZKspPY7RZ/FSTIDeNv8xLFMJgLiqwlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fkNddM6iJX+wlIKA9510yVtgR14A49Ch6g2Ag1bgQ48=;
	b=29uhgE9zCOwbMOZRVCdW3ttUn07/tsbK0x9LbfBh/KT+OsQ/Qj1eGWdFRX62Oz4sQ9Xl
	 bLdG3Vx7XWrO3SOOJ7S5AxZnO5Dreg4U3Is9OuYxefHy55pfllbLOSl5TnFygUxpasj8A
	 pga4AS2sq3z/X7dHQLNY8isOWwwkh3EbN8Jd4G4H9SZ0skZM9gntMHeFQkETRL1thyiY8
	 +zQ2g4nw42k58G0JsqIDmXUW9hARbln9ABSwXBc3nl/hqtOo9AOj7mkxD42ab5+ITcjt1
	 Zb5K8hKX21+XryHw7wLGzwqkrr4J9qKirpNX5F5y/Qv5kzP0nIVBiqi5EOjCWrUFKXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dO/ODg3y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FC1606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dO/ODg3y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33CD21F000D9;
	Tue, 29 Dec 2026 09:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536319;
	bh=fkNddM6iJX+wlIKA9510yVtgR14A49Ch6g2Ag1bgQ48=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dO/ODg3yDBI8mbZzTRXuOWE5JUbqpoC3azT2L2EXl0iQKIj+9KZEvTgn4j3tkDJK6
	 xKeAlRMQGIhYtSw/kynkeAsO4N4ETrLrLifvLIdkWusPkEGyBmAxT8oT/jgA/1xu4O
	 vR5GBWq1Y8fhHhF1z5MmjnZQDoaqfpdXfQUEtIDnUud6wjLfXMLlwWpRxCH8udqRtX
	 m56rckpvorlpeEFRs/eVO4R+PTgjQH7JiEXlNuDmSPEFBfrGLH0CBG63FT7jn8J6r9
	 iSfN3m/UjRWhEcWbcLq59nGe2Nnj6lcgLXJqqHTbdw3th5kCPUbRyp33dA4+SjqQhH
	 ZAdgD9gp37MIg==
Message-ID: <sashiko-outbox-291320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathesh Velayudan" <123v.mathesh@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261229091725.345469-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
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
Date: Tue, 29 Dec 2026 09:25:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: media: unconstrained dongwoon,sac-mode for
  dongwoon,dw9800w
- [Low] dt-bindings: media: inaccurate DW9800K/DW9800W description in
  dw9719 binding
- [Low] dt-bindings: media: YAML line folding splits digital-to-analog
  in description
--

commit 0d18015e3a5ccca64a8e62463541deefed878041
Author: Mathesh Velayudan <123v.mathesh@gmail.com>

dt-bindings: media: dongwoon,dw9719: Add DW9800W

This commit adds the dongwoon,dw9800w compatible string and updates the
binding description for the DW9800K and DW9800W VCM drivers.

> diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.=
yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
> index 8e8d62436e0d0..f8aea61784dcf 100644
> --- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
> +++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
> @@ -10,10 +10,12 @@ maintainers:
>    - Andr=C3=A9 Apitzsch <git@apitzsch.eu>
> =20
>  description:
> -  The Dongwoon DW9718S/9719/9761 is a single 10-bit digital-to-analog co=
nverter
> -  with 100 mA output current sink capability, designed for linear contro=
l of
> -  voice coil motors (VCM) in camera lenses. This chip provides a Smart A=
ctuator
> -  Control (SAC) mode intended for driving voice coil lenses in camera mo=
dules.
> +  The Dongwoon DW9718S/9719/9761/9800K/9800W is a single 10-bit digital-=
to-
> +  analog converter with output current sink capability, designed for lin=
ear

[Severity: Low]
Breaking "digital-to-analog" across lines inside a plain YAML scalar
causes YAML line folding to turn the newline into a space, producing
"digital-to- analog" in the parsed description.  Wrapping before
"digital-to-analog" avoids this.

> +  control of voice coil motors (VCM) in camera lenses. These chips provi=
de a
> +  Smart Actuator Control (SAC) mode intended for driving voice coil lens=
es in
> +  camera modules. The DW9800K/DW9800W are bi-direction VCM drivers that =
share
> +  the DW9719 register layout and differ mainly in their default VCM freq=
uency.

[Severity: Low]
Is this description (and the commit message) accurate in saying DW9800K
and DW9800W share the DW9719 register layout?

In drivers/media/i2c/dw9719.c, DW9800K lacks the DW9719_INFO register and
places a 2-bit SAC field at DW9800K_MODE_SAC_SHIFT (bit 6) with default 1
and no mode_low_bits.  DW9719 uses a 3-bit SAC field at bit 4 with
default 4 and mode_low_bits.

DW9800W shares the DW9800K layout and differs from DW9800K in its default
VCM frequency (0x60 vs 0x10; DW9719 already uses 0x60).

The first sentence also groups DW9800K/DW9800W as output current sink
DACs, which contradicts calling them bi-direction VCM drivers here.

[ ... ]

> @@ -22,6 +24,7 @@ properties:
>        - dongwoon,dw9719
>        - dongwoon,dw9761
>        - dongwoon,dw9800k
> +      - dongwoon,dw9800w

[Severity: Medium]
Should dongwoon,sac-mode be constrained for dongwoon,dw9800w (and
dongwoon,dw9800k) via allOf?

The top-level property allows values 0 through 7 with default 4, but
dw9719_power_up() defaults to 1 and shifts sac_mode left by
DW9800K_MODE_SAC_SHIFT (6) into the 8-bit DW9719_MODE register.

Values 4 through 7 (including the schema's documented default of 4)
overflow 8 bits and are silently truncated by 1-byte cci_write(),
programming the wrong mode (for example, 4 << 6 becomes 0x00, selecting
Direct mode instead of SAC3).

Constraining dongwoon,sac-mode to 0..3 with default 1 for these
compatibles would match the hardware and driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229091725.3454=
69-1-123v.mathesh@gmail.com?part=3D1
