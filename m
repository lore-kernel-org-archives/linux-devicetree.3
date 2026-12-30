Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622605;
	b=0ZIRlCuHsptRCLxr7HUOmehZwayxpifM0tDIOeW4ezIYnVvg5BmuleTj+/mKrPvWhOku
	 otp7KKwHLex6hDmj97X2Fis0Zk3p3p/0a04eoh4csqxkrg0eY9YKBeEjITCI4i3uPmog+
	 he1HDrJACtv6HLjI6wGY+PmLpcYedyMj8MKu3TLGwmIfcThhlvuanysUemBQKCCKTpvS1
	 KstBE8nG7FDjJtBRhQOKq+NzTbjnudSjhi+nyVTDdjqiKygr9F5YOuw6LQzNefyEzdpYc
	 83vZ9DOw1vdVuOhWXMbkva//0oA66UEnXLzEXeOVxvKixTx8jOBSO9QX6a7Y8Qa64lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wfLAFOeeEUL7Iq9sAqVTPEK7SuWSFOD0RITkjln4fwg=;
	b=07nDBbO8D1wGIziHWBzzcIUm44gET1WEWBEKH0s7Cj3f7OoJ2gWT9kv/QOWkyTiJ9Rr4
	 znXIb1T1ZrdzfHRmmhHkxoTVRsTfEQirS2YVbtEAn8iLkrFxknvKs93fkrhwk9BisRQ63
	 e7RJoa2K6LW53Z0mA/pLHihpEjglrPz663Sj3cJMKzFYJ2p++VNGnidiRLB2OkndjMdoa
	 r4XcQe/T+hY/mGVxBn4roVAlUmNgk14/78x0koj553VtoM2sqfy3oVEBpAzr4QicIBGmd
	 wKTQoYLB8XYRXk/ZV/odBBJcxDInzwWNEUGfY2A/CzoNYqqZ0b/G9GcbcnkJCAVybjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6wNXiZl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C89606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6wNXiZl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A894A1F000DC;
	Wed, 30 Dec 2026 09:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622604;
	bh=wfLAFOeeEUL7Iq9sAqVTPEK7SuWSFOD0RITkjln4fwg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m6wNXiZlQjSLMwGB9xSTk5KjwOMPB3IEhM9/QQVXTG5euBeh6BzRblKW7Jurel3HG
	 GM47kAWe3qWDqxrxBww+xkqF/4p0/yi7aELTri29gR8vkZnpM721+gEXtL0u8xqQtK
	 VyEg0WJ3afQ+Ppu11+2IvGg+sfFfWHN86qmZtkXcdipXmvJxt/rfc2yMAR2n7tKwD/
	 8PNnfYHNCr4bu2PMZRnbm82hTrSsD9OGSmWKS6czWWDxxIs8vnWBW/8wSbIQsYWIFT
	 P0GuEV6lU6hwyusmljc++jVlN1M9rnNru24eRtnzLrDDGTkQGA6MItWs814DuOngau
	 IhlIYfUwFigog==
Message-ID: <sashiko-outbox-292585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/5] dt-bindings: perf: Add Power10 PMU example
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shivani Nittor" <shivani@linux.ibm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230091413.516195-3-shivani@linux.ibm.com>
References: <20261230091413.516195-1-shivani@linux.ibm.com>
 <20261230091413.516195-3-shivani@linux.ibm.com>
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
Date: Wed, 30 Dec 2026 09:23:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: perf: Power10 thresh-cmp example uses legacy event
  mask/shift
--

commit 488f2d886abbb7c930d11ea6fe2355b1e35a895e
Author: Shivani Nittor <shivani@linux.ibm.com>

dt-bindings: perf: Add Power10 PMU example

This commit adds a Power10 Device Tree example to the IBM Power PMU binding,
illustrating counters, control registers, event code format fields,
constraints and example events.

> diff --git a/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml b/=
Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
> index 7159c1dc405fa..d210e91015bda 100644
> --- a/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
> +++ b/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
> @@ -668,3 +668,185 @@ $defs:

[ ... ]

> +                    thresh-cmp {
> +                        ibm,constraint-type =3D <2>;
> +                        event-mask =3D <0x3ff>;
> +                        event-shift =3D <40>;
> +                        constraint-mask =3D <0x003ff800 0x00000000>;
> +                        constraint-shift =3D <43>;
> +                    };

[Severity: Low]
Are event-mask and event-shift in this Power10 thresh-cmp node using
pre-ISA 3.1 values?

The constraint-mask (<0x003ff800 0x00000000>, i.e. 0x7ff << 43) matches
Power10's 11-bit p10_CNST_THRESH_CMP_MASK, whereas event-mask =3D <0x3ff>
and event-shift =3D <40> are the Power8/Power9 raw event-code constants
(EVENT_THR_CMP_MASK and EVENT_THR_CMP_SHIFT).

On Power10 (ISA 3.1), config bits 40-59 belong to l2l3_sel and MMCR3
fields, while thresh_cmp comes from config1 bits 0-17
(p10_EVENT_THR_CMP_SHIFT =3D 0, p10_EVENT_THR_CMP_MASK =3D 0x3ffff in
arch/powerpc/perf/isa207-common.h).

A consumer applying event-shift and event-mask from this example would
shift out config1 bits 0-17 or read unrelated config fields, and
0x3ff << 43 is also narrower than the 11-bit constraint-mask.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230091413.5161=
95-1-shivani@linux.ibm.com?part=3D2
