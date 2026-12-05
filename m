Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796495384;
	b=mf/oTiTMdOfAE0iX6Jot3E237zQFcvQu3k94CWgfPMGqGojLTphDaazDvkJ6AzEmk2n0
	 K4m5txaGeg8V6ftQEuBC7gVtS5x2iWAlCtq6EKzUPqZqTreY6PXelr5f0Sw/o4FdAvDUs
	 9n5sNeKToHdnl5BBf1J6FoJjCfmliIxeA0U3hRK7ysnsy0Rq4OrXsoy9cD3J/4onsqux5
	 uZr6dGXDZI+N1IjSVpx0yPBsafjmcygRShly4kw+MHCF5ldAOjjJJQ4fY7yrZQrXjU6er
	 E46T7Ngt4FtJsnblVYTvxBQw32QvhIghrHxJO908gKEQr4NCCoJs15XoUi+l9mh3FxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7Lv/ax0QzJE0d7VIV5v7VymJOvXKic3mGZLMZX+5VcQ=;
	b=j0mrJh4sNN6SbmUbbbdq+lYrFN7NilTq8+MsGcoVZlQxS6RpcXOkwHpVUel43QBphnEY
	 jhtod3RUAQc6b/SXEvR+M/WJJns983G2nqQRmC0Er9DikT6jEZhmB7HF43OrP+L8RETpu
	 8qXD/ZzTWjbYeQP9Rpm7DFnOqEvV8KE7OnF9ssRODazWCwY92fT4OztJAV4OEVYpo6CCs
	 LmVh+ClvucqdWj9jiTRlq8cQAfyj0OjyBj8myrRFqUCh9w4gzN4SBUDYlJ6jTp72FBNZx
	 hmelHKfc+BymDkxhFeXggcEz/+/RprlXX1b6ho3HIqiroNWDdLIYiZs1kpk3bqIe4tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASSK4QNs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFF8606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 18:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASSK4QNs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F3A31F00A10;
	Sat,  5 Dec 2026 18:29:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796495384;
	bh=7Lv/ax0QzJE0d7VIV5v7VymJOvXKic3mGZLMZX+5VcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ASSK4QNs/Xx0QgjZBtysUhdYxeWqP3xy7bMOfN72FF7UEjDm3fdVOgefIixc+lkis
	 Y622ZLjyrfcXzy4Prl/H+J3G25PZvkh9fBtdm366IYjPAlK8zB+6yYeIQe/zja8l0n
	 VHqY5rHMKTvJ3TqCkzoLcsCOjJJ4sbJ/Mtzot9k+wFrWt1012WKm7FrBZSwQRr1hNu
	 DwKPA3WjeIW3NrPC7DlFrcv04VatbHR3lpyeDVJauxf3+eSk3FI/BGeNCs0zWL/DWA
	 eUW9vsXm/pvyml9InCBiz4iNZPAO1aX0+FISsVHjyKN5XK0brTtezZrZ7j/k/sjyvM
	 Ys6EcNV1g06HA==
Message-ID: <sashiko-outbox-251797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH net-next 6/6] net: phy: realtek: add support for
 RTL9607C internal PHYs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rustam Adilov" <adilov@disroot.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204182553.33952-7-adilov@disroot.org>
References: <20261204182553.33952-1-adilov@disroot.org>
 <20261204182553.33952-7-adilov@disroot.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 18:29:43 +0000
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
- [Medium] net: phy: realtek: duplicate netlink reports in
  rtl9607c_cable_test_report()
- [Low] net: phy: realtek: duplicate rtl8224 cable-test logic for
  rtl9607c
--

commit ee6721a09d284e396e48beee672a28d147c9b434
Author: Rustam Adilov <adilov@disroot.org>

net: phy: realtek: add support for RTL9607C internal PHYs

This commit adds phy_driver entries and cable-test reporting support for
the RTL9607C-VA and RTL9607C-VB internal Gigabit Ethernet PHYs.

> diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/rea=
ltek/realtek_main.c
> index 80efaaddc9869..5b01fb1af3fd4 100644
> --- a/drivers/net/phy/realtek/realtek_main.c
> +++ b/drivers/net/phy/realtek/realtek_main.c

