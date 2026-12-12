Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037689;
	b=VcMywIQ9Y13vax3Y+gcFCimyYervYB4Y36YAW+ydktI1NCN30joBk9tiMgbHfvtlidIA
	 50MJ/RgqlCxWETuwba1UkgksjXyehFOzhbYjiSRx0a958+sn8H49Lm36eV8snV1O/pol8
	 1uK5Gmh1vyeooJBBC/Q1a2l3gdYF8ez4/iAkFUhILazXMyaXGw6V92zQSKsh65zBv85mI
	 lSeymN51OyJBSgJxpYMBzJHxAUPzjCFOfdULRnYnf+vhyPl3XSoV89WObHT1eqxiK97R2
	 vcoOXVbeQiqYfICZG9P/YlspumHd3MeLFjdEfnkDYVEJJ7Osi4JHNFG39nj9FcOReNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fzWkFo98axkv6eowJkYc98z/WcNQG0Ge0iviqKkYDKY=;
	b=VFV1JvDYSubgBGcFdfY1FOZ6hM4HNRQEqicZCTgxJDp3dztH0LJLV3AF2oneyNCYcBYl
	 rleSSRMMD/aS1k/sq4lpA1wiU5dyxEtOOuP4na5X1Fk0gjuL6oeYBT8/5IpJuV8x69AxX
	 /QymkxGHbzV1tw5qXrwub5+qnxyr8m4WstoU4fG3sNfuqg5UvB6hBk5MbVbta3eNjdFkT
	 9hj1MHpdw168ERUhTa7BsyLZGHoG2vczDUOQ4wc3u6jS/p105D3V4zzpdQczrlNVYwsZQ
	 22CTgFsCvWPsQqqOUnmT8XMWBQ/23SCvnLucD6VT7mVyVsgc9HDBAOVh5gwBgLH7pSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=je9Bq5oS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DEC606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 01:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=je9Bq5oS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0CC51F00936;
	Sat, 12 Dec 2026 01:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797037688;
	bh=fzWkFo98axkv6eowJkYc98z/WcNQG0Ge0iviqKkYDKY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=je9Bq5oS+qBpDS15IS+h2gThgIgc+Ano6XrPlqP91C4Cgh6xnRS5g8QGIAxiMKhVD
	 97MdttFkFHRppEmDmUpSTfhYHldKgBwLZQjxYA8+2KxQqC1YTk1JjXPZW9pHN66FYX
	 dKCuva4bYqjgmue/1/p6wHzcTA173lMh+iXxSTegJ7++1dDBae8xCDkCRKH5SlWwb5
	 3V25irnh28CrVeZwUEJrCdUOjYAcxRF5Xtky2DKIumhIhTdzkWpihgbri/YvBz7100
	 wj1LAzZ2WGzl8/O+VaC0Vc+tnb2n5x8Zc0Lxz+ktUhSrbE+3V2D7c8//cjr/79FNvZ
	 conE48DCYC/WQ==
Message-ID: <sashiko-outbox-264852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v4 2/4] e1000: use phylink for a CE4100 fixed
 link
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-e1000-phylink-v4-2-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
 <20261210-e1000-phylink-v4-2-849aa0a0bf52@telaak.dev>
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
Date: Sat, 12 Dec 2026 01:08:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] e1000: unmarked NAPI reads of link_speed and tx_timeout_factor
  under phylink
--

commit 2d8ab3639c27f659816719cec110666f1bb3aa00
Author: Joseph Telaak <joseph@telaak.dev>

e1000: use phylink for a CE4100 fixed link

This commit adds phylink support for CE4100 devices with a fixed-link OF
node, routing link state, ethtool link and pause settings, and MII ioctls
through phylink instead of e1000's own PHY code.

> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/=
ethernet/intel/e1000/e1000_main.c
> index a52fff0259a17..9151f60e9f8d7 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c

[ ... ]

> @@ -901,6 +943,130 @@ static int e1000_init_hw_struct(struct e1000_adapte=
r *adapter,

[ ... ]

> +static void e1000_mac_link_down(struct phylink_config *config,
> +				unsigned int mode, phy_interface_t interface)
> +{
> +	struct e1000_adapter *adapter =3D e1000_from_phylink(config);
> +	struct e1000_hw *hw =3D &adapter->hw;
> +
> +	mutex_lock(&adapter->phylink_lock);
> +	WRITE_ONCE(adapter->phylink_up, false);
> +	WRITE_ONCE(adapter->link_speed, 0);
> +	WRITE_ONCE(adapter->link_duplex, 0);
> +	ew32(TCTL, er32(TCTL) & ~E1000_TCTL_EN);
> +	mutex_unlock(&adapter->phylink_lock);
> +}
> +
> +static void e1000_mac_link_up(struct phylink_config *config,
> +			      struct phy_device *phy, unsigned int mode,
> +			      phy_interface_t interface, int speed, int duplex,
> +			      bool tx_pause, bool rx_pause)
> +{

[ ... ]

> +	WRITE_ONCE(adapter->link_speed, speed);
> +	WRITE_ONCE(adapter->link_duplex,
> +		   duplex =3D=3D DUPLEX_FULL ? FULL_DUPLEX : HALF_DUPLEX);
> +	WRITE_ONCE(adapter->tx_timeout_factor, speed =3D=3D SPEED_10 ? 16 : 1);
> +	WRITE_ONCE(adapter->phylink_up, true);
> +
> +	if (adapter->phylink_tx)
> +		ew32(TCTL, er32(TCTL) | E1000_TCTL_EN);
> +	mutex_unlock(&adapter->phylink_lock);
> +}

[Severity: Low]
Should e1000_set_itr() and e1000_clean_tx_irq() use READ_ONCE() for
adapter->link_speed and adapter->tx_timeout_factor?

e1000_open() enables NAPI and interrupts before calling phylink_start(),
and e1000_close() calls phylink_stop() before e1000_down() disables NAPI,
so e1000_clean() can run concurrently with e1000_mac_link_up() and
e1000_mac_link_down().

While e1000_update_stats() was updated to use READ_ONCE(), e1000_set_itr()
still reads adapter->link_speed directly and e1000_clean_tx_irq() still
reads adapter->tx_timeout_factor directly without adapter->phylink_lock.

This causes a KCSAN data race against the WRITE_ONCE() stores here and
leaves WRITE_ONCE(adapter->tx_timeout_factor, ...) with no paired
READ_ONCE() reader.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-e1000-phyl=
ink-v4-0-849aa0a0bf52@telaak.dev?part=3D2
