Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463183;
	b=1I9FZG2kpBtyMP4DaFFlHP7K5Qjkk0HrOQfIh+FgFYfTBbsgk6mwYaHBHUcGrZAM+mM8
	 QlJT9kie3HlG1rbntluCjuuoqzyyHT3ZKWx7cWX3ZoFFlRl86O0AdirR4z7JnCctMki6M
	 SchvsdJosnkmi9BkrUy3CGonCMmdQaMcJmIM2oTiy54lM2bsyiXCSFePkb/F1ecmtiney
	 xZu85SeVABKOQJNfpy4ReG3aPjvpJp4/uc5QLZ42IwtJG4b0V4ZN0flt7SfROClT5X3Ua
	 YXHWko1O9Pzlhu+p5k3mvpIhgbwpFZPoO7jTszeJFaanIMwOOPfnBYerW8SbVXo9Ang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xrCX7G3JkUKBk1X1THfaiGtlRbHTqK7PtG9Uyromp7g=;
	b=hQs7ec6wiDf/z4UlKy+7KJaTbURyzcJCjwJx3DjCuIcmAeiarVpOuCKLcHYAy5mkinkn
	 aiSR/kMd1JSnmCMewkSu0wult2XQEpZRtXgFyT5TXe1UYZciurRpAND5Q7v/gxkPLRZUo
	 VkvPLLQ1L9ydjQmhtwhdynN58XbDKzPPvI0ZdIIBPQjoBgA8Kz35qTYC+Hi98iVqmVC4j
	 DkRRlZ/81w6hKBrqhTGqWsV48+sLutc2grheU+uvWva6pe+RQwR1Fz1JH3eHi4MYkNBQ5
	 Ewyqgdd2bkXZyEr73hA7lMq9KvxvHwPkN7Bi9PaiPIr6P7phUf4Qej4Ke3ZcYEW4FNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyspRcmu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5AE606A31F;
	Mon, 28 Dec 2026 13:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyspRcmu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37481F000D9;
	Mon, 28 Dec 2026 13:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463183;
	bh=xrCX7G3JkUKBk1X1THfaiGtlRbHTqK7PtG9Uyromp7g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HyspRcmuwZOUmCHtfESF9p0VRd76KRfq69PCZKusrQ8Z/ZtfMvX6JVmBBIUCV6kZ3
	 yIM92G6PBkjIKpRQ7HX0ul0rtNF9A9vzZBF9D8ZAKfxkB8btgMl1L+1Pp6hjj4nwV8
	 gC2RanC7RhRULA1zocqzB2y+UB8/wPx7mzL2d1/1DXE2T2DlMkA7VvKZUVDhAy6epm
	 k7CCtkWa/t9Ql8dYjhnUed1ofOJGBca6WwNrUamy43pB2fGiU+tKwFUN2sZJx3teNo
	 QZN6XOfNurOofOHiPJbkWQbGC+co4THlEeXMRJZM2RwAFiMBfp8/UvPbJGS/r2OB/q
	 Y81IanG7SHqfQ==
Message-ID: <sashiko-outbox-290420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228125528.482525-5-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
 <20261228125528.482525-5-robimarko@gmail.com>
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
Date: Mon, 28 Dec 2026 13:06:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cpufreq: qcom: private links.status and device_lock in
  qcom_cpufreq_link_cpr()
--

commit d4929e54a970c5861d2da068c626e3953d009d18
Author: Robert Marko <robimarko@gmail.com>

cpufreq: qcom: detach IPQ CPUs before CPRv4 removal

This commit adds a device link from the qcom-cpufreq platform device to
the IPQ8074 CPRv4 provider during probe so that CPU power domains are
detached before the CPR provider is removed.

> diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-=
cpufreq-nvmem.c
> index 74abb3f47081a..1b9b8c154a50d 100644
> --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c

[ ... ]

> @@ -487,6 +491,51 @@ static void qcom_cpufreq_suspend_pd_devs(struct qcom=
_cpufreq_drv *drv, unsigned
>  		device_set_awake_path(pd_list->pd_devs[i]);
>  }
> =20
> +/*
> + * The domain attachments belong to the CPUs, but this driver tears them
> + * down. Order its removal before the shared IPQ CPR provider disappears.
> + */
> +static int qcom_cpufreq_link_cpr(struct device *dev, struct device_node =
*cpu)
> +{

[ ... ]

> +	/*
> +	 * Hold the CPR device lock until the link protects the provider.
> +	 * device_is_bound() stays true while the core drops the lock to
> +	 * unbind consumers, so check for an unbind already in progress.
> +	 */
> +	guard(device)(&cpr->dev);
> +	if (cpr->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> +		return driver_deferred_probe_check_state(dev);
> +
> +	if (!device_link_add(dev, &cpr->dev, DL_FLAG_AUTOPROBE_CONSUMER))
> +		return -EINVAL;

[Severity: Low]
Should qcom_cpufreq_link_cpr() be reading cpr->dev.links.status directly
and taking the supplier's device lock during consumer probe?

dev->links.status is private driver-core state maintained under
device_links_write_lock() in drivers/base/core.c.  Taking the supplier's
device_lock() during consumer probe and calling device_link_add() under
both locks couples this driver to internal driver-core locking.

As noted in drivers/net/pcs/pcs-xpcs-rk.c:rk_xpcs_create(), driver-core
discourages taking a supplier's device_lock() or reading managed link
state on a consumer probe path.  If atomic supplier-bound checking with
link creation is needed, it should use a driver-core helper or flag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125528.4825=
25-1-robimarko@gmail.com?part=3D4
