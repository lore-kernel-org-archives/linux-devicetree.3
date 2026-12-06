Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577819;
	b=EsaVRpkjN5F0EpIdC9mB8ongQwZENltiRw17RKgHUFdr7BfKM4NGCvPgOKgl6mfE0MPb
	 AEsEEFgt5KZKht3HCuYfgYDohZgOsantcl5BcttcnT0KFDSnjDs8FKI1/RRlgxYFnJzfx
	 gx36Jw7+DfUgw0at3bEyl1M0yK/Ys07fD2gMjkZZsuGgEW4RR4L873VYxNr9KT2aOFee4
	 KtBQOn2Re4WtdzV/1KwmCgKRFts3WU+jFyy11xjqpsavAyx22BOv8mT8+5W83ufIiM0gD
	 8szWycMm1idCbkzVYHyNCNZroxO+g655bvYpyDmjztL78Wh9PoZiE6mlQGTCYbUXt3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577819;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Id6a8ChnthhsyyIXKkz1hwtbr0mXeTcc/NWS4G5JHhs=;
	b=rZxZZHpdF4S9gqArpURAwqZBb9H+O48piLgjuls+oibJ3w87U0PTWNaoMpATE5zOFnyg
	 vI8Y4z+kESMwpg/Krd5QfQRb2XlZTktfmf63p+RMEc/6E9MrdfIUB3tEhctDWlOOoG50S
	 K1vkqxJXzYeUEw3Bc9UQCKJCkQfJB4OOVUg8rumdO97vKHgkhXISRMbnnJYGjekTY6x1e
	 azF7TdaScmEPD+3XXs47XDyDnfFGzWs9n9Pzix4nwbIkHlz++iVQxBE6HPpmX/96PUdsD
	 misQH3Tr3fQWWaNI3YJwyApwT34/TsqaBwhO0z1Qaa0orIT/jwXFoZ+0KVrBcyKoVug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YN9Lw1KK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604CD606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 17:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YN9Lw1KK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7EFB1F0092B;
	Sun,  6 Dec 2026 17:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796577818;
	bh=Id6a8ChnthhsyyIXKkz1hwtbr0mXeTcc/NWS4G5JHhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YN9Lw1KKlzMR/xiL1sY4NSc7BWBfr6g4g/z2TSL4WGSpnEUyExytCx4BArK2RyFd5
	 82Pud0WZqos0ip/Ag2w4O0wLFJupTarpu1Hc6YK7Uzb7wdyQ7jQ6ikqZlRlUYDnqAO
	 SY2U0CTbofI2hLNhAUyJq5OkORGELnGZMIQ68ag/I1NsvrehcW1ATXYX+QXPVKzWp5
	 TVHXpdn3xHLllL65M+XZZf7b9enLXx1n0fX2qBmZDva8u2ljvD/slKPnzUVF3/RRq9
	 yWhXUDlt2lxufWz38Q2Y78GketZ8F+VrUl+nGdQ9lRD9M0Z921602zYH27ewVhm8MA
	 BpSRVbozjyF7A==
Message-ID: <sashiko-outbox-252642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 11/13] net: ethernet: mtk_eth_soc: add RT2880
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205172152.3142989-12-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
 <20261205172152.3142989-12-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:23:38 +0000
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
- [Medium] net: mtk_eth_soc: mtk_napi_rx() aliases RT_FE_GLO_CFG via
  MTK_INT_STATUS2
--

commit 397351e589bd0107ee20b210331628757b7a3092
Author: Ho Jie Feng <hjf3108@gmail.com>

net: ethernet: mtk_eth_soc: add RT2880 support

This commit adds RT2880 SoC support to mtk_eth_soc, reusing the RT3883
register map and capabilities with checksum offload disabled and a
128-entry PSE free queue configuration.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 33750f6b5456b..d442c33ee8d14 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -5840,6 +5844,31 @@ static const struct mtk_soc_data mt7988_data =3D {
>  	},
>  };
> =20
> +static const struct mtk_soc_data rt2880_data =3D {
> +	.reg_map =3D &rt2880_reg_map,
> +	.caps =3D RT3883_CAPS,

[Severity: Medium]
Can mtk_napi_rx() clobber RT_FE_GLO_CFG on RT2880?

Unlike mtk_napi_tx(), which checks MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA),
mtk_napi_rx() calls mtk_handle_status_irq() unconditionally on every RX
poll.  On RT2880-family SoCs, MTK_INT_STATUS2 (0x08) does not exist and
aliases RT_FE_GLO_CFG, where rt2880_hw_init() programs RT_US_CYC_CNT:

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_handle_status_irq() {
	u32 status2 =3D mtk_r32(eth, MTK_INT_STATUS2);

	if (unlikely(status2 & (MTK_GDM1_AF | MTK_GDM2_AF))) {
		mtk_stats_update(eth);
		mtk_w32(eth, (MTK_GDM1_AF | MTK_GDM2_AF),
			MTK_INT_STATUS2);
	}
}

If bit 28 (MTK_GDM1_AF) or bit 29 (MTK_GDM2_AF) is set in RT_FE_GLO_CFG,
this writes 0x30000000 to offset 0x08, wiping out RT_US_CYC_CNT and other
fields.  Because RT_FE_GLO_CFG is read/write rather than write-1-to-clear,
those bits stay set and repeat the overwrite on every later RX poll.

Guarding mtk_handle_status_irq() in mtk_napi_rx() with
MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA) to match mtk_napi_tx() would avoid
touching offset 0x08 on RT2880 and RT3883.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205172152.3142=
989-1-hjf3108@gmail.com?part=3D11
