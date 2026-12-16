Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412049;
	b=rLtJevo42pOaEw9VBqctaVo10Ev3YL13BiTEB6c+yqWcpMMqAXJaEtZLNTTdBSwhm2H2
	 G++6ZPxtGnw3X8Pt9ZeZePHcTycwdGfgrF8eL/DIj5q1DtX7ACSew/WUyKnDU4pIFrfDH
	 h561Ejie93QoKcXRKp2ltfkM9mMHMhm59TRIyG6MK/45YOSRZl1b4+eoJpNVoTNZ2zJm9
	 /V/2yBN65Hcxxa3ZVtPVKYb+TSkvsOD7GcGKxF4gFAAgGeRxjJSIOIO3FngTqPBv9REVf
	 4WhFehpPqiWFAF/phFEi5sYmB6yBlGgG+8JyoNJoh9ebVK6W0jPiXbN/8lBEOK0OxBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1CHt2EtHF+VjKgmCYZDXCSyHNLdL79cz+O6+Bnf8oKc=;
	b=Q+B0OBXpLALYCSHfaKur2Qo3tagA0j7DGLEhqdYPHcZK3dxCenNh2XUIb0l3PFz2JMNC
	 7h5feLxm75IdkxHQUK49apPjtlhQuWhp0W3XTzZET8lDow/CxTyauK9OmMW+mgP08UpbF
	 roMar0lsV8TqzvOAURR+vpeJglP5u3OiV44XVcI6DbT2WOI4jvHDCslOyPDe3IqLvvxpm
	 hAZ83gwKqPx5qeP63jnIT1gIJSNkj5lwwp9PS+6tCbdEVbCMfjv85FwLsyyNyCi2ZnoYS
	 +urBTgfFyx22cF6ryozzbvwwXoN36evig+5hizr5svwEVOlmFNgYQ1yViG9wISZrGSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MotoNZvC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AA2606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MotoNZvC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10E2D1F00936;
	Wed, 16 Dec 2026 09:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412049;
	bh=1CHt2EtHF+VjKgmCYZDXCSyHNLdL79cz+O6+Bnf8oKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MotoNZvCNl26oTl9typW1tlJlZKcZ9tZG9zZgKAqYbkGkOjPbiqqTlJ3wmK8/Ml2V
	 5/SY5H3rDbnsb6XfvZsmNeo+mSj0sPWBZTACsPbLKov8eXA2WKjL0bcZfgtNwlANm0
	 T0aaUqVut6MHna7q/E7YSzpZ9Ijvba98Ur67vn6Fdg1MMjS2Oo6Jf7XAvUTGm2UcXV
	 iUo222aO5fQz2meJ59RDFObpc0fkY7B0DYWz1Px2ZBHa71AnSeda1Js8QoAXwXOrBi
	 bpMSARq+5AWAmAU1arynVcxzW3QXLZ1kU8yu9vZe1oRUSbNNr5SlhwACmvyyl1e2Zr
	 x00Sl1tbMtWNA==
Message-ID: <sashiko-outbox-272611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arthur Saylor" <me@asailor.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <010001a27e0f390c-6c2dc9a7-4d95-4924-8070-9c7b5219e1f5-000000@email.amazonses.com>
References: <010001a27e0e3481-db7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com>
 <010001a27e0f390c-6c2dc9a7-4d95-4924-8070-9c7b5219e1f5-000000@email.amazonses.com>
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
Date: Wed, 16 Dec 2026 09:07:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: rockchip: sdmmc0 800ms delay causes 1.6s
  mmc_power_up() stall
--

commit a0fcd9d011a7224d11b57d02f83cd37ce281e9b0
Author: KCrO <2209352301@qq.com>

arm64: dts: rockchip: Add NLnet XiGuaPi V3

This patch adds the device tree for the RK3568-based NLnet XiGuaPi V3
board and enables building its dtb in the Rockchip arm64 Makefile.

Link: https://github.com/immortalwrt/immortalwrt/commit/edf9154f6d2436da3af=
2d66606044c3ed8401639

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568-xiguapi-v3.dts b/arch/ar=
m64/boot/dts/rockchip/rk3568-xiguapi-v3.dts
> new file mode 100644
> index 0000000000000..85a377a20383f
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3568-xiguapi-v3.dts

[ ... ]

> +&sdmmc0 {
> +	bus-width =3D <4>;
> +	cap-sd-highspeed;
> +	cd-gpios =3D <&gpio0 RK_PA4 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>;
> +	disable-wp;
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&sdmmc0_bus4 &sdmmc0_clk &sdmmc0_cmd>;
> +	post-power-on-delay-ms =3D <800>;
> +	sd-uhs-sdr50;
> +	vmmc-supply =3D <&vcc3v3_sd>;
> +	vqmmc-supply =3D <&vccio_sd>;
> +	status =3D "okay";
> +};

[Severity: Low]
Does the board hardware actually require an 800 ms post-power-on-delay-ms
on sdmmc0?

mmc_of_parse() loads this value into host->ios.power_delay_ms, and
mmc_power_up() sleeps for power_delay_ms twice.  Because dw_mmc does not
set MMC_CAP2_NO_PRESCAN_POWERUP, dw_mci_probe() -> mmc_add_host() ->
mmc_start_host() calls mmc_power_up() synchronously.

This adds a 1.6 second stall to every boot even when the microSD slot is
empty, as well as to every SD power cycle or resume.  If the vcc3v3_sd
switch needs a ramp delay, setting startup-delay-us on regulator-vcc3v3-sd
would apply once on off-to-on transitions instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/010001a27e0e3481-db=
7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com?part=3D3
