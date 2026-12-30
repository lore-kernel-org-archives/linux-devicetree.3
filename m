Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647906;
	b=TcWcYSPWoscL6NC6gGUAyffOJibqx0jymaRfl7thdUWuZ68E2NvpAnw4nMOsyoGEuodf
	 d/WWhR0GL716FcSd4T1NWy1/NvG3sssRtg3nJEutE4jwthna+NVGCBy6OTx57TBjmchQy
	 IV4ZX+avSam0nHkDpdNs9Luw3PIUsVbcdQz9PpZBM8xMemUUIAnsVLYJ5QxTW1vsDp9CK
	 WDnr3Tq8Y/F5RP6a5eSR8Q0yfSpKvliSdGsxQDJ2axMfEk/CSKCtNhnDXrpjRat0jZCcO
	 9VyfxzV20BDFbRgXtLI0yDv6shpCz3Y7caKlKL2KedGUlcW2pPs/Lp6poMHf4TnqiaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I/Giw2GN5OGAcK0HjIO5BoledEsgaWYZY60TuhdV6HU=;
	b=Cbhz5yLM+tLcq+blSYxlX06GmRV0qO1/bS87Fu6l6qIqctBLRjMDIU1nGRpxd/4SdEtg
	 C1fNsUtpNHd4rymcORJQfuuHppHC6YxR9VqnyG6x4lu+eMpRfGkcMjngKrMbcY+S2uL/S
	 bb36kXw7elYRWOLWEKvNEQ++YSWDfglSPHuvuKWZRK2JQlwOSirwltyrt9UXoJEhXlo2F
	 cSMMUf9HXLVT6k4GUjBBOrFERcM1dcdUVVA7XdFvGWfh9zkxaVyb/EHa/4mIBt5janu6e
	 m/CtiA4FhUTq17llilszBriLam11X7bnj9rBYbKZV3WJPWa4dtYFkIxr0PnbpglDVMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9c5BzHf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA83606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9c5BzHf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95ABB1F000D9;
	Wed, 30 Dec 2026 16:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647905;
	bh=I/Giw2GN5OGAcK0HjIO5BoledEsgaWYZY60TuhdV6HU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R9c5BzHficFPVc3gBOA55BsRaq0aY1PjM2k8rKaDiTLOqc6pM/sA1l/eNSzxtQdLF
	 QUwfVGNYK7bqlMkYzoyJX4DHvZFWKw4FjXT5nMPWsBtCMn9l4hlfi7A2VRJOEJVxhG
	 KUPKuGNzXLFRQ00TZ7BR+9W1GM0h9UHc1BhpiWkaPcmlPVM1OZDFY5ubIi0dG5C6J2
	 Dl7V8IS3DfDL4MtkvhtxrTeD125rKNoTwe/24pVseVJ9N7bgOsfaLLYV/Cu7MXreF1
	 AFAoMKQI+KJ+dC+murRfL9JdpodoJdN60DRMco9iNgwPplMGtAhZ083WgsbybFbyI8
	 zzN+yZ7RPRs8g==
Message-ID: <sashiko-outbox-293063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brad Fitzpatrick" <brad@danga.com>, devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-bradfitz-vop2-endpoint-interface-id-v5-1-b5e00755bbb9@danga.com>
References: <20261230-bradfitz-vop2-endpoint-interface-id-v5-0-b5e00755bbb9@danga.com>
 <20261230-bradfitz-vop2-endpoint-interface-id-v5-1-b5e00755bbb9@danga.com>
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
Date: Wed, 30 Dec 2026 16:25:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: vop2: missing upper bound on endpoint reg
--

commit 26a315a6ca99c8ee4441526c9c70b36a3805a1f9
Author: Brad Fitzpatrick <brad@danga.com>

dt-bindings: display: vop2: require the output interface id in port endpoin=
ts

This patch adds an endpoint subschema under VOP2 video ports requiring a reg
property with a minimum value of 1 to match the ROCKCHIP_VOP2_EP_* output
interface IDs.

> diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-=
vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop=
2.yaml
> index 93da1fb9adc47..0ad3a7ba79425 100644
> --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.ya=
ml
> +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.ya=
ml
> @@ -112,6 +112,19 @@ properties:
>          $ref: /schemas/graph.yaml#/properties/port
>          description: Output endpoint of VP0/1/2/3.
> =20
> +        patternProperties:
> +          "^endpoint(@[0-9a-f]+)?$":
> +            $ref: /schemas/graph.yaml#/properties/endpoint
> +            description: |
> +              The reg value is the VOP2 output interface id, one of the
> +              ROCKCHIP_VOP2_EP_* defines from
> +              dt-bindings/soc/rockchip,vop2.h.
> +            properties:
> +              reg:
> +                minimum: 1
> +            required:
> +              - reg

[Severity: Low]
Should reg also have an upper bound such as maximum: 11?

include/dt-bindings/soc/rockchip,vop2.h only defines interface IDs 1 through
11.  Without a maximum (or per-SoC constraints in allOf), an out-of-range
endpoint reg still passes dtbs_check and hits the default branch in
rk3568_set_intf_mux(), leaving the interface mux unprogrammed at runtime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-bradfitz-v=
op2-endpoint-interface-id-v5-0-b5e00755bbb9@danga.com?part=3D1
