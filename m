Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042843;
	b=Y0OMYm1+f4MvMZrXlix8aQvKBcPKpfntRCYIw3V/cvze55ySR70uOaqWbZEu4nR0GvI8
	 sQS/Ol3eZHBsc17SF+BQlazWcntS8oAI1WG6hd+nQgfUyDv+fuOQUS86wY+MRxVKFA24R
	 vy6BlcnOmV/iRuL5Lpiz2P2ppe477Z1oK+H4aNfX2kblNpCGyIuSrTAN5hrCKGikfNbVZ
	 PgA1AnBK1ORi6vq4HRjkuypLh9Itm7QN0aPf+c3HdN9xRwCgOMJVU2SRTuYYX/arInWMG
	 EEGOIxzc0OnFQnkVkj8Q+rdDo7OSWLjovgXFBh/uwAxZVSLH3YsKGQRSuUyfiMHDnLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zNHEKCIMxtnuaEOSyxbQOVWvOr6WLdX+LqfG/FyRdf0=;
	b=aVSjy/9JvjkzdwovfwH8Atp+3oT8K/YGyYZHRYIYJElJWw0V4GTMESjUWDwgY0RFT9em
	 rcIQcyp8sKMJc8HAgPw/SECyMdp0Q+dsJqnx+QB8a0HKE+mWokQkRZMocrvfpYX+VB+C/
	 6PsaNheQq6zakDQ8CfoJlYFpT/XuJOtNVPGQvqIky2z6aZsdwv6ALhAzoyZdMr0KxvFk5
	 ZwjjZ7vLV/Wlp0SW+iHOqQD7JZXGf4e8jPPn6muH3mPgZfPmAsNc7gQjbOr5swDlvdu5h
	 cHtNS7w6FGOPvUrhbh7uIeGx+I2n5kFuubZVmuVr2GlmZQaS+tkJb6g3ST3fAlpGZJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5o70noZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F7E606A690
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5o70noZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43D341F00ACA;
	Wed, 23 Dec 2026 16:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042843;
	bh=zNHEKCIMxtnuaEOSyxbQOVWvOr6WLdX+LqfG/FyRdf0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I5o70noZLOZwAfbKgv/5M0SCYAKMgNP4m7ojApO5FmYbL1Qn6qoVCOQL5Kt29vBFx
	 Mc1M1kQYUEiIk62T46p6bmkZSj7jAdfHp9IMAfL1qeSyrxprIWQgPnQE0lEO7qISbE
	 6DdHedLkXLzsbBzRfcO/Ky8gWfekqE0zccW8PLFYMOFCJypvXVLhsRiWZ3rzLy2IzV
	 IQ4Gax9Paq+iYsBi+FsL2BtSHLvMiA1kLqN8A7zAahK+oHjF5ST1QQlcNHs3mheRdJ
	 FE8fl5f6QqYtD2jgTONkSVj+XbkVTv42KD2Q8w5os3nWJHokqn8T2Mk5NnHXZ89IAp
	 FQdgqD8VkdGIA==
Message-ID: <sashiko-outbox-286381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v27 12/15] net: phylink: add .pcs_link_down PCS
 OP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-phylink-generic-pcs-v27-12-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-12-b8ad23a7bcc1@gmail.com>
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
Date: Wed, 23 Dec 2026 16:20:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: phylink: use-after-free from wrong arg in
  phylink_detach_pcss()
- [Medium] net: phylink: missing RCU grace period arming in
  phylink_del_pcs()
--

commit a33318e611fb411e65977fdc169e591b4595b92e
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: add .pcs_link_down PCS OP

This commit adds a .pcs_link_down callback to struct phylink_pcs_ops and
invokes it from phylink_link_down() after .mac_link_down().

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index 2e6a43e279a2d..c8493cd6f2950 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -2058,6 +2064,9 @@ static void phylink_link_down(struct phylink *pl)
> =20
>  	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
>  				   pl->cur_interface);
> +
> +	phylink_pcs_link_down(pl->pcs);
> +
>  	phylink_info(pl, "Link is Down\n");
>  }

[Severity: High]
In commit "net: phylink: introduce internal phylink PCS handling", can
phylink_detach_pcss() leave dangling pcs->phylink pointers that cause a
use-after-free?

drivers/net/phy/phylink.c:phylink_detach_pcss() {
    ...
	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
		phylink_pcs_clear_phylink(pl, pl->pcs);
		list_del(&pcs->list);
	}
    ...
}

phylink_add_pcs() sets pcs->phylink to pl for every PCS on pl->pcs_list,
but the loop passes pl->pcs instead of pcs to phylink_pcs_clear_phylink().
Every other PCS (or all of them when pl->pcs is NULL) stays pointing at pl.

After phylink_destroy() frees pl, a later phylink_pcs_change() dereferences
the freed struct phylink via rcu_dereference(pcs->phylink).  Re-attaching
that PCS to a new phylink instance also hits WARN(owner, ...) in
phylink_add_pcs().

[Severity: Medium]
In commit "net: phylink: support PCS provider release", does
phylink_del_pcs() skip arming the RCU grace period needed before freeing
struct phylink?

phylink_del_pcs() writes rcu_assign_pointer(pcs->phylink, NULL) directly
instead of calling phylink_pcs_clear_phylink(pl, pcs).  Because only
phylink_pcs_clear_phylink() calls start_poll_synchronize_rcu(),
pl->pcs_rcu_state remains at get_completed_synchronize_rcu().

CPU0                                CPU1
                                    phylink_pcs_change(pcs, up)
                                      rcu_read_lock()
                                      pl =3D rcu_dereference(pcs->phylink)
phylink_remove_provider_pcs()
  phylink_del_pcs(pl, pcs)
    rcu_assign_pointer(pcs->phylink, NULL)
    list_del(&pcs->list)
  phylink_pcs_rcu_wait(pl)
    cond_synchronize_rcu(...)  (no-op)
phylink_destroy(pl)
  phylink_detach_pcss(pl)
    phylink_pcs_rcu_wait(pl)   (no-op)
  kfree(pl)
                                      READ_ONCE(pl->pcs)  <-- use-after-free
                                      rcu_read_unlock()

Both phylink_update_pcs() and phylink_remove_provider_pcs() call
phylink_pcs_rcu_wait(pl) after phylink_del_pcs(), and phylink_detach_pcss()
calls it again before kfree(pl), but each returns immediately while a
concurrent phylink_pcs_change() reader can still dereference pl.

Calling phylink_pcs_clear_phylink(pl, pcs) in phylink_del_pcs() would arm
pl->pcs_rcu_state for those waits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phylink-ge=
neric-pcs-v27-0-b8ad23a7bcc1@gmail.com?part=3D12
