Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042840;
	b=kHzWhvUpmGboUaO4MmVB11BPDSGcuWMKP/UVveoKdejQFpWQiE5tNO2PP/HTeIeJNZ43
	 plMcdC7Q86xZPeN2I+ElkFTzDQe/sp1rvX+HqZBTdyQnyIPByka7L98z/SzseC0Himh/p
	 gRm9bxJoR8P2B0FH5R6WObK93PjArx5povGMI1od+e000yUic0Aa70U6GDLv3Fb17z8Hr
	 nFbWf13niFqTHJQ/7tzjNg1pYxdAURCB5DihOASI73e1SBDj5O2SjrL4I9DGmbdo2OhpM
	 l7atKD12MWADcYhtgLo8OLKcBI25Qv0c5IbYkJdgLHF3XzBv9t4shpZXVfX0yv6VWsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RA+8a57rJ13mcrDy0mHfGV/kKYRXthntBBJ47RHqE1g=;
	b=mWPgD98zIHyBxRP3UwMijkE+2tl2f4Pg41haSFuC68/Me9NVJd4acX6IWl8tqJ0AN1ro
	 Vm8ABlIds4OAZ59f56xlhGiAlwOU2/24gcAaHT4bxHOK7t/hhYvhBZJUH3CN9UwTIYX0b
	 iHNuTJhsS7fu9yLXcJdJkadrgWlhjtK1sgUbKth+fVQyHzoCdD3qY91n8aK52uwfVC5ev
	 ioW1CS13OsgkFDpQ8dhQInv9E6a1Bn5VOMwHxt3nIfKEG+R91utT7VBBrwEe7jRdc1DiD
	 lA/r0QJj63of7AcFakq6oekmoV5qQUE0LMmQ6LG+aUHOc0D/hTsDXZxLW1z0q/Ng1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coLU4Lt5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F8D606A68A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coLU4Lt5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E53891F000DC;
	Wed, 23 Dec 2026 16:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042840;
	bh=RA+8a57rJ13mcrDy0mHfGV/kKYRXthntBBJ47RHqE1g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=coLU4Lt5fL3TSB2+EJPkvaoUZ9A14M9zj1XdkDI8vkqDC96Az7W2PviWZ6bGUqsmf
	 TGbNHzvxCZhQKgW6Xow+I7h1wSnv1daQ72B93tp0bA2ogpVMd15VlLb/sPv7nHtQQX
	 snwJCSpSrcdmDzRDJ/2GQwXiqON4i2X6vW98/wIcqJR1rXfn6AvXoW7P3dDJ8MGfUK
	 SwbPvDSgwOx2s0u5+z7ydeiPtjw3dupbwhr+ZAm7bgMQyCNWxyMQYUTaWqtsGceM3Y
	 d0ScSgdIBkFHki1PzJcZQhhG9ki/JooAEUc/UGSssx511o/yPpNlIu/HLot11BcRmR
	 ibt2VJD9c9PmA==
Message-ID: <sashiko-outbox-286375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v27 05/15] net: phylink: make phylink_validate
 state locked
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-phylink-generic-pcs-v27-5-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-5-b8ad23a7bcc1@gmail.com>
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
Date: Wed, 23 Dec 2026 16:20:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: phylink: unresolved merge conflict markers in
  phylink_major_config()
- [High] net: phylink: UAF from clearing pl->pcs instead of pcs in
  phylink_detach_pcss()
--

commit 3f6cabeb4dc3615f6ce367fbb54be626b84ebfaf
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: make phylink_validate state locked

This commit adds state_mutex locking around phylink validation, PCS
in-band capability queries, and initial major configuration, and introduces
an unlocked __phy_get_rate_matching() helper for callers holding the PHY
mutex.

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index a2c0a1d177dc4..7aa980a05b0a2 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -1552,7 +1674,9 @@ static void phylink_mac_initial_config(struct phyli=
nk *pl, bool force_restart)
>  	phylink_apply_manual_flow(pl, &link_state);
>  	if (phy)
>  		mutex_lock(&phy->lock);
> +	mutex_lock(&pl->state_mutex);
>  	phylink_major_config(pl, force_restart, &link_state);
> +	mutex_unlock(&pl->state_mutex);
>  	if (phy)
>  		mutex_unlock(&phy->lock);
>  }

[Severity: High]
Does phylink_major_config() still contain unresolved merge conflict
markers at this commit?

drivers/net/phy/phylink.c:phylink_major_config() {
	...
<<<<<<< HEAD
		phylink_pcs_clear_phylink(pl, pl->pcs);
=3D=3D=3D=3D=3D=3D=3D
		if (pl->mac_ops->mac_select_pcs) {
			if (pl->pcs)
				phylink_pcs_clear_phylink(pl, pl->pcs);
>>>>>>> e07bb608bd4e (net: phylink: introduce internal phylink PCS handling)

			if (pcs)
				rcu_assign_pointer(pcs->phylink, pl);
		}
	...
}

These markers and mismatched braces were introduced earlier in the series
in commit "net: phylink: introduce internal phylink PCS handling" and
break compilation of drivers/net/phy/phylink.c and git bisectability until
they are resolved later in commit "net: phylink: support PCS provider
release".

[ ... ]

> @@ -2313,11 +2439,12 @@ struct phylink *phylink_create(struct phylink_con=
fig *config,
>  	if (ret < 0)
>  		goto free_pl;
> =20
> +	mutex_lock(&pl->state_mutex);
>  	phylink_parse_supported_interfaces(pl);
> -
>  	linkmode_fill(pl->supported);
>  	linkmode_copy(pl->link_config.advertising, pl->supported);
> -	phylink_validate(pl, pl->supported, &pl->link_config);
> +	__phylink_validate(pl, pl->supported, &pl->link_config);
> +	mutex_unlock(&pl->state_mutex);
> =20
>  	ret =3D phylink_parse_mode(pl, fwnode);
>  	if (ret < 0)

[Severity: High]
Can phylink_detach_pcss() leave pcs->phylink pointing at a freed phylink
instance?

In phylink_detach_pcss(), introduced earlier in the series in commit
"net: phylink: introduce internal phylink PCS handling", the loop clears
pl->pcs instead of the loop cursor pcs:

drivers/net/phy/phylink.c:phylink_detach_pcss() {
	...
	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
		phylink_pcs_clear_phylink(pl, pl->pcs);
		list_del(&pcs->list);
	}
	...
}

If phylink_parse_mode() fails and phylink_create() unwinds through
unlink_pcs_list, pl->pcs is NULL, so pcs->phylink is never cleared for
any PCS in pl->pcs_list before kfree(pl).  A later phylink_pcs_change()
then dereferences the dangling pcs->phylink pointer, causing a
use-after-free, and reusing the PCS hits the WARN() in phylink_add_pcs().
Passing pcs to phylink_pcs_clear_phylink() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phylink-ge=
neric-pcs-v27-0-b8ad23a7bcc1@gmail.com?part=3D5
