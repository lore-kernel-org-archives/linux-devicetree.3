Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721202;
	b=VYPiuO7AJdXSLowflNVlbrar6yjBrsDZP73Ebe1GBiCEEdsI5cBa8t6t1F4vNXLaLlVs
	 HhPGGt7sBk4cOgkquQo1ZTF0SSXY5qJ5mOiNaV90fvN0uHOaUe7m8H+Hpmu5vvSfcPO2N
	 /h/g3pUSM43t8bWS9+UlOcZnWvw9W0DD17/F8UnW6S873wkQTlzYB6BUMDdIG73SJF7py
	 TaAtnn7CGlfT33lZJSd4mKm0XjwOvpv405sG6lRv+T2RG6++qg0AeLXRGVOj3kKBqaqoF
	 dZwTEUa/DjwH74fkaXrvC2rhgzJlV0hOOPuRi2nWrpVXdDdMv6H1X50ky9iui6p9Vjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721202;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xMOISC3ypqol7BN/4lkNFdhS0bmJ97AJGbMTPfaA3xM=;
	b=BZ8IT8aV/dU2LmzPHYK+jKJHwlS9yyTNEsDxdjOjqqfpXQ6hF7A/jA6qh/YCk8CU9zup
	 2As8IUmkf7zZI/ZSRVl5ED4LCPbSaXKcH/WS2WwJnVyosyGcjsG9uaXQiE8amY+nhoazo
	 kNGVy2sGc9Tsrxj9eB74mXcFo38SGeNnwaPAyK3IUn3hxCN/OXTIGJjcj9jd7xOVyqpam
	 upNGDKal3iyuvxKYAuYv4et3gDp54maKRoPSrMqzWG3DWQuoymqifBHayzzEYfklZoXZ2
	 BKLvKxS69CqxSpj6IRWoehApoo7+/TQ/rV/rRSVUX0t3AjOUzBWKVZIBJ3jLySvD8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHdpfmmj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD033606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 23:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHdpfmmj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F31F1F000DA;
	Sat, 19 Dec 2026 23:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721202;
	bh=xMOISC3ypqol7BN/4lkNFdhS0bmJ97AJGbMTPfaA3xM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AHdpfmmjpvGN0S7MTktJGN3GmeiH0HxgQYvC3DofRhDRXW341Ga/8K6H/8eOySP70
	 DnzGDelc9AuGzk4my+HLksSqDdMnVdq70pXNZ3txNU304Yj0AhxOn6lqcr6s/RbJOe
	 1FZMSNoZvLXATTlwcmC3yvTv7x3g14BefETKDEhuhrJeROPfs6mJxM86yqzxT8t4we
	 IsNXtdIN/sZ6CtlpGzsVFuoGzGcCU40aOQTW1z6mgtb2tqQC5WrbE+auEO0mGk+aGl
	 /k9JDbqWJUe2IOlBruyCrXcG8n6UEVlkZuMTvweh4OTOGoSEAuO2tKWgQYz8vWD4IL
	 7rIJd1CsO2W6Q==
Message-ID: <sashiko-outbox-279909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218225925.63198-14-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
 <20261218225925.63198-14-arouhi@sitime.com>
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
Date: Sat, 19 Dec 2026 23:00:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dpll: sit9531x: sit9531x_dpll_intsync_dst_state_on_dpll_set()
  fails on HO error
- [Low] dpll: sit9531x: INTSYNC dst pin capabilities include
  unregistered PLLB
--

commit 0e8852d2d370796d08c67a5aea934f1b4db09bee
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: model the inter-PLL sync line as a pair of pins

