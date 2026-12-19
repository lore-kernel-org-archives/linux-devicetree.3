Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721199;
	b=gFeYdijwq6oDPZxOkQ5vuX5E5yGBKCXKdHiSHu5WVq6v3SXcYJ27vRZWe72nK+ZL/nhC
	 4tIFWAuYgrC9rnC5+HvzMCLbW1zs+wn/poJxMPW8QiB6q9sF0LTWQe72WTeMUTFshNn9s
	 KKDSUsWNraQHW7m9YtaB+YbS7upW1SrW82KdMlRDfPlhGRjU2gehB0bEXUa3AAqt0fqp8
	 7w59PIKiVD8RNuiDkwEXt0FFRMmkiUPpfeCWrDB7b6O1RkhGqAwf4Dv3gmt2stOPDUr+w
	 pj3KBxVAs2x604UpBrm2D58uc/HQb6GF39wC1ftFth5CjlIouNzUlZ8T0HoPhXmu5BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721199;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m5f94st9jw3U0TVWPISCuTR2aflsgdi6Sj76dojtvsg=;
	b=sUDj/vtE/ci9PIPiB4g6ZTu43UE1bgpLVux3HXXun55ZCU5mPEy0t8VivUQ4JkSxameb
	 O7aHmzk3Gcmo+e35SQSWAEwA434mj1tPydNp84awLcZd39dUSJ3Vhil7nuCD9tuySCc8T
	 WwRa9DzgjJdO+BwxC4pW5x6d2N8seprggL6KUgsc/NNPEaNbFei76t3dGBG4GOC/VCouk
	 VPTS+EKYYeyOvWEk0ilCU9q++XFf4PwQgPGSnULSGEmZ/DbYm0gTup0xQn5ZdBzsINZb+
	 SblZb4FG+CzZ4v3usJl3I6j1xqvg+Nh50Fn8Ta8BKj/ZfMZn8H0VWxK1EvO8t5Ll+kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhM8wFxG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A75A606A33C
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 22:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhM8wFxG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499FB1F000DA;
	Sat, 19 Dec 2026 22:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721199;
	bh=m5f94st9jw3U0TVWPISCuTR2aflsgdi6Sj76dojtvsg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IhM8wFxG3NUoB4wnaphe6SHj8Z42CFmFey2VNBoKeDph0LDkJlThVCDhihhOKLjpd
	 MI3TUk9os3lqL36FsbZVErztGouOnS2icmeVLB/KsMvsbPp1VKR1m2iV6ev0r9pesd
	 kKDhgZTdqL29BFB88+jhOcneOdmvcdZTOXgwaHOEM3b9Z2euzV4VU/QUzxVw1naCxJ
	 tBAA06I/0LmyGzXfsgxxhkrCgMuaqnnBbCRttsPGtnhPl/ZSihbQ0ACifeYM/nflAU
	 Nf0QTLb7rmnDJ7zRkrlGxs813jp0HLIJqUtdLkuQFKEWbma4S2BDuXODQlUoCTMBqd
	 b+pwEaQZiGEyA==
Message-ID: <sashiko-outbox-279906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218225925.63198-11-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
 <20261218225925.63198-11-arouhi@sitime.com>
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
Date: Sat, 19 Dec 2026 22:59:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dpll: sit9531x: sit9531x_resume() overwrites saved Hi-Z override
  record
- [Low] dpll: sit9531x: late was_enabled read drops error-path state
  notification
--

commit 7e0426d880da21376d6b390f5f5778b6f8473b37
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: implement output pin state on a DPLL

This commit registers SiT9531x output pins and implements their DPLL pin
state get and set callbacks using the Page 3 Hi-Z force registers.  It also
unifies the programming exit path and adds retry handling for failed output
change notifications and debug key closes.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 47983962b33d2..679a55138c87e 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -4109,6 +4309,8 @@ static int sit9531x_resume(struct device *dev)
>  	sit9531x_ref_pll_mask_rebuild(sitdev);
>  	for (i =3D 0; i < sitdev->info->num_outputs; i++) {
>  		struct sit9531x_out *out =3D &sitdev->out[i];
> +		u8 hiz_mask =3D out->hiz_mask, hiz_state =3D out->hiz_state;
> +		bool enabled =3D out->enabled, part =3D out->part_muted;
>  		bool routed =3D out->routed;
>  		u8 pll_idx =3D out->pll_idx;
> =20
> @@ -4119,13 +4321,27 @@ static int sit9531x_resume(struct device *dev)
>  		 */
>  		out->freq_stale =3D true;
>  		rc =3D sit9531x_out_state_fetch(sitdev, i);
> -		if (rc)
> +		/*
> +		 * Muted and part-muted outputs keep the record taken before.
> +		 * A mute a power loss undid is not written again: the outputs
> +		 * run as the loaded configuration sets them.
> +		 */
> +		if (rc || part ||
> +		    (routed && !enabled && out->routed && !out->enabled)) {
> +			out->hiz_mask =3D hiz_mask;
> +			out->hiz_state =3D hiz_state;
> +			/* Read the mute again against the restored record */
> +			out->state_stale =3D true;
> +		}

[Severity: Low]
Can this overwrite the saved Hi-Z record on a dual-pad CMOS output after a
partial mute?

sit9531x_out_state_fetch() clears out->part_muted, and this block restores
hiz_mask and hiz_state without refreshing part_muted or setting ntf_pending.
A second suspend/resume before any pin get or set then sees part false and
enabled true, recording the forced pad into out->hiz_mask until rebind.

The same overwrite happens on a single resume if out->state_stale was set
before suspend by a failed readback in sit9531x_output_mute_set().  Checking
pre-suspend state_stale here, or refreshing state against the restored
record, would preserve the saved overrides.

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index fd7fce94d5e59..f2e0f7f54c6a4 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> +static int
> +sit9531x_dpll_output_pin_state_on_dpll_set(const struct dpll_pin *pin,
> +					   void *pin_priv,
> +					   const struct dpll_device *dpll,
> +					   void *dpll_priv,
> +					   enum dpll_pin_state state,
> +					   struct netlink_ext_ack *extack)

[ ... ]

> +	/*
> +	 * Skip a request for the current state. One CMOS pad forced and the
> +	 * other not is neither state, unless the configuration forces that pad.
> +	 */
> +	if (!sit9531x_output_state_refresh(sitdev, dpin->id) &&
> +	    sitdev->out[dpin->id].enabled =3D=3D enable &&
> +	    !sitdev->out[dpin->id].part_muted) {
> +		mutex_unlock(&sitdev->multiop_lock);
> +		return 0;
> +	}
> +
> +	was_enabled =3D sitdev->out[dpin->id].enabled;
> +
> +	rc =3D sit9531x_output_mute_set(sitdev, dpin->id, !enable);
> +
> +	changed =3D sitdev->out[dpin->id].enabled !=3D was_enabled ||
> +		  sitdev->out[dpin->id].state_stale;

[Severity: Low]
Should was_enabled be read before sit9531x_output_state_refresh() is called?

If cached state was disconnected with state_stale set (for instance after a
failed read in sit9531x_resume() across a power loss) and a request for
DPLL_PIN_STATE_DISCONNECTED arrives, sit9531x_output_state_refresh() updates
out->enabled to true and clears state_stale before was_enabled is sampled.

If sit9531x_output_mute_set() then fails early (such as in
sit9531x_outsys_debug_open()), changed is false and neither this function
nor dpll_pin_state_set() sends __dpll_pin_change_ntf(), so userspace misses
the state change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218225925.6319=
8-1-arouhi@sitime.com?part=3D10
