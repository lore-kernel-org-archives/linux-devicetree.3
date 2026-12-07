Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656145;
	b=IScLqL51iZJ08rRE/miV5GGnc4c4y5JFUXsIo2JBIKQd7qmyhLqXDZ4QYVaT5CTqQKEx
	 p0rbR079T3Cs4ggmP2Gebv+uu+xB1AF/tyoE1F51c7ugbiFZwOVdplFkxdJWVIK4QSzMv
	 xEroVCf6BLRgb1g10DqdLmQmKX7zC+DejSM7Gl2baE+XlRaRWPEt91CgAppQJ3r1kgPhd
	 f/zahNaOIhQbtcgPTi7h3Z+rj3jyzhMT2Nc6LJEvl88ZV5k+g3a3p6GJQdkR5de1D9OB9
	 2MGzxbyxEEuCx5gwjr8Pj0tJ8JVvxlPZ33eRpon6Ps9DtHEq5CsD3pnGtDSGiiftCEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DUl7B+B9m7FuBoWHxwCiw0VtXLRpVGPcCbJrp9AlG+A=;
	b=ntrZxzgvYFx7E2LwYN4fJGJ3Y1KQLfmAlwls+NKAyxV/7+nVreboHzuRJ7h0AUAP4QDV
	 lbidbfyO3hVMxSA9rXGfDs0dBoFjlEg1CwtmakjlzwLWJ9WpMrniD1zylwXMcAYtV+M2H
	 YbxZzIxo8BEtF5CLpGrhQ4v+kses3O2bYLHpcS0o81oqAbQS0kICQSOUWTc1sSBCJResh
	 3HMtMOFmEsKFEobl5Pu7rChAyptAGEMM9YFShbP1cJF+CgnTTlLui93Z2oTikAfuW+I3u
	 bRKFgnX4Bb83D9W35MqL0k8yBc4EI8EzUehr4wnWIAnecpz46boCutnp8Y95AskLVPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoX6zAlL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D19606A684
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoX6zAlL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19C651F00A14;
	Mon,  7 Dec 2026 15:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656145;
	bh=DUl7B+B9m7FuBoWHxwCiw0VtXLRpVGPcCbJrp9AlG+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aoX6zAlLVf+gOq7UYdFBaIGQ1g17oJZNEk8niPplS4UMMwoxQ+Z/lnbbX+5M0sJVu
	 H/Cisqqv8CSCqkVq9pWxArW2pTpt0dw0PaFwJoHcCnSpuqb8MiIOF2/t7l9m4mWFjd
	 X8kfni4L2w9qlOYIRRsrX07/oMS7d+JiuWoi02rl+vClysUlcTFzkpfvcdfsjKIVR3
	 UGXfwCyWfQv0meaWwW4BnaADcJtrLmxt6dOGptWmuDRlcUKD/4I80d/ouVIZQfKzLR
	 HWwWUQmg04XNVNKxyFeUljQROByPzqyuV7iG6UZ9H0FgXJqXAxabiRWYKLghPPLyY4
	 E646C3JzSqEdA==
Message-ID: <sashiko-outbox-254322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/5] arm64: dts: st: add bootph properties for
 STM32MP23 boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-upstream_uboot_properties-v9-4-f5fc541a9629@foss.st.com>
References: <20261207-upstream_uboot_properties-v9-0-f5fc541a9629@foss.st.com>
 <20261207-upstream_uboot_properties-v9-4-f5fc541a9629@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:09:04 +0000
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
- [Low] arm64: dts: st: bootph-all splits imx335-en-hog comment in gpiob
--

commit 7d6b2e190d974e15a10b344826a81e197767b278
Author: Patrice Chotard <patrice.chotard@foss.st.com>

arm64: dts: st: add bootph properties for STM32MP23 boards

This commit adds bootph-all properties to stm32mp235f-dk.dts for nodes
needed during early boot phases, mirroring the U-Boot devicetree
overlays.

> diff --git a/arch/arm64/boot/dts/st/stm32mp235f-dk.dts b/arch/arm64/boot/=
dts/st/stm32mp235f-dk.dts
> index 1f9dfa390f19c..3aece5e95a5fb 100644
> --- a/arch/arm64/boot/dts/st/stm32mp235f-dk.dts
> +++ b/arch/arm64/boot/dts/st/stm32mp235f-dk.dts

[ ... ]

> @@ -206,8 +228,13 @@ phy1_eth1: ethernet-phy@1 {
>  	};
>  };
> =20
> +&gpioa {
> +	bootph-all;
> +};
> +
>  &gpiob {
>  	/* Enable the IMX335 power line */
> +	bootph-all;
>  	imx335-en-hog {
>  		gpio-hog;
>  		gpios =3D <11 GPIO_ACTIVE_HIGH>;

[Severity: Low]
This places bootph-all between the comment for imx335-en-hog and the
subnode itself, making the comment appear to describe bootph-all.
Moving bootph-all above the comment (with a blank line before the
commented child node) would keep the comment attached to imx335-en-hog.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream_u=
boot_properties-v9-0-f5fc541a9629@foss.st.com?part=3D4
