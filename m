Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027841;
	b=cFD+YJijeztN/u6blxgsDIMOUWZJAe1NbFR6FXawiQblsmS5KpyyRgz3oIPuF4cnYETh
	 RjhTIPDi+iCt8twejwfCBQQkB2g+skt8r7lYTUSV+21YkbIBZcaKnXSZfRQTnz5qYFh9E
	 5RSUFdk/R1ahKNiyXLxcuBkx0dbDMoCS88728Izw9gcIosWidAzcTaVvdSYdaKd441yB4
	 juxmkTcIVUwAjcmNeOzCMHSrmSwMzhDtmSBhNE7Pol6aQDth6RXg/kHo6gQJEZz9MPYzH
	 J4Y8lylMUO9lqOLq2gCa5vrVQDOOMJtC9jjcHcG5quBKgfTWWpww+SFQ5VkDshfFx6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CPqGl8VZ8PBbfcR7EDONRkocYWIf6RRyEeeHedo+8oI=;
	b=T4xS+BLsdHok0fCbufdQnVmAgtU7CPKXI0ciiVfWfdg3kEXpv6nTk8ISYZ8BPhAAhm8s
	 dIFzj7KFyuqcHc9xMFkpjH4ERLIniO90ZonBqa6Anla1vXXOd+caq4nknhtwtHgCoe6jy
	 S9nowWC9l+JAuw2dA/KdckQ4CrUQ37bGM65vHh2ywY8dhaSSwiIz3mdk5Ir9xxfurFLEF
	 5CtNjjLIVD3mWtKxFmChSJ2qcXQXNRmhfIbOh+a/HP0E0hkqbZ6pMyvBFTw0qkIyljYmd
	 +PLjtLN4Oe1yl39HYkZNEYZaMDtLbZjQLcyCCC1UvIuRaXrbxZXOhDAM3/37q9Y4A0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT9izdDL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD44F606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT9izdDL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4ED1F000DA;
	Wed, 23 Dec 2026 12:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027841;
	bh=CPqGl8VZ8PBbfcR7EDONRkocYWIf6RRyEeeHedo+8oI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NT9izdDL4ITmtnWHy4z/YKZqTs+W6Ks1YaiYgJnnXxIxpBYmURSeH/sd6vQ7s5CxZ
	 lzd8jdk/UFMqu1cwgCK+EsQMglrp1V+rizuX8OBjUp8zi88AXcQz6EZCvFLwsCq2+v
	 vxoqmm/26yQ3W2GqK9SFMR01dxPaMEWN+PeOiikKEwX0/t9v3cRYZ3nsf5wZkm/ksZ
	 M3tw3yxrDoqOo5Es/hMmIKT+Fqe2lJP9dMinVfYg+6KLFgg1FkK+myW8/KH+x0LD+k
	 KMoc1EoQllhAV5fmxzYYjPsvhPrD5XXxdbg+IssACd/TLKUaMntCaRDfG82ZekYI3E
	 293S//bLch+bQ==
Message-ID: <sashiko-outbox-286061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/13] dt-bindings: display: renesas,rzg2l-du: Add
 support for RZ/G3E SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <0060e9d872a2e12bd18c7eb2f0c9d6d24225cb2b.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <0060e9d872a2e12bd18c7eb2f0c9d6d24225cb2b.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
Date: Wed, 23 Dec 2026 12:10:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: renesas,r9a09g047-du allows invalid
  port@1/port@2 mixes
--

commit af6ffae650c9db068641163d2f8236f0570bdfdf
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

dt-bindings: display: renesas,rzg2l-du: Add support for RZ/G3E SoC

This commit adds the renesas,r9a09g047-du compatible string and port
definitions for the RZ/G3E SoC Display Unit, while forbidding port@3 on
existing SoCs.

> diff --git a/Documentation/devicetree/bindings/display/renesas,rzg2l-du.y=
aml b/Documentation/devicetree/bindings/display/renesas,rzg2l-du.yaml
> index 5c9b15a09deed..14315b2898e13 100644
> --- a/Documentation/devicetree/bindings/display/renesas,rzg2l-du.yaml
> +++ b/Documentation/devicetree/bindings/display/renesas,rzg2l-du.yaml

[ ... ]

> @@ -146,11 +149,33 @@ allOf:

[ ... ]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: renesas,r9a09g047-du
> +    then:
> +      properties:
> +        ports:
> +          properties:
> +            port@0:
> +              description: DSI
> +            port@1:
> +              description: DPAD
> +            port@2:
> +              description: LVDS 0
> +            port@3:
> +              description: LVDS 1
> +
> +          required:
> +            - port@0
> +            - port@3

[Severity: Low]
Should port@1 and port@2 be mutually exclusive for renesas,r9a09g047-du?

LCDC0 has port@0 (DSI), port@2 (LVDS 0), and port@3 (LVDS 1), whereas
LCDC1 has port@0 (DSI), port@1 (DPAD), and port@3 (LVDS 1).  Leaving
port@1 and port@2 optional lets dt_binding_check accept both a 4-port
node and a 2-port node that match neither LCDC instance.

It also leaves undocumented that LCDC1's single-channel LVDS uses port@3
rather than port@2.  A oneOf under ports requiring port@1 with
port@2: false, or port@2 with port@1: false, would enforce both hardware
topologies and clarify the per-instance mapping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798024270.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D3
