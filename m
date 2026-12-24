Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131800;
	b=Jiitf5ttyFTndQkD4ZcZijKdyCLN5S6MuR4BwF/pLzm/+odUJg23ilm320ZKE0KgTz9l
	 Mqpurp63z0Rl+gW4lHv5zUfHwagps6NLRyQ9k8NU+1r/nc7y9kJADJZ9LMrtjcY9hXLdr
	 8fEs36tezUe5Odcxlrziz1lMA+655ulvo9oVe3z7QSjJFO2BVOfVDibX9lv4j4njFdwc9
	 haVCfooejbEo9k0C/OPbnirVjlSqIDf90UsYRX+jlB2SmSP9ce0TRlg+Cg7Eii02l9Ror
	 J4pBvry30aPdS/j7ApCSvCE7ol/bWLY0p8LPytJbivPFxueAceUTmSfKYIz/Eaoc02Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131800;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BcIrEDmib/Un92HgSAExX+KRZZg+oKM4lHoaEQhN/to=;
	b=biISkhD1ChQKhcQV3j/HeGB/V9Lt7v8MyCiENKGQ3CMqqCKmRGbw7KO3PYViH+ObPajY
	 F7XJ0UTR/chYT72szqUqlNPS6wHpzttsZwTudB1th3gKkWx63Ch/rck+TOev3NTtUkDbJ
	 2Uh8i0xkQFYtoQVhKZpukBZJqRRdiAbmtE1JpSy2LoNo8reg3Y+fAeiywc+JDecwei5LS
	 TplIWQog6GG4gJsYMeTtCl9U0m8bw7AiXQqkHL54V5CgzZsx/frKVVc3av3hSBMhDQ9P7
	 IMVYuemQt1wr098kZ9esu7M/ruZkp8w1D8FYXL7w1jNWtb5DhD47a5gRRzluXHn5MrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXApSB6k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E013606A31F;
	Thu, 24 Dec 2026 17:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXApSB6k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 899421F000D9;
	Thu, 24 Dec 2026 17:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131799;
	bh=BcIrEDmib/Un92HgSAExX+KRZZg+oKM4lHoaEQhN/to=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XXApSB6kzRX3WIEIqOvNGeJ+NiiqZrZfl0hs4+dUtY0snlwWv8CeTxfQnvcVfJFrq
	 hLixokKKVkPruQ1oG1WayZRv5zeZ/807Drw925ijpQWZHvVI7/6/EcuSRdm9h/LQFY
	 JkUPzYHEEJJRl7gTlc7W+KLmwpHZvOoy6CGPNlg72gmkhG7ZRp4M48JTIOCBTkmh/D
	 t0kHmW0/DUw2eS6rwlUm/ae1xdSMxyCP84GDLcFaDmzUMPX94Eqa6cRPCS+om6hZuz
	 wdNUW6tuiC9XAbYb1sK8a+MWsnYTlytmlPj9S/fRGTTSs8vXlNuxSWLFM1vfynB0RI
	 E28eFtksd23Pg==
Message-ID: <sashiko-outbox-287548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224164554.970498-5-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
 <20261224164554.970498-5-robimarko@gmail.com>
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
Date: Thu, 24 Dec 2026 17:03:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] cpufreq: qcom: indefinite probe deferral in
  qcom_cpufreq_link_cpr()
- [Medium] cpufreq: qcom: qcom_cpufreq_link_cpr() breaks IPQ8074 DTBs
  without CPR
- [Low] cpufreq: qcom: private links.status access in
  qcom_cpufreq_link_cpr()
--

commit ef751649876f02ced3dffd7c1244c0452123d4bc
Author: Robert Marko <robimarko@gmail.com>

cpufreq: qcom: detach IPQ CPUs before CPRv4 removal

This commit adds a device link from the qcom-cpufreq-nvmem platform device
to the IPQ8074 CPR power-domain provider before attaching CPU power domains,
so CPUFreq tears down its attachments before the CPR provider is removed.

> diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-=
cpufreq-nvmem.c
> index 74abb3f47081a..eaac7e206ac62 100644
> --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c

[ ... ]

> @@ -471,6 +473,7 @@ static const struct qcom_cpufreq_match_data match_dat=
a_ipq8064 =3D {
> =20
>  static const struct qcom_cpufreq_match_data match_data_ipq8074 =3D {
>  	.get_version =3D qcom_cpufreq_ipq8074_name_version,
> +	.link_cpr =3D true,
>  	.pd_names =3D (const char *[]) { "cpr" },
>  	.num_pd_names =3D 1,
>  };
> @@ -487,6 +490,44 @@ static void qcom_cpufreq_suspend_pd_devs(struct qcom=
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
> +	struct of_phandle_args args;
> +	int index, ret;
> +
> +	/* CPR cannot bind without PM and the CPU OPPs require its voltage vote=
s. */
> +	if (!IS_ENABLED(CONFIG_PM))
> +		return -EOPNOTSUPP;
> +
> +	index =3D of_property_match_string(cpu, "power-domain-names", "cpr");
> +	if (index < 0)
> +		return index;

[Severity: Medium]
Can this break existing IPQ8074 DTBs that do not describe a CPR power
domain?

Commit 0b9cd949136f ("cpufreq: qcom-nvmem: add support for IPQ8074")
enabled CPUFreq on IPQ8074 without requiring a CPR power domain.  With
.link_cpr set unconditionally on match_data_ipq8074, qcom_cpufreq_link_cpr()
now fails probe with -EINVAL when power-domain-names lacks "cpr" (or
-EOPNOTSUPP when CONFIG_PM is disabled, before even checking the CPU node),
disabling CPUFreq scaling on older IPQ8074 DTBs.

> +
> +	ret =3D of_parse_phandle_with_args(cpu, "power-domains", "#power-domain=
-cells",
> +					 index, &args);
> +	if (ret)
> +		return ret;
> +
> +	struct platform_device *cpr __free(platform_device_put) =3D
> +		of_find_device_by_node(args.np);
> +	of_node_put(args.np);
> +	if (!cpr)
> +		return -EPROBE_DEFER;
> +
> +	guard(device)(&cpr->dev);
> +	if (cpr->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> +		return -EPROBE_DEFER;

[Severity: Medium]
Can qcom_cpufreq_link_cpr() still defer probe indefinitely when CONFIG_PM
is enabled?

CONFIG_QCOM_CPR4 is a built-in-only bool option requiring QCOM_SMEM=3Dy,
while ARM_QCOM_CPUFREQ_NVMEM allows QCOM_SMEM=3Dm and does not select
QCOM_CPR4.  When CONFIG_PM=3Dy and CONFIG_QCOM_CPR4=3Dn, the CPR device nev=
er
binds and qcom_cpufreq_link_cpr() returns -EPROBE_DEFER forever.

That leaves qcom-cpufreq-nvmem on the deferred probe list, retrying setup
on every subsequent driver bind while suppressing errors.  The same occurs
when the CPR DT node is disabled or fails probe permanently.

Checking of_device_is_available(args.np) and returning
driver_deferred_probe_check_state(dev), as __genpd_dev_pm_attach() does,
would bound deferral cleanly.

[Severity: Low]
Should a consumer driver take device_lock(&cpr->dev) and read
cpr->dev.links.status directly during probe?

struct dev_links_info and its status field are internal driver-core state
updated under device_links_write_lock() in drivers/base/core.c.  Reading
links.status without driver-core locking while holding another device's
lock couples this driver to undocumented driver-core invariants.

If atomic supplier-bound verification with link creation is needed here,
would a driver-core helper or device_link_add() flag be a better fit?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224164554.9704=
98-1-robimarko@gmail.com?part=3D4
