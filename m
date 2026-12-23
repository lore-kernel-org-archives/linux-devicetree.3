Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046564;
	b=bWV1b+pWVf/LD2AejYAQAiFZVINMQTJ6snYYIApFed7QdVTn2iI9GTEvCGNMVba//2Fl
	 vm+ot7tpe7vfAwgVzfUhVvIMLyOHOm0ThpmGmyLlmD3aA5s9j5ATsgXNOmjT8j/soVWT4
	 kzDu6boPpZZrOV+QEPSAMkOpo7gtaRGfD6j0lyGvIa9+kJzY172GIsUHlQi24oU2bD33D
	 bxHmQiIKcRT988xThvzxblSBrrfaHRwiydUO8/tey5KDo7luJNbDy50fhFnlE8/xzXQ1M
	 eQB03tj4t3H8PE6h0Nsu7A8Hc+hXt6xyaRuiYG1Go9VwAxnJvZEikPoVnIkeuhPZsEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ssqBsRoDWX5Uy0qiNPQHA9jmCbD+47WXIKkZikZTqlc=;
	b=Rv7QbErUzOMoKq1/RMRFgw0NFZ15LOTwjt34W6u4Bc5DTYw5hgr/xl76L73z/GGCE4Gv
	 mcOrKnr9QKDZadbrI78xSC/pLfZXJ8wKlA/LTuClFTx3weYm4jyA+22UgqCNo6d9UHGCn
	 YI5/7E8TUhEnGXiMQFW5Gp6pQ7YtSbZ4oXvz80NbGh4fbeUDgTyt7J2W1Qhon8N4EM6he
	 rkxrlKQD5qje/k44rNVYSOYUutKcIM3xan0c2Zogzku43BX2Io1zSFDMNv2xSeR7Xhf+0
	 okYvRj19hQNOL8Fs9OQiLPqswTz8KOcQLdJ/p1SpqPIpdERv1a/f/xJX7lVWqOoGang==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAWPBIfY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1640606A334;
	Wed, 23 Dec 2026 17:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAWPBIfY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408BD1F000D9;
	Wed, 23 Dec 2026 17:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046563;
	bh=ssqBsRoDWX5Uy0qiNPQHA9jmCbD+47WXIKkZikZTqlc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CAWPBIfYG8xidZhAb1SCJpm3lem4e9UvNw4GqFb1N7HzkFY5BwabIllkWQOewQrsM
	 kvCPfKKgVjUSR2j2vl7JWiLz1FvvbDEvwFl3V4oe2V8vCopDUaxOub3cU8L3+KHo0D
	 DEJHA6wd6oVS2YtTYmhwqL+ehvqGy0WJprzcvAALdOyPIUgmy3wlBSvgFzujMarLK2
	 6K07lFeQqoMgVM29HbjX4VwqIj7ZZol8o6jLcJf/+pvpNGJj8eCzyBRJzg0fS0TeQD
	 AVbPhtSEe5H777kxA6xRatryil6yB/GCljLCZ0jZuKxtMRZbpj/ZUXTtsL/ymjQ11a
	 tbBa1iju1Svpw==
Message-ID: <sashiko-outbox-286472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 07/11] net: stmmac: Support custom XGMAC
 MTL and DMA layouts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-7-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-7-8c0578d96f8a@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 17:22:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: XGMAC dump_regs callbacks ignore custom
  dwxgmac_addrs layout
--

commit 116d5b075a2be0760970f907231f23a3b337bb19
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: stmmac: Support custom XGMAC MTL and DMA layouts

This commit extends struct dwxgmac_addrs with configurable MTL queue and
even/odd DMA channel base addresses and strides, resolves them in
stmmac_hwif_init(), and updates the XGMAC and DW25GMAC register macros
and callers to use the resolved layout.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c b/drivers=
/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
> index 078e7c1c58ca8..a88b4ec6be19b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c

[ ... ]

> @@ -121,14 +124,15 @@ static void dwxgmac2_dma_dump_regs(struct stmmac_pr=
iv *priv,
>  {
>  	int i;
> =20
> -	for (i =3D (XGMAC_DMA_MODE / 4); i < XGMAC_REGSIZE; i++)
> +	for (i =3D XGMAC_DMA_MODE / 4; i < XGMAC_REGSIZE; i++)
>  		reg_space[i] =3D readl(ioaddr + i * 4);
>  }

[Severity: Medium]
Should dwxgmac2_dma_dump_regs() and dwxgmac2_dump_regs() also use
dwxgmac_addrs when dumping per-channel DMA and per-queue MTL registers?

Both callbacks still do linear readl(ioaddr + i * 4) loops across the
standard register windows (0x3100..0x38f8 and 0x1100..0x18f0).  Running
ethtool -d on a platform with relocated registers returns invalid dump
data and risks bus errors if those standard holes are undecoded.

Following _dwmac4_dump_dma_regs(), the relocated registers could be read
through dwxgmac_addrs and placed at their canonical offsets in reg_space.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom_xpcs_=
nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com?part=3D7
