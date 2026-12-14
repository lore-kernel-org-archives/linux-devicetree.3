Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246588;
	b=25SrjYzj9KUJaUqLp9B0cMAHIb2tjVueTVduLgfWS8jGH8gej4GYKy4ecl2Lxg+RDZOF
	 I52a5vtpILh6OJjNVlPD3SuCZTO52F6R+SDv4o0Vbs2Gn6LfXBIl5/KE3aYQip/hl/NZw
	 eOCwt6Cg3bODRcd3GPdG43G6jJtN3wCYEXRBp3g7TDCre1ZCD2hV0h1LJp8YusJGVI4Md
	 f0JMhWHxdDZJkoKnl8w72euLSCAq3OZgrNBrB7/CqKYyqpADLaBZr8RtX1dC4jPQAUDZ4
	 Y3hOVChcDvY0DVfPvcNs3M3x1YymP+Tq8gnDra6N4UlW3yIAO8RHR6vBpV6a7APEk9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mta+0z0FqamhVJdf29IE2IQpPABND4WdihCk9oLVGBw=;
	b=JjdtIY+BfxaAT1UXiuu8VBlU2FaERlzKVCgIcI0HIEMsTkQ7SYNX31OULpquFP9w9VQn
	 1K5vsyLQmhIFvNS8xFeNhXX3vyb83LuDn3Mnnc4lml5hbSfd9yWHF9mmLT2e9uQNIrJyT
	 vIt4jUjlVxXp/B7CwzB0e9iy3Rzn2XeTfL9b1SVytOoSjP5WSxsdEccYKTuTyUtevZEij
	 WLhL98snUfJbxvrhcnaMLv1ldcKi11zD+6X+xEZqPhM2PmqNE5gEm5QltKcd+0Q8pby4S
	 pzgu2XL/tyipkaO7lZAdw1PXnaIYzgzDtTDN2VLiGwbQeIBOm7j1XRtH2wXGk79v/ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+9OP6ml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C0D606BB60
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+9OP6ml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFBA61F01564;
	Mon, 14 Dec 2026 11:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246587;
	bh=Mta+0z0FqamhVJdf29IE2IQpPABND4WdihCk9oLVGBw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J+9OP6mlNCqtO1sVJRsnE8khWGw6/AWTonsOvf8RirSewZfKUCSQ6nbQfc+AyHsXM
	 RYxW0l3o0ypyX3MkDc7sB+DS+B9NiVI4aA8wwEy3TpGIGLtaElDuFTd9Vw3NCtEezI
	 /rgMJ4UViT3LdWGmalM7PbIbrXmL1MpRIUiYCYidRsElJwRwRnTj4WfAtYeX7LNTKI
	 JOtsJdMd+Q2SXHtMIsEXqNTdgYzUhFi8gZknFUys+P5mXic6QrYgF6WXQVGxHtYR/O
	 mX1bLfX7MoS5L3R/Glh6DHiTBmEA70qLCYaZHfS8BnpNn5A3Ev2y6jk8f1ByKgVcmK
	 XwkXwZxmgLC3Q==
Message-ID: <sashiko-outbox-268387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 5/8] coresight: etr: add a new function to retrieve
 the CTCU device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-5-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
 <20261214-enable-byte-cntr-for-ctcu-v25-5-3b2a3b132149@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 11:09:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] coresight: missing lock and refcount in
  tmc_etr_get_ctcu_device()
--

commit ed59266d1d0acb261d3e336973e7b4ad50b8489c
Author: Jie Gan <jie.gan@oss.qualcomm.com>

coresight: etr: add a new function to retrieve the CTCU device

This commit adds and exports tmc_etr_get_ctcu_device() to look up a CTCU
helper device connected to a TMC ETR output port.

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hw=
tracing/coresight/coresight-tmc-etr.c
> index 774f02898545a..0e98709063863 100644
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
or return a dangling CTCU device pointer?

coresight_find_output_type() walks etr->pdata->out_conns without holding
coresight_mutex, which is not exported.  In commit "coresight: ctcu: enable
byte-cntr for TMC ETR devices", tmc_read_prepare_byte_cntr() calls this from
/dev/tmc_etr* file operations with no lock held and no active trace path:

CPU0                              CPU1
tmc_open()
  ...
  tmc_etr_get_ctcu_device()
    coresight_find_output_type()
      reads pdata->out_conns
                                  cti_probe()
                                    ...
                                    coresight_add_helper()
                                      mutex_lock(&coresight_mutex)
                                      coresight_add_out_conn()
                                        devm_krealloc_array(...)
                                          /* frees old out_conns */
      pdata->out_conns[i]  <-- use-after-free

Concurrent rmmod of a sibling helper module (such as coresight-cti) also
runs coresight_unregister() under coresight_mutex, clearing conn->dest_dev
and freeing the helper while coresight_find_output_type() dereferences
conn->dest_dev->type without locking or READ_ONCE().

Returning the CTCU coresight_device without get_device() also leaves callers
exposed to a use-after-free if the CTCU device is removed concurrently.
Locking coresight_mutex in a coresight-core lookup helper and taking a
get_device() reference (dropped with put_device()) would close these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-enable-byt=
e-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com?part=3D5
