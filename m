Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985975;
	b=JBHDCwLMEsEC1yYC5cM/wfgdQTgrkbqLFhLeMsZpr0f2fhjDHLQLGHbLyvfNP5CR5Nez
	 j9MV7c0quG++43PVDE/uqtsXXBucHjZg6iXBv+Vex7PSJp9ebPbrBJKr/hLz57/jbu3SK
	 H17QLzN7qDx0cv1LJKKb6cXd3PZDgExA2wcDA38R9flINJvOojbUHe6nYk1rDzdeaSwwQ
	 SEF/XbNXGL+U3dFY6hh68Hisi9+kUnfzJfIobYp9BqX8VI2dRSLXotc71Xjn2WlFSyxw9
	 jNMqUj5g8Qi3OVUth+7tH+YSq5fjgHllJpRrI0yOOYy9PX94ZZ0nrryJTTzv5Sp4XEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985975;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6TOZHtAoDkCPFun6+inRuXDRF9rAeipwtK0unz0Q4/M=;
	b=I4z2gjEPpX/YTa/NZgogS0Z8ZMNY24AqruBSQlhlinNtzqQeHHP7yC9kWhzbn7KzuAen
	 c+HaNeXd/zSQ1m7+Uj8iKadXG13suWv9ahKHDgy9BjwzD9bf5P4jSBLFZJs6ZGxJk9ZkD
	 qsNo2MdOCaFMYNYx135WbKIEtYXsXFjq9Vr8QG6dx7D651UOhLsAphA3XL8cEBY0Q2TYn
	 bIbOZ7H3kAS7KnOZyNCitWeycIYQ9dGTtPbPe9r4z4w4uzawIoYoZikAoqjunP8Ue0Le9
	 nyn3o1gd+F4RrYc3u5lYp/uiylZPeHnz69K4m3o3MnZyyHPH2FpJVXFpq81zn+qpPBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyEHHduQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2DA606A31A;
	Wed, 23 Dec 2026 00:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyEHHduQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCC711F000D9;
	Wed, 23 Dec 2026 00:32:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985975;
	bh=6TOZHtAoDkCPFun6+inRuXDRF9rAeipwtK0unz0Q4/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GyEHHduQZg3wrNNUZm9jtZCHLaQeU6dn9Zp3hVcUaYC2InfKzsdGZ80ugxys/+mUt
	 UrddN5v/Z3onrTlaGA2xzkWDyB3rmQSsUDMPLiRXXCEReK8f3l5SgndDNoihBkDLPY
	 iW6KHRskWjm93C4C7VVDpgcJJE5FJR8U0iqC4rHU3RMmL9xfjtMOD6KVTToLQyp2KB
	 IFFU9EZT7oIbkD8MampHWHkFuOLqENiwNv3rvygnuSkCVoBduNlXbd0SnDV+EVh2LZ
	 t+HL+nr6rWMnu40aq7Ur01ZmoRTAgOrrMWmlxdfZVv9bMf7uhil1/PyiIAN7dEMc1F
	 GaBL6ZDSiMpTQ==
Message-ID: <sashiko-outbox-285195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/14] arm64: dts: qcom: sm8150: wire LMh interrupts to
 cpufreq
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-8-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-8-5ac11efbcc23@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:32:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: sm8150: LMh IRQs drop cpufreq on CPUs 0-6 if
  LMh defers
- [High] cpufreq: qcom-hw: dangling data->policy UAF in
  qcom_cpufreq_hw_recalc_rate()
--

commit 2fc70fbb9d0962e8630d50d3cefe0c92b761ff17
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: sm8150: wire LMh interrupts to cpufreq

This commit wires the LMh cluster 0 and cluster 1 interrupts to the
cpufreq_hw node on SM8150 so the cpufreq driver can observe hardware
thermal throttling.

> diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/q=
com/sm8150.dtsi
> index 5bf385abb1e69..0b7d3faf27340 100644
> --- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
> @@ -4589,6 +4589,8 @@ cpufreq_hw: cpufreq@18323000 {
>  			reg-names =3D "freq-domain0", "freq-domain1",
>  				    "freq-domain2";
> =20
> +			interrupts-extended =3D <&lmh_cluster0 0>, <&lmh_cluster1 0>;
> +
>  			clocks =3D <&rpmhcc RPMH_CXO_CLK>, <&gcc GPLL0>;
>  			clock-names =3D "xo", "alternate";

[Severity: High]
Can this leave CPUs 0-6 permanently without cpufreq when qcom-lmh is not
bound before qcom-cpufreq-hw probes?

arm64 defconfig builds CONFIG_ARM_QCOM_CPUFREQ_HW=3Dy and CONFIG_QCOM_LMH=
=3Dm.
fw_devlink treats interrupts-extended as a mandatory supplier, stalling
cpufreq_hw probe until qcom-lmh.ko loads or deferred_probe_timeout
expires.

Once probe runs without qcom-lmh, qcom_cpufreq_hw_lmh_init() returns
-EPROBE_DEFER for domains 0 and 1 (CPUs 0-6), while domain 2 (CPU 7) has
no interrupt entry so platform_get_irq_optional() returns -ENXIO and
succeeds.

Because subsys_interface_register() ignores per-CPU errors and CPU 7
populates cpufreq_policy_list, cpufreq_register_driver() returns 0 and
binds cpufreq_hw.  CPUs 0-6 then lose frequency scaling for the rest of
uptime, even if qcom-lmh.ko is loaded later.

[Severity: High]
Does that partial probe also expose a use-after-free on data->policy in
qcom_cpufreq_hw_recalc_rate()?

qcom_cpufreq_hw_driver_probe() registers the qcom_cpufreq0..2 clocks
before calling cpufreq_register_driver().  In qcom_cpufreq_hw_cpu_init(),
data->policy is stored before qcom_cpufreq_hw_lmh_init() and is not
cleared on failure:

drivers/cpufreq/qcom-cpufreq-hw.c:qcom_cpufreq_hw_cpu_init() {
	...
	data->policy =3D policy;
	...
	return qcom_cpufreq_hw_lmh_init(policy, index);
}

When domains 0 and 1 fail with -EPROBE_DEFER, cpufreq_online() frees
policy via cpufreq_policy_free(), leaving data->policy dangling.  Because
domain 2 succeeds, probe returns 0 and qcom_cpufreq0 and qcom_cpufreq1
remain registered.

Any later clk_get_rate() or debugfs clk_summary read on those clocks calls
qcom_cpufreq_hw_recalc_rate() -> __qcom_cpufreq_hw_get(data->policy) and
dereferences the freed policy->driver_data and policy->freq_table.
qcom_cpufreq_hw_cpu_exit() also leaves data->policy set on driver removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom-cpufr=
eq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com?part=3D8
