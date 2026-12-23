Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986231;
	b=OReRH4EFXPTj1XMQ0HICgJyD5B1cIhH3X/TkWK9Blwu8WX5olckbTGB00UbVLpRaLMv/
	 NcYR2pIYYWza6uhjOoRHXtRM+PxyfgWNKU8lToutOUktU2RRe7t7DnMD2jp7tzRQFeB4o
	 J7F3zuJO4m3Mr8YNZWvX5OSepFU+r09Sn4xlbBWEDnzinP5pNhEdKwQOO3xe7eFtNZSrf
	 24rkhSm9U6w5tZzfeRa095vbW3xoRv3Kn4zYVWguXAqDtSJX1/gABZTU3DiZCwdx5sIIw
	 Ewimllv1PtySfQQjCxDqlw+VptiE74ZtK0/ky3c6WUxk6G0r/WIOQ7XWPOUwfVEC29A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2H7Wp3tlB5wxgUP3khYy/vOG6dQmpKHeNeFz3EXC4ME=;
	b=oXUE6b7UgBxevob8gj/q9mRSsxzqPiSyNhOgzpBpVU1WUocYM6kbALk3HO4DVf9ZdMhF
	 plGVo071eaMwLxMszggyeBc6LNKeMIZ2UZqEuIGavVTgB5f9UO83ZPuB4gAx+D767Zt/f
	 0MOicgR4cIu1cq1L1NhYeq5dsWq4/4djN0r0gOKxsrzWpyhyjMwrzyv4pv31g1zqq6AfH
	 jc5StacH91klFAjaiJDxDPTZ7dOEgkwJmVSD9WjMd4Xf37lpyEZHlyvJw/QRrKeoUbbHu
	 7JFbuxAS0M1JhlCNsB03g41M+dIPhjt6W9dj0X0ztMn3ZDz5crnPtxBfbp8ozgt+vMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrVLUAvF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BDB606A339;
	Wed, 23 Dec 2026 00:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrVLUAvF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8DC1F000DA;
	Wed, 23 Dec 2026 00:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986231;
	bh=2H7Wp3tlB5wxgUP3khYy/vOG6dQmpKHeNeFz3EXC4ME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lrVLUAvFWzF8YjYBHF2K+f8C68cGQU1E6LuWTcrpGFjeoQ6vbPTV3Cen5AvHYCV4V
	 Oui/rwm5QskzHBKuxW8ER6P5P8XwtNypVtM1aZBiMXIg5km7XiR4fnNC2Fo8JfmOrM
	 Waj3vsWJjxBvMcSqF9Bj2O4zuKlb2ySke5/qR4ZbcsnxxXXWB/tKz58qJV2XAbtAj6
	 TeUixgpBQfDbOvQgMQ0PEjDix/s8YOSFUa+zCwhSmy5uuwuhMLqP0ZLpORzKMsvsEx
	 TJqIbuG8GvCgYpbH9QszF2q9SyBM9JT11xc5UeV+MWVWtYEIcLvOppGuwP/eOwSAaW
	 XqeKEwLgwnR+w==
Message-ID: <sashiko-outbox-285208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/14] cpufreq: qcom-cpufreq-hw: enable boost by default
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-5-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-5-5ac11efbcc23@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:37:11 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] cpufreq: qcom-cpufreq-hw: enabling boost by default permanently
  latches boost
- [Medium] cpufreq: qcom-cpufreq-hw: schedutil cannot select
  default-enabled boost freqs
- [Medium] cpufreq: qcom-cpufreq-hw: continuous 10ms LMh polling on
  boost fallback
- [Medium] cpufreq: qcom-cpufreq-hw: unclamped arch_freq_scale > 1024 on
  non-AMU boost
- [Low] cpufreq: qcom-cpufreq-hw: data race on policy->cpuinfo.max_freq
  in LMh notify
--

commit 310d752735f04b0e41c7d9336e10ff71fe1715cd
Author: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>

cpufreq: qcom-cpufreq-hw: enable boost by default

This commit sets boost_enabled to true in cpufreq_qcom_hw_driver so that
boost frequencies are enabled by default without userspace intervention.

> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpu=
freq-hw.c
> index 03079d213cd0c..9a4781afbbc7f 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -658,6 +658,7 @@ static struct cpufreq_driver cpufreq_qcom_hw_driver =
=3D {
>  	.name		=3D "qcom-cpufreq-hw",
>  	.ready		=3D qcom_cpufreq_ready,
>  	.set_boost	=3D cpufreq_boost_set_sw,
> +	.boost_enabled	=3D true,
>  };

[Severity: High]
Can enabling boost by default with cpufreq_boost_set_sw() permanently latch
policy->cpuinfo.max_freq to the boost frequency?

