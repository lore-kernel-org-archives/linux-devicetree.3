Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058406;
	b=W5yXrdhOYw43XbHLzpOAtSGKDwAzHDWi2Hw2+oOx82P18k0gJzY3MCHXxMid+dvFDi70
	 uvgbi2oDulGSh40s0oo+Jy5HhahZ4WpBXARdBiv0kltrOeOQH/f3EmzmLxf/BVXnXARjr
	 vzR4EyZpkN8mPyZJ6zDkAbQrhUgUNiNUoDHuIu42ZvJDm1Gs3IqgMxwpxK7PIcirKSWeW
	 jPL/wDBKIFoc63j8OLCm5qewBsLsO/6wH3F9ascyREWgvri5OTB27kGLZbeeZmAeoJL7L
	 ikoAh1Bf8qSEiRa9P+8x4cmEvc2m50U9xZQJR0Pb97mDOb1jIAuZ6zbQzWauoRn5RQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zr4sk9KbboNfRhRhM096wg2EvSnvRTd1R+a6xZvODLw=;
	b=eXFcIvThr6xlTIgpg46XJN4qnGSQoXKRSDCatyAhO3yvfrqTX3Mjmr78k/ilWHO0/2J6
	 AF6I5PZnybRFKCzldfzvVPj2PmdLH8t8iNCFFtpBGiJio5l0IIvbVFYwg3kTfInPjURqf
	 UTpIWZNTvzHKbxalg7cPRE7mAnN7ESmBn4MF5v6c1aOdnv+c8jGtm3Qwrdp7WiU7RSOdJ
	 Ij/NQKh/BULWeNgDKnO2FV6gUPndNQjlxyvXk2u/vZ7FKZVkgjgdoCpQnjYrDwvmcGijI
	 z00mciMbHOjHSoRxVccHpUp/OO4iR0XkCxa3lwaXA9JPolXFcq2Qn0iXj1/lt3ZLknQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqdMfR0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4731606A31F;
	Wed, 23 Dec 2026 20:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqdMfR0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 697291F000D9;
	Wed, 23 Dec 2026 20:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058406;
	bh=zr4sk9KbboNfRhRhM096wg2EvSnvRTd1R+a6xZvODLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VqdMfR0SoEdFLPs7jF0AVsFVNLZecALLgN2Y0C6k6ELAcAs0TbZ3LyegMiMgplsNK
	 YgmdWleArVBp6+2GzFENV8YR6uqUJTiBR+YpXVJbaxBeiqtOxquMKBBZz76CtdPNO6
	 mgfrqOuE5tAfPoGagPVmPYA+d5iZCwIob/SqKaBeSu6oFwm/gIaB/WRBma1FvZnKYd
	 6ZL9dhhdtG0czeSziXMRlpxJaAsdIOdwyCXLiRzyOTQYzZdFMLEEgCeziM+T46A5GC
	 IKmqu4/PKSyINZRulLb/oF5gML/H6pwqYfMG6qv6/+Ht94MlFk8nZTnS+BhXXtAc66
	 9U4wpYYYI9Zow==
Message-ID: <sashiko-outbox-286579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4
 domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223203117.1652562-4-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
 <20261223203117.1652562-4-robimarko@gmail.com>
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
Date: Wed, 23 Dec 2026 20:40:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cpufreq: qcom: mandatory cpr pd_names breaks IPQ8074
  qcom_cpufreq_probe()
--

commit 600ff3ac17433ddfc179a8276b693d2f77876f03
Author: Robert Marko <robimarko@gmail.com>

cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain

This commit adds the "cpr" power domain name to match_data_ipq8074 so
qcom_cpufreq_probe() attaches the CPR power domain when setting up
IPQ8074 CPU OPPs.

> diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-=
cpufreq-nvmem.c
> index 3f933a4345262..74abb3f47081a 100644
> --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
> @@ -471,6 +471,8 @@ static const struct qcom_cpufreq_match_data match_dat=
a_ipq8064 =3D {
> =20
>  static const struct qcom_cpufreq_match_data match_data_ipq8074 =3D {
>  	.get_version =3D qcom_cpufreq_ipq8074_name_version,
> +	.pd_names =3D (const char *[]) { "cpr" },
> +	.num_pd_names =3D 1,
>  };
> =20
>  static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, u=
nsigned int cpu)

[Severity: Medium]
Does setting pd_names unconditionally break qcom_cpufreq_probe() on
existing IPQ8074 DTBs that do not declare a "cpr" power domain?

IPQ8074 support in 0b9cd949136f ("cpufreq: qcom-nvmem: add support for
IPQ8074") did not require power domains.  With pd_names set,
qcom_cpufreq_probe() calls dev_pm_domain_attach_list(), which returns
-ENODEV when genpd_dev_pm_attach_by_name() finds no "cpr" entry.

Probe then aborts without registering cpufreq-dt.  Because qcom,ipq8074
is in cpufreq-dt-platdev's blocklist[], there is no fallback and CPU
frequency scaling stops working.

Checking whether the CPU DT node declares the "cpr" power domain before
attaching it (while still propagating errors such as -EPROBE_DEFER when
it is present) would keep older DTBs working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223203117.1652=
562-1-robimarko@gmail.com?part=3D3
