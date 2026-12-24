Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099596;
	b=ta3B/+98paeX1cDoLd2yoFi7j3AZUgXBblLMZLwXD6pv93GQlLgN/llSdnBVEEdnqCWa
	 RClQIBd7cGli/utaHaWDVj0AWSuU5S5pzzh/X2KRfMwWh58EFJmtWFMU6/asNq2utv9Tz
	 x52aWlEbGjrlccFclVgbZ2j4n4B74KM6dEue6exyIisWZjlDI+PDQDrCq9V7f4CFPbyAy
	 D7s55Dg3uTtweA8/kwDMVSCXEInlpNM8L11HOovgYtU+OnkXoQma0kWr60JWVDDQzTlZ1
	 18gE7/WKvVPtii7t9uJnXHroxg6sY5kxWIZt+9pFinNv3Z5uuo1fFMDimYsuY3t754Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wspfA5jTUvwiLPKcocBzszh4F7Lb6XMA5ejaM5D7x78=;
	b=HmH5sK8znfrAzFsASS0KcIvTCaw+HlcTSf/XbTUStRnJJWIZJnigLpOJGSwtpVYBAkxg
	 +PjU0xGNI2ugCKVcnMBPvOfua/Hzl2HsMMBrR4cWzIJDCKi2OMHvOswADfCyFuYBThOCD
	 KCN07Eow15QfS207bZ7Y1mrOZcmEvvCAmu26Ip2MVl89P9L9En+kl2Ym41vOISkiHyo0/
	 DnROB4ujry7mooKskkDr3yOPpoVHuxZbHo78iGDJ6l6lqg8od1xwGjmbAEzncdnFYqcBy
	 2px4MSy6Oy+N5E7c5kahx813ghewuqzXSv6M0jkmvBTjdTh0Gk9imEv9QVhBvDQmsZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9+7gBYS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C99606A31A;
	Thu, 24 Dec 2026 08:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9+7gBYS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77EB71F000D9;
	Thu, 24 Dec 2026 08:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798099595;
	bh=wspfA5jTUvwiLPKcocBzszh4F7Lb6XMA5ejaM5D7x78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K9+7gBYSYHFXET6E6OR37ud9ZYZH4DLOIjtF+k0xSxuA345zdhrR8wiZxDZKsOXro
	 m02bMyHMge9o7h7WXKMjtRFs5GDg+mFK2R7VK10qKuAyYD07XKeuSppySrCH9XjE7K
	 WsKMmggqj//Y2mWtwBIcAZZig/dLguhwu93+rAIv5jWYf/3rEuw5tXYTfmSYp9awN3
	 KPrftjHBBIUjXmMMDd7VIpl/LspA64SBdt25+1OxpJk/s19aeuodkLc2eBX0CxRcjL
	 wvQp/bC1sL9/PhMO+k/XFes2XYozTXrZZiH3bDsRszwmf14X0tysM2+JXpFkGu9xh7
	 JVwbwuUPeS4tQ==
Message-ID: <sashiko-outbox-287049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] media: venus: pm_helpers: support OPP power
 domain on v1/v3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261224-b4-msm8937-venus-v3-3-9e01cb0176b4@proton.me>
References: <20261224-b4-msm8937-venus-v3-0-9e01cb0176b4@proton.me>
 <20261224-b4-msm8937-venus-v3-3-9e01cb0176b4@proton.me>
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
Date: Thu, 24 Dec 2026 08:06:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: venus: unsynchronized dev_pm_opp_set_rate() race in
  core_power_v1()
--

commit 65180041ae6a7e933eefbe6bb5202e4d687ba91a
Author: Devon Openheim <devopenm@proton.me>

media: venus: pm_helpers: support OPP power domain on v1/v3

This commit attaches the OPP power domain and registers the device tree
OPP table in core_get_v1(), and votes for or drops the OPP performance
state in core_power_v1() during power transitions.

> diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/med=
ia/platform/qcom/venus/pm_helpers.c
> index 6031c36704696..8f9ed96207da9 100644
> --- a/drivers/media/platform/qcom/venus/pm_helpers.c
> +++ b/drivers/media/platform/qcom/venus/pm_helpers.c

[ ... ]

> @@ -425,9 +442,23 @@ static int core_power_v1(struct venus_core *core, in=
t on)
>  	int ret =3D 0;
> =20
>  	if (on =3D=3D POWER_ON) {
> +		if (core->opp_pmdomain) {
> +			unsigned long freq =3D 0;
> +			struct dev_pm_opp *opp;
> +
> +			opp =3D dev_pm_opp_find_freq_ceil(core->dev, &freq);
> +			if (IS_ERR(opp))
> +				return PTR_ERR(opp);
> +			dev_pm_opp_put(opp);
> +
> +			ret =3D dev_pm_opp_set_rate(core->dev, freq);
> +			if (ret)
> +				return ret;
> +		}
> +
>  		ret =3D vcodec_domains_enable(core);
>  		if (ret)
> -			return ret;
> +			goto fail_opp;
> =20
>  		ret =3D core_clks_enable(core);
>  		if (ret)
> @@ -451,6 +482,10 @@ static int core_power_v1(struct venus_core *core, in=
t on)
>  		}
>  		core_clks_disable(core);
>  		vcodec_domains_disable(core);
> +
> +		/* Drop the performance state vote */
> +		if (core->opp_pmdomain)
> +			dev_pm_opp_set_rate(core->dev, 0);
>  	}

[Severity: High]
Can these dev_pm_opp_set_rate() calls race with load_scale_v1()?

core_power_v1() runs from venus_runtime_resume() and
venus_runtime_suspend() without holding core->lock.  load_scale_v1()
calls dev_pm_opp_set_rate() under core->lock, and callers such as
venus_helper_vb2_stop_streaming() do not hold a runtime PM reference.

CPU0                              CPU1
venus_runtime_resume()            venus_helper_vb2_stop_streaming()
  core_power_v1(POWER_ON)           ...
    dev_pm_opp_set_rate()             load_scale_v1()
      _set_opp()                        dev_pm_opp_set_rate()
        old =3D current_opp                 _set_opp()
                                            old =3D current_opp
        dev_pm_opp_put(old)
                                            dev_pm_opp_put(old)
                                              <-- use-after-free
        current_opp =3D get(opp0)             current_opp =3D get(opp1)

The OPP core does not serialize _set_opp() internally.  Both callers can
read the same opp_table->current_opp and drop its reference twice,
causing a kref underflow and use-after-free while leaking a reference on
the overwritten OPP.

On the POWER_OFF path, dev_pm_opp_set_rate(core->dev, 0) racing with
load_scale_v1() can either drop the required OPP voltage while clocks
scale up or miss opp_table->enabled being set, leaking the performance
state vote while suspended.

core_power_v1() cannot take core->lock because venus_sys_error_handler()
holds core->lock across pm_runtime_put_sync() and pm_runtime_get_sync().
Serializing dev_pm_opp_set_rate() with a dedicated lock or holding a
runtime PM reference around venus_pm_load_scale() would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-msm8937=
-venus-v3-0-9e01cb0176b4@proton.me?part=3D3
