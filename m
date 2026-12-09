Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775833;
	b=NJnEtS9PYIvSfD2vAt3Vtk89tMl1wLw3EdsRZJoQs7nd0tKfydnX4uQ1ckNZvl9oO2c5
	 HAROMuCohRrpVlCTQlCaDcCbLCAH1GNm4rDNlFIa9cw7+BI2DQMDc1sNq6YwtRRloNhz8
	 C8tcUN7G9NMedQWjSfQw+9i9RLmZlVzW9hfH2IsD9bJ44IorwuO0/jeJzXHWFmCJt23Q1
	 cQ3IeRKOHYhDe8HFyYzZOtms1G7YOAgoJnv578GlDT8nqinoWgM+Vc4YscFyVImEKvy5P
	 t3L9xybdzKbknr0W4RdnEgHVD/jT3q6llj6yt7HbX+RrdqzUZzzn0bwyyKDmJ064MPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1fEq4/1+w+kPp4lmlyZlVwEnLC/avgGRyV9YoCluyzs=;
	b=07BaF4fMp44doYI7ck/TM0xk8qrJ7qcZvWnzAD11fj+d3jVSb4YmWkB35m0cNBexaQox
	 yuZXNDbvGOzg5jjcmj1J4/+raju5p+KirNb4kQvWVh8vBXbcGb8UPFuzTQBU4g3cc8tJQ
	 nublKUkOMPIKRjt5B2v10KjX5QZ6IYGl2Fdgj/+IzMN/EZArvRGdlaRoSzXBTLkuj+pPu
	 utyucHaZTfIsP3fGT9xj/cRk21uPQNa/dbrn033rc7oN6wnAOYUH6u18BegePTsSBQHL7
	 Vj3ZjxPhVxj+IkCbpPB/qgD8ryens9iKZRXobpgbQPj01Mzv5E/7N/rkwElsILeDAVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeD06ZYt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791EB606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 00:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeD06ZYt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9D951F0092B;
	Wed,  9 Dec 2026 00:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796775833;
	bh=1fEq4/1+w+kPp4lmlyZlVwEnLC/avgGRyV9YoCluyzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eeD06ZYtqVMyQ7hA5P4C3OABtZcl+sWdIuVq6vejJ812Zj4fYtYv0M8N8Bp51RC/u
	 o19X77s3AuTiFTOhRjLhO1EpdxOkVF18/3fc2sUZknwhkSmiJ25Bv2NmJ4zPRDtjmn
	 PCbrNflEEMG/PRE+pwXIKdfeuENsS9WrDWu0mdO6rwhQnAkaeo66liuZOQ21R4BD6g
	 W2VlyAPCR+tBDocoKXa7WE/DvGqscEJHuB9SbllmrXF5mc4cWupAAKAGakz5BSKjlw
	 0C35cNcwiWCpm97cvqacHPSxxsKORhSFGU/hxrILapRSwmFY/43O8pSZmYwUUJsP/s
	 y03YpKMkzyODg==
Message-ID: <sashiko-outbox-257709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v3 2/4] e1000: use phylink for a CE4100 fixed
 link
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-e1000-phylink-v3-2-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
 <20261207-e1000-phylink-v3-2-c9976c2047b7@telaak.dev>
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
Date: Wed, 09 Dec 2026 00:23:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] e1000: data race on link_speed, link_duplex, and
  tx_timeout_factor under phylink
--

commit 882846a680a0576acdd3b4d4781138a363bf654c
Author: Joseph Telaak <joseph@telaak.dev>

e1000: use phylink for a CE4100 fixed link

This commit adds phylink support to e1000 for CE4100 MACs connected over a
fixed RGMII link, letting phylink manage link state, ethtool link and pause
settings, and MII ioctls while forcing the MAC to the resolved parameters.

> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/=
ethernet/intel/e1000/e1000_main.c
> index a52fff0259a17..fed2c0738a934 100644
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
> +	adapter->link_speed =3D 0;
> +	adapter->link_duplex =3D 0;
> +	ew32(TCTL, er32(TCTL) & ~E1000_TCTL_EN);
> +	mutex_unlock(&adapter->phylink_lock);
> +}
> +
> +static void e1000_mac_link_up(struct phylink_config *config,
> +			      struct phy_device *phy, unsigned int mode,
> +			      phy_interface_t interface, int speed, int duplex,
> +			      bool tx_pause, bool rx_pause)
> +{
> +	struct e1000_adapter *adapter =3D e1000_from_phylink(config);
> +	struct e1000_hw *hw =3D &adapter->hw;
> +
> +	mutex_lock(&adapter->phylink_lock);
> +	hw->forced_speed =3D speed;
> +	hw->forced_full_duplex =3D duplex =3D=3D DUPLEX_FULL;
> +	if (tx_pause && rx_pause)
> +		hw->fc =3D E1000_FC_FULL;
> +	else if (tx_pause)
> +		hw->fc =3D E1000_FC_TX_PAUSE;
> +	else if (rx_pause)
> +		hw->fc =3D E1000_FC_RX_PAUSE;
> +	else
> +		hw->fc =3D E1000_FC_NONE;
> +	hw->original_fc =3D hw->fc;
> +
> +	e1000_setup_forced_link(hw);
> +	e1000_set_fc_watermarks(hw);
> +
> +	adapter->link_speed =3D speed;
> +	adapter->link_duplex =3D duplex =3D=3D DUPLEX_FULL ? FULL_DUPLEX :
> +						       HALF_DUPLEX;
> +	adapter->tx_timeout_factor =3D speed =3D=3D SPEED_10 ? 16 : 1;
> +	WRITE_ONCE(adapter->phylink_up, true);
> +
> +	if (adapter->phylink_tx)
> +		ew32(TCTL, er32(TCTL) | E1000_TCTL_EN);
> +	mutex_unlock(&adapter->phylink_lock);
> +}

[Severity: Low]
Is there a data race on adapter->link_speed, adapter->link_duplex, and
adapter->tx_timeout_factor here?

e1000_mac_link_up() and e1000_mac_link_down() run from phylink_resolve()
under adapter->phylink_lock and annotate adapter->phylink_up with
WRITE_ONCE(), but assign link_speed, link_duplex, and tx_timeout_factor
with plain writes.  Previously e1000_watchdog() updated link_speed and
link_duplex itself before calling e1000_update_stats(), so it did not race
with itself.

Under phylink, e1000_open() triggers both E1000_ICS_LSC and phylink_start(),
allowing phylink_resolve() to run concurrently with e1000_watchdog():

CPU0 (kworker)                    CPU1 (kworker)
phylink_resolve()                 e1000_watchdog()
  e1000_mac_link_up()               e1000_update_stats()
    adapter->link_speed =3D speed       if (adapter->link_speed =3D=3D 0)
                                        <-- data race

e1000_update_stats() reads link_speed and link_duplex without phylink_lock
or READ_ONCE(), and NAPI softirq readers e1000_set_itr() and
e1000_clean_tx_irq() similarly read link_speed and tx_timeout_factor.  This
causes KCSAN data race warnings and permits inconsistent scalar reloads
across checks in e1000_update_stats().

Using WRITE_ONCE() when updating these fields and READ_ONCE() in the
lockless readers would avoid the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-e1000-phyl=
ink-v3-0-c9976c2047b7@telaak.dev?part=3D2
