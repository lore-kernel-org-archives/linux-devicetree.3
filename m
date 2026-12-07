Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672146;
	b=Zj5yBjgBRSXiicBZwC4G61ezCqQUoSJgOtw5X8ZmwCqtzBQfHHSqhT+mXZVXUagBfEa7
	 cqr/Jpbfjar73I4Pk21A341jSIt2mfw+rwlIaidm5GfUYrMv6v5zu4a6B/ksjhzKmqKrV
	 Hwe2Pb2d9aaxhBxy6NGSdb9OKNg2LKrcQV7dUIn0Bl0yNMzBsZw9nmqAR9irxs1UkhSgS
	 bLD3xNuSS66hhfPdclPssZBosB1Tn+ojAYagtuQzl6ROaJXJuIkM0CCsI6Bly0ce8SAyC
	 tETO3PPrkTE+ofqylcyCtSGGtt+1lRfWxtNPGUko8OrWPF393tUc3yd7K+E9NuJzW7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5EoGS8qgkdoUo/pXmXtgtu3ksskiOw80uqsCi3yo3ds=;
	b=PB/iOjucpZCe0SRKevxTLf7SYSpbIM6tjwPGXF9e4gvExl7ePlq59hlGnRHuiZPtCEzm
	 Ou1qrrIywdTiLdbu2p1MWzEdgLugUEaQ3GEe5F0F/Gpbk9xhkbIyi9VxPYokORWLi0SF8
	 RrhgJlPqdSzBfLdnDe4y6YEkiflsTWogUHlJJWLbqTNPF/p8ZCX/Q+uCUjF6vbqO+SOFh
	 oW7MsR1SWJBABa+BxY8WfomI7QWlN6gR38cm6v2Mi8RvIt2PCvzT0h3vwQbRaoVKcrp3A
	 CFLBWLmAADLwW6I7qiKYpSaZir4l49YG5BiroGCNAXyhW8yF30GtXk+8PnkjpCH6QdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggojmbaB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D03606A339
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggojmbaB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 964CF1F00936;
	Mon,  7 Dec 2026 19:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672145;
	bh=5EoGS8qgkdoUo/pXmXtgtu3ksskiOw80uqsCi3yo3ds=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ggojmbaBC8icDEXngap+bHT2tCABs1xmA5JSW6zFtTXzYpAy8R3+t+sjDtSykQgk4
	 Fz5ityXDyCSRwxdWZ1EL25aaFnSUQciMHzh/iBuQm6lBAeY0GaMBNAUHASF2kRmr55
	 6DwEI9yvkOy3Sol5Uj0psax1ZGN5a/EXBzahxuoPW0ZUqEaHDQFueBNMY7KOxFT3cU
	 1r3XVYwSh8nkhmPPD5y3hBj6OtDfNbpsfuFvWo6XCCin4OzRECZHS6sZy0W5EZTZRw
	 Y+aTmmC2UqyMrLEeGABhiyYw1XUiDwH4Vf/ciHS1Cj6/DkkkaJ1lzxpW85gDtaiyeX
	 U9mgEsgf9KSXg==
Message-ID: <sashiko-outbox-254899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: media: qcom,sm8150-iris: document
 SM8150 and SC8180X Iris VPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Ijtsma" <robertijtsma@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-1-cea59ec42c95@gmail.com>
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <20261207-qcom-iris-sc8180x-v1-1-cea59ec42c95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:35:45 +0000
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
- [Low] dt-bindings: media: qcom,sm8150-iris: example lists interrupts
  before clocks
--

commit d19940d7f812af1e811a720a0e40f1aec4cc47f2
Author: Robert Ijtsma <robertijtsma@gmail.com>

dt-bindings: media: qcom,sm8150-iris: document SM8150 and SC8180X Iris VPU

This commit adds the Device Tree binding schema for the Qualcomm Iris 1
(VPU 1.0) video processing unit on SM8150 and SC8180X SoCs.

> diff --git a/Documentation/devicetree/bindings/media/qcom,sm8150-iris.yam=
l b/Documentation/devicetree/bindings/media/qcom,sm8150-iris.yaml
> new file mode 100644
> index 0000000000000..74461407971a6
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/qcom,sm8150-iris.yaml

[ ... ]

> +    video-codec@aa00000 {
> +        compatible =3D "qcom,sc8180x-iris", "qcom,sm8150-iris";
> +        reg =3D <0x0aa00000 0x100000>;
> +        interrupts =3D <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
> +
> +        clocks =3D <&gcc GCC_VIDEO_AXI0_CLK>,
> +                 <&gcc GCC_VIDEO_AXIC_CLK>,
> +                 <&videocc VIDEO_CC_IRIS_AHB_CLK>,
> +                 <&videocc VIDEO_CC_MVSC_CORE_CLK>,
> +                 <&videocc VIDEO_CC_MVS0_CORE_CLK>;
> +        clock-names =3D "iface",
> +                      "iface1",
> +                      "bus",
> +                      "core",
> +                      "vcodec0_core";

[Severity: Low]
Should interrupts be placed after clocks and clock-names (and before
power-domains) in the example node?  DT binding conventions order standard
properties as compatible, reg, clocks, clock-names, interrupts, and
power-domains, matching sibling bindings like qcom,sm8750-iris.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-iris-=
sc8180x-v1-0-cea59ec42c95@gmail.com?part=3D1
