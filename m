Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769516;
	b=edaiBLGaadx8HykzbXMyvrPl8TIYCkvv5HFSCEcA8jt6ghUFKC3tGbqfI8hkM86TuYfN
	 bcEMtNBWu3sPPEGgFSNTqKdzGDjzOaHTYxux9GZU01R6C0mkPkbmfiFMHvHPmXBGtx4HJ
	 yj0Lfgt7Y3FKeXPWiZNlwbg6RIprdzIMQxiPPYq5lIiI+ERolSjOJuCw9V3oZ610CTspd
	 d3eEt2mqXMQA9m1WtzGZbcSHUscf0O3X1TEV7h0ogpL/mbxIHKFry+WADBIxi0ssZ2eQD
	 7szG2k/t5vhEy/VViYjI9TKASTDmKAr6s0ydoRteLQeKL9e0gCLjK2XkBxHeR75LCpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tKP+E7KOi0WAS1vmDg2mvR82Upa/enhqMl4vUGZc+3M=;
	b=CulkEHs27G5CLB0tLey9VeBWC4lRos85FhRQt0IPy+sAIWGI9SgblkWo7y9EaRuKa15L
	 QdWYUbObWk6d/OeETu3PDzcx4Lduv+rWCtdXaaASqaH9YW5fnBsxgRwUg/Atn/r1QkwH1
	 ZjO3m8CnAFGY7RaQYj5U18E6sNMhWhjUCJNF6JWzOLiUmiBMKXPG2VLmi0fFrGb/fknW6
	 PssNCesJ4o3/Av5N9qDHjiifUqpr/ubNoCCd2TWl7xRw9Tsv1vBG1HyqCSGoxdA+Ab8RP
	 x7zUh2oCqxRAutfC7ljEDWWcQJNPWE0jiV+6CU+2qk7Qs5M9EUiFzaiRQ/EcQgV5EuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCV9TXpq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F51D606A685
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 02:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCV9TXpq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 208641F000C4;
	Fri,  1 Jan 2027 02:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798769516;
	bh=tKP+E7KOi0WAS1vmDg2mvR82Upa/enhqMl4vUGZc+3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fCV9TXpqrgOSUSzpJcsWVsoe0QVsCderLwtYCfHBqTb4IWypdBV80oZ4sTdnZ70+i
	 GMy4ashnI3yPJQsCycfzxzZznQHTaRmg3Ww02uKcp1/mxMHSGn8FMsMYzS0pXN4oyq
	 t0n9brCExCGu711KbcYftJnqKennYlFfWF0p6lWBfHBFS3y26/WrNAqZtcsy7iXVKl
	 yQWPLH/dwpfMdz5Hy33zBk1bkIHhnlPYotNTwudyUTBnBn1SCbmjwMUge2kNrPivPr
	 aCq8hZlEYMzrH8LBu2AUU8nJK0KjrN0gD/nP9Q8hVa4FgBv3my4zIUoFK31i1OOP1y
	 nBg8UNYckhomw==
Message-ID: <sashiko-outbox-294458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC v22 net-next 5/5] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231021128.399744-6-kyle.switch@motor-comm.com>
References: <20261231021128.399744-1-kyle.switch@motor-comm.com>
 <20261231021128.399744-6-kyle.switch@motor-comm.com>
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
Date: Fri, 01 Jan 2027 02:11:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net: dsa: yt922x_pcs_config() leaks priv->reg_lock on FORCE_OP
  error
- [Medium] net: dsa: motorcomm: missing pcs_inband_caps in
  yt922x_phylink_pcs_ops
- [Low] net: dsa: motorcomm: PCS EXT regs in chip.h SMI list and
  is_extmode_check()
--

commit 9d61dcb70a654dfe1cee48f2827609b02ac98aa3
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: dsa: motorcomm: Add support for Motorcomm YT922x

This patch adds basic DSA switch and SerDes PCS support for the Motorcomm
YT9224 switch to the yt921x driver.

> diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm=
/chip.h
> index 519dfd627e28e..0e45773a46351 100644
> --- a/drivers/net/dsa/motorcomm/chip.h
> +++ b/drivers/net/dsa/motorcomm/chip.h

[ ... ]

