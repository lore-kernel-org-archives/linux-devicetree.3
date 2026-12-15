Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377935;
	b=UrBdpitKxBjS5ka4r3snlw8UUzx7dHKRyNWfsYU9FsFFfLeSXSacObd9x4wGrvZKrVAP
	 1u1Vk1S3VXcahA59To54jpo+Yo8DMyVxAivTn4TfvgjSGkKP8XMWrM+T/dnk1YN/b1i3f
	 qnlosvS6Vz4YqPk6fipSQRvSZayvUnmgQnE1NiZd8aaOm2AeoccEvTczGth0//7lUvAYE
	 UFEWNtTspqP8h6GeAbItGHc/4Sc7G/bVn+5Sf9Rd9r8R0TfnJsUOph/gDohahJbnuy5FK
	 641xStBNMzymh/yWYKlo5gEHjaid1f/Ty2+5XHg6DA7KaSXbB9iJp7rXldo877v6JUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FvyPXaQGAJ6k7N1nxXSYya+TNiURrT5WGbmnxPU/D5s=;
	b=XxSO0s2I8fmSbblSOF6RJq4A41iLh8s1AqPZrTOrxRv4EiobMsJua0wk3Dog1I7YudGu
	 yi9lAfEAu71DVyOfCSoNZAKYaYYo8FkOEA79sevlHFMW+NfAj1as+3RBskdDRokDvguSd
	 nW7oOUc57J52Xjg4Gs7lvofl0gBBJIuahy+v16KwHAZZVTubUB3cWrByJp6h9JhCkgdDe
	 09IGPUBBTgDCrg4pxt2hTQai8ofC5Rerz/2SXooFkhMDa10N28gouVbtYa3pbZ50gAcFs
	 3gm10fqg8z17saqTnVilzJOK8kne44/3+Ar6Y9gF0QO61+idOByxairQMfRfhjhnHdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+3GjTmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB43D606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+3GjTmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A3AF1F00936;
	Tue, 15 Dec 2026 23:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377935;
	bh=FvyPXaQGAJ6k7N1nxXSYya+TNiURrT5WGbmnxPU/D5s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k+3GjTmADd/px/fP5LDEGiWzyxHuGkP3cZqkxKp4/g/rIA7LKzaQ5PJj+vLAZElq7
	 1sKfiOKwk+GlW4J8dbLrcj0bPSLtHucz9lwmVmVtetOT5QLRLeL4SmfMROFiLyISmy
	 uV1cByL8Ju+lP6qJQI32Ad/A7abTW8psvI8k3f5kWY1UMVONhRojPOA4krStJc5QWF
	 +i2nzjDHgGIMctlirm3k5s/HRFsuF9mNYD6BV9AyxsuZfVq/RiLN1AM5hfvueMtprD
	 zQNBO8AHwKlt3dA0lc+ozWfbMxNXWBB5pQPgrEO4Tw9HIrxnJFq/iP334cXD+g/JuT
	 HrqCRK7ewa3gQ==
Message-ID: <sashiko-outbox-271623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v14 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
Reply-To: sashiko-reviews@lists.linux.dev
To: "Selvamani Rajagopal" <Selvamani.Rajagopal@onsemi.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-s2500-mac-phy-support-v14-15-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
 <20261214-s2500-mac-phy-support-v14-15-75475944266b@onsemi.com>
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
Date: Tue, 15 Dec 2026 23:38:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: s2500: S2500_PTP_MAX_ADJ_PPB overflows 32-bit long
  scaled_ppm
- [Low] net: s2500: data race and ERR_PTR exposure on tc6->ptp_clock
--

commit 048ec0ebb5b565ef3d87738a69ffc532288c709d
Author: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

net: ethernet: onsemi: s2500: Add driver support for S2500

This commit adds the onsemi S2500 10BASE-T1S MAC-PHY Ethernet driver built
on the OPEN Alliance TC6 framework, including PTP clock support, ethtool
statistics and register dumps, and address filtering.

[ ... ]

> diff --git a/drivers/net/ethernet/onsemi/s2500/s2500_hw_def.h b/drivers/n=
et/ethernet/onsemi/s2500/s2500_hw_def.h
> new file mode 100644
> index 0000000000000..9ff624f650822
> --- /dev/null
> +++ b/drivers/net/ethernet/onsemi/s2500/s2500_hw_def.h

[ ... ]

