Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969710;
	b=t61LDiyUXRyklws+EN5hyfDfaB2zpUEHC1AHS0djhTXKGE6EXqbY/2Bz4vR1UQnYLAaM
	 /o+SwJH+B4eLA6QjaBjoaLiK1pdjKoadsgmzIcigyVibOlvkKjgReYmOpG5RasCsH2O2v
	 ZBrgIsyqRf6R3KhQS2HsFxpZihm6pkSTm2XUR2kg6QXQ9N3XhRn6Fxv+yTx5oDB8+Hgzx
	 r4SujhFrnoAckoisiR9QufP0G2GbFuiDxpR83MUY8cgjJ2g2ISb+I1x7a9jVy0g8ukRj3
	 YXNy4ImUJYPpJ6DB/UHXcnWfExVs0gzRGXwZ7wN67xbjQPuF90WXMaGqEsEXYnizg1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DkjFgy/umdAAZYGRNjaBaK5Papv/tmXT+07lhGr1EwI=;
	b=IYVhweXqViFIINNLvNhCbxTPu2TKrlGRoABGKiKZNoDHuCF/bPfRc8b+0K4olNdDMS/v
	 4bFJQRdUzrCy02J7E/w+eSdNuw/Fq5nC0Wn8aC5dAXPkakjWcroOX1WJWddVYAF1OUc6V
	 W9Ah/Ldnbb8VfbCkJHIm/4KIqkKbRdEOIGlRncDZ9FaIPu2aLxLsPtUts8gNw272NWyIV
	 SRK/rj7HqI3nliNqyEbWKpspBd3XTnfFMAN23BNDFKFh/ulZLcOuJXuQkOZ4WMzcJR1sM
	 ufoP22mFZrdMesd5nhI7QoT47JI7rkz9X+Go7GZXgnfCHCZPsslMV6pZBcaoZTfP6hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHysRq8D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2757606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 20:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHysRq8D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 842D81F000D9;
	Tue, 22 Dec 2026 20:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969709;
	bh=DkjFgy/umdAAZYGRNjaBaK5Papv/tmXT+07lhGr1EwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KHysRq8DlpCJGxnNI50sti+Z8UoiyJiWNB01Hw0MQiyGumRHxSuSswzucwNmiWIaJ
	 KpNYctwgIigZa9FR807lWLLwgK9QCq73XitGq9NLle4ehiTOH/c2KDNX/qp4Sj+29O
	 BR/VmxHhmkJ8P8a0WO/owpBZCZsPnSgaJBUWM5E2EVIiXA58+Tc/dJFwGJVwku4oJS
	 Ftmgz4H71/4/vZH0CGo99rgBAD3jW52SaVK2OV0cxRfoB74FuoKuRgZN+4YWfuu9gQ
	 GYqmPOhg6qIYonPILnO52/TaNZpyx7T4mRrDemxdAJAabKtdV0bqN0WSKTPByJCnWW
	 qY6xh0IteLLVQ==
Message-ID: <sashiko-outbox-284906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Lishchyshen" <david@daika.dev>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222195107.440675-3-david@daika.dev>
References: <20261222195107.440675-1-david@daika.dev>
 <20261222195107.440675-3-david@daika.dev>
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
Date: Tue, 22 Dec 2026 20:01:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: amlogic: missing mmc-pwrseq hardware reset path
  on emmc
--

commit 469030a02bc922a8bac293449f02b62fdb4f0836
Author: David Lishchyshen <david@daika.dev>

arm64: dts: amlogic: add Xiaomi TV Stick 4K

This commit adds the initial Device Tree for the Xiaomi TV Stick 4K
(Amlogic Meson S4 S905Y4), enabling memory, eMMC, PWM status LED, PWM CPU
voltage regulator, UART_B console, and SARADC.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts =
b/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts
> new file mode 100644
> index 0000000000000..a98c8ac2a8161
> --- /dev/null
> +++ b/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts
> @@ -0,0 +1,172 @@

[ ... ]

> +&emmc {
> +	status =3D "okay";
> +	pinctrl-0 =3D <&emmc_pins>, <&emmc_ds_pins>;
> +	pinctrl-1 =3D <&emmc_clk_gate_pins>;
> +	pinctrl-names =3D "default", "clk-gate";
> +
> +	bus-width =3D <8>;
> +	cap-mmc-highspeed;
> +	mmc-ddr-1_8v;
> +	mmc-hs200-1_8v;
> +	max-frequency =3D <200000000>;
> +	non-removable;
> +	disable-wp;
> +
> +	vmmc-supply =3D <&vddao_3v3>;
> +	vqmmc-supply =3D <&vddio_ao1v8>;
> +};

[Severity: Medium]
Should &emmc reference an mmc-pwrseq-emmc node?

meson_mmc_ops does not implement card_hw_reset, so _mmc_hw_reset() falls
back to mmc_power_cycle() and mmc_pwrseq_reset().  With always-on fixed
supplies and no mmc-pwrseq, both are no-ops, and no restart handler is
registered to pulse RST_n before reboot.

Without a reset path, error recovery can fail and warm reboots can hang in
the boot ROM if the eMMC remains in HS200 1.8V mode.  If RST_n is wired to
GPIOB_9 as on meson-s4-s905y4-khadas-vim1s.dts, adding an mmc-pwrseq-emmc
node on GPIOB_9 and referencing it via mmc-pwrseq would provide reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222195107.4406=
75-1-david@daika.dev?part=3D2
