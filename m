Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895255;
	b=PzC8lC4LxSJuDFn4lV54ZO/0/kEgJ3gP6lnB7R1VOKkmBDVZa//L35DxGWOfT9uDlsrp
	 vppq2HuK6B05KiQx7qvS78KSHwC6t+SWxLyNLo4HWxt3DxfKPZenK9rvmSTgUrnmgbi2B
	 s+F+1ThxDKJ/V37WV5hMPa+y/hqdAdlqBGKGCWr6ciBDAikAuxg457/FNWmEe/+kGLUJS
	 wO9GZpBxHBCYB6lEjlwsAce1Pld3oyZxzK1MlzLwKACEmPeUs0RZVnDLmfYe7o9YxXncc
	 l0rlmiktiQ6J6RTbGpie8FWePbdo33Rkt9XX3iAkxG0ifmsuE/UJtFupOisKg7hEHVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CFSMxg4RT/Kd2l6v3HURXi9OJu4zMVsfbfmRzW1x3GE=;
	b=KDkkZpXYY33K9Qa/8d41Md67emp2E3+iCCkZYg7ivUCu/2LsyzJGSMbz2sGT2/702XQl
	 IuwFyLKnVMJVKcSBPOEo8Gx/+dp4zy053Z+Uc8Wldoh4nGru5x9qk57W77RMZUpM+yIIL
	 3YEI1QvPZbHKH3t3mcxK+Z+px1kEp0i5W/7KsAqbDBxPRjeq83v7Ljc4+AFLKD/fSSJTJ
	 fzB0ubwQ93aBn2KdAd2bNB56lPhmrbUrrpmsUSHIVGohk7na/Sp6p1L0mzdbEUZtjUFDR
	 n84OQ2KG/U28R8lWuQ6AhbFHosK6rtPUquREhe2MxK652MQjEGJQfItzrMJDtoT3ezA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAnJQjlP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F36B606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAnJQjlP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA9421F00A04;
	Thu, 10 Dec 2026 09:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895255;
	bh=CFSMxg4RT/Kd2l6v3HURXi9OJu4zMVsfbfmRzW1x3GE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kAnJQjlPaz8TLnQNboEaZa+JwQz0wOGBGN7O0PeJbKITd0ndzJLidGXorQCrZgp40
	 FNZ/kMdWmx9KOTD96GQPv1x8Z54iAEPzboWlQkk+h9jeujC4P5Y2UJaIhHa7YOURvw
	 bjmieHOSPGY5ktJgkNZlhszX84nCY8/yZ2BAabLoiXIMKXztm7KOFO5QcHktMRzPi6
	 wprnr0Q1udptI4bQfl6q2XCYAEB8kIqT86V4CWqGdYxTA70vyQMoYHiIZfdtZCqTvc
	 nFaKGaCcXl+WOy6+ok6ZoEWeFfTqDZf3dMw260I2LfyOH7D4zEJxyUTWQEZvqnYixf
	 dEqPBuu1QG4EQ==
Message-ID: <sashiko-outbox-260680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 5/8] qcom-tgu: Add TGU decode support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Songwei Chai" <songwei.chai@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210092122.288828-6-songwei.chai@oss.qualcomm.com>
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-6-songwei.chai@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 09:34:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] qcom-tgu: silent 64-to-32-bit truncation in
  tgu_dataset_store()
- [Low] qcom-tgu: PM refcount leak on sysfs_create_groups() failure in
  tgu_probe()
--

commit b8eb4c10ce82e0f758d21d00e973a8f4fc88b2cd
Author: Songwei Chai <songwei.chai@oss.qualcomm.com>

qcom-tgu: Add TGU decode support

This commit adds support for TGU condition decode registers, exposing
step[0:7]_condition_decode/reg[0:3] sysfs attributes and programming them
when enabling the TGU.

> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
> index c3cfd0e1e009c..99bef7f94026d 100644
> --- a/drivers/hwtracing/qcom/tgu.c
> +++ b/drivers/hwtracing/qcom/tgu.c

[ ... ]

