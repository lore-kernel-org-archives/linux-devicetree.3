Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115758;
	b=WQdsVfVoh4qf3aG/S6/HK29HuD4k0Gk2NfTJps/UG4uI7xEcud4aIDcQQD2Zg/1b7exX
	 EmkmZ8Nvy2EthVqxUiPvh871NcszfBcseML8qh2p9XLXDm0/MeSIY9Q2+WRCMKceER/fs
	 D85R5E6zwH++v9ykdV0VIXyQq7Ja/KKG3Rawi7d1ppOleI0hVaOR1t0Eo3nryeQd6R8tV
	 3Kn+9LqXcJJHFurJfOsE7Bf83UlisVZs1ImCqiGAuDWc6LLak3u5J/eKpJyFxhumhqy2X
	 BKg1ywQnYg9YTNxPBmn4vSOqBkXi32jvqT5POcjruSLoNZicLC4RthFI3jH307DbzwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K3qX8zEeTujf/Yp5dr7hpWDDhMbFfI3LtcEtocAuaVs=;
	b=3frjXV1SbIOz7SmSeMhCnInFxEXFBhR0B8LdDJuANCpmj2wsATZQyJ5it41tN1rRB6Ih
	 yHj3nxGSVSS+ZW/BV8pylZ/OpDT0DNLpfAWNiyGYWlkbFkHGnqWcAUKUefDiclUmf+ffD
	 kD48Yk0DiVlTwU4007Z50Buf/GBxbSkT8emUqM1BmDEK5ECOIkIj3r8x9eapei0yb4m40
	 KB8CU3oOAetbeDks2D0+LudzCdYJtej56E5H5XUNHJVYYPXBsg9Kp7K8R4vVGw4FjPv8r
	 gWEq3OFkSM1nDXnH5EHW+NDdD43Lsp3Uepque60zJ3vb1GdoiCylupWYZghi3EH+crA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqvaizga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86376606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqvaizga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE9F11F01571;
	Sat, 12 Dec 2026 22:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115758;
	bh=K3qX8zEeTujf/Yp5dr7hpWDDhMbFfI3LtcEtocAuaVs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bqvaizgaDjwq359ZAxM2LVmVfne07UUZrswFJ04soGfxpHtJJarqPYPmMh2BW5WzQ
	 EI7C5mJn5mixIpyWMAk2ew4LoW5MAv1EPPUkmSofCq4uKAKaCtK5Q/963kegQR+jED
	 BsZawUKFMZz4GNg7lYsVoLCyCuybkrShZQO1PZD+dBOqrvS6QZiHg9YeeMCN3dzclL
	 6xoSTS0rK5a+DCPmOnxSr0fgpXm376ZlPdPoNE4wjF+nchBcmHvl3Hek8afvvL0xgL
	 1dqXDz17N0ANj0+luOmsDS/KgP5hyJZdtkRq3Ue2yw36eMXPhIyKkU9D+yasxv2Nna
	 nVVJK9XXAxrmg==
Message-ID: <sashiko-outbox-266105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v18 12/13] dpll: sit9531x: add support to get
 phase offset on the connected input
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211224841.8862-13-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-13-arouhi@sitime.com>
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
Date: Sat, 12 Dec 2026 22:49:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dpll: sit9531x: missing break in
  sit9531x_dpll_input_pin_phase_offset_get()
--

commit 83c0dcd400418304feee8fa675b6c4ded6aa29b2
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: add support to get phase offset on the connected input

This commit adds phase offset reporting for connected input pins on
SiT9531x devices by reading the on-chip TDC through the PLL debug window
and restoring the modified debug taps afterward.

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index 6535634b3063d..8561bb48a5785 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c
> @@ -524,6 +524,112 @@ sit9531x_dpll_input_pin_prio_set(const struct dpll_=
pin *pin, void *pin_priv,
>  	return 0;
>  }
> =20
> +/*
> + * Report the loop's residual phase error, sampled with the loop closed.=
 The TDC
> + * compares against a signal the PLL drives, so a PLL driving no output =
returns
> + * -ENODATA.
> + */
> +static int
> +sit9531x_dpll_input_pin_phase_offset_get(const struct dpll_pin *pin,
> +					 void *pin_priv,
> +					 const struct dpll_device *dpll,
> +					 void *dpll_priv, s64 *phase_offset,
> +					 struct netlink_ext_ack *extack)

[ ... ]

> +	for (i =3D 0; i < sitdev->info->num_outputs; i++) {
> +		if (!sitdev->out[i].routed ||
> +		    sitdev->out[i].pll_idx !=3D sitdpll->id)
> +			continue;
> +		if (sitdev->out[i].state_stale) {
> +			rc =3D sit9531x_output_state_refresh(sitdev, i);
> +			if (rc)
> +				goto out;
> +		}
> +		if (sitdev->out[i].enabled)
> +			drives =3D true;
> +	}
> +	rc =3D -ENODATA;
> +	if (!drives)
> +		goto out;

[Severity: Low]
Can this loop break as soon as drives is set to true?

Without a break, a PLL with multiple routed outputs keeps scanning after
finding an enabled one.  If a later output has state_stale set, this runs
redundant sit9531x_output_state_refresh() I2C reads under dpll_lock and
multiop_lock, and a refresh error aborts the sample with -ENODATA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224841.8862=
-1-arouhi@sitime.com?part=3D12
