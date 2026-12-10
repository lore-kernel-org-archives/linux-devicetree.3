Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875790;
	b=I3jmVvCnQZSew0Q2rkAHSf+KjwyvfXwjjmb9pXHownzIVp/4CDOJeRmQAUhgUo0DnQmd
	 ArL51f13YV3XFRXPfNT8aKamAyz0AN0tozfX2FKzTDgDLdlRqDlviimrMqiPdDD6urWJ4
	 xgbRGH092tlsdiVS181h3KvzL3Z4uXcWyDNYJlAATN3RnTaJOoEfBHH4+1jbPioMWynFw
	 5Cu8hXAp4cKanQJn6aiF3OEW4DRIPuD7WVetLbInjwfsiksfRSNvgHOGGofQk5KqK9siu
	 rlrwep+xEqQhrp+g7EUaGu1yf1iYD5+FOfuKdFBOTYotSfmmDNrFf8ijUZeDWMRJMYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jB77In2gMgvv9REl4Nsc0hoWLd9gyld34WY4xxXUkKw=;
	b=RYl1zpHUYSUJRyCpSyxPqWbvuVd7i55DhT6iNy4oNQOJTYtf1AExeYpi4nbaaqAzyIwf
	 0B7MdZUOiPYAEdwV1RXKomljlG2N8c0CsW4rKGzyAFD6BkjqdaAKycuxER3V5uj0lOlg6
	 wD7uX+omjnDAxmhQRQ2poAScZJbWEfjRxinjWxjiZxa9d4r9nE/4K5TK9UZRkl3FHf6sJ
	 e8dukESkWmCABtyPSSZgOnxNBSebJaYtN5hVyEyzJy4qL0sGQt9s1ZLPYiZy6smwUrhA+
	 +wU1mvBZed40ULYOz2a5uhFZ4/qz+TlKhcOQnQfeAltY8LhQZsUn2zWo7PasUF4O8UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Awa/Vcm8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA5C606A335
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Awa/Vcm8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B6EA1F00A10;
	Thu, 10 Dec 2026 04:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875789;
	bh=jB77In2gMgvv9REl4Nsc0hoWLd9gyld34WY4xxXUkKw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Awa/Vcm8+o5ZkVyNilEKhYW9bq0Gbg26eS/9U9VxdBpjYFnOr0MEDK6ek4z7T9p8t
	 pF2Rg3u2wxLFq5jwVxApdHuSn6fRvp8XdnOEQBszK9vFCUcl0NOEg8FNtYRIoOuuCW
	 qAFbF8EKM2Kza4448a+nBrVg5iAc/GyA6nW5aCNokuQkqjhuDcPNORt/OJlDhz9da0
	 mAaNiRhqR1zQreuISKXFaiYcI5nZzv7RdzbX9GFujJLdqu0DF5QpPgGAOW0HS98PHD
	 wm+6TsSTjUwW7wpGghcGUgX09H+NUK+xvykTmJ9vt7qUXvTJDrPh/VGp4RdL9inne7
	 Cq214ahAPwxdw==
Message-ID: <sashiko-outbox-260132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 02/23] net: phy: as21xxx: Reject unsupported
 autoneg advertisements
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-as21xxx-gen2-v1-2-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-2-f38c790f65bb@collabora.com>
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
Date: Thu, 10 Dec 2026 04:09:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net: phy: as21xxx: as21xxx_validate_aneg() breaks phylink
  autoneg
--

commit c8e2d5780a458a0707b91189b98ed685f6d1c7e2
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

net: phy: as21xxx: Reject unsupported autoneg advertisements

This commit adds as21xxx_validate_aneg() and wires it up as .validate_aneg
for the AS21xxx PHY drivers to reject autoneg advertisements that omit
slower supported speeds or contain no BASE-T speed.

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> index 413d8a4971edd..8f8fe3c63b354 100644
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c
> @@ -978,6 +978,38 @@ static int aeon_top_speed_idx(const unsigned long *a=
dvertising)
>  	return -1;
>  }
> =20
> +static int as21xxx_validate_aneg(struct phy_device *phydev,
> +				 const unsigned long *advertising)
> +{
> +	__ETHTOOL_DECLARE_LINK_MODE_MASK(required) =3D {};
> +	int i =3D aeon_top_speed_idx(advertising);
> +
> +	if (i < 0)
> +		return -EINVAL;
> +
> +	/* The firmware can only be told the highest speed to advertise, every
> +	 * slower one the PHY supports is implicitly advertised along with it.
> +	 */
> +	for (; i < ARRAY_SIZE(aeon_top_speeds); i++) {
> +		linkmode_set_bit(aeon_top_speeds[i].full, required);
> +		if (aeon_top_speeds[i].half >=3D 0)
> +			linkmode_set_bit(aeon_top_speeds[i].half, required);
> +	}
> +
> +	/* Slower speeds dropped from phydev->supported by the host, e.g. by
> +	 * phylink due to interface limitations, are still advertised on the
> +	 * wire, which cannot be prevented here.
> +	 */
> +	linkmode_and(required, required, phydev->supported);
> +
> +	/* Modes faster than the top one are not advertised by definition, and
> +	 * advertising is restricted to phydev->supported, so this subset check
> +	 * is an exact match on the BASE-T modes while still allowing the
> +	 * non-speed bits (Pause, Autoneg, TP).
> +	 */
> +	return linkmode_subset(required, advertising) ? 0 : -EINVAL;
> +}

[Severity: High]
Does this reject every autoneg configuration on a phylink-attached
interface where phylink drops a slower PHY-supported speed?

phylink_bringup_phy() stores the host-restricted mask in pl->supported
while leaving phy->supported untouched.  phylink_ethtool_ksettings_set()
then masks advertising with pl->supported before calling
phy_ethtool_ksettings_set() -> as21xxx_validate_aneg().

Any slower mode dropped by phylink (such as 100baseT/Full on a 2500BASE-X
interface without rate matching) is absent from advertising but still set
in phydev->supported and required, so ethtool -s eth0 autoneg on and other
autoneg updates fail with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-as21xxx-ge=
n2-v1-0-f38c790f65bb@collabora.com?part=3D2
