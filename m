Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577820;
	b=bK0LPv7fwEVtHu8mubaI1OSneIAc3NdFAdZzm4blmZPvqiv2+aFaOxwYWWBEGuPkBW/p
	 VRM4RiLyCB4VzPnKyACm6nju7gvvTw4rnH7hTBY0zhdEbFzkFv4RIgHmLDO28mnkrg770
	 +uFjPGbni1fQF8mFu3GkJZQY4ojc3UFYKNR49+zzVaCUf6rlMxp4KvBUg4euV3Nblhrtn
	 rJnxvTgkO+gIR/llbWJztcVM7aABxK9NxXF64AfvhZn9R3QNgmgknweAfBnjOhg8FYEGZ
	 grrlulcIrcTrXyjX3ZrwNH6nFcP3IKWLfn1bUtRjBn4biTXI8OOaVeSoY/MJ7de+hZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uJFOTA5y9lUfWRRsyRfv40XwtBINO2yim+ulD8VR7io=;
	b=zhbK4oCgoPQEWNLTtx9LQuJciQxTu4u2gJxQenXpUuSFEmnG9oXrbqIbv7NhNuzH5x62
	 u2XqoBzROGrH8FTOkEFnZHT7EJ+NVC4GZxnUKPRyOw7ubACRQpXftZn41ijyQor2jOMZn
	 lLkfkKOiu6DjYu6hqY5WhfRUsn8T5OML3TXr9SMJXG8fiY2B/tnq0LA/Jt4mfqQ+tU52c
	 fWwS4oVzhC1yDSohtPXpgE2gPRQY6UmSnh1Cn7EgLwUzO2zlodkj7JgptrpipPA6RlIwT
	 V5flutQZmwehJaoWqnPMFaYZQsbjrlXP6LoP0VsChw0vBLrAu33h304YhaOzReZvXCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsRitxdT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9613E606A324
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 17:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsRitxdT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14A171F00A1C;
	Sun,  6 Dec 2026 17:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796577820;
	bh=uJFOTA5y9lUfWRRsyRfv40XwtBINO2yim+ulD8VR7io=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YsRitxdTveMyhtdbFHUd/2mfYw9WH6Qk28POocuNvWF9yCtlrd0OKaZBNcND8WjLS
	 9TfjKsmtl9JiMR0rwXSVVrnogevadC4imDxb5mVnpYNueShVxN5gneeMhA8deu/KCJ
	 k4CS0R4621Vm2cNShnDCjOpOvnN3QbuW1VRvMjfZKtOs4g5eZKD/VRViALNLC7E7h/
	 g1Is36lhbAoEufX7nAdkzxjE1VkJKJ5miyQeye/hrCGNQJLGYR86DNWfrFKQDUrimO
	 3ibhgq6kKJz/HML+ytKy9RzsR7uHgCj96YLjMotj/CTKS/aTOc5CahNnz/fKEWdncW
	 W95POBzAMBuEw==
Message-ID: <sashiko-outbox-252644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 13/13] net: ethernet: mtk_eth_soc: add RT305x
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205172152.3142989-14-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
 <20261205172152.3142989-14-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:23:39 +0000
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
- [Medium] net: mtk_eth_soc: mtk_napi_rx() aliases RT_FE_GLO_CFG via
  MTK_INT_STATUS2
- [Low] net: mtk_eth_soc: commit message omits rt_jumbo and
  RT_PSE_FQ_CFG rationale
--

commit f3fe8bf2024369ea21ca476f78b04c6279a10306
Author: Ho Jie Feng <hjf3108@gmail.com>

> net: ethernet: mtk_eth_soc: add RT305x support
>
> RT3050, RT3052, RT3350 and RT3352 have the RT3883 frame engine with a
> single GMAC, which is wired to port 6 of the embedded switch. It has no
> MDIO_CFG to force the link with, so use the MAC operations of MT7628.
>
> Add support for the RT305x SoCs.
>
> Build tested only, as no RT305x hardware was available.
>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

[Severity: Low]
Could the commit message also explain why RT305x omits rt_jumbo (capping
max_mtu to ETH_DATA_LEN) and leaves RT_PSE_FQ_CFG at its reset value?
Since this patch is build-tested only, documenting those hardware
differences would help reviewers validate the RT305x configuration.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index d442c33ee8d14..e71607feed920 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -5869,6 +5874,30 @@ static const struct mtk_soc_data rt2880_data =3D {
>  	},
>  };
> =20
> +static const struct mtk_soc_data rt3050_data =3D {
> +	.reg_map =3D &rt2880_reg_map,
> +	.caps =3D RT305X_CAPS,

[Severity: Medium]
Can mtk_napi_rx() corrupt RT_FE_GLO_CFG on RT305x?

Unlike mtk_napi_tx(), which gates mtk_handle_status_irq() on MTK_QDMA,
mtk_napi_rx() calls it unconditionally on every RX poll.  RT_FE_GLO_CFG
and MTK_INT_STATUS2 share offset 0x08, and the RT2880 family has no
INT_STATUS2 register (as noted in mtk_hw_reset_check()).

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_handle_status_irq() {
	u32 status2 =3D mtk_r32(eth, MTK_INT_STATUS2);

	if (unlikely(status2 & (MTK_GDM1_AF | MTK_GDM2_AF))) {
		mtk_stats_update(eth);
		mtk_w32(eth, (MTK_GDM1_AF | MTK_GDM2_AF),
			MTK_INT_STATUS2);
	}
}

If bit 28 or 29 is set in RT_FE_GLO_CFG, mtk_handle_status_irq() writes
0x30000000 to offset 0x08, wiping RT_US_CYC_CNT and the lower fields.
Because RT_FE_GLO_CFG is read/write, that latches bits 28 and 29 so
every later RX poll runs mtk_stats_update() and rewrites 0x30000000.

Guarding mtk_handle_status_irq() in mtk_napi_rx() with
MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA), matching mtk_napi_tx(), would
avoid touching offset 0x08 on PDMA-only Ralink SoCs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205172152.3142=
989-1-hjf3108@gmail.com?part=3D13
