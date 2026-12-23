Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058656;
	b=Jr/6u+CVaJbRzrZNAn/GnMAxsw5vFZay4BzZXdcXVa68RxNRWjb1dm3vbgRBqE6Bswjl
	 c/Sl/nV9MX5aFXCGE6S1QwiD9pjgvqh6m9DzUmLYeXoZWykR/vR4MGOBvZaITc0lD+hLy
	 fV0vHYKJb+QEfKvBQ/EZ6pEPEAEmcsRyUARNe8Hr6oQICDmOxJYv/kQ1M8F+wf1rnWJ3D
	 FFiOcOsNgpO+JStWdb+n4nFF2sRjy/QKx2kNfti81cflmCS8VMKqhcD/EdNtQqMplQU05
	 1DdGepBvKhgnAIq4KTPA40X//fLvDEKbKkdqsIGe6WgM+X1BXpONCzg6IVeqiT+8oZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058656;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nIZL/bvQAimvG/FPmHrCqF4tRF9hgrc4wAsmUwNd9LA=;
	b=hrmkKvrBy1Fc98NQnuNL7xVldYWy6U9rbKgYamxouRmg0Kqd7IVTCNkOUe7LT6OOtSSn
	 63OPyRaVdQG3zfejlVWgAoDzM1Zzm5G6bWawvONzF4iIiU9UOm68lapG3z6gMfDW3wwHy
	 lIZkac0j0pt8Ft818y6uDHpbrykywul3VKzvQ2oSLp8L2tbMemMeGr075M04C0aNhIpwb
	 9rv7m+tr5ZEBR7l9mYaj9v2PqCrn/fitWsLu5rxmG0qT6yKRfTxMIzZcXuGfZuRfT4dui
	 galL+jB18/ucANL5pOOtfhDJdIBX5tyUG9pr6rF82Pd3VR3yEi/vK2V9vK8cdJ8lq7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7NByHVN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F56606A31A;
	Wed, 23 Dec 2026 20:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7NByHVN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812A81F000D9;
	Wed, 23 Dec 2026 20:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058656;
	bh=nIZL/bvQAimvG/FPmHrCqF4tRF9hgrc4wAsmUwNd9LA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h7NByHVNpCMfuvfmuWze5jUhJQKPZMvUhMxCDy6IWFYT7TYB4AnFxxnKuq75mGz7I
	 ajigO4KLfG4TfvKBbNsZud7ilk9PsdLgr8yUwzGXtXyu5stv0g8Y2R4KOvzSCTH3N2
	 kxwq1f9o98H42hmDXzqmnl6nZIrM1n3j+Hht/G9jjEFnZE/ivJFE1KAmIONKvEedpR
	 OOgIJoqbWZrngM/W4PEe5AFwYO4ybagidZfjBLMOz1mLWuYOI3pyq1kR9iIdRjJCAM
	 TrG0bx42tFMKtKYRLkca74uhEpKOaDFKbVchOoKJlCdIV9effBmtmGa4wwSAieqz1B
	 4Rq/0yfbYh4Kw==
Message-ID: <sashiko-outbox-286586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223203117.1652562-5-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
 <20261223203117.1652562-5-robimarko@gmail.com>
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
Date: Wed, 23 Dec 2026 20:44:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] cpufreq: qcom_cpufreq_link_cpr() runs unconditionally with
  CONFIG_PM=3Dn
- [Low] cpufreq: qcom: private links.status access in
  qcom_cpufreq_link_cpr()
--

commit 6559f195ace59d56881e29d944d204d6e738d9f7
Author: Robert Marko <robimarko@gmail.com>

cpufreq: qcom: detach IPQ CPUs before CPRv4 removal

This commit links the qcom-cpufreq-nvmem platform device to the shared
IPQ8074 CPR provider before attaching CPU power domains, ensuring cpufreq
is removed before the CPR provider goes away.

> diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-=
cpufreq-nvmem.c
> index 74abb3f47081a..0488cceb7ee19 100644
> --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c

[ ... ]

> @@ -487,6 +490,40 @@ static void qcom_cpufreq_suspend_pd_devs(struct qcom=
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

> +	guard(device)(&cpr->dev);
> +	if (cpr->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> +		return -EPROBE_DEFER;
> +
> +	if (!device_link_add(dev, &cpr->dev, DL_FLAG_AUTOPROBE_CONSUMER))
> +		return -EINVAL;
> +
> +	return 0;
> +}

[Severity: Low]
Should this driver be locking cpr->dev and reading cpr->dev.links.status
directly?

struct dev_links_info and its status field are internal driver-core state
maintained in drivers/base/core.c under device_links_write_lock().
Checking links.status under device_lock(&cpr->dev) couples this driver to
internal driver-core locking invariants.

If consumer drivers need a race-free bound check and link creation
pattern, it would be better exposed as a driver-core helper.

[ ... ]

> @@ -572,6 +609,15 @@ static int qcom_cpufreq_probe(struct platform_device=
 *pdev)
>  					    PD_FLAG_REQUIRED_OPP,
>  			};
> =20
> +			if (drv->data->link_cpr && cpu =3D=3D 0) {
> +				ret =3D qcom_cpufreq_link_cpr(&pdev->dev, cpu_dev->of_node);
> +				if (ret) {
> +					dev_err_probe(&pdev->dev, ret,
> +						      "failed to link CPR provider\n");
> +					goto free_opp;
> +				}
> +			}
> +
>  			ret =3D dev_pm_domain_attach_list(cpu_dev, &attach_data,
>  							&drv->cpus[cpu].pd_list);

[Severity: Low]
Can qcom_cpufreq_link_cpr() break IPQ8074 probing when CONFIG_PM is
disabled?

CONFIG_ARM_QCOM_CPUFREQ_NVMEM can be built with CONFIG_PM=3Dn, where
dev_pm_domain_attach_list() is a no-op stub and CONFIG_QCOM_CPR4 cannot
be enabled.  Calling qcom_cpufreq_link_cpr() unconditionally will then
defer probe permanently because the CPR provider never binds.

Guarding the call with IS_ENABLED(CONFIG_PM) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223203117.1652=
562-1-robimarko@gmail.com?part=3D4
