Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986269;
	b=Iwx7/oWjhQLcX+aSv6tJ9rz6hbvGD0Xfm07GIIXcOyPgFYkkQvT5gP4KQ6oL8XbZQ9oc
	 yd+bQ2Dxwr3mexvYVOIpSWR8QtmclHzeSeteyGGOgtum2d0VUxYf0apEXxpXU2HvURedv
	 lZcxZ8L3hDBqROe5pQqv/Hndfp7wkFeAHh8miGkYyIN4TIopAIDVTmSbsIAm+zkIv2nGD
	 JQ1Tewx2x+4foTTTMr4UsL8CzhBH6xTwp3vyczj5u8EM0HAaFaGlaI91g9jTnB7eYhi1o
	 g7217uWFGaWYj4bLp1YDw1+U89ijxMukUXdw6XPKMW//Vs4k3A4mwLNQR1EhoO+Dfbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1CayWtDEud8i9k1n7Y/0cXrk27LhPOh6b5t/FK2PvaY=;
	b=RC+DfsUgWvGNMuIYEmcbmYngSIHuyHHnaDeKV4ruKbQpGlnI5fun7Vcdtq0tnNRHVQ2V
	 aTvR0+lBL5ZSqgSB/TpY3gFpS8n1QA1FasSueAn6sf1nOk32yOf2IE7/Tz3lbKTRsWbSv
	 dEmeKj1T0s9tkUix5H4NMS1OFzeNtP59PI3elLxKpcs1edOqniLM6SdUIXiKjZhsXkrLD
	 iHvyM/0U5DmF9059f0ehhR6zLUpoAwBAUpwcgsNsNNzFJG0x1SNy2aLDSaGfV3Bi+zxEE
	 HmACnL5ryoWFvpnHl9l+DaGSn+XTK5O5k7kVIWWjyYQgbgT1utNAC4sIboV+dAzlwNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTRRfzD5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559C1606A31A;
	Wed, 23 Dec 2026 00:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTRRfzD5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F415B1F000D9;
	Wed, 23 Dec 2026 00:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986269;
	bh=1CayWtDEud8i9k1n7Y/0cXrk27LhPOh6b5t/FK2PvaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hTRRfzD5ng4BeS7F28OxP0jpqu4giNhvpEQ+R7SlddhSF2aHbiOp+Rmnb4G8nZlUD
	 2wRKhqPY0LEJZuTuz0AwX0ZS2Rfq0XN0Ok5iWpYi6E+sM4hk9CNPnhbcOYolXrRiC8
	 2XI9/twmvMGTvr5zcQz4ccGZl3/uZ+2CobDwwMFSrDYR3ux/WGPjsLUWt+X/y0smkF
	 ECA9KQ5tnCVsV4kdkwtlPy00fFQWSvKTYz7qoM+V8cRzukqGMPXmE4NwoAGiwbCNcU
	 XzN1bSfoyDup/DAeINVGTp4jVRsYQ4AXE1B4FHM9Z9xMtjv95duML7SMwo/c9UZIsN
	 Ur5InqwGPuW+g==
Message-ID: <sashiko-outbox-285210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/14] cpufreq: qcom-cpufreq-hw: don't report boost
 fallbacks as HW pressure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-4-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-4-5ac11efbcc23@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:37:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] cpufreq: qcom-cpufreq-hw: boost-fallback clamp is a no-op for HW
  pressure
- [Low] cpufreq: qcom-cpufreq-hw: last_non_boost_freq not reset before
  max() scan
--

commit 8f8b99a53c805f415744193131528b3916a2aaaf
Author: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>

cpufreq: qcom-cpufreq-hw: don't report boost fallbacks as HW pressure

This commit records the highest non-boost frequency from the hardware LUT
in qcom_cpufreq_hw_read_lut() and clamps throttled_freq to
policy->cpuinfo.max_freq in qcom_lmh_dcvs_notify() whenever the throttled
frequency is at or above that value.

> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpu=
freq-hw.c
> index 8c060c5e8f88d..03079d213cd0c 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c

[ ... ]

> @@ -315,6 +316,12 @@ static int qcom_cpufreq_hw_read_lut(struct device *c=
pu_dev,
> =20
>  	table[i].frequency =3D CPUFREQ_TABLE_END;
>  	policy->freq_table =3D table;
> +
> +	cpufreq_for_each_valid_entry(pos, table)
> +		if (!(pos->flags & CPUFREQ_BOOST_FREQ))
> +			drv_data->last_non_boost_freq =3D max(drv_data->last_non_boost_freq,
> +							    pos->frequency);
> +
>  	dev_pm_opp_set_sharing_cpus(cpu_dev, policy->cpus);

[Severity: Low]
Should drv_data->last_non_boost_freq be reset to 0 before this loop?

qcom_cpufreq.data is allocated once at probe and reused across policy
exit/init cycles, such as after a failed cpufreq_driver->online().  If
qcom_cpufreq_update_opp() fails on the highest non-boost row on re-init,
last_non_boost_freq keeps the stale value from the previous init.

[ ... ]

> @@ -387,6 +394,9 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufreq_=
data *data)
>  		throttled_freq =3D policy->cpuinfo.max_freq;
>  		enable_irq(data->throttle_irq);
>  	} else {
> +		if (throttled_freq >=3D data->last_non_boost_freq)
> +			throttled_freq =3D policy->cpuinfo.max_freq;
> +
>  		mod_delayed_work(system_highpri_wq, &data->throttle_work,
>  				 msecs_to_jiffies(10));
>  	}

[Severity: Low]
Does this clamp have any effect on the HW pressure reported to the
scheduler?

The clamped throttled_freq is only passed to arch_update_hw_pressure(),
which maps to topology_update_hw_pressure() on ARM and ARM64.  That
function compares capped_freq against arch_scale_freq_ref(cpu) and already
reports zero pressure whenever capped_freq >=3D arch_scale_freq_ref(cpu).

init_cpu_capacity_callback() sets capacity_freq_ref from
policy->cpuinfo.max_freq on CPUFREQ_CREATE_POLICY, before
policy_set_boost() runs in cpufreq_online().  Since policy->boost_enabled
is still false then, arch_scale_freq_ref(cpu) is already last_non_boost_fre=
q.

Boost fallbacks at or above last_non_boost_freq therefore already report
zero HW pressure without this patch, leaving last_non_boost_freq and this
clamp redundant and the commit message inaccurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom-cpufr=
eq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com?part=3D4
