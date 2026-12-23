Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025306;
	b=f7HM/RZi4v01TdJc20aUz5fq5vQHaNOy04+onsDUdiQRdkYLG4WxJ8GuE0YF+PRayBHx
	 7CIUkR6Y14a3uZcsw4+fV7oHHa6ROjg1dQHuMf0koZK/ZIkX2sM2uGHBSwJyyfK+qJ9nn
	 dnttFSyYQrt694a+o7iMM8jdzYEuApsceVKEoCDzFm8K1uSvFN4h7cYkGI/RVFWUgHBCD
	 VylJMEcw8n5sLl6F6DXTYSIN9lwKpaVi4GchGXoq9aAk4ItfgrHHlXBdOSZ6YvUIU32z+
	 XCxLJ51lbX+qUsze8JVBsfsQmyqMNuQ6MSV2sjp/YuAABgo/rTStifuU7f9lYDB9IgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025306;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xCX0MjSd3krlddzSqtJRwVHb4Hxza3oNNm34FjI00Dc=;
	b=bdLIVaMleUM7pEkWYKSEH6EMCvFvrh7tcHi1pnJ3dnAx+pyIbqM172+Xo2Qw4fsMsg3U
	 +Y87mjy1SybQpXQcjCCGlPhObaIwDJDjSptJ9lhXQouOpPg9cxQBlSTRDnKOFAbP/gydt
	 K5LfFdmH1TjCIoLJ+Ol2gaHiqGp+iwlCuf8jmlv+XTYur8N1WnTg+hiMf27/BLPTzhNMf
	 QBQySQscQTd2gwDC83XESVr3y+7ULRlq0s3cV4ah8he/QMSYrBgyrWMTSCsV7T6xV0XpN
	 S4DzbQwvUFEOSw+X6YMhE+o+LNQ0r5NZ1D+Czw7oFVWcTFABv54K3eObjBAh+7RyiRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1XfQK7S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4909B606A31A;
	Wed, 23 Dec 2026 11:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1XfQK7S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FFDE1F000D9;
	Wed, 23 Dec 2026 11:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025305;
	bh=xCX0MjSd3krlddzSqtJRwVHb4Hxza3oNNm34FjI00Dc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h1XfQK7SfBB685dfJr7EwrhFx88oNHT3emx7yV/o5vsYpHWRPh+21CpZnhZ4vD9tO
	 NA94e7uAujqsUSCIXkTbbgcDnsZuEwoj37AYhc/rkR2AM4Sk4s5EsCwIgvxx6HTozB
	 lPME0NRnEKxD17fZxFKmZNpPA2GHrXwcaMdUjSk4ofQ8NZnNT/6K+QZwMmrHmmMJNp
	 /U43P20ebuxwMUMUbGyz4jaT35XgiT7oy1rwgdA1xPxvtWx56rULvvrsVtBPmXLRH7
	 5q43NOS45reLuW5WYHdhbyQGxtZGIXuzHQmK16Vf1M/FhceubcqETD2eGNjtpSdeul
	 QQrws6uaecL3g==
Message-ID: <sashiko-outbox-285983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] media: venus: pm_helpers: support OPP pmdomain
 on v1/v3 and guard v3 power control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261223-b4-msm8937-venus-v2-2-f29e4eb6e7ec@proton.me>
References: <20261223-b4-msm8937-venus-v2-0-f29e4eb6e7ec@proton.me>
 <20261223-b4-msm8937-venus-v2-2-f29e4eb6e7ec@proton.me>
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
Date: Wed, 23 Dec 2026 11:28:25 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] media: venus: core_power_v1() never restores OPP vote on
  POWER_ON
- [Medium] media: venus: race between core_power_v1() and
  load_scale_v1() on OPP rate
- [Medium] media: venus: core_power_v1() drops OPP vote before disabling
  clocks/GDSCs
- [Low] media: venus: PD_FLAG_REQUIRED_OPP makes core_opp_table_get()
  fallback dead
--

commit 1a6cba5f6c6f81638ae1d06b7d9b41da7b9d6927
Author: Devon Openheim <devopenm@proton.me>

media: venus: pm_helpers: support OPP pmdomain on v1/v3 and guard v3 power =
control

This commit attaches opp_pmdomain and registers the OPP table in
core_get_v1(), drops the OPP performance state vote on power-off in
core_power_v1(), and guards vdec_power_v3() and venc_power_v3() when
vcodec clocks are absent.

> diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/med=
ia/platform/qcom/venus/pm_helpers.c
> index e88e66be4f6df..72667ee72a33d 100644
> --- a/drivers/media/platform/qcom/venus/pm_helpers.c
> +++ b/drivers/media/platform/qcom/venus/pm_helpers.c
> @@ -325,6 +325,42 @@ static int vcodec_domains_get_v1(struct venus_core *=
core)
>  					  &core->pmdomains);
>  }
> =20
> +static void core_opp_remove_all_dynamic(void *data)
> +{
> +	dev_pm_opp_remove_all_dynamic(data);
> +}
> +
> +static int core_opp_table_get(struct venus_core *core)
> +{
> +	const struct freq_tbl *freq_tbl =3D core->res->freq_tbl;
> +	unsigned int num_rows =3D core->res->freq_tbl_size;
> +	struct device *dev =3D core->dev;
> +	unsigned int i;
> +	int ret;
> +
> +	if (!core->res->opp_pmdomain)
> +		return 0;
> +
> +	ret =3D devm_pm_opp_of_add_table(dev);
> +	if (!ret)
> +		return 0;
> +
> +	if (ret !=3D -ENODEV) {
> +		dev_err(dev, "invalid OPP table in device tree\n");
> +		return ret;
> +	}
> +
> +	for (i =3D 0; i < num_rows; i++) {
> +		ret =3D dev_pm_opp_add(dev, freq_tbl[i].freq, 0);
> +		if (ret) {
> +			dev_pm_opp_remove_all_dynamic(dev);
> +			return ret;
> +		}
> +	}
> +
> +	return devm_add_action_or_reset(dev, core_opp_remove_all_dynamic, dev);
> +}
> +
>  static int core_get_v1(struct venus_core *core)
>  {
>  	const struct venus_resources *res =3D core->res;
> @@ -343,6 +379,23 @@ static int core_get_v1(struct venus_core *core)
>  	if (ret)
>  		return ret;
> =20
> +	if (res->opp_pmdomain) {
> +		const struct dev_pm_domain_attach_data opp_pd_data =3D {
> +			.pd_names =3D res->opp_pmdomain,
> +			.num_pd_names =3D res->opp_pmdomain_num,
> +			.pd_flags =3D PD_FLAG_DEV_LINK_ON | PD_FLAG_REQUIRED_OPP,
> +		};
> +
> +		ret =3D devm_pm_domain_attach_list(dev, &opp_pd_data,
> +						 &core->opp_pmdomain);
> +		if (ret < 0)
> +			return ret;
> +
> +		ret =3D core_opp_table_get(core);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Low]
Can the -ENODEV dynamic OPP fallback and devm_add_action_or_reset() cleanup
in core_opp_table_get() ever run?

With PD_FLAG_REQUIRED_OPP, devm_pm_domain_attach_list() calls
dev_pm_opp_set_config() -> _opp_set_required_dev(), which fails probe with
-EINVAL unless the DT already provides an operating-points-v2 table with
required-opps.  When attachment succeeds, opp_table->np is non-NULL, so
devm_pm_opp_of_add_table() dispatches to _of_add_opp_table_v2() and never
returns -ENODEV.  The same ordering applies in core_get_v4().

[ ... ]

> @@ -445,6 +498,10 @@ static int core_power_v1(struct venus_core *core, in=
t on)
>  			goto fail_vcodec_clks;
> =20
>  	} else {
> +		/* Drop the performance state vote */
> +		if (core->opp_pmdomain)
> +			dev_pm_opp_set_rate(core->dev, 0);
> +
>  		if (core->res->vcodec_pmdomains) {
>  			vcodec_domains_set_hw(core, false);
>  			vcodec_clks_disable(core, core->vcodec_clks);

[Severity: High]
Does core_power_v1(POWER_ON) need a matching dev_pm_opp_set_rate() call to
restore the VDDCX performance state vote?

POWER_OFF clears pd->corner to 0 while leaving the core clock at its last
rate, and on v1/v3 core_clks_enable() never sets an OPP.  Because
rpmpd_power_on() skips voting when pd->corner is 0, venus_runtime_resume()
re-enables clocks and runs firmware with zero VDDCX vote, risking hangs.

Setting an OPP rate on POWER_ON before enabling vcodec domains and clocks
would avoid running unvoted.

[Severity: Medium]
Should dev_pm_opp_set_rate(core->dev, 0) happen after disabling the clocks
and vcodec power domains rather than before?

Because opp_pmdomain is attached with PD_FLAG_DEV_LINK_ON, it is still
enabled during venus_runtime_suspend(), so dev_pm_opp_set_rate(core->dev, 0)
immediately sends a corner-0 vote while Venus clocks and GDSCs are still
active, risking undervolting, clock-halt timeouts, or bus hangs.

Moving dev_pm_opp_set_rate(core->dev, 0) after core_clks_disable() and
vcodec_domains_disable() matches the teardown order needed for the rail.

[Severity: Medium]
Can dev_pm_opp_set_rate(core->dev, 0) in core_power_v1() race with
load_scale_v1()?

Callers such as vdec_vb2_buf_queue() invoke venus_pm_load_scale() without
holding a runtime PM reference, so the autosuspend timer can trigger
venus_runtime_suspend() concurrently.  load_scale_v1() holds core->lock,
while core_power_v1() holds no lock, and the OPP core does not serialize
_set_opp() against _disable_opp_table():

CPU0                              CPU1
vdec_vb2_buf_queue()              venus_runtime_suspend()
  ...                               core_power_v1(POWER_OFF)
  load_scale_v1()                     dev_pm_opp_set_rate(dev, 0)
    dev_pm_opp_set_rate(..., f)         _disable_opp_table()
      _set_opp()
        _set_required_opps(opp)
                                          _set_required_opps(NULL)
        config_clks()  <-- clock scaled up with VDDCX vote at 0

In the opposite interleaving, _disable_opp_table() can see
!opp_table->enabled before _set_opp() sets it and return early, leaving the
CX vote raised while suspended.  core_power_v1() cannot simply take
core->lock because venus_sys_error_handler() holds it across runtime PM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-b4-msm8937=
-venus-v2-0-f29e4eb6e7ec@proton.me?part=3D2