[ ... ]

> @@ -3175,6 +3179,109 @@ static int rtl8365mb_read_status(struct phy_devic=
e *phydev)

[ ... ]

> +static int rtl9607c_cable_test_report_pair(struct phy_device *phydev, un=
signed int pair)
> +{
> +	int fault_rslt;
> +	int ret;
> +
> +	ret =3D rtl8224_sram_read(phydev, RTL9607C_SRAM_RTCT_FAULT(pair));
> +	if (ret < 0)
> +		return ret;
> +
> +	fault_rslt =3D rtl9607c_cable_test_result_trans(ret);
> +	if (fault_rslt < 0)
> +		return fault_rslt;
> +
> +	ret =3D ethnl_cable_test_result(phydev, pair, fault_rslt);
> +	if (ret < 0)
> +		return ret;
> +
> +	switch (fault_rslt) {
> +	case ETHTOOL_A_CABLE_RESULT_CODE_OPEN:
> +	case ETHTOOL_A_CABLE_RESULT_CODE_SAME_SHORT:
> +	case ETHTOOL_A_CABLE_RESULT_CODE_IMPEDANCE_MISMATCH:
> +		ret =3D rtl9607c_pair_len_get(phydev, pair);
> +		if (ret < 0)
> +			return ret;
> +
> +		return ethnl_cable_test_fault_length(phydev, pair, ret);
> +	default:
> +		return  0;
> +	}
> +}
> +
> +static int rtl9607c_cable_test_report(struct phy_device *phydev, bool *f=
inished)
> +{
> +	unsigned int pair;
> +	int ret;
> +
> +	for (pair =3D ETHTOOL_A_CABLE_PAIR_A; pair <=3D ETHTOOL_A_CABLE_PAIR_D;=
 pair++) {
> +		ret =3D rtl9607c_cable_test_report_pair(phydev, pair);
> +		if (ret =3D=3D -EBUSY) {
> +			*finished =3D false;
> +			return 0;
> +		}
> +
> +		if (ret < 0)
> +			return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can this emit duplicate netlink attributes into phydev->skb when a later
pair returns -EBUSY?

If pair A has RTL8224_SRAM_RTCT_FAULT_DONE set while a later pair does
not, rtl9607c_cable_test_report_pair() appends pair A to phydev->skb
before the loop returns 0 with *finished =3D false.  _phy_state_machine()
retains phydev->skb across polls, so the next poll appends pair A again.

Userspace then receives duplicate pair results, or phydev->skb fills up
and fails with -EMSGSIZE, aborting the cable test.  Verifying
RTL8224_SRAM_RTCT_FAULT_DONE on all four pairs before emitting any
netlink attributes would avoid partial reports.

> +
> +static int rtl9607c_cable_test_get_status(struct phy_device *phydev, boo=
l *finished)
> +{
> +	int ret;
> +
> +	*finished =3D false;
> +
> +	ret =3D phy_read_mmd(phydev, MDIO_MMD_VEND2,
> +			   RTL822X_VND2_C22_REG(RTL8224_MII_RTCT));
> +	if (ret < 0)
> +		return ret;
> +
> +	if (!(ret & RTL8224_MII_RTCT_DONE))
> +		return 0;
> +
> +	*finished =3D true;
> +
> +	return rtl9607c_cable_test_report(phydev, finished);
> +}

[Severity: Low]
Can the cable-test polling and reporting path be shared with the existing
rtl8224_cable_test_*() helpers instead of duplicating it?

rtl9607c_cable_test_get_status(), rtl9607c_cable_test_report(),
rtl9607c_cable_test_report_pair(), and rtl9607c_cable_test_result_trans()
copy the rtl8224 counterparts almost verbatim, differing only in the SRAM
register addresses, one fault bit, length scaling, and -EBUSY handling.

A small per-PHY descriptor or callback helper would avoid duplicating
this logic and keep fixes in sync between RTL8224 and RTL9607C.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204182553.3395=
2-1-adilov@disroot.org?part=3D6
