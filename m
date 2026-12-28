Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470006;
	b=K8Exn91tPKRoRbS0IZbfBUIk+HEzXoVscS8BhAXikpUfoDAxcck6h4ddLKBkfjMHEb/V
	 g/G9J3Dv7McYawd1yQiZMtz2x1/QdAqRNBzghOJPj+1F1106qczThEOCjoOs5032qtc7M
	 KonXIC/JlMbsb+OC/Hv63teXU7oyASfwA7ajykISsxWVGkbw0OohvKYVw2+uilELzv57x
	 y09JvKWMKq7Sf59tOTqLynGq+AawFlZerBHIoqx5dQUQOsy9VDWP8KUwMkMpV+aOG9sSX
	 MJQZwJLjtEVT7se5bkiMFR73HFtPCa8vQu4ClRJaJeDB6naslZF02XuMt1sPxESH6Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470006;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lYYjTal+9TGsOF2tXwpu/j6PX/4hNUWXc1aCMmzSvPc=;
	b=XajKbrc7x13Ol8LMT3LFMl1d+wjMi4V3uOIa1PoQode5O66FJv2FZo/1hNo/u8PcMISa
	 Vo9Pjdl1RJxYWQI607nb7dYJj68TGemDFuG8meoBwy+SpfOAiLKwFgFHYhGW7eAhCuWB+
	 o81vZtgj1cD7sw3/7NQGNl7HXvqScD0SOg6YXgiVPAmF3H08/C7PKp6htx/5QcOJArkIW
	 BKR4O7oyd2heRh58VCYnMJE4N/H9jb/6c/EyGOX5u/pagkf/aPIAuYVPTtPU13W2HcZE4
	 CpQbgmdHr7H6vnxVrXvoEsz7XYgSzv0a7j2iZRHLfAVSjPOc4XSFdkaZUikUYjNgVXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5mahuWr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F777606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 15:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5mahuWr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFFF41F000D9;
	Mon, 28 Dec 2026 15:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470006;
	bh=lYYjTal+9TGsOF2tXwpu/j6PX/4hNUWXc1aCMmzSvPc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A5mahuWrROReZXA9QojpT83SqeSw41B9RoTIhaTtO4fzBVuKUR230VB0HZD4aVYn/
	 2e8EYms9ULfrGoMs81+RXHDGNJ+eqX8p1ho6et6U1cvEXiAiswn/zenrdiNPEvecYu
	 EYHSLIE2DVwztGc3XY8mzO0PWXDpYtlGHFB1MmyA8qOzigFjjnxbdMTbya3SOjwFYt
	 nMPliOAAqR8Hp1fSUn8EJ5w+egSY4Gm61gozlkybgrq+lUfKFKLoUxmIxUA6/MBGdY
	 muFhhthGt0VxOpGEsWmK/PT+zfeP9HNLCQ4Yxn/ur2WcBcyt3546ZIRaGjcMkIheps
	 yM+ZyyGltudlw==
Message-ID: <sashiko-outbox-290561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature
 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayu Du" <duge1256@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228145434.47765-2-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
 <20261228145434.47765-2-duge1256@gmail.com>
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
Date: Mon, 28 Dec 2026 15:00:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: thermal: order clocks before interrupts in
  spacemit,k3-tsensor
--

commit 57f2e46378c2015ec381b487ad0bff2825f894f7
Author: Jiayu Du <duge1256@gmail.com>

dt-bindings: thermal: Add SpacemiT K3 temperature sensor

This commit adds the Device Tree binding schema for the SpacemiT K3
on-die temperature sensor and a MAINTAINERS entry for it.

> diff --git a/Documentation/devicetree/bindings/thermal/spacemit,k3-tsenso=
r.yaml b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
> new file mode 100644
> index 0000000000000..17eeeb1251369
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
> @@ -0,0 +1,83 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: spacemit,k3-tsensor
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Core clock
> +      - description: Bus clock
> +
> +  clock-names:
> +    items:
> +      - const: core
> +      - const: bus

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names

[ ... ]

> +    thermal@d4018000 {
> +        compatible =3D "spacemit,k3-tsensor";
> +        reg =3D <0xd4018000 0x100>;
> +        interrupts =3D <61 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks =3D <&syscon_apbc CLK_APBC_TSEN>,
> +                 <&syscon_apbc CLK_APBC_TSEN_BUS>;
> +        clock-names =3D "core", "bus";

[Severity: Low]
Should clocks and clock-names be ordered before interrupts in properties,
required, and the example node?  The binding convention places clocks
before interrupts, matching the sibling spacemit,k1-tsensor.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228145434.4776=
5-1-duge1256@gmail.com?part=3D1
