Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385924;
	b=0oARXNSMHfsGG6o9llag0pRmhpns1wzWfI981aVUZCgwxgb4fb5Qk0MpSXC/QtWAX5lG
	 0AgCcoVX1N7laqIWbibAOTpnO9DLfcvthRG/fR2vq9Tcy4m7QILJB5GRAeQyzgCFB/e4/
	 V1sDh2rxMwKyd73fYRghtOgq6dGSciCEaaDGn9+aKiJwxGaSVZ7cpF2+Oj5xBS45osO8u
	 XNOF/Hrz4fWwsX3abvAIWXhuIQRzOmXicRBXfx3oLWUmrBIxGgDFffBIyuPthIAEDg3/r
	 auzSD8gdoRW+E97q8SqhfdaHgjchzhuNuMn3iwuqePyFkx20XR1knydp/18u+SOsRpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385924;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=953JlF506NC94X0c3JK9t+Xt0pcKXbXt/6gbqfEH1dI=;
	b=2v6Jb0ed4xcbWlg3B+cz4drDc1bYKzolpnZTe899bjtnErIOiI/WaPjmELEm788NBoZA
	 LYNGXHzYAk8mXSVyELpQB5Wknm3cxYlS4RyosG9ryfETaU5naBfb4/+QJzHT5ROpMV5PE
	 CkJl2cBrP7pKv1trtQWZAscbGYHS5nugN6QbwDPJVi8VWqDH360PsX0MxMFeDuWuBm1M1
	 IaPjj9YR9O5wKZd5a57Wcx0Uqqiu6hkyZVA8ZKV9EvhLxHcCU+LBQj1cyRlAfYypjBjse
	 1nZ93krFb2cPfIIfFgrbqjrHbB1SztEeCzIaXh0NzD9b2brypH6tc9i2z54BTgypJ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJ3T33Qo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC7B606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 15:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJ3T33Qo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15FBD1F000D9;
	Sun, 27 Dec 2026 15:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385924;
	bh=953JlF506NC94X0c3JK9t+Xt0pcKXbXt/6gbqfEH1dI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fJ3T33Qoc5Gmi8wbVOEIN1nVlgUGtAHGkuYqVM+JD0M6pXSV9ZYASBpEHKcBRxh65
	 X/lnXHhkhUZa0ULEgVJJyWskpNsnWnuzSKynocER3ixdQByVGQadIfQvgrIw0vqNBI
	 2krwvaEQy2a0vDcHvLmLtVFHCPQp7rPXClTGcZeOMLfwSx1V9GbcU+VELZ1KR6uj+t
	 iEN8PCSwKHDswid42+ab41yrXt/mnKggjWdONsPEBwNCAQgb7bwXjN1DEc9x28MnQ0
	 UQjDS1DNF0JE4SdKzgR10Z61oxiccivE1sU+x+6Ps0q7KF2bnmdVlVxY/bIwi1ZpE0
	 quEm82tYQH7iQ==
Message-ID: <sashiko-outbox-289653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: display: vop2: require the output
 interface id in port endpoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brad Fitzpatrick" <brad@danga.com>, devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v1-1-e8f250e11f17@danga.com>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v1-1-e8f250e11f17@danga.com>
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
Date: Sun, 27 Dec 2026 15:38:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: vop2: endpoint reg lacks upper bound and
  per-SoC IDs
--

commit 048a517c82d7c66cf2d2cc9179f9a4461cfc026f
Author: Brad Fitzpatrick <brad@danga.com>

dt-bindings: display: vop2: require the output interface id in port endpoin=
ts

This commit updates the Rockchip VOP2 DT binding schema to require a reg
property with minimum 1 on port endpoints and documents that reg holds the
output interface id.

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
> +            properties:
> +              reg:
> +                minimum: 1
> +            required:
> +              - reg

[Severity: Low]
Should reg also have an upper bound, and be constrained per SoC in the
existing allOf blocks?

include/dt-bindings/soc/rockchip,vop2.h defines interface IDs 1 through 11,
so without maximum: 11 any larger value still passes dtbs_check.

Each SoC in drivers/gpu/drm/rockchip/rockchip_vop2_reg.c also accepts only
a subset: rk3566/rk3568 accept 1..7, rk3576 accepts 2, 3, 4, 10, 11, and
rk3588 accepts 2, 3, 4, 6, 8, 9, 10, 11.

On rk3576 or rk3588, reg =3D <1> (ROCKCHIP_VOP2_EP_RGB0) passes minimum: 1
but hits the default error path in rk3576_set_intf_mux() or
rk3588_set_intf_mux(), leaving the interface disabled behind a port mux
timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-bradfitz-v=
op2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com?part=3D1
