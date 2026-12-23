Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058219;
	b=Jn61W2/mmsXIiaLfE8bobIjGV0zWI+l6eKkODxcBjcibVPo67ROJW4R3EBd3U6L5SCnO
	 hTTy1pDho/h7WREPejsmZ7a0tG8IeMW7+6e87nOGXeAtwNBNSDuN67oGSbvhMfB19wYyU
	 KFsb4vqWNQdQ+IcobcexfezS/efiG8mTsxze0GsSHNUrknzGMTQc/fArCFe3p/qQkymrx
	 UvQIOVHrU1vD4bBxP7dP6iJLqX9r5QkspB9ZUUC1ZDDTzmwPTzcRZYmyvTb0L5RF0BrpL
	 uYgEHCc+DJyvloV2ihvjHFeQ6uJnqGOpfWhlAkIqPpGOz/QHZgcspCPzxoImsyzm9Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5xdQzfJEPmgQ//XO74RC3JiK0w6vkFs9z5GGyxpxQVI=;
	b=lUIZ3eZ0yRTUGe5XYOwgXi6i9zmc0uyEF/83U4tgB7Bwi/jqphJZd4AddYWjL7Sr3qF/
	 S5p8CRAmHkvyTtw8b3Vjdzo9cOCFjbBQF+CmPiZIntK9m4IvKTMDThWzPMjB3baHrEgX3
	 Q7JtA6woyIGdL5qtB8cYBAOXk/obwTUeeaAgz5MLhEGrM5CJ+TgIPrOrBRE3+z7F0x0gw
	 G/FjNdknUdt6tdmDDxoyKFzLZJzytFPzk4CkJGBFsknPprKN2OTnIcUkRfYRVdn0yjO1Q
	 QwhNOzakLmoAxSssDns7OrXGHxSuyxXwL18vUQd59JrCFy9op61AhE4YhXUMAJMcmdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNeS1Tyr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA92606A31A;
	Wed, 23 Dec 2026 20:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNeS1Tyr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A39931F000D9;
	Wed, 23 Dec 2026 20:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058218;
	bh=5xdQzfJEPmgQ//XO74RC3JiK0w6vkFs9z5GGyxpxQVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KNeS1TyrOfOcx1Mh1G8UKfcoK08CCpQelwUEew2VKGcc6rI9//B4EQwMc9k11dGIw
	 ORN6FovcaFFnolwrzBMKYP/a4J9RoR+loL3xflqy4tPJmovNePTG1YI54jeo0rHe9t
	 rvuSOypp+qTwScX56As8l7HZGre9S73UGIKooAoBj6uS6yAxQXNxct8kOSPZk4k2AE
	 YXThg97WgUF/WUQOp5ErgUucLwo1ZqEjoZGY/aLnl7kff3G6NhfpCnWv3ME6M1BRA5
	 NUW/Cufoy6P7ntrgKZ0qcFukG2SpWN6juNiaj3+YSDZ5Jj2kX6hrCQJk1saaEnhASG
	 zUg3jIGfZlqfQ==
Message-ID: <sashiko-outbox-286576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/7] dt-bindings: power: document Qualcomm CPRv4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223203117.1652562-2-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
 <20261223203117.1652562-2-robimarko@gmail.com>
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
Date: Wed, 23 Dec 2026 20:36:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: power: list clocks before interrupts in
  qcom,cpr4.yaml example
--

commit ecc71e622d773f4fdb84c639ec71fd2d2b252f71
Author: Robert Marko <robimarko@gmail.com>

dt-bindings: power: document Qualcomm CPRv4

This commit adds the Device Tree binding schema for the Qualcomm CPRv4
voltage controller and APSS power domain on IPQ8074, including its
calibration fuses, APCS array power mux control, and optional TCSR CPR
mode register.

> diff --git a/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml b=
/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
> new file mode 100644
> index 0000000000000..c29fa36755cc0
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    power-controller@b018000 {
> +        compatible =3D "qcom,ipq8074-cpr4";
> +        reg =3D <0x0b018000 0x4000>;
> +        interrupts =3D <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
> +        clocks =3D <&xo>;

[Severity: Low]
Should clocks be listed before interrupts in the example node to follow
the canonical DT property order (compatible, reg, clocks, interrupts)
and match the properties and required sections above?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223203117.1652=
562-1-robimarko@gmail.com?part=3D1