> @@ -73,12 +103,30 @@ static ssize_t tgu_dataset_store(struct device *dev,
> =20
>  	guard(mutex)(&tgu_drvdata->lock);
>  	index =3D calculate_array_location(tgu_drvdata, tgu_attr->step_index,
> -					 tgu_attr->priority,
> +					 tgu_attr->operation_index,
>  					 tgu_attr->reg_num);
> =20
> -	tgu_drvdata->priority[index] =3D val;
> +	if (index =3D=3D -EINVAL)
> +		return index;
> +
> +	switch (tgu_attr->operation_index) {
> +	case TGU_PRIORITY0:
> +	case TGU_PRIORITY1:
> +	case TGU_PRIORITY2:
> +	case TGU_PRIORITY3:
> +		tgu_drvdata->priority[index] =3D val;
> +		ret =3D size;
> +		break;
> +	case TGU_CONDITION_DECODE:
> +		tgu_drvdata->condition_decode[index] =3D val;
> +		ret =3D size;
> +		break;
> +	default:
> +		ret =3D -EINVAL;
> +		break;
> +	}
> =20
> -	return size;
> +	return ret;
>  }

[Severity: Medium]
Can tgu_dataset_store() silently truncate values larger than U32_MAX on
64-bit kernels?

tgu_dataset_store() parses input into an unsigned long with kstrtoul() and
stores it in 32-bit unsigned int arrays.  On 64-bit builds, writing a value
above U32_MAX (such as 0x100000000) silently drops the upper 32 bits,
succeeds instead of returning -ERANGE, and programs the truncated value.

Using kstrtou32() or kstrtouint() would reject out-of-range values
consistently on 32-bit and 64-bit kernels.

[ ... ]

> @@ -341,6 +471,18 @@ static int tgu_probe(struct amba_device *adev, const=
 struct amba_id *id)
> =20
>  	tgu_set_dev_caps(drvdata);
> =20
> +	/* Initialize all condition decode registers to NOT */
> +	for (step =3D 0; step < drvdata->num_step; step++) {
> +		for (reg =3D 0; reg < drvdata->num_condition_decode; reg++) {
> +			index =3D calculate_array_location(drvdata, step,
> +							  TGU_CONDITION_DECODE, reg);
> +			if (index =3D=3D -EINVAL)
> +				return index;
> +
> +			drvdata->condition_decode[index] =3D TGU_CONDITION_DECODE_NOT;
> +		}
> +	}
> +
>  	drvdata->enabled =3D false;
> =20
>  	ret =3D sysfs_create_groups(&dev->kobj, tgu_attr_groups);

[Severity: Low]
Does tgu_probe() leak a PM runtime reference and leave TGU_CONTROL enabled
if sysfs_create_groups() fails after a concurrent enable?

tgu_attr_groups lists tgu_common_grp (containing enable) first, before the
priority and condition_decode groups.  Because amba_device_add() has already
registered the device, enable is writable as soon as tgu_common_grp is
created:

CPU0                                CPU1
tgu_probe()
  sysfs_create_groups()
    creates tgu_common_grp
    creating later groups...
                                    tgu_enable_store("1")
                                      pm_runtime_resume_and_get(dev)
                                      tgu_enable()
                                        writel(1, TGU_CONTROL)
                                        drvdata->enabled =3D true
    group creation fails (-ENOMEM)
    removes earlier groups
  return ret                        <-- TGU enabled, PM refcount leaked
amba_probe()
  pm_runtime_put_noidle(dev)        (only drops amba_probe's own ref)
  amba_put_disable_pclk()

On failure, tgu_probe() returns immediately without checking
drvdata->enabled, disabling the hardware, or calling pm_runtime_put_sync(),
leaving dev->power.usage_count leaked on the persistent AMBA device and
preventing runtime suspend if re-probed.

Unwinding drvdata->enabled under drvdata->lock when sysfs_create_groups()
fails, as tgu_remove() does, would avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210092122.2888=
28-1-songwei.chai@oss.qualcomm.com?part=3D5
