Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403235;
	b=I9tNaDpwoefWzjAwgP9li1ND/eR0CUpSOhxwGaN59cdy01Yn0dzFHTppaV9Kxlc5C9au
	 lHgmsKfrrIqj8sJ0LHdMLthlf/fSqvqb6GmCbB9oEBVyCtdtwqlfzMeo7WSleQlpnQk0K
	 SCu9cZkL3O6vy32MbDAewF79cTW+nLx3xu/LCz4ktb8vtuRKvjH8eKTZwlKiqFVtzm1Mk
	 CayuCbZP6wNdn7niWec0vWsxBDaTdQJQw7LOa3VsBRrp1lhNCGoePt7zve/1oqe0MKCtl
	 ExYYUEhajPdZGKRsElJnEX1Jog6Jt60hFpXjoOvQw+bedqlSwt11mfBiLehvkl85BqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NMHoZXEcrh7LcF/rLOH1SQUc/2PFb9Z8TwscEUz4OpM=;
	b=ZlPatXzK7qrQFbFN3an+6iU4OJ4g8/9sJkEoEIyRXf50pYkDLyGEkeSwU2Lk5W9r+hbY
	 Aafo1jqsvBAiJ0wXbQYGPqFg0SZhf9WcQkykcDT93gJlSEBZaFpFk+9v4sCxBDmESPZW+
	 p/td7HojraSNXFGqsFGXHCoSBweuOvmlt5+BRPk1C4gifPdqCQvrT9E5S/GutrtXRDVks
	 oRkEApC6hYCJeNLL2+GEL5PopGW6StP5kTHKpMFToqZIFC9r7gjlO2Gphufh013YCwVqn
	 cNfVGpuFY/h8yojHcaj+5aow4FIcH4S1Yx/GuHpshYnq0cC4HRnvmqLqcqxfhCgZ3lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bO/JeEEJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8220A606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bO/JeEEJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3280E1F00936;
	Wed, 16 Dec 2026 06:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403235;
	bh=NMHoZXEcrh7LcF/rLOH1SQUc/2PFb9Z8TwscEUz4OpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bO/JeEEJnU9Mqe2v8hNSn4L8DBVUNpK5OZQ7FcLfBwGf/9jsEaQpm3SXX/OcqUgfY
	 TMEHOVNGg51Ap8rnZwfFECiA4HOvZVRsC/TVDhTDm8zNrI5C1ZFo8/FcuuIt635XKy
	 Oa5+lbd1m7X03MPn9vdEvmo1jxj5zJn3ONJ6Poo6K5jWpFDhwXj2Gdggq6S/X1j6Zw
	 8E+hujcMEbWx2lxWDLDnCeNic/h92rbmGG7u0+Py7lrVJx1l+m6DCUfeW/joIHVu9y
	 LwRZ5nCdOrr8ABiY5zTAF3pjajf+6lpuKg8HtfXy4JcIJ/Jf6XVgX1hiDzbkIHyoJj
	 +RdIKfjIe03uA==
Message-ID: <sashiko-outbox-272325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 2/6] net: dsa: motorcomm: use max_ports in
 series for port bounds checking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215064004.2133749-3-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-3-kyle.switch@motor-comm.com>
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
Date: Wed, 16 Dec 2026 06:40:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: dsa: motorcomm: yt921x_mbus_int_init() omits claimed
  priv->ports check
--

commit 002b632f962a3c30260d96a76b2f6e4e53e272a0
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: dsa: motorcomm: use max_ports in series for port bounds checking

This commit replaces the hardcoded YT921X_PORT_NUM constant with
priv->series->max_ports in the internal MDIO bus read/write bounds
checks and phy_mask setup, adding a range check on max_ports before
passing it to GENMASK().

> diff --git a/drivers/net/dsa/motorcomm/mdio_bus.c b/drivers/net/dsa/motor=
comm/mdio_bus.c
> index a4062e6b0f000..e4f1f0cb3853a 100644
> --- a/drivers/net/dsa/motorcomm/mdio_bus.c
> +++ b/drivers/net/dsa/motorcomm/mdio_bus.c

[ ... ]

> @@ -167,7 +168,13 @@ int yt921x_mbus_int_init(struct yt921x_priv *priv, s=
truct device_node *mnp)
>  	mbus->read =3D yt921x_mbus_int_read;
>  	mbus->write =3D yt921x_mbus_int_write;
>  	mbus->parent =3D dev;
> -	mbus->phy_mask =3D (u32)~GENMASK(YT921X_PORT_NUM - 1, 0);
> +	max_ports =3D priv->series->max_ports;
> +	if (max_ports =3D=3D 0 || max_ports > BITS_PER_TYPE(mbus->phy_mask)) {
> +		dev_err(dev, "Invalid max_ports: %u\n", max_ports);
> +		mdiobus_free(mbus);
> +		return -EINVAL;
> +	}
> +	mbus->phy_mask =3D (u32)~GENMASK(max_ports - 1, 0);

[Severity: Low]
Does this actually validate max_ports against priv->ports as the commit
message states?

This check only bounds max_ports by BITS_PER_TYPE(mbus->phy_mask) (32),
while priv->ports[] is sized to YT921X_PORT_NUM (11).
yt92xx_register_switch() also sets ds->num_ports without checking
ARRAY_SIZE(priv->ports), and this init only runs with an mdio DT node.

A future switch series with max_ports between 12 and 32 would pass these
checks and index out of bounds in priv->ports[].  Should the commit
message drop the priv->ports claim, or should an ARRAY_SIZE(priv->ports)
check be added in yt92xx_register_switch()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215064004.2133=
749-1-kyle.switch@motor-comm.com?part=3D2
