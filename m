Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918237;
	b=3RV0lyDbMcUS0sC+ur2ZtiK81v07Tt+pVuasgZuzDOOECHlbmf+rqutHW5dmibon/5to
	 T4J63L70ljslA4AhM7O+8TSnytOggDXvLlV7qJzOBhWxT5z5wBqmKvBAFKhQ8wml2wJS5
	 ckRHiKynbK5+DlXCo6DWlr/YIiw5j7I48lbG4zdVTntiND1AaXfCBPA6JyPNXOph0+0gz
	 vvQWurrnEUayZOP9RLEay9XHq2xusJwLQgL+kW1onPJ5hzEYg+DYENeKRLYir78vLaJD/
	 CxdS1C6r8/i+l11/GRVI1vob15j2g/LCEufkyu1UylEpnhWso7VTdgh3KeQHF9LHIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cWkO9pI7h8PMHfEP5ZbJYYpQEDbq650lQT/KYh5dTsw=;
	b=uu3PmUUF4r6CF1NBVjlfeEvxuiXAbC4A8Ddqf2d8P6IFt3W++E3tezFfsnsw9rpKCsAT
	 vvr5ltJfAda17w8m9xWamqY1Qku+H+YTsTcQS+pIrxyldmpF0UaaX8beCrLHv8wIbmjeX
	 3Wtig/aBXQptiNNPZe34CdZyY5gryI3lubOCaxv8JIe9aHNHUVlyFeBUfYuIANez6afJt
	 C7A4Yk2NJus4I+ife2wswlMgr6p5zlkmz1LqQOKvtYWQPCeZO8HzQhsLkBF8c1CFJzYcO
	 gfOCQYHgypTtmWpRw1Wbq87OjFslmr0GHn5OMco4UjTiS63cdz7ODYG/kMzMG4ztX3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbHFF0yw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24E9606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbHFF0yw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34AD41F000D9;
	Tue, 22 Dec 2026 05:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797918237;
	bh=cWkO9pI7h8PMHfEP5ZbJYYpQEDbq650lQT/KYh5dTsw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RbHFF0ywET5HylnZL4W/+9M8xUJOrF/YzR9oi33knbnwkeZBmHeChMNk1RPSipz65
	 KPh/VjAgVnkopT6bQ3QytDDcWNgKUoPtmh+gevOxNxop/T/JmBrlO6RNaxAEbqwHIT
	 L2hgQ7Bmbsl62yDzJoPAoAN38SExg+XLgnQ1awWe7GbMvxaoK6hIFlxL3R/7y16rzR
	 eVLytMa9k7UjbBe2cE3tK61rm7WgbAmvQHo1tOA3uQwzxbDO3fmMokrT73UFBPyzgb
	 3PT1RSwViJQojg5oyIfGjlm9zkWg+3uWNT7NG+tgcVTep/eS9gTPJDIWYU05N9+zJ0
	 ib1FXcfsLMMHQ==
Message-ID: <sashiko-outbox-283816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 7/7] arm64: dts: rockchip: enable the NPU on
 rk3576-rock-4d
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaxing Hu" <gahing@gahingwoo.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
 <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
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
Date: Tue, 22 Dec 2026 05:43:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: rknn_mmu_0/1 fail rockchip,iommu.yaml
  dtbs_check
--

commit 6b3ded76141cd0c9092135288e5b50566bc945ee
Author: Jiaxing Hu <gahing@gahingwoo.com>

arm64: dts: rockchip: enable the NPU on rk3576-rock-4d

This commit enables the two RKNN NPU cores and their IOMMUs on the Radxa
ROCK 4D and wires vdd_npu_s0 as the NPU power domain and core supply.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dts b/arch/arm64=
/boot/dts/rockchip/rk3576-rock-4d.dts
> index f068794e48d44..72b251d396fef 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dts

[ ... ]

> @@ -779,6 +783,24 @@ wifi_en_h: wifi-en-h {
>  	};
>  };
> =20
> +&rknn_core_0 {
> +	npu-supply =3D <&vdd_npu_s0>;
> +	status =3D "okay";
> +};
> +
> +&rknn_mmu_0 {
> +	status =3D "okay";
> +};
> +
> +&rknn_core_1 {
> +	npu-supply =3D <&vdd_npu_s0>;
> +	status =3D "okay";
> +};
> +
> +&rknn_mmu_1 {
> +	status =3D "okay";
> +};

[Severity: Medium]
Does enabling rknn_mmu_0 and rknn_mmu_1 break make dtbs_check for
rockchip/rk3576-rock-4d.dtb?

In arch/arm64/boot/dts/rockchip/rk3576.dtsi (from commit "arm64: dts:
rockchip: add NPU (RKNN) nodes to rk3576"), both nodes use the undocumented
compatible string "rockchip,rk3576-npu-iommu" and list four clocks
("aclk", "iface", "aclk_cbuf", "hclk_cbuf").

Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml only permits
"rockchip,rk3576-iommu" or "rockchip,rk3588-iommu" before
"rockchip,rk3568-iommu", and limits clocks and clock-names to two entries
("aclk" and "iface").  Updating that binding before enabling these nodes
would keep dtbs_check passing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797916149.gi=
t.gahing@gahingwoo.com?part=3D7
