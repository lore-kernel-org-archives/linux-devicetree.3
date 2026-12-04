Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364788;
	b=4QmcsOljBLVo3JqhV4zdiG4+qMv5Uf1WpncQpoRTXFEnprvumZLRdD8q+TFQmsXBTjcZ
	 t5Gd5F5z7TFC0Z6qFvm29bWlWA0fGMEoumERDEAVbz4vsudne4Ol2Zgsf/OljyOCr4y7m
	 y0IDodmQQktK9pBC5heLoa6wKvq3goAsv5TLMfyZKZhc2bsRzH4fx4dX9vFm69m+QaJwk
	 g1N42H0EoEP5+KBs//teLm45Rv2JRdLgc4U6+dyFfgAkoGHL0c716BuOg06CjjedRVj72
	 GGt5PCQKcPAOYaaaUrWGObkxZxNzO+eZpUqDTxexcJxTzbt91euGtPZwvGnXgVyCx0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Lqgt5BRh/rJBGK93nfZRhqoBHl2393Vq0kTNo71Nawk=;
	b=RHjR7zc4sxQou9yK6Ll/qRpS7qMaP/s1pR9jZNI+eRF+Mp0fflpG4J9TdtoOuSQLmXN3
	 4+Xp5+AlR1UB7GEuyTMmTE37hqIDT6rQlhIMAYZVP+2zQM9S8PPQ+pgIrhQ25Fx+iJa6Q
	 f5L9HUzdc9jgj1dXq7tkQ3xlVtqlwU08m1jF3TENJoavEz3ei6U4R+HTDhwOJ2uBZ710T
	 lZ69Xn7ugyxmoX7TyjSWvmmz7AaM3kv9zZgbtqPB1FUNTC+ZbTBWeau40AnQ/6aOieYGb
	 75rt/EDAhxvD0/8nsbSdMGGl0XcKxW49WzKOa2cVhX+8uvItKZzxd3V/ruFjE+xJXnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQie6bOW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E46606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQie6bOW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4D51F00897;
	Fri,  4 Dec 2026 06:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364787;
	bh=Lqgt5BRh/rJBGK93nfZRhqoBHl2393Vq0kTNo71Nawk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gQie6bOWob++qMzlQMryS3N9xPPHi2yJc2hKxFmFo5UXGl4WUJgPCm0Ve7T8LaGMm
	 7Dntwx18j3RE0WiNW5FJLVSZ3v7TyYAXmNVOccdl1TX+dfb0RI20EBYEwvBG3ZAqbC
	 K3N/ZRl8s72UbQ/Pk8LCqhd8OkLEpo1XtpDkBjB/qOObfjm/H6GAUl/eakhBXSUHqZ
	 286ECkxwI2yW+mAMN5Y1QCQeKL4DU7vPACsQ8j2f7UrW+Hmg958sr5rj4b0wdxGSwX
	 LD2nObi2kBJdEzWdOxypd77+KlgsgcuP08s6Oa5VyLcUNK4mB9MP+1CUWyIt5xy7Tb
	 NSbFwRhEF2oCg==
Message-ID: <sashiko-outbox-249190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/5] dt-bindings: timer: Add SpacemiT K1 timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-spacemit-soc-timer-v5-1-c863b6ffc645@linux.spacemit.com>
References: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
 <20261204-spacemit-soc-timer-v5-1-c863b6ffc645@linux.spacemit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:13:07 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: timer: unexplained minItems: 1 for three-counter
  interrupts
--

commit 1d2f0b8c5b41df62c81fcfb51a55f9c7c56ffa38
Author: Troy Mitchell <troy.mitchell@linux.spacemit.com>

dt-bindings: timer: Add SpacemiT K1 timer

This commit adds the Devicetree binding schema for the SpacemiT K1 timer
block, with K3 supported via the K1 fallback compatible.

> diff --git a/Documentation/devicetree/bindings/timer/spacemit,k1-timer.ya=
ml b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
> new file mode 100644
> index 0000000000000..769cb78a84870
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
> @@ -0,0 +1,71 @@

[ ... ]

> +description:
> +  The timer block contains three 32-bit up counters, each with three mat=
ch
> +  comparators and an interrupt output. Each counter can use the function=
al
> +  clock or the internal 32.768 kHz clock and supports free-running and
> +  periodic operation.

[ ... ]

> +  interrupts:
> +    minItems: 1
> +    items:
> +      - description: Counter 0 interrupt
> +      - description: Counter 1 interrupt
> +      - description: Counter 2 interrupt

[Severity: Low]
Should interrupts allow minItems: 1 when the description says each of the
three counters has an interrupt output?

Leaving a variable interrupt count unexplained (along with the single
interrupt in the example) encourages DTS nodes to omit Counter 1 and
Counter 2 interrupts based on current driver usage rather than hardware
wiring, contrary to Documentation/devicetree/bindings/example-schema.yaml.

If all three counter interrupts are physically wired, dropping minItems: 1
and listing all three in the example would keep the binding complete.  If
some instances or SoC variants wire fewer, the interrupts property should
document the hardware condition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-spacemit-s=
oc-timer-v5-0-c863b6ffc645@linux.spacemit.com?part=3D1
