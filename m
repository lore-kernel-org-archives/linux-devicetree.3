Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681491;
	b=2p7znvFaJZdx1nrI9hdXxf4m1hNLvD8fKetfmlytw/C7xIGQ2z6p4fiQgO/1MMN1BJ3G
	 FMm7UJF/xX2Jvuebm0Aqk7jznzlI2sj8vy97Ez0V3stgNyvFdyVUqgU8G1Qcw8QmtdW8a
	 53ST4OMDV918HMffVYiaTjsVy0Rh8CVBsNdHPiwtZ+1rxBBBHz65CfleJNc/xslQbGI2h
	 5wWMMZ3dj82TUrPOJNgUUx6aSAnogOLyD2u5k1+PPFeNSgs9WrZPjwtsZKkygZYuU51Ne
	 VZYUEMAPqJiwYt2ycVafvPO+rO5mhM0zFANnq/UDiqF1zmx5rStBJ2pASGyqzTwouuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681491;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oCnB7ELqziWoHmUGd8A6L085wHNVcbi1dRd3qiv2uD0=;
	b=DfGgKl7f+SbOyZ8N0YuegPqZ0OQ+M/zmVVmZSn7Q6eckmQHcnG5jDNmt/BItPZzUacMi
	 X8+a8cL7kzlrOnIVM54Dhn+AZ5unyoIGdN0A+rQ8kcubcBbCf4ztOsSrIUtbJCV+O+7/K
	 IfsH5kO8nO4U6VHVEIm2gX6g7vXeSE/pBxpJnj86jU03pOR+gTK5MP8FEj2sWkVPxXSX3
	 EkyrvZ1dJvyzKuX5ndmfaEfHXZ5ai2/YMwy1WH0LtZUNSKKY9o+Fm94FwPVeXDzU7/Tyl
	 hJhioA2EvJxdTCvUfrshuLduesXjD4kbsbd/MpCEXcbfLT/APogFaYXGImlMvGimAEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVF16Vx+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7681606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVF16Vx+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6C51F00936;
	Mon,  7 Dec 2026 22:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681491;
	bh=oCnB7ELqziWoHmUGd8A6L085wHNVcbi1dRd3qiv2uD0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eVF16Vx+x/8cRh0QzIVX+goocMNE6qk+AESl11qOK2yz87jOewnJkKXp7GYp3CVDp
	 mHUYXSO86Z59TxquGnhDzzoDITkaeMbN23mchzdIqllFP2x1cGh4n/CIxRNPEAYdZs
	 rKfqnHF8bj8UqpIo3P3Klr2RQS0+Q/z6Gg0OCO7hqR2tFM80aSRU2ejqBrXn82jZQb
	 HoGUSHQGwwFFiI6xwuMvhzRKQxGlZJVkUTvrhJY2bsuW/yLplJLH+WWXaLMt14rUdz
	 fDvxs8v67jklOiNXZsXRZO7Kicqda/wq6u7FFpURiqIXNKJpbS8/oZI9phaDNyqhp/
	 jNrap+AZTfSgg==
Message-ID: <sashiko-outbox-255251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on
 rk3588-h96-max-v58
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joachim Eastwood" <joachim.eastwood@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:11:30 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: rockchip: HDMI DDC override drops
  input-schmitt-enable
- [Low] arm64: dts: rockchip: re-declare SoC pinctrl nodes instead of
  &label override
--

commit df5b566e5e41900b05bbc5b4365f67d05a351fad
Author: Joachim Eastwood <joachim.eastwood@gmail.com>

arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58

This commit overrides the HDMI0 DDC SCL and SDA pin configurations on
rk3588-h96-max-v58 to enable internal pull-ups for EDID reading.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/a=
rm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> index e869f7ecf93ce..8833d04480da5 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> @@ -348,6 +348,14 @@ hdmi {
>  		hdmi0_tx_on_h: hdmi0-tx-on-h {
>  			rockchip,pins =3D <4 RK_PB1 RK_FUNC_GPIO &pcfg_pull_none>;
>  		};
> +
> +		hdmim0_tx0_scl: hdmim0-tx0-scl {
> +			rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
> +		};
> +
> +		hdmim0_tx0_sda: hdmim0-tx0-sda {
> +			rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
> +		};

[Severity: Medium]
Does switching hdmim0_tx0_scl and hdmim0_tx0_sda to
pcfg_pull_up_drv_level_5 and pcfg_pull_up_drv_level_1 unintentionally
drop input-schmitt-enable?

In rk3588-base-pinctrl.dtsi these pins use pcfg_pull_none_drv_level_5_smt
and pcfg_pull_none_drv_level_1_smt.  In rockchip-pinconf.dtsi,
pcfg_pull_up_drv_level_1 and pcfg_pull_up_drv_level_5 omit
input-schmitt-enable.

Because rockchip_pinconf_set() only calls rockchip_set_schmitt() when
input-schmitt-enable is present, Linux stops configuring input hysteresis
on these pins, risking EDID read failures across cables and sinks.

Adding pcfg_pull_up_drv_level_1_smt and pcfg_pull_up_drv_level_5_smt to
rockchip-pinconf.dtsi (or local pinconf nodes with input-schmitt-enable)
would keep Schmitt trigger filtering enabled alongside the pull-ups.

[Severity: Low]
Could hdmim0_tx0_scl and hdmim0_tx0_sda be overridden with top-level
&hdmim0_tx0_scl and &hdmim0_tx0_sda label references instead of
re-declaring them inside &pinctrl/hdmi?

Both nodes already exist in rk3588-base-pinctrl.dtsi.  Using label
references, as other RK3588 boards such as rk3588-rock-5-itx.dts do,
makes the override explicit and avoids duplicating the SoC pinctrl
hierarchy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dw-hdmi-qp=
-bridge_attach-v3-0-088dda295def@gmail.com?part=3D1
