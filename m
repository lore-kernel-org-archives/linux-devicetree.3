Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985852;
	b=TRFgD0NioHryTBHPoaBCdd2uS3GbN7Z/IOsFK6DAsduTZ6n06MOHwlJFZ03IWiDYssUQ
	 qcNyEyB/JU5UP6NA0ecFr88kjKhwog6i1m9Rj+uBNJuqmhTkRCwL5/5dXEwK36Bel57jS
	 bKcxql7Nm7byUQInv7eHqPLrBCVUchh4JtBDnh/GkUB/KZ+8h1WGVb8PlskcQSSlbdocd
	 a5K184rPKdqtThadMUO+dY8KRiZ4riUQbBW3iARDiWnFs/TGEz3Qbf6YosS9HY1bnh9dT
	 eg9YVtNx/C5BIyzB9PG7Nl4Bcx3IqDLF/EGyAMw2L9jhKHGbAGxg0pqD5njNf6seRXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985852;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eoPkTjzn/zHCGI5t/OJLH96yq/xlL5NV0mrW07HdLXA=;
	b=L6RI1hQYapNLpCPqT37ef/+zWcu9K1RcAjPZAAAL2c2HEc3CxPyFeMT6KgRJkNdLmZ2M
	 LmU7DtI/8XBHDlw0i00/Qi3Uasnwkavb6fE/obhtSepg6ZmzzQU5lgmO2qSP6m+blLmZW
	 Uo3NpB6VXgUn6hYM0mZlyMKGaAwDA9poTPHaKHVvRsJdyumrdT4rQ21c8ftllw+8TEbSw
	 pog4Fs2wbBixxWRkAU73r204lvZVCmidq+oamRDqbMao+q47pZY9gunUW+C9yzlBGjkGj
	 gwbTzUGzGVl72rrVr/GikbUULuLXtzT9fCmBStxHO+0nq66KZh44r4tP3qSLw/51w9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVoH086u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18183606A333;
	Wed, 23 Dec 2026 00:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVoH086u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750831F000D9;
	Wed, 23 Dec 2026 00:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985851;
	bh=eoPkTjzn/zHCGI5t/OJLH96yq/xlL5NV0mrW07HdLXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iVoH086uGBHlCFzfHjNhbGvnDCjPsuEdd7hayX3BXBGwNFy6l+/o6mRL+5ZXOe62R
	 1Y6bAD9azN/qPpTz9eqKYsyeoYaG/BS3aCvOiopwxM+pnhf47Gf2IKdd/biUuZnpEn
	 ks/XtTU+MJ+TqlIZkkKAms4lFCnjT6LeUnrpYd190IaxSWzuF2sLDU1ODW5H5YZYW3
	 bBiujZBHjmSi6GtYNu5PeDs3iXxtk1QkuHpo3iTmHXqkBDEn+/pleYTzOQU0qM8DzC
	 xkDA0ezz0QDvLUkYrQdMIhu5R2wMpdXj7Zyqr2MflEf0RAvGotrDQhgMMABotndbX5
	 3grBcDhv+rFMg==
Message-ID: <sashiko-outbox-285188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/14] cpufreq: qcom-cpufreq-hw: clear hw pressure when
 throttling ends
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-1-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-1-5ac11efbcc23@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:30:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cpufreq: qcom-cpufreq-hw: zeroed HW pressure when first
  cluster CPU is offline
--

commit 37dd3872310c0a4fa2af79001acca91013d0a5f3
Author: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>

cpufreq: qcom-cpufreq-hw: clear hw pressure when throttling ends

This commit moves the arch_update_hw_pressure() call in
qcom_lmh_dcvs_notify() after the end-of-throttling check and resets
throttled_freq to policy->cpuinfo.max_freq when polling stops.

> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpu=
freq-hw.c
> index 2f731ec31774d..8c9e5017278de 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -353,9 +353,6 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufreq_=
data *data)
> =20
>  	throttled_freq =3D freq_hz / HZ_PER_KHZ;
> =20
> -	/* Update HW pressure (the boost frequencies are accepted) */
> -	arch_update_hw_pressure(policy->related_cpus, throttled_freq);
> -
>  	/*
>  	 * In the unlikely case policy is unregistered do not enable
>  	 * polling or h/w interrupt
> @@ -368,11 +365,16 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufre=
q_data *data)
>  	 * If h/w throttled frequency is higher than what cpufreq has requested
>  	 * for, then stop polling and switch back to interrupt mechanism.
>  	 */
> -	if (throttled_freq >=3D qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu)))
> +	if (throttled_freq >=3D qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu))=
) {
> +		throttled_freq =3D policy->cpuinfo.max_freq;
>  		enable_irq(data->throttle_irq);
> -	else
> +	} else {
>  		mod_delayed_work(system_highpri_wq, &data->throttle_work,
>  				 msecs_to_jiffies(10));
> +	}
> +
> +	/* Update HW pressure (the boost frequencies are accepted) */
> +	arch_update_hw_pressure(policy->related_cpus, throttled_freq);

[Severity: Medium]
Can this clear hardware pressure during active throttling when the first
CPU in the cluster is offline?

qcom_lmh_dcvs_notify() picks cpu =3D cpumask_first(policy->related_cpus).
When that CPU is offlined while sibling CPUs remain online,
__cpufreq_offline() clears it from policy->cpus without taking the policy
offline, so LMh throttling stays active.

cpufreq_cpu_get_raw(cpu) then returns NULL and qcom_cpufreq_get_freq(NULL)
returns 0, making throttled_freq >=3D 0 always true.  That overwrites
throttled_freq with policy->cpuinfo.max_freq, reporting zero pressure to
the scheduler and re-enabling throttle_irq instead of polling.

Previously arch_update_hw_pressure() ran before this branch, so the
throttled frequency was still reported.  Passing policy directly to
qcom_cpufreq_get_freq(policy) avoids the broken lookup, since data->policy
is already guarded by data->cancel_throttle under data->throttle_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom-cpufr=
eq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com?part=3D1
