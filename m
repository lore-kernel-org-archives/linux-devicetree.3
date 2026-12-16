Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437955;
	b=bvNxWExWRlbhnBvr+LGqu+1V5wa1hrv5d1s2jSa60Vrnneuefu32P38yXKjmB0Si5Yju
	 v1kg2TRp+H+WWSRbKR+AEseXpGVUGxlTo3HaHv1/S5JEzOEmfqlnFTSM9gtEsS5dKvnM2
	 s9MIrWUGlQtiyEZS39codtMl05KZR2exZcL2xFi/JOvVgCaFUV94yy8ouFRl0Jn9IoN+/
	 pzP1AM5LJ3FXWVgXLKwSZcB5LGB+QN+nIP05E4RWIcRZPLjPmbFvfquHZ+lC82xYWbmeg
	 5pcDK9+GkE/TRp0pUF6r3wtycfP3HVNcxu24/4be4y1vaeu+nW4L9lewdOIgC47aXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EtrfRgXHRoC9fKsfXOCNmkLzGfG7zhhagJkPoxNMfoU=;
	b=lCCf79rWedWNqb2fkUzcZH+RN6CoeJ9X+cl/T2N2lunticmsgH2rKFi6F1bJw4yJ2m1x
	 9q6YATXqG8MYmXuycr5m8D+aAKMJzHaVLygLq71/UHPHfOXGvF41qnbwucQ3kkcLch4S9
	 nUpinH93GPcQzJe5xob8hrtfVkDDplT+zy/jj8XjzVMrH/RUSXSt2NBVOR33D9UJZRtqg
	 tKL/taV+jiwGBGQTDUfEWpawbITLtSLkmmO1B3ED7bpnZEjOr7A4tb6Y92Dj5ylSlXTre
	 yWM7VGo7QDzMs7+gZgMSxrPitvS31WbqH8VeUxDyQUG9yQk/akHfV6SKVdW2RG9IqUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9BYxoIU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F077606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9BYxoIU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E067E1F01562;
	Wed, 16 Dec 2026 16:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437955;
	bh=EtrfRgXHRoC9fKsfXOCNmkLzGfG7zhhagJkPoxNMfoU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J9BYxoIU9Z4IDYwaXDFn2JbuxECbEI9L/mxoeXxyszKOAm0QU70LbEbsaMLuxqYsL
	 tr9X2DY8L7WhEy8v032qMgNvOmnW4Iwc/BZVTXOInawaJ8/24ER15a42hL0GM5zIDy
	 pIvq7PuLSkrWPq6KPCvWMoFSqpWtpMqbL4WX8yWllHim4BA6sHBVykf1PFz5Bz60H7
	 smmvOJMjmAsn+VTCauSobyCZxgYw60boeLmp4WHds/J5oGT65PhwV/3aRVMPDoCUjN
	 CoQjPVKUHqNKQWi6SI7N2E4iIjToWQHoxZR/hSYXMwK0PKfxj6zfeev5RMNspzlU2a
	 t6fThd25G3ROg==
Message-ID: <sashiko-outbox-273449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: soc: amlogic: clk-measure: add the T7
 bus clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261216161258.1715473-2-tanure@linux.com>
References: <20261216161258.1715473-1-tanure@linux.com>
 <20261216161258.1715473-2-tanure@linux.com>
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
Date: Wed, 16 Dec 2026 16:19:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: soc: amlogic: over-restrictive clocks: false on
  non-T7 SoCs
--

commit c835b7bb4462572fe80e73c7168e5a6701127c39
Author: Lucas Tanure <tanure@linux.com>

dt-bindings: soc: amlogic: clk-measure: add the T7 bus clock

This commit adds an optional clocks property for the clock measurer bus
clock and disallows it for all compatibles other than
amlogic,t7-clk-measure.

> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-=
gx-clk-measure.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic=
,meson-gx-clk-measure.yaml
> index 16893f4275328..be5955e145592 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-=
measure.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-=
measure.yaml
> @@ -36,10 +36,25 @@ properties:
>    reg:
>      maxItems: 1
>=20
> +  clocks:
> +    items:
> +      - description: bus clock of the measurer registers
> +
>  required:
>    - compatible
>    - reg
>=20
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              const: amlogic,t7-clk-measure
> +    then:
> +      properties:
> +        clocks: false

[Severity: Low]
Should clocks really be forbidden on all non-T7 compatibles?  Five other
SoCs already listed in this binding define and export the same measurer
bus clock gate in drivers/clk/meson/: S7 (s7_sys_msr), C3 (c3_sys_msr_clk),
A9 (a9_sys_msr), A1 (a1_msr), and S4 (s4_msr_clk).

S7, C3, and A9 register these gates with flags 0, so they are subject to
the same late-boot unused-clock disablement as T7 unless their DT nodes
can reference the clock, while A1 and S4 currently mask it with
CLK_IGNORE_UNUSED.

Forbidding clocks on every non-T7 compatible blocks describing these
existing gates in DTS and contradicts the commit message claim that only
T7 is known to have this gate.  Dropping the T7-only allOf restriction
(or allowing clocks on the SoCs that have the gate) and updating the
commit message would avoid that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216161258.1715=
473-1-tanure@linux.com?part=3D1
