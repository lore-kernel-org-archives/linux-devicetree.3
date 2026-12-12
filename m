Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115754;
	b=loZnwW6XZIgsdHC30/hAFfePvRfm1f8614JtGDi4EMcMvDREMNtJ9onjPYAQ3Vl5E2FG
	 2ZuGZFogMdldOPi8UzpjMKOs7RwMxVpv+XoBwndcjdOY0G91MDDPipBvmZP9T8xJH5k8o
	 wjeMpv/t1FRKXSMR1vXItL16lKRqMIi4lF2TWBpDAIfo8xU4ttI4PRtkEr6EarEjGePxW
	 5aGue1LWvD0mDGc35yVO20/rOJW8DuP8Ncg9gg+SzH6GPm+hNnBJFTq1ZYlzns6z5hwgO
	 RhaZv5TLCa1xc0i0gYVBMBQ5kq7pMN5FMsadoLjFei1Z4Nb3PIj5dKWqZA8UUYhI0Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b5j5tbRYA6ga0n/Ib37N/k5zc2yEUl/C5C/2MvMC6Nw=;
	b=YZiGzj0FlLZ4qLnbYi12w91aXFKRzTRFv2VFY23+OLu60biBs+DVKdYH/thdhLcnfwlz
	 BuJNJI6L5IV2Q/uMnoQ5GN++Cng3GH/H6+oT5xiFamtQaGldT7nTQA95w3aNECEQmexE8
	 k5AKt/2GFlKb0Inalyhztt0Ks5ZYQaNayxL9dVmz/emnOponUsIp33NXG+Hbl1QMkCSn5
	 VWR7OaSJLe4fT+7ey13kcXPxAjWwRo/eA2lQfNyuP7v6qiHVtKMPktiPtjkkh2c/0yAXS
	 AWLWS2EvmxS6Flio0UxHrwGVV9oQk1ukM2mAAEqYmwMunAFAjRDQEOqfH4Hs0Y9+KHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYm4kWgN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41E8606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYm4kWgN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563E71F00936;
	Sat, 12 Dec 2026 22:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115753;
	bh=b5j5tbRYA6ga0n/Ib37N/k5zc2yEUl/C5C/2MvMC6Nw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OYm4kWgNhy7XHeFfKFyV/x5H3K25jqXYQMkyVNIzAwFi6Q1mJPyhZpKIgSEhC39No
	 l86pYhGsX3XhMTVBh6Ze0+VXjQETwyj7dhNSNwGD/EkL6Pw/PW15uEi6uPP1OLCMeR
	 cIxTD8FGQ2KIAMJSr3pP3KaVMPJ1uuP2Zf6HhrsPiu/wWW/RIVm26v0qQ/t8bXAudA
	 Bt11HyQcYecTEXEG7u+aWDpDKyX4RWjQE7EtvKY3LZL1HhZ3az2h/X1Z7HTnLVNkYJ
	 ey26ppA3DoFimeUORW2baI3IxMXhXT8GDI5n8x6P84JRLMmxsAuWlKtYKySxh4dDVw
	 K6gAPoROcvUXg==
Message-ID: <sashiko-outbox-266096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v18 03/13] dt-bindings: dpll: add SiTime
 SiT95316 clock generator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211224841.8862-4-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-4-arouhi@sitime.com>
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
Date: Sat, 12 Dec 2026 22:49:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: dpll: dead 1[01] alternative in sit95316
  vddo*-supply regexes
--

commit ac900b7f66ec36c7e338aaf42d48480abd2ad73e
Author: Ali Rouhi <arouhi@sitime.com>

dt-bindings: dpll: add SiTime SiT95316 clock generator

This commit adds a Device Tree binding schema for the SiTime SiT95316 and
SiT95317 DPLL clock generators and adds a MAINTAINERS entry for it.

> diff --git a/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml =
b/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml
> new file mode 100644
> index 0000000000000..6e6a3dc9f5205
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml

[ ... ]

> +patternProperties:
> +  "^vddo([0-9]|1[01]|0_1|10_11)-supply$":
> +    description: |
> +      Supply of an output driver, named after its VDDO pin.  The SiT95317
> +      has one per output, VDDO0 to VDDO7, numbered as that part's
> +      datasheet numbers its outputs; in the pin numbering of this binding
> +      those are outputs 0, 3, 4, 5, 7, 8, 9 and 11, in that order.  The
> +      SiT95316 has VDDO0_1, VDDO2 to VDDO9 and VDDO10_11, the two shared
> +      pins each powering the pair of outputs they are named after.

[ ... ]

> +allOf:
> +  - $ref: /schemas/dpll/dpll-device.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: sitime,sit95317
> +    then:
> +      properties:
> +        output-pins:
> +          patternProperties:
> +            "^pin@[0-9a-f]+$":
> +              properties:
> +                reg:
> +                  enum: [0, 3, 4, 5, 7, 8, 9, 11]
> +      patternProperties:
> +        "^vddo(8|9|1[01]|0_1|10_11)-supply$": false
> +    else:
> +      properties:
> +        vdds-supply: false
> +        output-pins:
> +          patternProperties:
> +            "^pin@[0-9a-f]+$":
> +              properties:
> +                reg:
> +                  maximum: 11
> +      patternProperties:
> +        "^vddo(1[01]|[01])-supply$": false
> +
> +unevaluatedProperties: false

[Severity: Low]
Can the 1[01] alternative be dropped from all three vddo*-supply regexes?

Neither SiT95316 nor SiT95317 has VDDO10 or VDDO11 pins, and both branches
of allOf set 1[01] to false.  With unevaluatedProperties: false, dropping
1[01] from all three patterns (leaving ^vddo([0-9]|0_1|10_11)-supply$,
^vddo(8|9|0_1|10_11)-supply$, and ^vddo[01]-supply$) keeps the same checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224841.8862=
-1-arouhi@sitime.com?part=3D3
