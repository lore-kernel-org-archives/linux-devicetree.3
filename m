Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375107;
	b=kgSdjb47/CxJD3ViLWDgxuST7HStfqglUjFOM3s64zb3xBN4mGwYdSa4xL2im+ouepKG
	 fX1ZfhYSgmXR/IQ5TS5NrPQ3mzhvwVxy9c2toscwKHR6AgFoxH7tFHZfj5CwRTFmoMsrA
	 uAjHn9WUepRIOmQylJ8p8XHhSOj5u0W/YwGcs7KKHDeDLOce7QUgseuCYt+zBMfhOhFxJ
	 AC2Ez+e8WskNDViNYxtXgl61o72naBq0Ci0CwqGmFOUh6jRIUppomU+mxi19/gcdDYzVK
	 kESXiw3kGTQbflZGdzQ7n1K1EA0IBgJgFVrhE14fbLoHmVX7Sqv6Zs6zCh2+dxbjd6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gB5LHrlt1ZcLqQnJrzXnht0MYrYeiJT30bqR2xwHkes=;
	b=hiTXLew/fepSLvvLbfEVGlcmjy3HeGhiarjU+SowuzwoWR9fJDUF4O3YI1J9MWknyW0p
	 1JTzlHHYOhUmlFx+CCrg7efbhA5uFQZ0LyKidpewZi+0k7/gPNNZ7oUzA4R+xmIl5CA+R
	 MT+jIyDPgmorJzj+pUKpHqi0D2h4hR9CBHqABs4spQEFf+j+V5l78rQvCsqFWgNntmMe5
	 i3W7FaW/HqjtBzdGFgmRKe3igGSTSmoNOL8AtnYEef1CoaTj2YsVRlf9fOV0lkI3GM+Xv
	 m9PbDb3kaeHMvqsp9K6SqaLtsZ/GKijI4bwy76SWkmh/bta6fbSbqV4J5wPkogwjmDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgKHkHQ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D797606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgKHkHQ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DC211F00936;
	Tue, 15 Dec 2026 22:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375106;
	bh=gB5LHrlt1ZcLqQnJrzXnht0MYrYeiJT30bqR2xwHkes=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VgKHkHQ+9MZzOwtyp6FAd69UEbbWy9fXonLU0Y7P4fHK++VH+uUb+1SqwFeocc2kJ
	 farHGnA3/6gggKutwPdaxY62hkYJHNUoNq/4fSBStefkG5dbxUk5hwUGJV8xjb6Zu0
	 nx5bVaSP1TGXUCyOT4AOoNjrJyIqqREEG4ZTD/XAUiyfBvyPtbiaCsDfdGSwTDsRlQ
	 feCdoWgoEKdehzjyFs8uPM9Vq5TO+P/jrFg/CrrNy0lyKR5tuiSD9ekoNZ/Aj3/27P
	 U8cRrhAbmqO9rSCJSZwv/FQ3zSMxpc2DWUl8JA+s92TBMT1mcvkVWVKlb4WtrVTm/V
	 M4w5wmXn3eQUg==
Message-ID: <sashiko-outbox-271549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] mmc: meson-gx: tune the CMD delay for HS400 on the
 T7
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261215224031.292008-4-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
 <20261215224031.292008-4-tanure@linux.com>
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
Date: Tue, 15 Dec 2026 22:51:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mmc: meson-gx: meson_mmc_hs400_cmd_test() ignores R1 card
  status errors
- [Medium] mmc: meson-gx: meson_mmc_hs400_walk() leaves max delay
  programmed on error
--

commit ea191fefcfdb7a106fd19dfc8a593a69f0b81940
Author: Lucas Tanure <tanure@linux.com>

mmc: meson-gx: tune the CMD delay for HS400 on the T7

This commit adds HS400 CMD input delay tuning before data strobe tuning
by extracting a shared delay-sweep helper and probing CMD13 across
DELAY2_CMD_MASK.

> diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-=
mmc.c
> index 9c5ace8475862..a0655e04e028e 100644
> --- a/drivers/mmc/host/meson-gx-mmc.c
> +++ b/drivers/mmc/host/meson-gx-mmc.c

[ ... ]

> @@ -621,25 +625,53 @@ static void meson_mmc_set_hs400(struct meson_host *=
host, bool enable)
>  	host->hs400 =3D enable;
>  }
> =20
> -static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
> -					  struct mmc_card *card)
> +static int meson_mmc_hs400_cmd_test(struct mmc_card *card)
> +{
> +	struct mmc_command cmd =3D {
> +		.opcode =3D MMC_SEND_STATUS,
> +		.arg =3D card->rca << 16,
> +		.flags =3D MMC_RSP_R1 | MMC_CMD_AC,
> +	};
> +	int i, err;
> +
> +	for (i =3D 0; i < 16; i++) {
> +		err =3D mmc_wait_for_cmd(card->host, &cmd, 0);
> +		if (err)
> +			return err;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Should meson_mmc_hs400_cmd_test() check cmd.resp[0] for R1 status errors
instead of discarding the response?

In mmc_select_hs400(), the HS400 switch uses send_status=3Dfalse and
meson_mmc_ops implements .card_busy, so R1_SWITCH_ERROR is checked only
in mmc_switch_status() after tuning.  Since R1_SWITCH_ERROR is
clear-on-read, CMD13 here clears any latched switch error before then.

Discarding cmd.resp[0] also treats delay taps where the card reports an
R1 error bit such as R1_COM_CRC_ERROR or R1_ILLEGAL_COMMAND in a
CRC-valid response as passing.

[ ... ]

> +	for (i =3D 0; i <=3D mask >> __ffs(mask); i++) {
> +		val =3D readl(host->regs + reg) & ~mask;
> +		writel(val | field_prep(mask, i), host->regs + reg);

[ ... ]

>  	if (!best_len) {
> -		dev_err(host->dev, "HS400: no data strobe shift gives good reads\n");
> +		dev_err(host->dev, "HS400: no %s delay works, last error %d\n",
> +			name, err);
>  		return -EIO;
>  	}

[ ... ]

> +static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
> +					  struct mmc_card *card)
> +{
> +	struct meson_host *host =3D mmc_priv(mmc);
> +	int ret;
> +
> +	ret =3D meson_mmc_hs400_walk(host, card, SD_EMMC_DELAY2, DELAY2_CMD_MAS=
K,
> +				   "CMD", meson_mmc_hs400_cmd_test);
> +	if (ret)
> +		return ret;
> +
> +	return meson_mmc_hs400_walk(host, card, SD_EMMC_INTF3,
> +				    INTF3_DS_SHT_M_MASK, "strobe",
> +				    meson_mmc_hs400_data_test);
> +}

[Severity: Medium]
Does this error path leave SD_EMMC_DELAY2 or SD_EMMC_INTF3 programmed to
the maximum failing tap (63) when no working delay window is found?

On mmc_retune() -> mmc_hs200_to_hs400() -> mmc_select_hs400(), the host
is already in HS400 timing when tuning fails and stays there on error.
Subsequent recovery commands like _mmc_flush_cache() in
mmc_hw_reset_recovery() then run with that failing delay active.

Even meson_mmc_set_hs400(host, false) never clears INTF3_DS_SHT_M_MASK,
and a failing strobe walk in meson_mmc_execute_hs400_tuning() leaves
SD_EMMC_DELAY2 set.  Clearing the delay fields on error, like
meson_mmc_resampling_tuning() does, avoids leaving stale taps active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215224031.2920=
08-1-tanure@linux.com?part=3D3
