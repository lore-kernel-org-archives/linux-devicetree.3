Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549895;
	b=KWGlmwk+4OyMa+dEdrSj3/Zm3mHdZr/GUQQQyMruxdoRxbT5ee+3LkNm/fXk6vu+wO17
	 vIOcaBj3MV1I1/1eZJJq2XEkwNRFwBcHGrIaYj6F6alJtzyuw9yDxvFrg0ZTzWDbjQr7g
	 7sIt+R789VeaP/F3oXxMplegZJ0WhOi3p2wfAPb9iET2UdO3yO9E3ioGkT5fWNOoXcdhD
	 DWLYMx2KV87Z3bKqf5pMR46lCjQ6jy+vVoz9IYWkx1iutwVLzQ1dmyvV752OsV9CFU7aL
	 n2zcf8p10OcE8Xe8AQbJllT41BYwBUI9jBTQtDuOtY3wb8h9kfdmJy9I2Lzg8vC1NBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549895;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y7D9/7myPZS22wtI+PliX4mAT3lwFjoSt+Ryvhe3bZg=;
	b=Fp4iUwPOpsLCgSkx8o0DUw6ihlPetMgFpUzvh7vcv8yI9k6/hUDZYWSTvWTXd7hRM5KC
	 nc7nEXcBBK+wPGNKPBTe+GIoBa2oMa0KJ/nUBtXNcDJzzXGTajWMgB0fSUuUPNCNSrBSH
	 54op5U9OskC8lNbzCsW0oaIS+HuaUoqYK/WZKs2r72LW5QgGW/TSIYAkQcFsjWWFMrNaJ
	 Z2MzHjFlCvdp35QoDDcs1FdFI5MMEHvMKZxwK8JSRFDTBVAeHaJt56nEFK/MWCLag6Co8
	 fDQoIcZfdFwtH8DczorOtWKtjPy411YVnAr2p3qKMAjW1qa8k75bnxPnnSdxnewU0EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SukHFjbM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301B3606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SukHFjbM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA51A1F000D9;
	Tue, 29 Dec 2026 13:11:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549895;
	bh=y7D9/7myPZS22wtI+PliX4mAT3lwFjoSt+Ryvhe3bZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SukHFjbMacf1A55T/xVduMMORdkAtPlgdvyT7rDBPRtMi5daSJZPdCl2wf4GtfC3g
	 ZuJRLVSaProgxyLC2keAHnCFg8Z0WngIsbiuS6t+qr9xijmNdi47OWs0FYvXUdxqiP
	 6ipvmZOv9zEHsVLpBYf9WasZl5RqbL/86YJYXMLo/32Mh7xJHMhAwJ2gmKq5OfDQGz
	 ZBH3JfOhUln5BzRUrA/tnn6ToINDA9Ca6AXo41aBV9z/yGGrscC5aFW65XUPxyDeKu
	 6pMZBccmvsw/QrKNegx6StRxmrCpkvcAnPqok/y9zLFJkOPRSliaytPUsn2lnJx4hx
	 83tQ4zqG0RfRw==
Message-ID: <sashiko-outbox-291577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Gaylard" <ag@ffroot.co.za>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229130311.189856-6-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
 <20261229130311.189856-6-ag@ffroot.co.za>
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
Date: Tue, 29 Dec 2026 13:11:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: dts: sunplus: invalid disable-wp property on eMMC node mmc0
--

commit d7e13b1c2e2481b4c3328302f8ec1ce1f9cac549
Author: Andrew Gaylard <ag@ffroot.co.za>

ARM: dts: sunplus: add Tibbo LTPP3G2 board

This commit adds a devicetree source for the Tibbo LTPP3G2 board based on
the Sunplus SP7021 SoC, wires it into the sunplus Makefile, and adds a
MAINTAINERS entry.

> diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts b/arch/=
arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
> new file mode 100644
> index 0000000000000..acb6a81976c26
> --- /dev/null
> +++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
> @@ -0,0 +1,120 @@

[ ... ]

> +&mmc0 {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&emmc_pins>;
> +	bus-width =3D <8>;
> +	max-frequency =3D <52000000>;
> +	non-removable;
> +	disable-wp;
> +	cap-mmc-highspeed;
> +	mmc-ddr-3_3v;
> +	no-sdio;
> +	no-sd;
> +	status =3D "okay";
> +};

[Severity: Low]
Should disable-wp be dropped from mmc0?

Documentation/devicetree/bindings/mmc/mmc-controller-common.yaml states
that disable-wp is not used with eMMC and is only for controllers with
dedicated write-protect detection logic.  Here mmc0 is an eMMC node, and
spmmc_ops in drivers/mmc/host/sunplus-mmc.c has no get_ro callback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229130311.1898=
56-1-ag@ffroot.co.za?part=3D5