> @@ -452,6 +454,102 @@ enum yt921x_fdb_entry_status {

[ ... ]

> +/* CTRL: force op to make soft configuration effective */
> +#define YT922X_PORTn_CTRL(port)		(0x80080 + 4 * (port))

[ ... ]

> +#define YT922X_PORT_SDS		0x400
> +#define  YT922X_SERDES_MODE_M			GENMASK(6, 4)
> +#define   YT922X_SERDES_MODE(x)				FIELD_PREP(YT922X_SERDES_MODE_M, (x))
> +#define YT922X_SERDES_MODE_SGMII	YT922X_SERDES_MODE(0)
> +#define YT922X_SERDES_MODE_REVSGMII	YT922X_SERDES_MODE(1)
> +#define YT922X_SERDES_MODE_1000BASEX	YT922X_SERDES_MODE(2)
> +#define YT922X_SERDES_MODE_100BASEX	YT922X_SERDES_MODE(3)
> +#define YT922X_SERDES_MODE_2500BASEX	YT922X_SERDES_MODE(4)
> +#define YT922X_SERDES_MODE_USXGMII	YT922X_SERDES_MODE(6)
> +
> +#define YT922X_PCS_LINK_CTRL		0x11
> +#define YT922X_PCS_LINK_STATUS		BIT(10)
> +#define YT922X_PCS_AN_COMPLETE		BIT(11)
> +
> +#define YT922X_PCS_WRITE_PROTECT    0x4be
> +#define YT922X_PORTn_ISOLATION(port)	(0x180d80 + 0x4 * (port))

[ ... ]

> @@ -586,4 +687,9 @@ static inline u32 ethaddr_lo2_to_u32(const unsigned c=
har *addr)
>  	return (addr[4] << 8) | addr[5];
>  }
> =20
> +static inline bool is_extmode_check(u32 major)
> +{
> +	return (major =3D=3D YT9224_MAJOR) ? false : true;
> +}
> +
>  #endif

[Severity: Low]
As reported by David Yang on v19 [1], YT922X_PORT_SDS,
YT922X_PCS_LINK_CTRL, and YT922X_PCS_WRITE_PROTECT are MDIO/extended PCS
registers used only in pcs-922x.c, yet they are still mixed into the SMI
switch register list in chip.h between YT922X_PORTn_CTRL and
YT922X_PORTn_ISOLATION.  Should these move out of the SMI register list
into pcs-922x.c or a PCS header?

Also, is_extmode_check() still has only one caller in yt921x_chip_detect()
and could be open-coded there instead of living in chip.h.

[ ... ]

> diff --git a/drivers/net/dsa/motorcomm/pcs-922x.c b/drivers/net/dsa/motor=
comm/pcs-922x.c
> new file mode 100644
> index 0000000000000..904e6c54c87f0
> --- /dev/null
> +++ b/drivers/net/dsa/motorcomm/pcs-922x.c

[ ... ]

> +static int yt922x_pcs_config(struct phylink_pcs *pcs, unsigned int neg_m=
ode,
> +			     phy_interface_t interface,
> +			     const unsigned long *advertising,
> +			     bool permit_pause_to_mac)
> +{

[ ... ]

> +	mutex_lock(&priv->reg_lock);

[ ... ]

> +	/* force op */
> +	res =3D yt921x_reg_read(priv, YT922X_PORTn_CTRL(port), &port_ctrl);
> +	if (res)
> +		return res;
> +	port_ctrl |=3D YT922X_PORT_FORCE_OP;
> +	res =3D yt921x_reg_write(priv, YT922X_PORTn_CTRL(port), port_ctrl);
> +	if (res)
> +		return res;

[Severity: High]
Do these error returns leak priv->reg_lock?  Both paths return res directly
instead of jumping to err, leaving priv->reg_lock held after an SMI read or
write failure and deadlocking the next register access or PCS poll.

[ ... ]

> +const struct phylink_pcs_ops yt922x_phylink_pcs_ops =3D {
> +	.pcs_get_state =3D yt922x_pcs_get_state,
> +	.pcs_config =3D yt922x_pcs_config,
> +	.pcs_an_restart =3D yt922x_pcs_an_restart,
> +	.pcs_enable =3D yt922x_pcs_enable,
> +	.pcs_disable =3D yt922x_pcs_disable,
> +};

[Severity: Medium]
Should yt922x_phylink_pcs_ops implement .pcs_inband_caps?  Because it is
omitted, phylink_inband_caps() returns 0 and
phylink_validate_pcs_inband_autoneg() permissively accepts ethtool requests
enabling autonegotiation on a PHY-less 100BASE-FX optical SFP port instead
of rejecting them with -EINVAL, leaving ethtool reporting autonegotiation
enabled on a link that does not support it.

Returning LINK_INBAND_DISABLE for PHY_INTERFACE_MODE_100BASEX and
LINK_INBAND_DISABLE | LINK_INBAND_ENABLE for the other SerDes modes, as
yt921x_phylink_pcs_inband_caps() does in pcs-921x.c, would enforce this.

[1] https://lore.kernel.org/r/CAAXyoMMfKRzMz51xUNWRCPBmhGKzsPm+Vk36mue6sJJY=
A8Zbeg@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231021128.3997=
44-1-kyle.switch@motor-comm.com?part=3D5
