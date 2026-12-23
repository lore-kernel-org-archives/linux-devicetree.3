Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986002;
	b=ahvKBbEpGpQfE4DB51QDg/s6GyicU8uw1I4QdpwVcO7Z3+dJKMvHd7OqzCxi6vBVYy8P
	 h9Un61i8FyRw/pbmNImBDdHgPv1iZZ01Bn9Q2N4jzEh8Ed4mIX957bcxenDdGly9R3LXF
	 dxKKhdK4OmgbTYKV1vgHgZDqlQUw/mDLtlEsM0dzuG/6VsNqk9gR0C4el4aOY/PT73fvm
	 cpyBmV8n6O5YUUWYOHEYU9AkLb+Umvsi/PkH8b1FdOhqa2O1mlA+iOFaYoqA4hvluJ9OF
	 Y4Kg0DR0fCC360fWSDANg8wtjvcw0gzPbuKxtRVqf8mzhjkzHVXtrk7PdqmUB5/8NGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986002;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D2zPL1GninL5Cd/jdCGAFVzNe4N472DX+kPKFpM5cyw=;
	b=G64j1XDPf4BUX1/q2PnR4vs6eQzp1SG1m4wUs7QbXNzEObE+gD33CnRF/QOyvZB2jjS8
	 J6U+vU8Tuevl/JssWI/Sih62J9mYP0Gu7pLVoSYU9SmpEGXTt2gEtEFdLpoZMVrejlwXL
	 S6j56AcVw5Z1V2LnboZgNWkgY1BhAXJHsWLKRZCvzOUbrswEcdH8Y/r5amhfg48lxlJ8X
	 9urnT2ds1UtTvYFoUNTqI6Wme8GMJ9rvcOWEyD0VNvTMU+8K75YToC7aDl2XXXBfpuEA5
	 6n8IuB25wVPZ9AX5MhiEa7KGdXnuIqa02yqe+yBKQCrxso3AeRPzdujQGTH5ETjqoDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsW2SM3w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1C4606A31A;
	Wed, 23 Dec 2026 00:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsW2SM3w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C8901F000D9;
	Wed, 23 Dec 2026 00:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986001;
	bh=D2zPL1GninL5Cd/jdCGAFVzNe4N472DX+kPKFpM5cyw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FsW2SM3wWXnWU/LonE8HIjyxAu/coFM3nUEsJBe1exYnW7dE8NsKc9cIZtm2+vkuT
	 WhGcf/ImNKPgBF849k4+MBARexmeYGEYWzdR8Bo5J31Og1H3e21+O32D5Ozo3DKhUn
	 P9kF/AYjBw4V90j+a5uECwzyDo4LPPguygJUxLvHnI66fyv+y8ASjbN2zg1Qml0ce4
	 LA+V7MOuXTI1ua8JG59xwq7Z8XqJY6hnHjtYPSO6HxPU7JoUYCkV9XO5g+TP1+XhR1
	 Hs8TFtDpdAfyG1HuGXkTio5q6lAGBE9XDzPdPt+GF5VF5j6xnYOPFrH5C1qVQ8Omca
	 +C5iLdh2wX2QQ==
Message-ID: <sashiko-outbox-285196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/14] cpufreq: qcom-cpufreq-hw: report the GPLL0 row at
 its real frequency
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-3-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-3-5ac11efbcc23@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:33:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] cpufreq: qcom-hw: data race on alt_lval from early data->policy
  publish
- [Low] cpufreq: qcom-hw: alt_lval overloads 0 sentinel for LUT_SRC =3D=3D 0
  rows
--

commit 700ca6bd12a3b192016251737519fba8906f541a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

cpufreq: qcom-cpufreq-hw: report the GPLL0 row at its real frequency

This commit records the LUT L value of the GPLL0-sourced row in struct
qcom_cpufreq_data and returns cpu_hw_rate when the domain state register
reports that L value.

> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpu=
freq-hw.c
> index a93277b898364..8c060c5e8f88d 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -62,6 +62,7 @@ struct qcom_cpufreq_data {
>  	struct clk_hw cpu_clk;
> =20
>  	bool per_core_dcvs;
> +	u8 alt_lval;
>  };
> =20
>  static struct {
> @@ -141,6 +142,9 @@ static unsigned long qcom_cpufreq_get_domain_state_fr=
eq(struct qcom_cpufreq_data
>  	lval =3D readl_relaxed(data->base + soc_data->reg_domain_state);
>  	lval =3D (lval >> soc_data->domain_state_lval_shift) & LUT_L_VAL;
> =20
> +	if (data->alt_lval && lval =3D=3D data->alt_lval)
> +		return cpu_hw_rate;
> +
>  	return lval * xo_rate;
>  }

[Severity: Low]
Can a LUT_SRC =3D=3D 0 row have LUT_L_VAL =3D=3D 0?

Because alt_lval is zero-initialized, checking data->alt_lval !=3D 0
overloads 0 as unset even though LUT_L_VAL is GENMASK(7, 0).  If firmware
programs lval as 0 for that row, qcom_cpufreq_get_domain_state_freq()
returns 0 instead of cpu_hw_rate.

Tracking presence with a separate bool or a signed field initialized to -1
would avoid the ambiguity.

> @@ -261,10 +265,12 @@ static int qcom_cpufreq_hw_read_lut(struct device *=
cpu_dev,
>  				      i * soc_data->lut_row_size);
>  		volt =3D FIELD_GET(LUT_VOLT, data) * 1000;
> =20
> -		if (src)
> +		if (src) {
>  			freq =3D xo_rate * lval / 1000;
> -		else
> +		} else {
>  			freq =3D cpu_hw_rate / 1000;
> +			drv_data->alt_lval =3D lval;
> +		}
> =20
>  		if (freq !=3D prev_freq && core_count !=3D LUT_TURBO_IND) {
>  			if (!qcom_cpufreq_update_opp(cpu_dev, freq, volt)) {

[Severity: Low]
Can this write to drv_data->alt_lval race with clk_get_rate()?

qcom_cpufreq_hw_driver_probe() registers data->cpu_clk before
cpufreq_register_driver(), and qcom_cpufreq_hw_cpu_init() assigns
data->policy before qcom_cpufreq_hw_read_lut() and
qcom_cpufreq_hw_lmh_init():

CPU0                              CPU1
qcom_cpufreq_hw_cpu_init()
  data->policy =3D policy
  qcom_cpufreq_hw_read_lut()      clk_get_rate()
    ...                             qcom_cpufreq_hw_recalc_rate()
                                      __qcom_cpufreq_hw_get(data->policy)
                                        qcom_cpufreq_get_domain_state_freq()
    drv_data->alt_lval =3D lval             if (data->alt_lval && ...)
                                            <-- data race

While throttle_irq is still 0, clk_get_rate() enters
qcom_cpufreq_get_domain_state_freq() under clk_prepare_lock() alone,
causing a data race on alt_lval and briefly returning lval * xo_rate
instead of cpu_hw_rate.

Publishing data->policy with release/acquire ordering after
qcom_cpufreq_hw_read_lut() and qcom_cpufreq_hw_lmh_init() complete would
close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom-cpufr=
eq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com?part=3D3