This commit models the SiT9531x inter-PLL sync line (INTSYNC) as a source
pin on PLLB and a destination pin on the other PLLs, and updates resume to
re-read INTSYNC ownership as well as output rates and delays.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 51b3730d625bd..934f2a949d3a9 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c
[ ... ]
> @@ -4608,14 +5206,16 @@ static bool sit9531x_dpll_pin_is_registrable(stru=
ct sit9531x_dpll *sitdpll,
>  		if (index =3D=3D SIT9531X_MAX_INPUTS)
>  			return sitdev->ocxo_feed[sitdpll->id] !=3D
>  			       SIT9531X_OCXO_NONE;
> +		/* PLLB generates the line */
>  		if (index =3D=3D SIT9531X_INTSYNC_PIN_ID)
> -			return false;
> +			return sitdpll->id !=3D SIT9531X_INTSYNC_SRC_PLL;
> =20
>  		return sit9531x_input_pin_is_registrable(sitdev, index);
>  	}

[Severity: Low]
Can the INTSYNC destination pin advertise priority and state change
capabilities when none of its registered parent DPLLs allow them?

sit9531x_pin_props_get() computes sync_in capabilities via
sit9531x_prop_input_caps(), which checks all four PLLs including PLLB.

If PLLA, PLLC, and PLLD all use manual input selection while PLLB uses
automatic selection, the pin advertises both change capabilities even
though every parent DPLL it is registered on binds
sit9531x_dpll_intsync_dst_pin_manual_ops and returns -EOPNOTSUPP.

Skipping SIT9531X_INTSYNC_SRC_PLL when computing sync_in capabilities
would avoid the mismatch.

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index b3dc9260b9053..ea15a2ce8bca6 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c
[ ... ]
> @@ -733,6 +762,320 @@ static const struct dpll_pin_ops sit9531x_dpll_inpu=
t_pin_norate_manual_ops =3D {
[ ... ]
> +/* INTSYNC is an internal line; only the per-PLL priority table is touch=
ed. */
> +static int
> +sit9531x_dpll_intsync_dst_state_on_dpll_set(const struct dpll_pin *pin,
> +					    void *pin_priv,
> +					    const struct dpll_device *dpll,
> +					    void *dpll_priv,
> +					    enum dpll_pin_state state,
> +					    struct netlink_ext_ack *extack)
> +{
[ ... ]
> +	switch (state) {
> +	case DPLL_PIN_STATE_DISCONNECTED:
> +		rc =3D sit9531x_input_prio_remove(sitdev, sitdpll->id, hw_src);
> +		break;
> +	case DPLL_PIN_STATE_CONNECTED:
> +		NL_SET_ERR_MSG(extack,
> +			       "Device selects its reference by priority; use selectable");
> +		rc =3D -EOPNOTSUPP;
> +		break;
> +	case DPLL_PIN_STATE_SELECTABLE:
> +		rc =3D sit9531x_input_prio_add(sitdev, sitdpll->id, hw_src);
> +		break;
> +	default:
> +		rc =3D -EINVAL;
> +		break;
> +	}
> +
> +	/* As for an input pin: the core notifies this request */
> +	if (!rc)
> +		sit9531x_dpll_pin_baseline(dpin);
> +
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	if (rc =3D=3D -ENOSPC)
> +		NL_SET_ERR_MSG(extack,
> +			       "Priority table is full of unique sources on this PLL");
> +	else if (rc && rc !=3D -EINVAL && rc !=3D -EOPNOTSUPP)
> +		NL_SET_ERR_MSG(extack, "Failed to set INTSYNC input state");
> +
> +	return rc;
> +}

[Severity: Medium]
Should this check sit9531x_input_prio_present() after
sit9531x_input_prio_remove() and sit9531x_input_prio_add(), as
sit9531x_dpll_input_pin_state_on_dpll_set() does?

When sit9531x_prio_table_commit() commits the priority table and updates
chan->prio_mask, a subsequent I2C failure clearing forced holdover sets
chan->ho_release_pending for the poll to retry but still returns the
holdover error.

Returning that error here skips sit9531x_dpll_pin_baseline() and causes
dpll_pin_state_set() to report failure to userspace and suppress
__dpll_pin_change_ntf(), even though the priority table and cached pin
state already changed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218225925.6319=
8-1-arouhi@sitime.com?part=3D13
