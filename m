Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927638;
	b=RSMS6zChDXm5rsBg8wpJUdlrI6jsWPMb75t4OeITjoUXmwh2s9ekZpkxfkGOc00Nk/EA
	 BJMn/yaZXemHeiJ9oBdjzRejBiHPD/4LGWUNNvOYekwZfhM49e5+0W+ebu60ObsmHdgLv
	 54JjZvj2sprYwh0NVupagRf0cUftwHYBQVSpjksb8TiAWCaR0KM+3t4vIVuAZ/D0GN0rD
	 ZSqUvXKJGDqwPx9arh0Gg9Je8TcXPshFtpkL9bCHbwsmA9q2OG8EhpfGfKgDctX8PLfj5
	 Q042mw7Vxu3UpFkbKIBsvS8lKw29lvGUn+hcx5FP0AgZD9LGa5o9XMuTG57yzl34c6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927638;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b6e6gYdk/zlBev+vfEU5jp2Dl2k3m/V2c7/ifpfkWDQ=;
	b=MQFCTuFtn3Bv+ZPW2U1a7Mez40n0Dyuy5OiTDwUSAmPTQt7LHxLuk9JTaKc7ox7aFxhF
	 PRv84Sa3G+LWI7WhhrTTsQYF3uWHL/d0vJnonbEWxolAYkZoA0UKx5Tu4QKdEGTflN27D
	 XJlhA+8lhe9HKWvYZhAYXiDPavynWn3qBReAMDx20a5mSJa5scwhoH0RBMRpeOkrwCiH0
	 Es3eHUFLvYJj6czCOLERUwm/VF1m7vUlMM/WC9KChZr2eGVG7JX39tx8zwIhRfZM2T5Ia
	 mwuqbpjnhe1GcQ5ypbqhjUQspEcRUWn8G8T6iP6tJx/UJRNJKMfJUBvmDRWl0EMapWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RNQ/slHq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB92606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RNQ/slHq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FBDF1F00936;
	Thu, 10 Dec 2026 18:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927637;
	bh=b6e6gYdk/zlBev+vfEU5jp2Dl2k3m/V2c7/ifpfkWDQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RNQ/slHqw1QsOnX0IPjEE3MACoJyusqoeEXE+Ph7ytneMNtqoCj0NCXLqv78TCy/w
	 eT3Y6tQqJp6Jhe+pvwWHj5j3WwMnjuS0/rOVBbGn306vkQ1zbsLwugWQ3UbgJi3chz
	 wSo0n00eELJ+2odDPQz+LQLY8Iuhgr9a0CKARjwNZH+sPClZWkbaN950F4YK0MrW1Y
	 Vaj3otvqYZPvdVLihn7x37MjpreTBQxfffpnDeczPxJ/QkKY97awmF7EpV11QisDdf
	 YcPdw9sEQHmepcv+7CikfxGw7jWGo0lKQes2x3NxyEEBBITLWEBUtTPko+zJIRqM+k
	 fr5AtX5poWy4g==
Message-ID: <sashiko-outbox-261855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 17/21] phy: cadence-torrent: track current DP link
 bit rate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-17-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-17-2ccdd4be45dd@bootlin.com>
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
Date: Thu, 10 Dec 2026 18:33:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: cadence-torrent: tp_phy_configure() drops DP bit_rate
  before clk init
--

commit 9c2bddde9c48d78a38a971c80959eeef969da782
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: track current DP link bit rate

This commit renames max_bit_rate to bit_rate in struct tp_link, records
the programmed DisplayPort link rate in tp_dp_configure_rate(), and uses
that stored rate in tp_configure_links() so suspend/resume restores the
configured rate rather than always using the maximum.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index f9ca0d1f6699d..6e36a19053dfa 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -1292,6 +1292,8 @@ static int tp_dp_configure_rate(struct tp_data *tp_=
data, struct tp_link *link,
> =20
>  	/* Reconfigure registers associated with link rate */
>  	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, dp->ssc);
> +
> +	link->bit_rate =3D dp->link_rate;
>  	return 0;
>  }

[Severity: Medium]
Can link->bit_rate remain stuck at max_bit_rate when the PHY was
pre-configured by the bootloader?

When cdns_torrent_phy_probe() detects an already-configured PHY, it skips
tp_ref_clks_init() and leaves tp_data->ref_clks_initialized false and
link->bit_rate at max_bit_rate.

If a consumer then calls phy_configure() with opts->dp.set_rate set to a
lower rate, tp_phy_configure() skips tp_dp_set_rate() and returns 0
without recording the rate:

drivers/phy/cadence/phy-cadence-torrent.c:tp_phy_configure() {
    ...
	if (opts->dp.set_rate && tp_data->ref_clks_initialized) {
		ret =3D tp_dp_set_rate(tp_data, link, &opts->dp);
    ...
}

On the first suspend/resume cycle, tp_resume_noirq() initializes the
reference clocks and calls tp_configure_links(), reprogramming the DP PLL
to the stale max_bit_rate.

With cdns-mhdp8546, HPD can bring the link up before a CRTC is enabled
and leave mhdp->link_up true across suspend/resume.  When the display is
later enabled, cdns_mhdp_atomic_enable() skips retraining and streams at
the lower rate while the PHY PLL runs at max_bit_rate, breaking output.

Recording link->bit_rate in tp_phy_configure() whenever opts->dp.set_rate
is set (after tp_dp_verify_config() succeeds) would avoid restoring the
wrong rate on resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D17
