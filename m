Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967676;
	b=5VNyWFkIhB+GgIfuBifnV2IHJOffTSR+e1lN74RZOx+gbAeQaQDUjB5I/cUxXxAGQX2g
	 r5eU575rnHyL1Nch1FMDYHuZCXlmPVmBAtL5rM2yDRt5RsAC0SQboR/YafE8H6LkP6tCv
	 3qk+5XY4mNmFnQpl9yrrsgKMjiflFIu3zwjVqlXnjb2cgr7DbFowQpQ4YoYwey3G3hx0n
	 vS4rojLqSPRxoFrXZN/aruBMwyeJTIzr11I1YuwPAhxBNAU8J2qMt2fDSqvaeir1Fg5yB
	 w3pW7/3WoW/DmmmyPADbBI5iH/KKdfZ9ZkzJyHh62f//fDIfpFv467zCzSnccCII1QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967676;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Is2UJT9jLZYrf39H+lOap6SJycpak3z9eJxQNZtVYGI=;
	b=jWugLYf+wjE9SjScuNqM7CYmr0N6ARBdPjgyX/tGvycvXRwcT69ZrmEUsRy7xxc9mgU3
	 tQl3YmgQGWGfFoACIrFvvfdhWjM9hBQ2TwD7dKqG5SPw52St/dZcyY6c6MI236cQ+FGKt
	 +bA4dtx27UIEzKHKtFuzg6zjeJSaW/h81ksH4bTEF1ro1VzVOSWGF2EG5jkoZBLJm7dAp
	 3iamBCU5cGD9k0nEqn+6Tlf0mhMo+6JzDHkQXfuzODqN9cEQkZFqqQEcu9TCjH4QROvaZ
	 OUIYaeg1U0Ymzmsn3pPSPrmsRERhsvUPJdaZFtRNCMumixRyLSMWm2cXkdANiSiUFHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cv3OYpXa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EF9606A333;
	Tue, 22 Dec 2026 19:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cv3OYpXa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7211F000D9;
	Tue, 22 Dec 2026 19:27:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967676;
	bh=Is2UJT9jLZYrf39H+lOap6SJycpak3z9eJxQNZtVYGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cv3OYpXavm3U08iGOz3VSXeTRiujyo7iY0fzlYaSJGICdEZRfg8HJkrt7E0MdJ2db
	 I8MW0NZ4SWCsN8u/QfmnIw6u6H1FXSTnTb065s5BvAWNVM1mNrzBj1BvRFZagXDtme
	 Pp8pLbiWjl2D9pH//pWRhPmx8Ui/bS7umQodlFQpWqwIepVROEc0b5tshkMlnbMcIF
	 iyPVa4n2aKiOWOLxNKeHZnwAWNkLIXoulwn3z3bUN1JriqTP0wxIEXLiAdiDD7jw/f
	 FAF3S1ALIvHgXjNvoVHxBwJrASMQ+fizfDTzRgOUV4NskIJH3hdAFQtX116XMXpnoo
	 hCWkzgypItwQQ==
Message-ID: <sashiko-outbox-284881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4
 domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222191825.1086039-4-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
 <20261222191825.1086039-4-robimarko@gmail.com>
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
Date: Tue, 22 Dec 2026 19:27:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cpufreq: qcom: mandatory cpr pd_names breaks IPQ8074
  qcom_cpufreq_probe()
--

commit 634f7e7aa541396abf0ad373540fd63f01210aff
Author: Robert Marko <robimarko@gmail.com>

cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain

This commit adds the "cpr" power domain name to match_data_ipq8074 so
that qcom_cpufreq_probe() attaches the CPR power domain when setting up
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

[Severity: Medium]
Can setting pd_names unconditionally on match_data_ipq8074 break
qcom_cpufreq_probe() on existing IPQ8074 DTBs?

When pd_names is set, qcom_cpufreq_probe() calls
dev_pm_domain_attach_list() and fails probe on any error.  If the CPU
nodes lack power-domain-names =3D "cpr", genpd_dev_pm_attach_by_name()
returns NULL and dev_pm_domain_attach_list() turns that into -ENODEV.

Because qcom,ipq8074 is blocklisted in cpufreq-dt-platdev.c, a failed
probe leaves IPQ8074 without CPU frequency scaling.  Checking whether
the CPU DT node declares power-domains before requiring attachment would
preserve backwards compatibility while still propagating -EPROBE_DEFER.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222191825.1086=
039-1-robimarko@gmail.com?part=3D3
