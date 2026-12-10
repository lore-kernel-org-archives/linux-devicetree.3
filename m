Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922703;
	b=1iJcQSQn5V+aKro7h3wpNvQpEm1NsDzumPvOBWekoBHTyMxCFC65MmaxeZZKmjWp9GJT
	 cTThs9sYFv/KsdRsXHJCA1BM5SnwTLgkZsvPDiZKvg09S7sxN14/Vc0c0dKd2K7pYWiSY
	 OQYRb84wBaKQuQzvM6z/9asv7+yiaMXwRnjBNAUeFtl46gmZNnfLVuDUi3kJpLEfluu9u
	 P3ccWf4WT46nvZnGjx9BZfYX8nfVKn2uT3b1dsnFLp/l/2xuNT8G+Ftdbu1PcplD9jIty
	 xb3FbHpa/WgkvfuwFWZjjOnXtalRHS7eols1zmy3Jcn+pe+Fh0XxO6SepIjq+twWaCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fnjzUUxZTtoJNlt8fZozWHZ0Yz90bMKlhxIM9kRHt4s=;
	b=BLhcc2b3OZKbWL+HRbBy8IiCjVK41QD/X/k2BkftOde5LGTdBq75FAntqEG5iJdR03B2
	 Wdps+kQFGyuQBii2EpBfcQZsNJ6SZGp+/TqrU5iJ4kQpGnOq4XfKL91vB5rswsIWPu73D
	 4UeH5hrlMiEK9s0SN5dASNiBNr+IUNqyIKUgYC0yi/Z1vQFrSXIxzcJ2573KhuVH62xHQ
	 Wwe5+rCGqVeJCBhWxU85n3r4x/g7a26it9xcXDTeN3e3K9FIf8jBbEhpQcdRLExfmQkOy
	 2YyE+O70Owo9j8Gr9AGqo1QZFsxQuR4pdQNdX+i40mduk6WsgQeLjU9g0WZrsbK/0xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOp4yQ7V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69F4606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOp4yQ7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC2D1F0092B;
	Thu, 10 Dec 2026 17:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922702;
	bh=fnjzUUxZTtoJNlt8fZozWHZ0Yz90bMKlhxIM9kRHt4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gOp4yQ7V+FmD5mV07WGC2hUINNKyJGszPpQiKOf0J8CVscLRc8iPDCJ5GZpjzwNlX
	 7QErwZjFn1UFYhoJKRcsXxHNrs6eDzC8CBEMI7kVtFgrtIygDgTfv4lVqbqjrGBJu7
	 HwTr+4Bfh1L//FRDoyJtZ3kCa/nqjCggkX4K9oLZg8dcAJdiiF9cNLUSVsZp9eXOEX
	 1nBrOJrrtYzAitc0+h6MJlbvDhiLZyOcL+hOk5P6pEdFz1Vnqi3ZP9vd51qBI5sN57
	 MdoUWyFeJ+hj7Cq7WJCsCWeXBI3nDYy9l0Ewan+raYQn7+4z/FATaOZ0hOmF1ebiIg
	 utnLmWQqBnLyg==
Message-ID: <sashiko-outbox-261713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/21] phy: cadence-torrent: rework subnode parsing
 and lane validation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-11-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-11-2ccdd4be45dd@bootlin.com>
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
Date: Thu, 10 Dec 2026 17:11:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: cadence-torrent: integer overflow in tp_set_used_lanes()
  lane check
--

commit a24a9b1238e2c1abd7cd1bbefe12fac6023593e8
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: rework subnode parsing and lane validation

This commit extracts per-subnode PHY setup into tp_add_phy_from_of_subnode(=
),
replaces the total lane count check with available and used lane bitmasks,
moves max_bit_rate into struct tp_link, and maps the DPTX register resource
once when a DP link is present.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index a9cc6fef87c7d..05ebed86c5dbd 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -2544,6 +2540,173 @@ static int cdns_torrent_clk(struct tp_data *tp_da=
ta)
>  	return ret;
>  }
> =20
> +static int tp_set_used_lanes(struct tp_data *tp_data, u32 mlane, u32 num=
_lanes)
> +{
> +	u8 mask_available_lanes;
> +	u8 mask_lanes;
> +
> +	if (((mlane + num_lanes) > MAX_NUM_LANES) || num_lanes =3D=3D 0)
> +		goto invalid_lanes;
> +
> +	mask_lanes =3D GENMASK_U8(mlane + num_lanes - 1, mlane);
> +	mask_available_lanes =3D tp_data->init_data->mask_available_lanes;
> +
> +	if ((mask_lanes & mask_available_lanes) !=3D mask_lanes)
> +		goto invalid_lanes;
> +
> +	if (mask_lanes & tp_data->mask_used_lanes)
> +		goto invalid_lanes;
> +
> +	tp_data->mask_used_lanes |=3D mask_lanes;
> +	return 0;

[Severity: Medium]
Can mlane + num_lanes overflow u32 and bypass the lane validation here?

tp_add_phy_from_of_subnode() passes the u32 devicetree properties reg and
cdns,num-lanes directly to tp_set_used_lanes().  With mlane =3D 2 and
num_lanes =3D 0xffffffff, mlane + num_lanes wraps to 1, GENMASK_U8(0, 2)
evaluates to 0, and both bitmask checks pass.

The truncated u8 values on struct tp_link (mlane =3D 2, num_lanes =3D 255)
then cause out-of-bounds indexing into the 4-element lane register arrays
such as tp_data->reg_tx_lane_cdb[] in tp_phy_init().

Checking mlane >=3D MAX_NUM_LANES || num_lanes =3D=3D 0 ||
num_lanes > MAX_NUM_LANES - mlane avoids the wrap-around.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D11
