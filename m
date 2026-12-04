Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396274;
	b=zEMZSCPOt0z6TGEHISykaFxdf+KsgeNYiMVn++guC/CVveZrMUHer1DMD0xMSbkXy5zy
	 SpL20tP3U9Fy9ET1Pxy8sIonQzgNF/ms0H1ZoPUl26ai2mJoMwhbt9fhBwWpenCmxf+a/
	 rIm7/hx/TyReW11ORJIiGF5UheUzYqB+DMnnDzuJjRBzAsGYbKgX59z8d8TsXY0P2gGoL
	 FQjmK3o1fx4tXXEx13CutGZGkYpuQa8Ta9OVhC6TA1AlpTNeA0twKSvctWY49a8IaSLLE
	 gp32rW2d+B81yQBxT4O0svEnMFNY+ykq7YJyOLWXtDVfSf+TrklNo5hIyIIvvPyXDuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396274;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sEJzU0v3sp4zrXa6mAX5tCBy6ClXB1xnbCnOpqyZJIw=;
	b=FX0QlSdrVTj/z3iGLwbvTiVSgq9J2HSCp4PTB0NlgREV1J2bjn0WMLzpBAxq5hDWMO3h
	 6HjaSvNN/bOj0oMT/Px7PBRH/wIPaLuw2cLmNbXqV0W99zex1L2cnXACtWyyNvCgtMWyK
	 B1dhip/X2DXno6kNzkgd73EFR4BIKnvuZuEpKdPshIs+97ZSH6415sXOk1ArloqBGbl8+
	 CnmreXzuoVjMMn3y7knnWLi1MXMQJtGtM/S1XcALAiGQ8BP5nRjzfTYCoF2ee3kRftrxz
	 Lq2De56AxAnBJpd7mXuLBgGWwPsTMLvbiHgnjis2wuqkXpU6Z2/WQ1b/1ATjV7OnK6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LFIESvW/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9641606A682
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFIESvW/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DFAC1F000CE;
	Fri,  4 Dec 2026 14:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796396274;
	bh=sEJzU0v3sp4zrXa6mAX5tCBy6ClXB1xnbCnOpqyZJIw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LFIESvW/sRbupzdxn2B1ZtqkGjYXDmqUQaSIQDJJvbWKbZSXb1CNek3UiBam9P5Dx
	 RsjHJcPYMHahcBmTm2T7R/h4aLTaPqy0fKi+a5tezl5tiBVGot8eMSW387dlIDHWU3
	 recqwv1uXuNrWcmW7UZo9GI6UBcNSkex79AYDiuQGm0EiV3AQ2ujXqQPHyi9YBrWEu
	 Q9FXTDwLgwWPSh4/whCIb087MygAAXO5XohkS+GnAOdUgbGyZj2HW64MhfbC3B62OL
	 W5cpU88FJ48o8ZVnLazWDklq4/YjwnaAHLmOitg5QlaxrZMFGudKOt7AP5Q0+Q0Rr/
	 82SMRJyIhX6hw==
Message-ID: <sashiko-outbox-250036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature
 monitoring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayu Du" <duge1256@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204142313.137015-4-duge1256@gmail.com>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-4-duge1256@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 14:57:53 +0000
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
- [Low] dts: spacemit: k3: drop redundant interrupt-parent on
  thermal@d4018000
--

commit 76e859287ae9c3b9e26e02645495333181f80128
Author: Jiayu Du <duge1256@gmail.com>

riscv: dts: spacemit: Describe K3 temperature monitoring

This commit adds the K3 temperature sensor node with its eFuse calibration
cells and seven thermal zones for the SoC, VPU, GPU, and CPU clusters.

> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/s=
pacemit/k3.dtsi
> index af1a758788ff2..a40a278acc09e 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi

[ ... ]

> @@ -894,6 +931,20 @@ uart9: serial@d4017800 {
>  			status =3D "disabled";
>  		};
>
> +		thermal: thermal@d4018000 {
> +			compatible =3D "spacemit,k3-tsensor";
> +			reg =3D <0x0 0xd4018000 0x0 0x100>;
> +			interrupt-parent =3D <&saplic>;

[Severity: Low]
Can interrupt-parent be dropped from thermal@d4018000?  The parent soc
node already sets interrupt-parent =3D <&saplic>, which child peripheral
nodes inherit automatically.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204142313.1370=
15-1-duge1256@gmail.com?part=3D3
