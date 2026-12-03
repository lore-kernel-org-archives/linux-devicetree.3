Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302099;
	b=aXmL1fFXWQQLi9MXWjCNsPtsGJjt2cUKs5DnO2hebX3QrzwiOBV7WnPSGQT3lO4BES26
	 jfqGTvK30zXC5ksZ4H1idCbQtDnU6ReJB09XNKFq3M4WRyK07Adz4QWD8NUkZRweDGdfn
	 al0gBSgZXSp03/HVh1cCcgX9MWLaqH/C3uSSlv1XVqCAvs5iwseZdpNFs5SOt5ULjANSY
	 RE2Fkdp+mwfvqCwZ5h1IhDL51Iluv4NLrjN83iw9CttanuTwqG/sDnbznGxe/m93IebHg
	 Zf6xKrUhdEfT8JW1uDmaT17TLCNdwQcBb6+Uj4ig6xyQauMooDvXtR6wRErWl6kgUUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZxYLXL7BZyuAtnW8GhNZ5rFhD4zr/4g68mybgnKUsuE=;
	b=FxzeslfllW1GIp0ZJow2cu8VhEkUjzkbEwzP92NKgOwYgCMgJ28CYXGUOj7fWOocA7KH
	 uH5a7uTOzdMljq8Q2wZC4b0noceaiNGVjvE7SEYCvFdDkXK1CH9WZkaptafe1sjZLvy9H
	 5HIhuAMQNmRgsMjE+uzk4VHQWsjia+IIcV/UjV1EUvTxPUTIS8ZNBOWhUjCeBiFWdGDep
	 0RSMcDmvdtoPtk9gqKowx1vSoOtNZWsXXD9ScK6W5fVzPl0cSGH73ZVj+7CMgOqPBvXL1
	 ayWK2jWMHdL/Wa5j8twIE+TISuzO2Tv/6Qy0cSyOykpVxMM4Vu/MGLd/a0/3Whx6CDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vlot45dQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7855606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vlot45dQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30DB11F00893;
	Thu,  3 Dec 2026 12:48:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302099;
	bh=ZxYLXL7BZyuAtnW8GhNZ5rFhD4zr/4g68mybgnKUsuE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vlot45dQMaFF+C5QgZUburFTpqUufb3JmgJZiVnt7ov4kRLB/bg9dW+GJmrf+9otn
	 PUaXuVelQzeQ3DThk0B8LQ5ZCbsoFI3Yx3kPx7rk4zh1It2jMqgpq4VVCfymXhLxzb
	 aiMuXudUk4LuQ52Nv1Uk7SAE3QT26X4hLUhzAwC3lqoscF51hGX4kT0l3QchWpBtyp
	 MEDZMUN5aJ1c9cspUyNJBYzZ2mwhKSkbS6CN8kUyxWMCs99rDD5dXhB8MmW5stPoFH
	 BKRIAbtcNs/TEdZXwaoOgpd5zdlyOJs21SwCVr/wpwRvoQ1717WZA084be/SZMEOoU
	 zPcUDV+8d4LSA==
Message-ID: <sashiko-outbox-247782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: nvmem: rockchip,otp: Add RV1106
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weihong Guan" <weihong.guan@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203122416.682071-2-weihong.guan@gmail.com>
References: <20261203122416.682071-1-weihong.guan@gmail.com>
 <20261203122416.682071-2-weihong.guan@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:48:18 +0000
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
- [Medium] dt-bindings: nvmem: rockchip,rv1106-otp requires absent phy
  clock and reset
--

commit f0e228867b478683405ba8909839fc2a663be34d
Author: Weihong Guan <weihong.guan@gmail.com>

dt-bindings: nvmem: rockchip,otp: Add RV1106

This commit adds the rockchip,rv1106-otp compatible to the Rockchip OTP
binding and raises the maximum clock and reset counts to six.

> diff --git a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml b/=
Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
> index 7e4d5e1c4cedc..0db99a3651c34 100644
> --- a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
> +++ b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml

[ ... ]

> @@ -174,6 +175,35 @@ allOf:
>              - const: apb
>              - const: arb
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - rockchip,rv1106-otp
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 6
> +        clock-names:
> +          items:
> +            - const: otp
> +            - const: apb_pclk
> +            - const: phy
> +            - const: sbpi
> +            - const: arb
> +            - const: pmc
> +        resets:
> +          minItems: 6
> +        reset-names:
> +          items:
> +            - const: otp
> +            - const: apb
> +            - const: phy
> +            - const: sbpi
> +            - const: arb
> +            - const: pmc

[Severity: Medium]
Does rockchip,rv1106-otp actually have a phy clock and reset?

Neither include/dt-bindings/clock/rockchip,rv1106-cru.h nor
drivers/clk/rockchip/clk-rv1106.c defines an OTP PHY clock.  Like RK3528,
which omits phy in this binding, RV1106 defines PCLK_OTP_MASK instead of
an OTP PHY clock alongside its arbiter, APB, SBPI, user, and PMC clocks.

Requiring a mandatory phy entry prevents an RV1106 or RV1103 DTS from
satisfying the schema with a valid OTP PHY clock ID, or forces it to
mislabel an unrelated clock such as PCLK_OTP_MASK as phy.

If RV1106 has no OTP PHY clock, phy should be dropped (or PCLK_OTP_MASK
named explicitly if needed); otherwise the missing clock should be added
to the RV1106 CRU binding and driver first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203122416.6820=
71-1-weihong.guan@gmail.com?part=3D1
