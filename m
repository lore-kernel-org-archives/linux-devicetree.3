Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333852;
	b=4PM9MaXMDsipvauCHFJT9BTY7q/A8CxoxikolhQALFKTnAL3We4qFCnj0S5ipKK3ENwF
	 kfuPDl/bkRxZUzWlrge4+ifY3kxfOmsGBKdsBy+W5HO36cxtvfbCiRwjqo4T682G0yCZI
	 vZnFQzbvHTUvAuDsAgZU/Fm4qtO97cwLONFHRWj74HYghLncfpJYuHLVHpNsjdhVblsdS
	 azAjvxb/nIpY378r+BmG3aWS+MQBlpd+ROpYVw/TcnaBhHAfsQNP5P04TRU7pvUASP2OB
	 BY2eUbVO3jG1T0L2ZnTRvD4RGFsGDBsaimxLD6t2QYPYNaZKlaCq/QcG75CrlJfNN4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333852;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mcrmZv23YrUh/GJuL2pNJQ/GgjnesQT7t+f1eMSCNsE=;
	b=vuoiXX8+VPMd5+sSrIQ6rn2My7Gyu5sJeDcQ4Md4R6LoK1fBA8o6jjLTEfzhfKm7UPfE
	 5AzZcIh6soK43YlTSpcrIzIeQ5cCpX3C4zVv57WL+G8a/Rvwwfo7MUDy4HWenSLJEkH0p
	 VnbUlaB6VM/OR9cSV+TCTT2bbW0lcuR/khJQ0N+QJvrppJrhKSwahL9Jn8L28STnO4hRQ
	 KefwN/uS96kSJFm6zE8oF5cKoAIKK4q4vj4bsdilqKPoy19SHUZkOZv/hCQvhTtQ/bxSh
	 +OO1Lc36kRRnJRfuPOAN8NzKE4+eKfJ7O1Zuds3xvBPZZ2Z1jM3cBtje3I+KtpyK60w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbNVEhDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235E9606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbNVEhDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC70A1F00936;
	Tue, 15 Dec 2026 11:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333852;
	bh=mcrmZv23YrUh/GJuL2pNJQ/GgjnesQT7t+f1eMSCNsE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TbNVEhDAthLaMuHDYo1t7U1m8e77RLd5CZvp+2w+t5zkZmaKv4A842RDag44QRSUL
	 R+2F1xYX0wgvah++qLZRP+ZwLpNZ7GKj7woBtUjriTOq8SS74QfeN/vW0NPaCN7/Q9
	 avAgtuh7bw0l2l8yGiDJMHvflPPMM4k1msvDEjeA+L5pntIJ1kM/z4H1AmDtwz0DuA
	 BBzrpVGlqMIZCmoG4VQWsfqE8GRMKCRVkJBfBRWjJrksaBXX2cboAqs5C2XuSUibIu
	 If0qVaLQkCXPD89NLQ3HV3xVEeJoyh3a/NmVcdqXSz/zgJuKqLf/0cE644sC270re6
	 YNtnBlYoKCmIg==
Message-ID: <sashiko-outbox-270487@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK
 5B/5B+/5T
Reply-To: sashiko-reviews@lists.linux.dev
To: "Freimut Diener" <f.diener@pengutronix.de>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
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
Date: Tue, 15 Dec 2026 11:24:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: rockchip: deleting uart2 dmas breaks non-console
  DMA offload
- [Low] arm64: dts: rockchip: duplicate uart2 override in
  rk3588-rock-5b-5bp-5t.dtsi
--

commit 97360315dce1e51fd6c3810d4dc365c0034c1146
Author: Freimut Diener <f.diener@pengutronix.de>

arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T

This commit removes the inherited dmas and dma-names properties from
uart2 in rk3588-rock-5b-5bp-5t.dtsi to disable DMA on the default serial
console.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi b/ar=
ch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
> index b8d90936fc204..44770b2b6b371 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
> @@ -1013,6 +1013,12 @@ &u2phy3_host {
>  	status =3D "okay";
>  };
> =20
> +&uart2 {
> +	/* Disable DMA for the default serial console */
> +	/delete-property/ dmas;
> +	/delete-property/ dma-names;
> +};

[Severity: Medium]
Should board-level DT delete the dmas and dma-names properties from
uart2?  In rk3588-base.dtsi, uart2 is physically wired to dmac0 channels
10 and 11, and that hardware connection remains present on ROCK 5B,
ROCK 5B+, and ROCK 5T.

When UART2 on the GPIO header is repurposed as a non-console serial port
(for example by overriding console=3D), removing these properties causes
serial8250_request_dma() to return -ENODEV.  That logs "failed to
request DMA" and forces PIO instead of working PL330 DMA offload.

This also saves no console DMA setup and still emits "forbid DMA for
kernel console" on the current tree: dw8250_probe() sets up->dma
whenever fifosize is non-zero, and serial8250_do_startup() already skips
serial8250_request_dma() for consoles.  This belongs in the 8250 driver.

[Severity: Low]
Does this add a duplicate &uart2 override in rk3588-rock-5b-5bp-5t.dtsi?
This file already defines an &uart2 block earlier (with pinctrl-0,
pinctrl-names, and status), so any changes to &uart2 should go into the
existing block rather than splitting it across two blocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-rock5x-rem=
ove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de?part=3D1
