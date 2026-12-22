Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935137;
	b=xXympUHQU7H8/iRaz6ivM/8YYPxOnun4bq2bulcWStZk/uarPOBQh65jaDem51uCtvR5
	 c9LLww0OB/5PzDeBNtWLrn8lRsn0E0ks1vy9J+XwMEvK9vkSgVM+XZBnzJIK3BS+9oi4Y
	 g+LmABJtyn9ZuA+h0rLi+SiguYsVpVeYD5/xYYrZx0vR57MTHGxSsJw3fA7fKbxVJ19+b
	 d3RPzlLlBRk9IOJINFOrXpI4OMNNb3I7I6c823C+aZHl2+/JwKjjR/4fBbDOl25IdEVV4
	 UiJF1+8YQIlBZTg7aXRfZBJPHDd5IZvE9DsPMUsGvlvOkwmoe/nVuJwqwwt+VuJ5n7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JXMq2UPm6OJrD8LAq3jbHL9yJevJ26zuXxAkYul1s7M=;
	b=YVKhskwteV/dbiwOZC/CoUWbAeMB6x9/W4I8ZWo15ms2MmNRm5vQhQ9HXQ1pSmuQjjHR
	 q4GC7G87metJ3zORRTfr4EKuhsNHiqnxyXHseg7sO/a8yzZmXAV8zGuKQYmDYX6zIPr4N
	 EFloDLRxsQLyinOMLELl+5tzVSt6PBykkln9dnLnBzrSJlAkVDIPLcZz35qcFqbz+bz+F
	 GY78IHskpXRazgjfIKN/TwBuf2knOApsoiHK8nn0Iz04xt1a4OGfT/ZHlfm1apHknSdxf
	 g7GyTX7mmOeRIokB6AFY5FreiRoAsvHEMlrew4atk96cRz5vIcvGsQWWkFVS2aEhpcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0x2P5R2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 145C9606A33B
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0x2P5R2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2791F000DD;
	Tue, 22 Dec 2026 10:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935136;
	bh=JXMq2UPm6OJrD8LAq3jbHL9yJevJ26zuXxAkYul1s7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q0x2P5R24LlBX90shnAo6USx9Z3jUn/Av6Q/PU6q5YMCe7WZv4sZjFHGe60pln+t3
	 pYxUyW2MjJwIDSeN29edV3PTFlRq3ARVl/73/Cast9fX6wlqcRYLA6+zsIIXWIfc0s
	 yxWYaQiiVw9kGQTECdOpzEdDOouOXGDSrcF60vSwQGVPOO5UE/pPgJ7WJ4oxEQBMTO
	 s6UBj5O3yXDXZsR9WHwBrSrWOz0mn8ZylEQv/zMS0xv2thezcl33eER+Fl36FgNsOr
	 7igeCAVjUH0K7nDD1acwkBcreBQYiWxS3hF9qj9fx9rvgZjwRnhCOQgxwTLlVXEFcv
	 xVTMqR3LpuK5A==
Message-ID: <sashiko-outbox-284128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: soc: nuvoton: npcm-gcr: Add
 nuvoton,disable-gfx
Reply-To: sashiko-reviews@lists.linux.dev
To: "William A. Kennington III" <william@wkennington.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222101842.848164-1-william@wkennington.com>
References: <20261222101842.848164-1-william@wkennington.com>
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
Date: Tue, 22 Dec 2026 10:25:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: soc: nuvoton: duplicate gcr label breaks
  dt_binding_check
- [Low] dt-bindings: soc: nuvoton: nuvoton,disable-gfx encodes
  cross-block policy
--

commit a87006777dcf28d1bb7d0337553678fa3e4a4b32
Author: William A. Kennington III <william@wkennington.com>

dt-bindings: soc: nuvoton: npcm-gcr: Add nuvoton,disable-gfx

This patch documents a boolean nuvoton,disable-gfx property on the
nuvoton,npcm845-gcr binding and adds an example using it.

> diff --git a/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-g=
cr.yaml b/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.ya=
ml
> index 9f6f009ec991a..8ee3cc69d8763 100644
> --- a/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
> +++ b/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
> @@ -32,10 +32,28 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  nuvoton,disable-gfx:
> +    type: boolean
> +    description:
> +      Disable the host-facing BMC Graphics Core (GFX) via the GCR Module
> +      Disable Lock Register (MDLR.GFXOFF) and skip GFX pixel clock setup
> +      on headless boards that do not use BMC graphics.

[Severity: Low]
Does nuvoton,disable-gfx belong on the GCR syscon node?

Devicetree bindings describe hardware rather than firmware initialization
steps.  On NPCM845, GCR (nuvoton,npcm845-gcr) and the clock/reset
controller (nuvoton,npcm845-reset) are separate blocks; MDLR is in GCR,
while GFX_PLL and gfx_pixel_mux are in the clock controller.

MDLR also holds disable-lock bits for other peripherals such as USB
device blocks, so per-module nuvoton,disable-* flags on the GCR syscon
do not scale.  Modeling the disabled peripheral or clock setup with
standard DT properties avoids baking cross-block policy into the ABI.

[ ... ]

> @@ -52,3 +70,9 @@ examples:
>          idle-states =3D <2>;
>        };
>      };
> +  - |
> +    gcr: system-controller@f0800000 {
> +      compatible =3D "nuvoton,npcm845-gcr", "syscon";
> +      reg =3D <0xf0800000 0x1000>;
> +      nuvoton,disable-gfx;
> +    };

[Severity: Medium]
Does reusing the gcr label here break make dt_binding_check?

dt-extract-example combines all examples into one .example.dts file
before running dtc, and the first example already defines gcr on
syscon@800000.  dtc fails on duplicate labels across the tree, and gcr
is unused in this example anyway, so dropping the label fixes the build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222101842.8481=
64-1-william@wkennington.com?part=3D1
