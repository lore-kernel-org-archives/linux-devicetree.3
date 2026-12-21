Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840114;
	b=LTQv3yArUwir0qiFcYP+eY7LZT+Tv4eqLAkJ8N8iSzG0Qba8bjrt01bt244j6HMilmh/
	 mceOtLUwO5NGCjV13e6KCGdVt16rSxFxul5af0wcMGCsTW0GuwiGYOk1cCebyGXqqEbDL
	 lZ9aM2LfrFdyFM3mr5m0mnlWEkZdT6RwwrzH1pH5q4qPRt9c/eBaJRI1uGzEMk2kkgG+G
	 a3Woh+3qdY31qV2Fx9o7m7Rvsk446B4lPw3V0/cBLu2HM3sKJhrQrxt0V4ORyUQd3JScL
	 GCPA/xcz7smcBFaP6UbR4znDCJlw89f7oWrxSh43jACOVcfkwsbKeVTNaT9aYOGCFlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8oGdFVl3N6eEiPfwLjgcVO6gHeZkps/cDjx3qiE00CI=;
	b=Zca1aC+x1dNx0/LAggshFHV5axtHnlJ0gnFdGngsAKrQ4E9p6kwLzb+kVOS907PBypqr
	 C29324aecuuMymT5Yo7OGG97hAhu1FNg1MB+k3gBzcaHsYhHhp4NH64P16w+wxVJrbX8+
	 57IDuFh7lkOaSYkg/YVlNuPQ/ZpQ/QWJYXxuoP6mqijLGzUpBUwVaJulzPOxztsmDZZWH
	 dMMwIMewd2kr1HU+mGrDdtoS07A8yvBAksp8KcRO8QkXzj2k1Vt4UGPDz3s9n1MH4Wl3k
	 lHmVtKfvehRbA39gV5OBeLNRbwdZxY0TDaihXGXz0RGWkLILv9vb696dd22ymyP7lKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQBlXoKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4CA606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQBlXoKp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABFA31F000D9;
	Mon, 21 Dec 2026 08:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840113;
	bh=8oGdFVl3N6eEiPfwLjgcVO6gHeZkps/cDjx3qiE00CI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RQBlXoKpfwzpZ7iwuVNn7NIbznfjBbHlfe9bVPStbnv9OOb/SKHt0G/6I+QOxEDVN
	 aNTFb/C3D0qAm1PCoibyox5YUxLt4sw28XBjBdQRxA99sAELg1WxKIDnNfcP30ap/k
	 nsbPSTZtGIYVpLVUqg92Ea5NfNqEz9fM7Nr7V6pC4yT1KEgwAi4oGykaVFqMG2rn0b
	 0rMb4bwGFa0FWeOQDswL54tiEY97IJkvf87NRUWhEE9D5W1wFhHsfiUKqWVBY3kS+Z
	 KCGY5gXnIrnvRsCrQ5ngi4Av/LGslEhpuQg4lS0Ub//DoV1zKEieSQosDlqWnONl/Z
	 eb8YhEcNbFFvQ==
Message-ID: <sashiko-outbox-281170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] media: dt-bindings: dongwoon,dw9807-vcm: Add DW9808
 and supplies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261221-b4-dw9808-v1-1-515c0f1545ce@enser.io>
References: <20261221-b4-dw9808-v1-0-515c0f1545ce@enser.io>
 <20261221-b4-dw9808-v1-1-515c0f1545ce@enser.io>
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
Date: Mon, 21 Dec 2026 08:01:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: media: dw9807-vcm: flawed DW9808 compatible and
  SAC description
--

commit fb4d7f3debc4403d5a774bd289e9fd31963f93dd
Author: Erik Peterson <emcp@enser.io>

media: dt-bindings: dongwoon,dw9807-vcm: Add DW9808 and supplies

This commit adds the dongwoon,dw9808 compatible and optional vdd-supply
and vio-supply regulator properties to the Dongwoon DW9807 VCM binding
schema.

> diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-=
vcm.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.=
yaml
> index aae246ca3fcf5..44665a70fa814 100644
> --- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.yaml
> +++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.yaml
> @@ -5,22 +5,31 @@
[ ... ]
>  description: |
>    DW9807 is a 10-bit DAC with current sink capability. It is intended for
> -  controlling voice coil lenses.
> +  controlling voice coil lenses. DW9808 has the same register interface =
and
> +  adds a ring (SAC) drive mode.
> =20
>  properties:
>    compatible:
> -    const: dongwoon,dw9807-vcm
> +    enum:
> +      - dongwoon,dw9807-vcm
> +      - dongwoon,dw9808

[Severity: Medium]
Should dongwoon,dw9808 use dongwoon,dw9807-vcm as a fallback compatible
instead of being standalone?

Listing dongwoon,dw9808 before dongwoon,dw9807-vcm still lets the driver
distinguish DW9808 via match data while letting older kernels that only
know dongwoon,dw9807-vcm bind, matching the pattern in
Documentation/devicetree/bindings/media/i2c/dongwoon,dw9714.yaml.

If DW9808 cannot actually operate with the DW9807 programming sequence in
hardware, the description and commit message should document that
incompatibility instead, per
Documentation/devicetree/bindings/writing-bindings.rst.

Also, is the claim that DW9808 adds a ring (SAC) drive mode over DW9807
accurate?  drivers/media/i2c/dw9807-vcm.c already defines DW9807_MODE_ADDR
(0x06) and DW9807_RESONANCE_ADDR (0x07) for DW9807, so this appears to
describe what the driver leaves unprogrammed rather than a hardware change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-dw9808-=
v1-0-515c0f1545ce@enser.io?part=3D1
