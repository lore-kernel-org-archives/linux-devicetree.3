Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492170;
	b=E2UdeOpjUvdlwVq1/J1umswISCufK+wbUfwLJ8gZL3e51+eV8J0WXZSM/Xud+N7iRocQ
	 LNGa3GulAr7mrX3n2fbo5rEhPk1Zti6Ebr3XXe/fTH+UxlV76addAS8RQdzcY/NhdH8tZ
	 8nHDh8QAg2eBP2V/+oEtWgWY7MDFJ8H1EtK7xvNX3fz2oSDg8o865QaAT5zQlBml9CDmv
	 0tWvuWvnEULSLqYzt/F4l5mNXd1APHoUYRSKrbRjlGM8bNa2sBAP31kOSiwvTDfBLQ+FF
	 u4ANuVDwtXgzWnOEixZGbZPmnJ/kl2S4ssc4F4igPnhn62lBjadTVFfJkNTBmsCh6dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=061dWPIoB9Srzb1o41Txh3UMO4JPioXu/PVY0HF2pAA=;
	b=PbMohoktag0gRz3/ujpOKhwEXYDVcKpITbCiErC/p7yRH/CgHQBDOm7D1oPMO+dhOfzH
	 dEWNdheeOuqFlrilmMTxt/hknvso7JdelQiAQtN0Lpd8Jj9I6r0f1IEREomRE+pI0ZbYp
	 X5G8CtWvzk3tJI6Xnfo6IHxrjGsB1QwgTLD4c9m8ZSUSLe1EK0a/ZY6nZkPXZEgXZcEyW
	 nQUZ529FHJFEoeTmQ1Oo8YMJyajTsv1qUHt2V8ldmvgS+RMCo0W/jfqjGQX0LaKoXwDEc
	 YaCs6/Aoh3jcQtZcyj0Aqk0MAdQSTnRRocLsW1dBviKm083nINJn1TaFG3STO9+5iUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lG8kI6pP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150D4606A32D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lG8kI6pP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A89F1F00936;
	Thu, 17 Dec 2026 07:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492169;
	bh=061dWPIoB9Srzb1o41Txh3UMO4JPioXu/PVY0HF2pAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lG8kI6pPjnHi8ZD72gWVUe/y6ETo/5AN/KoK8SBiwPppadua1TyR6wDDYG4DdZJEo
	 CV/Vpz7JlnL+4G/uwXyecrSGyM7Xt/NeiiePkUWKeSPMA5J7Ca0LfpKMf2ZoL1T8JT
	 +YSpiEzHZKJUbcoC7gjt5AMbexedAyMBpyxXn9nlB3siyJqsZSt/wUK+UjXM2K72Kd
	 HY+Fxs/Gb/DaIhnwFY/m4Skf7PGVgiBY4q8ipp1+5q09PN28wwoyGlm17dugo03uel
	 B/TSOI9HvHfD/XveTiKbWXb1v5WcmAggPY50ZfviCxqnca8WsWXWEhH4Z3cASvLJLh
	 Bbhxl7TlvUkKQ==
Message-ID: <sashiko-outbox-274676@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v5 2/4] e1000: use phylink for a CE4100 fixed
 link
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-e1000-phylink-v5-2-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
 <20261216-e1000-phylink-v5-2-61d881e9e2c7@telaak.dev>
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
Date: Thu, 17 Dec 2026 07:22:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] e1000: of_phy_is_fixed_link() matches managed DT nodes in
  e1000_phylink_init()
- [Low] e1000: hardcoded 1000FD link in e1000_phylink_init() breaks
  pre-open WoL
--

commit eb08697b69ade4e59bfff7276094c72319cd453d
Author: Joseph Telaak <joseph@telaak.dev>

e1000: use phylink for a CE4100 fixed link

This commit adds phylink support for CE4100 adapters whose device tree
node describes a fixed link over RGMII, routing link management, ethtool
callbacks, and MII ioctls through phylink while keeping the existing PHY
path when no fixed link is present.

> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/=
ethernet/intel/e1000/e1000_main.c
> index a52fff0259a17..7519e56362023 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c

[ ... ]

> @@ -901,6 +943,130 @@ static int e1000_init_hw_struct(struct e1000_adapte=
r *adapter,

[ ... ]

> +static int e1000_phylink_init(struct e1000_adapter *adapter)
> +{
> +	struct device_node *np =3D adapter->pdev->dev.of_node;
> +	struct phylink_config *config =3D &adapter->phylink_config;
> +	struct e1000_hw *hw =3D &adapter->hw;
> +	phy_interface_t interface;
> +	struct phylink *phylink;
> +
> +	if (!np || !of_phy_is_fixed_link(np))
> +		return 0;

[Severity: Low]
Can of_phy_is_fixed_link() match a node that has no fixed-link?

of_phy_is_fixed_link() also returns true for any "managed" property other
than "auto".  With an RGMII phy-mode and managed =3D "in-band-status",
phylink_create() succeeds in MLO_AN_INBAND mode and disables e1000's PHY
path, while phylink_mac_pcs_get_state() forces the link down with no PCS.

[ ... ]

> +	phylink =3D phylink_create(config, of_fwnode_handle(np), interface,
> +				 &e1000_phylink_mac_ops);
> +	if (IS_ERR(phylink))
> +		return PTR_ERR(phylink);
> +
> +	adapter->phylink =3D phylink;
> +	hw->forced_speed =3D SPEED_1000;
> +	hw->forced_full_duplex =3D true;

[Severity: Low]
Does hardcoding 1000Mbps full duplex here break Wake-on-LAN before the
interface is first opened on a slower or half-duplex fixed link?

e1000_probe() immediately calls e1000_reset() -> e1000_setup_forced_link()
with these values, and e1000_mac_link_up() does not update them until
e1000_open().

If WoL is enabled from EEPROM or ethtool and the system suspends before
the first open, __e1000_shutdown() enables RX and wake filters with the
MAC still forced to 1000FD, so wake frames cannot be received on a 10Mbps,
100Mbps, or half-duplex link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-e1000-phyl=
ink-v5-0-61d881e9e2c7@telaak.dev?part=3D2
