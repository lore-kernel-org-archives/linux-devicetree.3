Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917500;
	b=EZXN0BIxjBz5Qw8AcaYt9sw8ZNe8KidYPRpMt2cBaW3vHBhThpqDTwb48JIZHGTgDA80
	 mhWWDTebSiNPt7CCCycGhxBm6nPgkqFWkPzwtHoYR31ySqm/80ZPAvxY3eGXpVQxP5oLG
	 1VCK2zX3i9xgn1E+K6mXBimlgiboZ3XDDMacy6POS1sjWQ4rM5PDHCt5uqla4PZO1MsWu
	 PY/zO5fV/6pzOJ22Hutk7nrVz9Q5fAELJYLbjDFOPDNr+n2lPaVCsBdj2rigRnBu+3PMn
	 QI9y5jpovVRkBGnOSBv85ds8Ev8TpSlqv1tH9v3uSR2FViW6FB2Ij7/dTS7+rWXMQfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3diEMic9fmGGVQBCtpBqTkXzXtPvhzN1s2kZezRrxb8=;
	b=CRNBGlr8eWet/HRY1YCBC/hwEbT1ZXxQ1DK540+EyG1G2ZteYl1L2eHGJHnbCU/2aGP9
	 H2H0jRMGn7Qbib6AkFZSHMj58MG41U66VvuiF5aDHoDzdf4U+x5F8bv4sGOR5I0IWZAni
	 KqKmcqSQYQM1d6Ntb3h003kKVGrfVZwNfcKwHy6itxTviQn2rG+8iuhGdYDr80Qp6NFAN
	 OcPTwpWeK8rUe9Qw10RAnMk4aIQBglwWD78ak/qeG2l5/tbDR5PV12utE+4UPj0E+EFB3
	 xPJ58K/Q/VcRQTDTrHugJxwF9GLOYekMKdReEajhFfqeKHRDw7vw/j6RoYKm9aYP6ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUBH9tNU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E63606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUBH9tNU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C671F0092B;
	Thu, 10 Dec 2026 15:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917499;
	bh=3diEMic9fmGGVQBCtpBqTkXzXtPvhzN1s2kZezRrxb8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GUBH9tNULJEeJyuQePmyt6EdXZOSpOirZhPHb4JWf37jMh+V+OWIQPQDXyNDdQ3tZ
	 Dbk6RbFFu3AOhPGmNlqyGNoiVLbTemx7W6BklguZm/p6diJNA54Mbfa4EkgVBpglO5
	 rIuUHYugiJPpEYG6Zn+YQGoOeb+gRaI/YvUeQnOn8p4tRmgaeC8GXze16qb+ME+dfU
	 w5R1CVM0dbeCijop2bf45eIB6sihXzFqiEJXquW4ahkzOHuDnxfSOMh2g0jFfyOS4X
	 AO7wRZxgGFkBanwRHZovd6L1MVBU3ydWE3X9ivk0XzY8vOvBPdMs8Q+z4lSo4D/rFG
	 lsNDui9BUFhcg==
Message-ID: <sashiko-outbox-261493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/21] phy: cadence-torrent: make cdns,num-lanes
 optional again
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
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
Date: Thu, 10 Dec 2026 15:44:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: cadence-torrent: default lane count mismatch with
  phy-j721e-wiz
--

commit 345dc54b5c3b846fd86a89b42471274ef5825065
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: make cdns,num-lanes optional again

This commit restores the default of 4 lanes when a Torrent PHY child node
omits the cdns,num-lanes property, instead of failing probe with -EINVAL.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 1e178aa2ffd76..42d60102c0f8c 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -3033,13 +3034,8 @@ static int cdns_torrent_phy_probe(struct platform_=
device *pdev)
>  			goto put_child;
>  		}
> =20
> -		if (of_property_read_u32(child, "cdns,num-lanes",
> -					 &cdns_phy->phys[node].num_lanes)) {
> -			dev_err(dev, "%s: No \"cdns,num-lanes\"-property.\n",
> -				child->full_name);
> -			ret =3D -EINVAL;
> -			goto put_child;
> -		}
> +		cdns_phy->phys[node].num_lanes =3D DEFAULT_NUM_LANES;
> +		of_property_read_u32(child, "cdns,num-lanes", &cdns_phy->phys[node].nu=
m_lanes);
> =20
>  		total_num_lanes +=3D cdns_phy->phys[node].num_lanes;

[Severity: Medium]
Does restoring the 4-lane default here leave a mismatch with
wiz_get_lane_phy_types() in drivers/phy/ti/phy-j721e-wiz.c?

On TI K3 platforms using ti,j721e-serdes-10g or ti,j7200-serdes-10g wrapped
by phy-j721e-wiz, wiz_get_lane_phy_types() reads the same cdns,num-lanes
property on the child serdes subnode but defaults num_lanes to 1:

drivers/phy/ti/phy-j721e-wiz.c:wiz_get_lane_phy_types() {
	...
	for_each_child_of_node_scoped(serdes, subnode) {
		u32 reg, num_lanes =3D 1, phy_type =3D PHY_NONE;
		...
		of_property_read_u32(subnode, "cdns,num-lanes", &num_lanes);
		...
		for (i =3D reg; i < reg + num_lanes; i++) {
			wiz->master_lane_num[i] =3D reg;
			wiz->lane_phy_type[i] =3D phy_type;
		}
	}
}

When a device tree omits cdns,num-lanes on a 4-lane Torrent subnode,
cdns_torrent_phy_probe() configures all 4 lanes while
wiz->lane_phy_type[1..3] stay PHY_NONE.  As a result, wiz_mode_select()
and wiz_phy_reset_deassert() misconfigure lanes 1..3, breaking multi-lane.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D4
