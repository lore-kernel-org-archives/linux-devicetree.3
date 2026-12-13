Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197961;
	b=X6r9xjeDhkyWjfSC8m0dtbgFGgQEMy057iJv00EXr6dpB67jhd5QOr/gQzSTT2zrQK0i
	 JHHBDJ3DfSo3lqZ/ul3z69H4/b1aDy8nOlWtWoO5rzk6IvpJKqb49TXh7mecEgXln7f/M
	 NTstz4zN394rx+5Irp6wF8ZEkS1SIvZc9ODRYWskKnrgTvu50incG/veimAh7xfnBt5vd
	 fwRMIOueWNYHTf2oPDmeLv7XZS1iukrwSLUhkpq0YVl2vkAAnW5IzOCbRhFqXElWNM9LY
	 QGvQGynd+7JqS/6tsRXeeNMDlUknWnCIc70Q5+T7o2kE2eie56s/cAWa2v2Yefe2xEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cmD29UKFoML4K050dv0Q8Qc9SnapMFTfcKAWDbBLVHA=;
	b=WSHYFNPjfvhDhzTcv3FVdf1blQYi/78T0tJTj35qddKxELgAP3A8lnStuDCeYyNXRYVa
	 Js3Jfk5IM4tt6XOa/duIuUEdujXvTlRIj3pxmSfhy+D//Zo16pZROOrAjjOKQJjowwjfD
	 R0fl+IL/Mh25S0Cwb7zZ49Th6x2tEmkc/4ojw61r0PhZfd41DVTVPkGufHyddBwfhwP08
	 rMyvfolQrKZU2FBlziwzgfzpmkl+dEMiAiCeUbN5TM5VHQcpAJ/ROLhdCn4qm1ERSqnBR
	 ulJRUrYWaE9dwRN5noOaJjQhBESWAoHMOCdw8p0eb39f1tO9k+ABxUlKKExEauO+QWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExuuoUKY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77405606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExuuoUKY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28DB1F00936;
	Sun, 13 Dec 2026 21:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197961;
	bh=cmD29UKFoML4K050dv0Q8Qc9SnapMFTfcKAWDbBLVHA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ExuuoUKYBRYLiApF6qc/QHZnRvM0l1lfOsadaNctfjpX2f8eW0ldJMDpHPbbMzJ7g
	 T5aNgL1d9TI4SwwrnOaCVh2oFg1ojjbEyWDoFmZZFWcZayaqL3ezvStetAO6OGwvNM
	 xTm5KnK2bLbWjlw/Ay2ExI1Ys2biDSGU2cL5aDGNlPjSWW3rOgsOOClyUnTGzcFdE7
	 7WW7zJcT973sGeCoGEDa1wn4Wqbx+A2JGPXgCCLWyK0BDTdvMB7qbUPWy5RkFHAY1Y
	 ptLDRdWr4RYHoWICE5AG0mTlaQbWVf6+r5ksSJmiOhxd6fW9qdoul2AfiAMHhcm+z+
	 fMShaDZvVEj6A==
Message-ID: <sashiko-outbox-267295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v4 1/8] net: phy: add a driver for the
 MT7620 embedded PHYs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-mt7620-dsa-rfc-draft-20261208-v4-1-a2e0513944e9@gmail.com>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-1-a2e0513944e9@gmail.com>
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
Date: Sun, 13 Dec 2026 21:39:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: phy: mt7620_ephy_config_init() permanently latches
  shared init failure
--

commit e8185a961cbf02ae70fd4add87d3fd53fa7de3f7
Author: Gleb Pesin <dormancygrace@gmail.com>

net: phy: add a driver for the MT7620 embedded PHYs

This commit adds a PHY driver for the five integrated Fast Ethernet PHYs in
MediaTek MT7620 SoCs, programming shared analog tuning registers once per
package and per-port tuning values in config_init.

> diff --git a/drivers/net/phy/mediatek/mt7620-ephy.c b/drivers/net/phy/med=
iatek/mt7620-ephy.c
> new file mode 100644
> index 0000000000000..c7f6aea866402
> --- /dev/null
> +++ b/drivers/net/phy/mediatek/mt7620-ephy.c

[ ... ]

> +static int mt7620_ephy_config_init(struct phy_device *phydev)
> +{
> +	struct mt7620_ephy_shared *shared =3D phy_package_get_priv(phydev);
> +	int addr =3D phydev->mdio.addr;
> +	int ret;
> +
> +	if (addr >=3D ARRAY_SIZE(mt7620_ephy_local))
> +		return -EINVAL;
> +
> +	/* All ports must see the result of the one shared tuning sequence. */
> +	phy_package_lock(phydev);
> +	if (phy_package_init_once(phydev))
> +		shared->init_err =3D mt7620_ephy_init_shared(phydev);
> +	ret =3D shared->init_err;
> +	phy_package_unlock(phydev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can a transient MDIO error in mt7620_ephy_init_shared() permanently lock out
all five MT7620 PHYs?

phy_package_init_once() sets bit 0 of shared->flags irreversibly for the
lifetime of the package.  When config_init() fails, phy_attach_direct()
detaches the PHY without unbinding the driver, so the devm-managed package
state stays alive with shared->init_err latched.

Every subsequent mt7620_ephy_config_init() call on any of the five ports th=
en
skips mt7620_ephy_init_shared() and returns the stale error, leaving all fi=
ve
ports unusable until all PHY drivers are unbound and rebound.

Since phy_package_lock() is already held across the check and initializatio=
n,
tracking an init_done flag in struct mt7620_ephy_shared and setting it only
when mt7620_ephy_init_shared() returns 0 would still serialize all ports wh=
ile
allowing later attempts to retry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-dsa=
-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D1