During cpufreq_online(), policy_set_boost(policy, true) calls
cpufreq_boost_set_sw() -> cpufreq_frequency_table_cpuinfo(), raising
policy->cpuinfo.max_freq and policy->boost_freq_req to the boost frequency.

When userspace later writes 0 to /sys/devices/system/cpu/cpufreq/boost,
cpufreq_frequency_table_cpuinfo() only raises max_freq monotonically:

drivers/cpufreq/freq_table.c:cpufreq_frequency_table_cpuinfo() {
	...
	if (policy->cpuinfo.max_freq < max_freq)
		policy->cpuinfo.max_freq =3D max_freq;
	...
}

Because policy->cpuinfo.max_freq is never lowered, policy_set_boost() passes
the boost frequency to freq_qos_update_request(&policy->boost_freq_req, ...=
).
As a result, cpuinfo_max_freq, scaling_max_freq, and policy->max stay pinned
at the boost frequency even though sysfs reports boost as 0.

[Severity: Medium]
Will schedutil actually select boost frequencies on DT ARM/ARM64 platforms?

In cpufreq_online(), cpufreq_policy_online() runs before policy_set_boost().
While policy->boost_enabled is still false, init_cpu_capacity_callback()
freezes per_cpu(capacity_freq_ref, cpu) to the pre-boost
policy->cpuinfo.max_freq and unregisters itself.

In get_next_freq(), schedutil scales clamped utilization against
get_capacity_ref_freq(policy), which returns that frozen capacity_freq_ref.
CPUs under the default schedutil governor therefore never request boost
frequencies, and capacity_freq_ref mismatches em_init_performance().

[Severity: Medium]
Does selecting a boost frequency on non-AMU SoCs such as SDM845 write an
unclamped arch_freq_scale above SCHED_CAPACITY_SCALE?

Because capacity_freq_ref stays at the pre-boost maximum after
policy_set_boost() raises policy->max, selecting boost calls
topology_set_freq_scale() with cur_freq > max_freq.  Without AMU counters,
it does not clamp the result to 1024 (writing 1083 on SDM845 CPUs 4-7).

On max-capacity cores, update_rq_clock_pelt() then advances rq->clock_pelt
faster than rq_clock_task(rq).  Entering idle resets rq->clock_pelt
backwards so ___update_load_sum() drops PELT updates and decay, while
update_irq_load_avg() and SCHED_DEADLINE over-scale execution runtime.

[Severity: Medium]
Won't enabling boost by default trigger continuous 10 ms LMh polling on
system_highpri_wq during normal multi-core workloads?

When cpufreq requests boost while sibling cores are active, hardware falls
back to data->last_non_boost_freq, keeping throttled_freq below
qcom_cpufreq_get_freq().  In qcom_lmh_dcvs_notify(), the else branch clears
HW pressure but still re-arms throttle_work every 10 ms:

drivers/cpufreq/qcom-cpufreq-hw.c:qcom_lmh_dcvs_notify() {
	...
	} else {
		if (throttled_freq >=3D data->last_non_boost_freq)
			throttled_freq =3D policy->cpuinfo.max_freq;

		mod_delayed_work(system_highpri_wq, &data->throttle_work,
				 msecs_to_jiffies(10));
	}
	...
}

Because CPUs are busy during multi-core boost fallback, deferrable work does
not defer the timer.  This keeps a high-priority kworker running MMIO reads,
OPP lookups, and hw_pressure updates at 100 Hz for the entire workload.

[Severity: Low]
Is there a data race on policy->cpuinfo.max_freq between cpufreq_online()
and qcom_lmh_dcvs_notify() once boost is enabled by default?

CPU0                              kworker
cpufreq_online()
  qcom_cpufreq_ready()
    enable_irq(throttle_irq)
                                  <hardirq> qcom_lmh_dcvs_handle_irq()
                                    schedule throttle_work
  down_write(&policy->rwsem)      qcom_lmh_dcvs_notify()
  policy_set_boost(policy, true)    mutex_lock(&data->throttle_lock)
    ...
      cpuinfo.max_freq =3D max_freq   throttled_freq =3D cpuinfo.max_freq
                                      <-- data race

The writer holds policy->rwsem while qcom_lmh_dcvs_notify() holds only
data->throttle_lock, and neither side uses READ_ONCE() or WRITE_ONCE().
Taking policy->rwsem in qcom_lmh_dcvs_notify() would ABBA deadlock with
qcom_cpufreq_hw_cpu_offline(), so READ_ONCE()/WRITE_ONCE() is needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom-cpufr=
eq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com?part=3D5
