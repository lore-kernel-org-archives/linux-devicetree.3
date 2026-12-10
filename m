Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895296;
	b=trhHy0yqXWIm4Ku51iFPgxZoUaH4nCWdwVkxojbjLoP9HUi+N61UOsuga+vXH3Cb9zmw
	 NscvHWOX7Oee0kCEG1ed3wIB7N6m6CP3u66U+5pFqh4caOFjXG1F4x1dtBo6KfBjMgo7T
	 KoQmHfpiY7c6MEKJX3kmsrn3RquompZEoxE3/vOtA4S/1t+szbmu0G344tL5Nvhc6YjfS
	 RT5JxT8wd5mhFF2G0WgjFTm11JdKbtO4D6MDX1PP34oLTwKC5KYnqeJq5t1Ce8lCKYZwN
	 42MT4cTMODGB0MX4tNsnMxPsuhCEnArZ3Wvb0GSbl54xz0In7oA0IF6dleq6MZEDBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xnMad2nXUDHb6RUFf7LFM0x4QyDhecmgu2xPdOW5qwo=;
	b=tKwhhZhKLWBJYWPl1OomSY1ExYBtQn6tZyEGNQEDFXlAdPFYT9nxeuPVBlX4N7IjAmDT
	 kLL7GRrEf9ssgg5CYukQlr4H/ri48/QoIiR1noK805v/bSMbrYTiwPNeAEkpc1nz0X9UT
	 2tE1V5kXgz8JJWMrUoJ0hTxzAE8vujQ3gpZs02Mt2jYt3Au/e+Wd68qm0a7Ec6Vbztpzh
	 09oJl0T0PquIbXSmOB0tqPwkL6FfdccjIEUELSp37XxinF1M8+Jvjz6+fYH9+Xsm4S06B
	 b339KLv9TfuPEeo371g6mzZXpIhHezSY8LQWgTwz6srKiWrndb7QWPLLXJVEByDc6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZPtYSlj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6E7606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZPtYSlj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1FE61F0092B;
	Thu, 10 Dec 2026 09:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895295;
	bh=xnMad2nXUDHb6RUFf7LFM0x4QyDhecmgu2xPdOW5qwo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nZPtYSljkTI2tZdVDFR3lOmHUp1SS6EjDKhtqdZ+NEz+/veS76ErXRXuHG5ceZN35
	 mRkgTiEazgaU1L5i/RLy5Wl9dmNZS/YT2birHxrvfavardUM5OSJmSFXm0/wubWKzX
	 rl3bzSlmnJMQTcYd5kIzHmrz6LCGmQv7B8QV/gb8Y+6GVKSWqxhtu16CnGnCnMWlHv
	 5rbLhnWSIHn6MvPJPaguIwZnfNwX4HHGcslwffa1oRtdduV2zpw2DhN7QktvOBXDYD
	 LOQ3D5l3nJndXgmsOGoxFEgPk355uqGblN/CuQLCaMRFYt/rmi7bqBbaDCBAYFMJEW
	 DvTop7VZFoOoA==
Message-ID: <sashiko-outbox-260682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 7/8] qcom-tgu: Add timer/counter functionality for
 TGU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Songwei Chai" <songwei.chai@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210092122.288828-8-songwei.chai@oss.qualcomm.com>
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-8-songwei.chai@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 09:34:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] qcom-tgu: tgu_dataset_store() silently truncates 64-bit input
  to 32-bit
- [Low] qcom-tgu: tgu_set_dev_caps() collapses DEVID2 timer/counter
  fields into counts
--

commit f15be7011caa3a1c6c24334e487c8befcaf34a39
Author: Songwei Chai <songwei.chai@oss.qualcomm.com>

qcom-tgu: Add timer/counter functionality for TGU

This commit adds per-step timer and counter support to the Qualcomm TGU
driver, including DEVID2 capability discovery, sysfs attributes, register
flushing on enable, and ABI documentation.

> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
> index 373b7d8865a2a..6ec8373762bf6 100644
> --- a/drivers/hwtracing/qcom/tgu.c
> +++ b/drivers/hwtracing/qcom/tgu.c

[ ... ]

> @@ -150,6 +160,14 @@ static ssize_t tgu_dataset_store(struct device *dev,
>  		tgu_drvdata->condition_select[index] =3D val;
>  		ret =3D size;
>  		break;
> +	case TGU_TIMER:
> +		tgu_drvdata->timer[index] =3D val;
> +		ret =3D size;
> +		break;
> +	case TGU_COUNTER:
> +		tgu_drvdata->counter[index] =3D val;
> +		ret =3D size;
> +		break;

[Severity: Medium]
Can writing a value larger than U32_MAX to timer[] or counter[] silently
truncate it on 64-bit systems?

tgu_dataset_store() parses buf into an unsigned long with kstrtoul(), so
a value like 0x100000000 succeeds while dropping its upper 32 bits when
stored in the 32-bit shadow arrays.  Parsing into a u32 with kstrtou32()
would reject out-of-range input with -ERANGE.

[ ... ]

> @@ -308,6 +363,21 @@ static void tgu_set_dev_caps(struct tgu_drvdata *drv=
data)
>  		num_condition_select =3D TGU_MAX_CONDITION_SELECT;
>  	}
>  	drvdata->num_condition_select =3D num_condition_select;
> +
> +	devid2 =3D readl(drvdata->base + CORESIGHT_DEVID2);
> +
> +	if (TGU_DEVID2_TIMER0(devid2))
> +		num_timers++;
> +	if (TGU_DEVID2_TIMER1(devid2))
> +		num_timers++;
> +
> +	if (TGU_DEVID2_COUNTER0(devid2))
> +		num_counters++;
> +	if (TGU_DEVID2_COUNTER1(devid2))
> +		num_counters++;
> +
> +	drvdata->num_timer =3D num_timers;
> +	drvdata->num_counter =3D num_counters;
>  }

[Severity: Low]
Does collapsing the per-slot DEVID2 fields into num_timer and num_counter
mishandle sparse hardware configurations?

If CORESIGHT_DEVID2 reports TIMER0 as 0 and TIMER1 as non-zero, num_timer
becomes 1.  tgu_node_visible() then exposes reg0 and hides reg1, and
tgu_write_all_hw_regs() writes TIMER_OFFSET(step, 0) instead of the
implemented slot 1 (and likewise for counters).

Tracking implemented slots with a bitmask or per-slot flags would keep
each slot mapped to its hardware register.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210092122.2888=
28-1-songwei.chai@oss.qualcomm.com?part=3D7
