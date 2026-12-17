Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502404;
	b=WjsQPbTrkAUTOb/yPGlBD+2ip/Vk00wa5yLPpKMLNd68WW6Z15dEz+qwxhL9NSbGJgL2
	 KxUHzyUrb81iUSo6sHBkGs4Q6v1+fen5Wh6XrXFAC61bRy5ndgE6asCz7I4DSMT1T0xQb
	 2GAUZmqJK/1/iX6Diurv8E8qH+tSS6KYhQGeHZaSIaw0WTy4QBJwQJwn2HUr0gpACrU7k
	 4UXLSgF4ZV46xAtgyAlWGFZr0aqWPoBhCgX5RrJ/lS7DJaJ7C7oA7S7CLTJgo6bsXQYLh
	 5amL2Y2wC3YIVENneKapSVsefz0aOnmM2d6edaT+zjhJsA5RsKsx8OEIRvuIMwnkpwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7uO1WwwvUI1dvmg6TXbmi9w0q6vPCqWNSqFnEpHfYOI=;
	b=naZ2U61tZ+XUP2at9nWGGrDb9DbJOG1KLVY20u+UyBALGcLw+WwrE8MSLl/WrdF3ureh
	 dptZURSfKgY0d1I+QgqXPeWYWTPza6vdm6q3waHT4cNZjCTCxtu7geeWq7WkCgstCe6lA
	 jyJg4RN/XySeYDW5p5FFUhb4y3RkNwgEtezxAE5E7kyrES6KBtCbacha9znj1PjS/YUks
	 GwvLC3Rxf7N2IS+r8rC2aSmeTLZzi84ygyHlGAGsEfF7ewLqusUxHT0Ns/Vcl28Tcj+zd
	 N3QUDlQPr2pqSIClxYw/qXnDRd8ggFN5L7PA01wCOTy4j2HNyawVSPr94PMuIFVx1Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZHggpdE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDBE606A32E
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZHggpdE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C29C1F00936;
	Thu, 17 Dec 2026 10:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502403;
	bh=7uO1WwwvUI1dvmg6TXbmi9w0q6vPCqWNSqFnEpHfYOI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GZHggpdENPBjVWHcpy2CdWS/taQZGITnzMuirWNFrLLhFpvL+cWCbtCkYc+KgiyBD
	 +IFuo8/nFREZ78nkzZFGMUKOHNhkL7MY/7HaAMc6miTm9u2OJA7WVedoA7mkc0FrCT
	 OQMpsKNTkDFRChE+NZvNPAzF4woIW6qzF+bdQN55lmmaW320Bf67vxkwhVY57B5aAk
	 w4zS4OaTgYlH5oZSGTGv5QQLQcxy2jcV22c2yfBFwefAYI9ymtbet1fPsY3DreuDcV
	 WBKFiUUNY+mK7jekKy7aNm4NSDnWrcih4c+ZHNfhYd8S/Bgm0R80qANIXnODXV5lZe
	 FIfvR+G+oOJKg==
Message-ID: <sashiko-outbox-274963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v27 5/8] coresight: etr: add a new function to retrieve
 the CTCU device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-5-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
 <20261217-enable-byte-cntr-for-ctcu-v27-5-a74e60dc9011@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 10:13:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] coresight: missing coresight_mutex and refcount in
  tmc_etr_get_ctcu_device()
--

commit 7db19a3b75116c9457f0f5dc226a41141a4d37d2
Author: Jie Gan <jie.gan@oss.qualcomm.com>

coresight: etr: add a new function to retrieve the CTCU device

This commit adds and exports tmc_etr_get_ctcu_device() to look up a CTCU
helper device connected to an ETR output port.

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hw=
tracing/coresight/coresight-tmc-etr.c
> index 12384109fbdab..569616f22999c 100644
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
or return a freed CTCU coresight_device?

coresight_find_output_type() walks etr->pdata->out_conns without holding
coresight_mutex, and coresight_mutex is not exported outside coresight.ko
so callers cannot acquire it.  While it iterates, probing a helper such as
a CTI can reallocate and free pdata->out_conns:

CPU0                              CPU1
tmc_etr_get_ctcu_device()
  coresight_find_output_type()
    read pdata->out_conns[i]
                                  cti_probe()
                                    ...
                                      coresight_add_helper()
                                        mutex_lock(&coresight_mutex)
                                        coresight_add_out_conn()
                                          devm_krealloc_array(...)
                                            kfree(old out_conns)
    read pdata->out_conns[i+1]
      <-- use-after-free

Unloading a sibling helper device runs coresight_unregister() under
coresight_mutex, clearing conn->dest_dev and freeing its coresight_device
while coresight_find_output_type() dereferences conn->dest_dev->type and
conn->dest_dev->subtype.

Because tmc_etr_get_ctcu_device() does not take a reference with
get_device(), removing the CTCU platform device can also free the returned
coresight_device while a caller is still using it.

Consider holding coresight_mutex inside coresight_find_output_type() (or a
locked helper in coresight-core.c) and taking a reference with get_device()
before returning, with callers releasing it via put_device().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-enable-byt=
e-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com?part=3D5
