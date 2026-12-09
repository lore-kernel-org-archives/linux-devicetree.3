Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827079;
	b=evWA6mrIMk7c3JmRhBBJ40By0MzDVhKKP58v69eqy3tauGWrtYA0AJqLfcRUKTuMoWJs
	 ODw8bp5vOHsL1XCCi0MKNYaWGVIPf4mhh/AKNu9sK8N4PSvpOkBh0ZSov5CEP70cr0GBj
	 YjD2pKjEJNKLPqwvxZD+/eJyM54wD9p8q3FvOvV1vf22fPnm3gByeNIccb3wRN0zaltIW
	 aNYiGToPWzlXPIPnFBfNAkkJWnTsY9MdFIX6paQ6Dp2KMtU1V45kyQE6zbgqI3r9WLIhq
	 YSIwh4Or1z61NB3y//J9ZMG9IIX3v3nlr+QgjVymvIYPSeVYTB58vLwfgg+unEQzKfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ey2OEYMtGONga4SQ6G6OifowlMyivzq8g9dVCL8EPBs=;
	b=MvbILh6H9dVUSqBWaeM38D2mg5GBa8yWCvZX+/yJvE4AjJ2VVgxDfWEkJ6SS8xB8H+2G
	 Dwg2zSAiaLy+BljyIwTUn7+7Gb4jcReTMbG75LVKq1m2w2AMmExd79Xg3CUjxXifKtLR3
	 TCgXQlgpCblhJkBz2KEvxiY014MpBDGgCQEkseOZraHjiF2zvQiYwZiBJjU/O7NxeIw1V
	 6UW7XT45tOS9II8Lx20HNtU3hIskVmy2cM42fT8rCJWxcVx1mGTtpG6vzCI5+gp7FFoWa
	 V11N4fDM8dlID6eZ6gNitlSUTE9cl7fxo0JJxMycOWt0MBYWzom1I4WkGaOwOunNR9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9e72XpR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D41606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9e72XpR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EBEE1F0092B;
	Wed,  9 Dec 2026 14:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827078;
	bh=Ey2OEYMtGONga4SQ6G6OifowlMyivzq8g9dVCL8EPBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z9e72XpRph5+ZL88t4f9yAqlgZEGwDCDPK4vbEwjqZicz4dTeJTz6wrsBgCPF0Ae6
	 ZAkjInUgIPos4vCeG7BJddBrZuVCefN7hTgod2I0VtyqmJ6a04H79LGe8ZN2x8T7tH
	 p2AvIs6z+hBn3G7dzbZu2l5yDsoiSdfHrsEhjIvbmji9IxYiONlHcxMEyf9vR2+xPx
	 WAj045BEN2H/tQZw1tx8ElD4Gw4ROlYXFtoJeUlLAefeObXQTXXVFMCA9zkLcN6ph9
	 SH+oAcygMycXuXAtHvx6y1CYDLWEzxvRqKES12v1JhpSfzIDxNhtVkxQS2wCQLG0Tc
	 jX4QUlrl3bX1Q==
Message-ID: <sashiko-outbox-258933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 03/15] net: phylink: introduce internal
 phylink PCS handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208134922.236684-4-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
 <20261208134922.236684-4-ansuelsmth@gmail.com>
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
Date: Wed, 09 Dec 2026 14:37:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] phylink: inaccurate struct name in phylink_create() error
  message
- [Low] phylink: fill_available_pcs() API docs omit locking and return
  contract
--

commit a864f589338febadc8360d7424cd6b4ee0fe172c
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: introduce internal phylink PCS handling

This commit adds internal PCS list management to phylink as an
alternative to mac_select_pcs(), allowing MAC drivers to supply
available PCS instances via fill_available_pcs() and pcs_interfaces.

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index 154620d033b23..828a20709ea87 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -2063,9 +2209,25 @@ struct phylink *phylink_create(struct phylink_conf=
ig *config,
>  			       phy_interface_t iface,
>  			       const struct phylink_mac_ops *mac_ops)
>  {

[ ... ]

> +	if (mac_ops->mac_select_pcs && has_pcs_interfaces) {
> +		dev_err(config->dev,
> +			"phylink: error: either phylink_config .mac_select_pcs or pcs_interfa=
ces must be used\n");
> +		return ERR_PTR(-EINVAL);
> +	}

[Severity: Low]
mac_select_pcs is a member of struct phylink_mac_ops rather than
struct phylink_config, so this error message names the wrong struct.
Should it say phylink_mac_ops .mac_select_pcs or phylink_config
pcs_interfaces?

[ ... ]

> diff --git a/include/linux/phylink.h b/include/linux/phylink.h
> index 27515d0bc57e8..a56289ecee588 100644
> --- a/include/linux/phylink.h
> +++ b/include/linux/phylink.h

[ ... ]

> @@ -160,6 +163,10 @@ enum phylink_op_type {
>   * @wol_phy_legacy: Use Wake-on-Lan with PHY even if phy_can_wakeup() is=
 false
>   * @wol_phy_speed_ctrl: Use phy speed control on suspend/resume
>   * @wol_mac_support: Bitmask of MAC supported %WAKE_* options
> + * @num_possible_pcs: num of possible phylink_pcs PCS
> + * @fill_available_pcs: callback to fill the available PCS in the passed
> + *			array struct of phylink_pcs PCS available_pcs up to
> + *			num_possible_pcs.
>   */

[Severity: Low]
Should the kernel-doc for fill_available_pcs also document its execution
context, locking, and return-value contract?

phylink_fill_available_pcs() zero-initializes the array, aborts on a
negative errno, and ignores any non-negative return value rather than
using it as an entry count.  It scans all num_possible_pcs slots in order,
skipping NULL entries, and that order sets precedence in phylink_select_pcs=
().

Documenting the sleepable calling context and lock expectations (during
phylink_create() as well as asynchronous PCS provider refreshes without
RTNL or state_mutex held) would also help MAC drivers implementing this
callback avoid wrong assumptions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134922.2366=
84-1-ansuelsmth@gmail.com?part=3D3