> +/* Frequency adjust magnitude, 1 LSB =3D 0.000125 ppm =3D 1/8 ppb */
> +#define S2500_PTP_ADJ_MAX		GENMASK(27, 0)
> +#define S2500_PTP_ADJ_BASE		8000000000ULL
> +#define S2500_PTP_MAX_ADJ_PPB		(S2500_PTP_ADJ_MAX / 8)

[Severity: Medium]
Can S2500_PTP_MAX_ADJ_PPB overflow 32-bit signed long scaled_ppm on 32-bit
kernels?

S2500_PTP_MAX_ADJ_PPB evaluates to 33,554,431 ppb and is assigned directly
to info->max_adj in s2500_ptp_register().  On 32-bit kernels,
ptp_clock_adjtime() truncates 64-bit tx->freq to a 32-bit signed long
before calling scaled_ppm_to_ppb() and ops->adjfine(), which only covers
[-32,768,000, +32,767,999] ppb.

A valid request above +32,767,999 ppb (for example +33,000,000 ppb) wraps
to a negative 32-bit long, still passes the max_adj bounds check, and
causes s2500_ptp_set_freq() to program an inverted frequency slew into
S2500_REG_VS_PTP_ADJ.

At the boundary values, -32,768,000 ppb (LONG_MIN) triggers signed overflow
when diff_by_scaled_ppm() negates scaled_ppm and sign-extends it to u64,
causing s2500_ptp_set_freq() to fail with -ERANGE, while LONG_MAX overflows
1 + ppm in scaled_ppm_to_ppb().  Capping S2500_PTP_MAX_ADJ_PPB (or
info->max_adj) to at most 32,767,999 ppb on 32-bit kernels avoids both.

[ ... ]

> diff --git a/drivers/net/ethernet/onsemi/s2500/s2500_main.c b/drivers/net=
/ethernet/onsemi/s2500/s2500_main.c
> new file mode 100644
> index 0000000000000..98b476bd9e3ed
> --- /dev/null
> +++ b/drivers/net/ethernet/onsemi/s2500/s2500_main.c

[ ... ]

> +	/* Configure PTP as S2500 supports it */
> +	ret =3D s2500_ptp_register(priv);
> +	if (ret)
> +		goto err_tc6_exit;
> +
> +	ret =3D register_netdev(ndev);
> +	if (ret) {
> +		dev_err_probe(dev, ret, "Failed to register netdev\n");
> +		oa_tc6_ptp_unregister(priv->tc6);
> +		goto err_tc6_exit;
> +	}
> +
> +	return 0;
> +
> +err_tc6_exit:
> +	oa_tc6_exit(priv->tc6);
> +	return ret;
> +}
> +
> +static void s2500_remove(struct spi_device *spi)
> +{
> +	struct s2500_info *priv =3D spi_get_drvdata(spi);
> +
> +	unregister_netdev(priv->ndev);
> +	oa_tc6_ptp_unregister(priv->tc6);
> +	oa_tc6_exit(priv->tc6);
> +}

[Severity: Low]
Does calling s2500_ptp_register() and oa_tc6_ptp_unregister() while the
threaded IRQ is active race on tc6->ptp_clock?

oa_tc6_init() enables and wakes oa_tc6_macphy_threaded_irq before returning,
and oa_tc6_process_extended_status() reads tc6->ptp_clock without
synchronization:

CPU0 (probe)                     CPU1 (threaded IRQ)
oa_tc6_init()
  devm_request_threaded_irq()
  irq_wake_thread()
oa_tc6_ptp_register()
  tc6->ptp_clock =3D ERR_PTR(...)
                                 oa_tc6_process_extended_status()
                                   !!tc6->ptp_clock  <-- data race
  if (IS_ERR(tc6->ptp_clock))
    tc6->ptp_clock =3D NULL

If ptp_clock_register() fails, tc6->ptp_clock transiently holds a non-NULL
ERR_PTR, so the IRQ thread can see ts_valid as true and read TTSC registers
and call oa_tc6_events_handle() despite failed PTP registration.  On the
register_netdev() error path and in s2500_remove(), oa_tc6_ptp_unregister()
also clears tc6->ptp_clock with a plain write before oa_tc6_exit() disables
the IRQ.

Storing the ptp_clock_register() result in a local variable and updating
tc6->ptp_clock with WRITE_ONCE() paired with READ_ONCE() in
oa_tc6_process_extended_status() would avoid both the data race and the
transient ERR_PTR exposure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-s2500-mac-=
phy-support-v14-0-75475944266b@onsemi.com?part=3D15
