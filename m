Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827084;
	b=DkxqSaC3J4ZzwetqIVhKxxYITvLLYa7wcnE6ldPy5NCTKkFFChqoiiwgqU80AbnK/Gly
	 WHNlOYdbTK1LpXtljQx3Mhl6NveVqnsKHdM+BA2yMgerbuUFaCq55w9bsLap1Vh7uFajb
	 GWMcfUyt9YQ/NnvarnxeKq7MGmmrqoG0psV/RA9CvPdihmaCrzEK6m5SjojCSibYUR/0o
	 S+469HX5X9ucJamcUvvjkWkCa6kAmRG68rfcsrLRMfDK79/oZ0eZTK1YDHB1h/LGP/uPi
	 72sqf8bTGh9z80LzeX6FcUGyRyjX1vTaHN05NJSOVQV33mSSm0Z2UQIcSmMJdhLEQZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s8rqwIGj4R069ZFVUzBxYgwfJfR2+RaGAesJ30zqI80=;
	b=mRj68RI4mFaZ3qAH+pjW4v4va9bvHWiyz494oq6wRVy/XLS89EUNJlu75gm6vBGnz+yJ
	 ZfCDZ/gF8K4ejrRYOJ4ZfmKU/82vm1eLALok5GsE0LQQPi9xQAZp4fFxHCd5bx7I450MV
	 o2Lp8v/0Jd/fNiq1KOjDeffbSbWWiqUqlRAZdEaIKFGLz93jO3y20GEfyuXa19/CpTCJT
	 UHr0iBrofwDF2pytT0fnm76Xxp3h9NuRAQjwQHRo2qtChkZPknZFYpt4LSw3iQcB54MaD
	 bIxvGH6KbCKxM830/2vjwDBci9xrSh7atNTqO22kcn3X4KcVs/ewLKMfpNJeFrZMjPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4aQC7SR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8616606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4aQC7SR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A06C1F0092B;
	Wed,  9 Dec 2026 14:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827084;
	bh=s8rqwIGj4R069ZFVUzBxYgwfJfR2+RaGAesJ30zqI80=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W4aQC7SRyTLhR//XcPx+Sn2xnQwYVjQ1M3rxhB8jYSctMRaJxlZmgsevIl/NF2i8W
	 tyV35nBUPcq5RrFps7rv45vg+brkKCz0rhDaibiclVOeRbkqL+Pt1kjn6eWUXQHyVM
	 /XlZhtirjb5lE7CdGWhP3dgZd2+RzRsVYlW6293J/N7ZYSRJDCtPVPYB/Rf9layg5T
	 CJ2JfDJCNjfA/YePpQWMJTj076Rp1eIYaRx6blG1E+5yGf+NdxUOL/CkK5Wr5rs2sS
	 3svXcQqwNMYzRLmHhYo7ukX2TbUpTiXNu9xg0UPBSdssXCXSMUUG8Px1CqoTIUehjJ
	 AupvvUQiQ6fMg==
Message-ID: <sashiko-outbox-258941@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 12/15] net: phylink: add .pcs_link_down PCS
 OP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208134922.236684-13-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
 <20261208134922.236684-13-ansuelsmth@gmail.com>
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
Date: Wed, 09 Dec 2026 14:38:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: phylink: phylink_del_pcs() skips pcs_link_down() during
  MAC-WoL suspend
--

commit 1cc72093475486324995de7cf41949ec59181eca
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: add .pcs_link_down PCS OP

This commit adds an optional .pcs_link_down() callback to struct
phylink_pcs_ops and calls it from phylink_link_down() after
mac_link_down().

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index f64788d189ce0..636514df3a0fd 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -2025,6 +2031,9 @@ static void phylink_link_down(struct phylink *pl)
> =20
>  	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
>  				   pl->cur_interface);
> +
> +	phylink_pcs_link_down(pl->pcs);
> +
>  	phylink_info(pl, "Link is Down\n");
>  }

[Severity: Medium]
Can phylink_del_pcs() skip pcs_link_down() when the active PCS is removed
during a MAC Wake-on-Lan suspend?

With MAC WoL enabled, phylink_suspend() leaves the link up, records
pl->suspend_link_up =3D true, and clears pl->old_link_state =3D false,
deferring phylink_link_down() to phylink_resume().  If the PCS provider
is removed before resume, phylink_del_pcs() only checks old_link_state:

drivers/net/phy/phylink.c:phylink_del_pcs() {
	...
	if (pl->pcs =3D=3D pcs) {
		if (pl->old_link_state) {
			phylink_link_down(pl);
			pl->old_link_state =3D false;
		}
		...
		if (pl->pcs_state !=3D PCS_STATE_DOWN)
			phylink_pcs_disable(pl->pcs);
		...
		WRITE_ONCE(pl->pcs, NULL);
	}
}

Because pl->old_link_state is false, phylink_del_pcs() disables and
detaches the PCS without calling phylink_link_down().  When
phylink_resume() later runs phylink_link_down(), pl->pcs is already NULL,
so pcs_link_down() (and pcs_disable_eee() when EEE is active) never runs
on the removed PCS, leaving its datapath or EEE state unbalanced.

Should phylink_del_pcs() also call phylink_link_down() and clear
pl->suspend_link_up when pl->suspend_link_up is set?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134922.2366=
84-1-ansuelsmth@gmail.com?part=3D12
