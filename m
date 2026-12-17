Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527152;
	b=nknRKHj5/A3DbAPja5gWS7mHXkWiL4SOGZDmN7avN3N67oNdcQ4JFSm5FCDxplnU/GuG
	 /dycDv2OTJdVipg9TeGasJcx6UObgGZkcPreNCC6kxUSgrt3spB+9+aexiwzivMK+eRJ5
	 qFIz4zwEJ0zmCgbGjw2cTphLZ42Z/Ryp4/av1UxyqP74ZhCoMuJJFgKOG2H+ZaoJD1QSB
	 bSobEuxOvA1uCQWMiVldZdgUHqQIq9BGaX429lN9122ZivHisxu2mep7Xl5ORuJxq6GIi
	 0q/Cr5ln55YfKusH1tMDrylv699uDdTRUs0w8RRfTKQZ50LjrzI1F/IS26zPsjBGRUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z393D9x8IiLUq73CBcBCDz/JBzOzBqniBLDSgQYdUNM=;
	b=3fVmI9yTvbsxGdrDIdjperCppNiU9TiyqOE59UASLdLQexdezRTEVNaB28E06dwSipJK
	 aHyvOWHWcscnmjfvxPY231nXk+59RB8sywD5bkSzd00lefXxoODuQwf4bz1bpNETyThub
	 Ggoqc0BOnpNBaElrqsZ5axCHgDhi7/MElCUfAWZm1hMYI2uo/ZYkdlJSxTnz+Gk87xSyw
	 uAtNCE+4QwLHuVM4MEdpJ4zaa9UiMYpQBou9CegZo/kkU0LeA0nNeG3PeKw6UyPZM0/u/
	 UAffUL4N6ohRVyjzrRxXhEDQ/lJlCi9QuJIKRFOCuzB9p8PWRNGuvy+9OCIcTE1Ou/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqnGYRZg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16154606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqnGYRZg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E71D1F000D9;
	Thu, 17 Dec 2026 17:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527151;
	bh=Z393D9x8IiLUq73CBcBCDz/JBzOzBqniBLDSgQYdUNM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hqnGYRZg9chmlpYerb53FuTlp8gnLw+HQUj2+e3l5d3E1KRmiDAjMx40U0knL7eeA
	 sGQNwG7Z7HjGMSzzs6TAxDLhxf2yptAsPAD8nNLms/vzGzpIn8j89MIkVlDDzaif7u
	 xFaQ1MlcAjRUvT41PFu1J/O04DnTHINd+dkz7j/vimvuT6zapzC0MhTJi9Ex3EU9MX
	 G9WqJFHYHRWGFsggtL7dGa4uabko/x3SXI7HpdpWihmw7q7ml4itFUNhS2Jp9qO4WI
	 QT/LSreEmf7SnL4Yloly6JROTQ6qOHyFkBfQmWvEXATQIa7Gmw5FP81fXcvHozNs4I
	 6tzSNT/ciPI7w==
Message-ID: <sashiko-outbox-275729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: rockchip: Add YourLand CodeBook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weihong Guan" <weihong.guan@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217165244.2284702-4-weihong.guan@gmail.com>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
 <20261217165244.2284702-4-weihong.guan@gmail.com>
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
Date: Thu, 17 Dec 2026 17:05:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: rockchip: undocumented brcm,bcm43752-bt compatible
  on uart1
--

commit 8f2442b11de0aae5398a6ba04d1891bd27024013
Author: Weihong Guan <weihong.guan@gmail.com>

arm64: dts: rockchip: Add YourLand CodeBook

This commit adds the devicetree for the YourLand CodeBook, an RK3588-based
14-inch laptop, and adds it to the Rockchip devicetree Makefile.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dts b/=
arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dts
> new file mode 100644
> index 0000000000000..07252125163cb
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dts
> @@ -0,0 +1,1418 @@

[ ... ]

> +&uart1 {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&uart1m1_xfer &uart1m1_ctsn &uart1m1_rtsn>;
> +	uart-has-rtscts;
> +	status =3D "okay";
> +
> +	bluetooth {
> +		compatible =3D "brcm,bcm43752-bt", "brcm,bcm4329-bt";

[Severity: Low]
Does "brcm,bcm43752-bt" fail dtbs_check schema validation here?

Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml does
not list brcm,bcm43752-bt and only allows a two-element compatible list
for infineon,cyw43439-bt.

Should brcm,bcm43752-bt be added to the binding in a prerequisite patch,
or can this node use an already-documented compatible string such as
brcm,bcm4329-bt?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165244.2284=
702-1-weihong.guan@gmail.com?part=3D3
