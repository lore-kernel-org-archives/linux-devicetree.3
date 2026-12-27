Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388608;
	b=BhHZo67ySs9hz97D0q2RXrdz89ZHvQeFDNevWQVo18BqCA+aaUJAiVXn6UWl7e1IFA3J
	 H2lzjQOk4aQjqKOanWJxKlRxjujgFdCMFt3Z51jEhxhXehAR3AP1IQXCPPAxgNj1gmP1Y
	 6bwYvLf6vG9kQ0rZkXkgF2YB3VX3gX7n5hT6VLbb8gVkx4t9Lquz6TJsSxIT7vtcX5S0f
	 /g49UwFAamcC1xHey0mqf0dUR6Xh8BKj8RaeAzqGCCtUv0CGJnU8KJyULk+1coQK31H/4
	 brfhVS4UUNEE9yD4CI6MNFmtQHM85yunx5tW6YTyLQowqR6StuDBdrcJ7ssWvTZQQNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388608;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qCpXDMBchchLMwtL9DUT+UDCFsBPwmKGkCqa5mQqSjM=;
	b=In+ZMVO5M05kUmPhL6J7Btc5Kk7MiFPZr589mzOKTxuq/uKDcY24ES1cVoFMTqjjILZj
	 FgTl9vchmywuzLJuifGpTYIJS85NDfb4Eaucpa8YLAgOBgZT3buppvCul3L1VlQKR/3gP
	 e5YZm68y40yY5LJsQYxg+XOJFHmIHr72YewX2Fqjv0usZBwUhiXPmPuvfrviGJnoAz7xf
	 sQZqs57S69j8ua0xwBVKmuKxfMboC9krYdxkRPfL8+SrKg8P2T3iA0UM6KV/IycCFvSe+
	 yRhuoZuV5VXfB6n96m/Pt9dJsy5C7C6fcC1kK+FS9nNLgrJyTjlWnE9zCTx64WRh5AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9r1s4zw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98398606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 16:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9r1s4zw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43C041F000D9;
	Sun, 27 Dec 2026 16:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798388608;
	bh=qCpXDMBchchLMwtL9DUT+UDCFsBPwmKGkCqa5mQqSjM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H9r1s4zwcr1k2nTFaYf2Kkm9T3yAyaVlTN+25tozIQPjwoisPoXBIV3EUafGnj0Eb
	 t8mhBkKLTdVgXti/+UHeZsRqmqSI4tGizzg/n5zoKYnjZwHajOufTKUum4dZTl/G4Y
	 qRz3smAVsGAMLSuyxUMoVfW5FxEw/tGGDLvAy8qGk6gtQs786NHGC0Hw9xzWf3+Be+
	 pOiLBW6WxXa+q9kDlx8jYQ2GrPgvBwaU17wd/RJIIjFtHNUgADYA3WGUZ36vhQAAtQ
	 nBTMZzv9ey6ICNo6u0P4a/xl0ry2u8QaCTaXG01Lf8oDc6w8qJ3dmI8LjaX5qWXZr7
	 MfT+O0rN5dZIQ==
Message-ID: <sashiko-outbox-289666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brad Fitzpatrick" <brad@danga.com>, devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v2-1-5b0e8bfa7c11@danga.com>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v2-1-5b0e8bfa7c11@danga.com>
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
Date: Sun, 27 Dec 2026 16:23:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: display: vop2: endpoint reg lacks upper bound and
  per-SoC IDs
- [Low] dt-bindings: display: vop2: endpoint description references
  Linux DRM internals
--

commit 0d8cffc312c78dcf8fe22f7d95614d2ad4b25d63
Author: Brad Fitzpatrick <brad@danga.com>

dt-bindings: display: vop2: require the output interface id in port endpoin=
ts

This commit adds an endpoint schema under the VOP2 video port definitions
requiring a reg property with a minimum value of 1.

> diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-=
vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop=
2.yaml
> index 93da1fb9adc47..4805b4a49e7f7 100644
> --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.ya=
ml
> +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.ya=
ml
> @@ -112,6 +112,24 @@ properties:
>          $ref: /schemas/graph.yaml#/properties/port
>          description: Output endpoint of VP0/1/2/3.
> =20
> +        patternProperties:
> +          "^endpoint(@[0-9a-f]+)?$":
> +            $ref: /schemas/graph.yaml#/properties/endpoint
> +            description: |
> +              Connection to one of the VOP2 output interfaces. The reg
> +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> +              defines from dt-bindings/soc/rockchip,vop2.h, and not an
> +              endpoint index: the rockchip DRM code parses it to decide
> +              which interface mux to program. Interface id 0 is not
> +              valid, and a missing reg parses as 0, so both leave the
> +              interface never enabled behind a misleading port mux
> +              timeout.

[Severity: Low]
Should this description omit the Linux DRM driver internals and runtime
timeout symptoms?

Documentation/devicetree/bindings/writing-bindings.rst advises against
referring to Linux or driver behavior in bindings, and minimum: 1 and
required: reg are already enforced by the schema.  The binding can just
state that reg identifies the ROCKCHIP_VOP2_EP_* output interface.

> +            properties:
> +              reg:
> +                minimum: 1
> +            required:
> +              - reg

[Severity: Low]
Can reg also be bounded with maximum: 11 and restricted per SoC?

include/dt-bindings/soc/rockchip,vop2.h defines interface IDs 1 through 11,
so values >=3D 12 still pass dtbs_check.  On RK3576 and RK3588, reg =3D <1>
(RGB0) also passes minimum: 1 even though rk3576_set_intf_mux() and
rk3588_set_intf_mux() reject it with the same port mux timeout.

Adding maximum: 11 here and narrowing allowed reg values in the existing
per-SoC allOf blocks would catch out-of-range and unsupported interface IDs
at build time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-bradfitz-v=
op2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com?part=3D1
