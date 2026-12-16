Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398998;
	b=y2YcUPskF8qIqRJnrKHzA6kxz5CM9VqIxlkfnOATGYfJNe3X0din8m0tsZn5e6L0a0ES
	 eaOrgw5cuA6HzUeV+haE4fsXP3N/O9N5K32fVdqffAuwcfJFKdncxZTFGFuonASMPe9jf
	 pI6H2OgLhM3wVSs//kFMflMVhoAS+m2WHWYzWcS7qJXLuksrywhiTIWge6YG40fhnt/y+
	 Dtek6porxg5U03kVzWKaQxkBxs8saIGnB7Rw/sIqz10AhR8e29mQ8oJlqwx5UBETpfgqU
	 vonG+Bs4KCG6OdeQrnQuxEoP2J3jFUvYwWH0BZwT77ZcMT5eM/7fWgH4scrfTyzj9TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xWSq4yqjwgRz+1EZJJXNBunGSivqFS1BHLr/BIx69iw=;
	b=lVk2zN/Cy8qHinpNmnlQ7s9y1oSfIqiG8DT17d3eJeKjOIxA2+Ks3tnlwlnpS5ah7H02
	 8r9zt6G37KYvCZIkYY8JVj3TZWvbnX5i3KfmhDQdoHnneWMW2a/WzKEb+EEe3nAq+qnJ0
	 vuFCf7BvWEaDyKvkZiZEOvrN2lYzXroKmzMPnYvLcz++b/QWy97EHwD+PJAPw/w5XYVUF
	 FO8OZ+zGp4x84WNtfHInYW3rDqzPZxceRwkIR1ja92U35X216Wv2HFB+CdYe73KjP3jm1
	 Hulj2O37uyYqdx2ICtHIPFx8ogyrdFRM1oPSHTwta1bcjm7I2M6SlNF4RHYqeTKqcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gb9aC8C4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3BD606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gb9aC8C4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19F461F00936;
	Wed, 16 Dec 2026 05:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398997;
	bh=xWSq4yqjwgRz+1EZJJXNBunGSivqFS1BHLr/BIx69iw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gb9aC8C4anPvnm9BtBRK+/XguV95htPX+JIAeWTQeqVVR4y1JYMoifOo43qqUXHCZ
	 V4BL+6WlsCsua+LPneszrJQ14wme0RzHhjXBtX8VEbkn+DuA5NTM4oxGvu/z8PDSXW
	 ud6Xqp7Rl7TddwiBH9/vSICn91cpb9QhAueZGnVhlPGS2brfWbpAKxgAsFoxCs9HHY
	 LP6QzazKSqzezdzqWkd6REZAycAW9ui2mcoxCER+d1SoAeWeYLpSjNesN0TgLfRpKB
	 72QPuT2riqQT1FdnwRfektlKTEr+HA7P1CAcHLa/Bu4u1q40Cw67BGV28k1AKsSEpt
	 Oz+WBDOuM5vCA==
Message-ID: <sashiko-outbox-272163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v26 5/8] coresight: etr: add a new function to retrieve
 the CTCU device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-5-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
 <20261216-enable-byte-cntr-for-ctcu-v26-5-56c63b2edb47@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 05:29:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] coresight: missing coresight_mutex and refcount in
  tmc_etr_get_ctcu_device()
--

commit 59db9f476e9c86b5a06642ca5de5dd18f60f87e5
Author: Jie Gan <jie.gan@oss.qualcomm.com>

coresight: etr: add a new function to retrieve the CTCU device

This commit adds and exports tmc_etr_get_ctcu_device() to look up a CTCU
helper device connected to a TMC ETR via coresight_find_output_type().

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hw=
tracing/coresight/coresight-tmc-etr.c
> index d9073d3890a28..73310a44eec8d 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
> @@ -865,6 +865,30 @@ tmc_etr_get_catu_device(struct tmc_drvdata *drvdata)
>  }
>  EXPORT_SYMBOL_GPL(tmc_etr_get_catu_device);
> =20
> +/*
> + * TMC ETR could be connected to a CTCU device, which can provide ATID f=
ilter
> + * and byte-cntr service. This is represented by the output port of the =
TMC
> + * (ETR) connected to the input port of the CTCU.
> + *
> + * Returns	: coresight_device ptr for the CTCU device if a CTCU is found.
> + *		: NULL otherwise.
> + */
> +struct coresight_device *
> +tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata)
> +{
> +	struct coresight_device *etr =3D drvdata->csdev;
> +	union coresight_dev_subtype ctcu_subtype =3D {
> +		.helper_subtype =3D CORESIGHT_DEV_SUBTYPE_HELPER_CTCU
> +	};
> +
> +	if (!IS_ENABLED(CONFIG_CORESIGHT_CTCU))
> +		return NULL;
> +
> +	return coresight_find_output_type(etr->pdata, CORESIGHT_DEV_TYPE_HELPER,
> +					  ctcu_subtype);
> +}
> +EXPORT_SYMBOL_GPL(tmc_etr_get_ctcu_device);

[Severity: Medium]
Can tmc_etr_get_ctcu_device() hit a use-after-free on etr->pdata->out_conns
or return a freed coresight_device?

coresight_find_output_type() walks etr->pdata->out_conns without holding
coresight_mutex (which is not exported, so callers outside coresight-core
cannot take it) and returns conn->dest_dev without taking a reference via
get_device().

CPU0                                  CPU1
tmc_etr_get_ctcu_device()             cti_probe()
  coresight_find_output_type()          ...
    for (i =3D 0; i < nr_outconns; ++i)     coresight_add_helper()
                                            mutex_lock(&coresight_mutex)
                                            coresight_add_out_conn()
                                              devm_krealloc_array(...)
                                                /* frees old out_conns */
      conn =3D pdata->out_conns[i]  <-- use-after-free

Concurrent coresight_unregister() on a sibling helper also clears
conn->dest_dev and frees it under coresight_mutex while
coresight_find_output_type() dereferences it.  Similarly, removing the
CTCU platform device can free the uncounted pointer returned to callers.

Consider acquiring coresight_mutex and taking a get_device() reference
during the lookup, with callers releasing it via put_device().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-enable-byt=
e-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com?part=3D5
