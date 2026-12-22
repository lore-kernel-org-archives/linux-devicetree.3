Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959272;
	b=BQD7dDnDScN6I9yLaA4Ob7ElpCWZDJX3B3TBfB1F52u26hQdCOaJ1XiELHOZDJrssLMQ
	 UNcTEt+m/oyGtXeUqXJ5uTw7xTBTpeH80Q1iBEGF1hu4aBNPj4aqe8Thho1qH0i4bc+qA
	 E7X40G3XsZRyOho1wlUDqbcgkQGT4s+k5fZ3+m1GqnjjqSH7WnCbkRY6pAx53ih+ZjKrE
	 cGIhBCSPzLF7o/9fygYfmdoarXGt2z596pLlLg9kM9p0WvbiNejyuOzdcz5CsBRHhQveG
	 zFlP+eClXGEbCQmIsiuCx7Ufux47QctGlL8pNWtbKHijTzwUBU75aCwUZGwnJHOXWcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959272;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yEaeZMVF8kurZj8W7/xnE/rU5/bOm7oQ4JstWNdlmuc=;
	b=Fs6eXQxt6d1LRse6VIAl9Xs5rTjyXpPsnRSr2J0FwZaUfObXLOW4GzImD64wtOBiYOm2
	 g/2tUBCt0Al0ICZyuJomfdBbB78f3zObpcklkZ8bz/2J71Gu6rNzBgT/vaDJITZnv09y7
	 RYJyEgVFbCCZQj0kswSmkIX0VZjy0R3lnB8412A5VKkeD/Y4uMFzgZ+/AZ4jLEt576BbJ
	 6LliLEgwQiWblVI07MAUYL5wETi40VxKWnrAGgE30Es6GJwwki6fxcw7FeeORBZoYN9ak
	 EBE2MJMxQZgVjE+hgRkXp6GU1wYYQJa1UUGSXm/EwBW5Pj+A3VNsab9O1k0OcrZQX2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gtv+uWep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822F0606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gtv+uWep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B891F000D9;
	Tue, 22 Dec 2026 17:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959272;
	bh=yEaeZMVF8kurZj8W7/xnE/rU5/bOm7oQ4JstWNdlmuc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gtv+uWepyp4U9nnfWW61SjAgbB12memUjNIaesl/Ya3I/LfX9EbSwZxtsycA/S1Yx
	 /Gz+14ypX30SEWErW1MKetmCjON24a06ltdm1h5QPcLD1r7K5fGWZs68pcMNvlOSO/
	 C3yjdJsbgEy5Am+KIoL5N9K6b30fupuh82zCpmyXunOqRUIOnZkGw2Hue66ZZEsNJZ
	 uJqEiJhRc/HZJIFYOjuhwJTeeXfEw1h5UB/t4tLzvLBhMZXrPqsIx9NVO1xTO4AYMV
	 A6n2I3mBCQarLti1th8IkyfRAN1u+8eqQEY7K92GU+sodEnEDRSElR/nG9mPQ5sp7V
	 XLyd6tPunLs1Q==
Message-ID: <sashiko-outbox-284677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/22] phy: cadence-torrent: make cdns,num-lanes
 optional again
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-4-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-4-5319a401a2e0@bootlin.com>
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
Date: Tue, 22 Dec 2026 17:07:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: cadence-torrent: default num-lanes mismatches
  wiz_get_lane_phy_types()
--

commit 7a11d6d472e6aec0e50feec4d55732caab709967
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: make cdns,num-lanes optional again

This commit restores the default of four lanes in cdns_torrent_phy_probe()
when a PHY child node omits the cdns,num-lanes property instead of failing
probe with -EINVAL.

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
Does defaulting to 4 lanes here mismatch wiz_get_lane_phy_types() in
drivers/phy/ti/phy-j721e-wiz.c?

On TI K3 platforms using phy-j721e-wiz as the wrapper around a Torrent
SERDES, wiz_get_lane_phy_types() still defaults to 1 lane when
cdns,num-lanes is omitted:

drivers/phy/ti/phy-j721e-wiz.c:wiz_get_lane_phy_types() {
    ...
	for_each_child_of_node_scoped(serdes, subnode) {
		u32 reg, num_lanes =3D 1, phy_type =3D PHY_NONE;
    ...
		of_property_read_u32(subnode, "cdns,num-lanes", &num_lanes);
    ...
}

When cdns,num-lanes is omitted on a Torrent child node, Torrent
configures 4 lanes while phy-j721e-wiz leaves wiz->lane_phy_type[1..3]
as PHY_NONE.  wiz_mode_select() and wiz_phy_reset_deassert() then skip
or misconfigure lanes 1..3, breaking multi-lane operation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D4
