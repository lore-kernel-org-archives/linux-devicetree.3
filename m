Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502523;
	b=vqbT36A1da5vGKyfaCeBj/tHYm94AEqWzBbBjh765x+Ua3I4Pd5BoV7cF1gkoqH823uA
	 +UDjmSM49Omnqnl0RRJoXkcQa1PIfxRkW0z6qcWcD6UMGJxLPddDxyWIkuO8WIwCSm1+X
	 wzot4C8q8Y4Ni9bXJ4tTNwYsQoVABh9EX0MSelBpIM8K9xo/nzUE2U5e69hvj+bFfoSYj
	 3oyOl+yHHb92dYy5T9mnJsMJOVxTEVpwXJ1mUuyI1bdtcRw/QmPOkhyE5mPfJCr0ZTP49
	 wUaqelxAnscx+cHg5/KW1Kb7EZ0oSnzl0k/CduEjNQo0b4lt0NcBTYjOVMy0cCzkf6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EblVokkW1fqINgz1EMIBHPwubCKE6vENmErmMvp1ufM=;
	b=GfGRc9uoqflLyWO13hFENlcUZJdqL4yjgGKIt5PhGJykEZqw9d2XVAS2rUGrfPBn0WJm
	 c2lpa4l5ihnIox9n4l6EwLGDNZBrcNSWkP4n0M53pWsHMOfczCnKD59aV05QMfMPh8JwI
	 oHyF4vCD6GFUyOstA9dzsy8GPvHM3qhWQSboOh7Ejqd/nzZgyJWEtOcJo+N2X9CPIHkyU
	 8vMM0J6hdgAapfRaXsgCKqVrZUz2yF9yK9HatDavQMXnEIyF1dxtvqBcATGGqmZgYXm0f
	 0//uLyNuOMTqmX+z5mUpl6qsFT1TTDVrYBvOWAGvIFS+71NnEG9v14v6k7CX1+uSnug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRe8wttI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB1D606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRe8wttI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5C01F00936;
	Thu, 17 Dec 2026 10:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502522;
	bh=EblVokkW1fqINgz1EMIBHPwubCKE6vENmErmMvp1ufM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jRe8wttIcdFfCsYsitDGR7N0gf4rYHncjkoUvebXyqtw5v81lOPCMFJIlWrWeyc7P
	 Xlr8R9JzqVJoVTC7obEXsmmj5MIZcRggsiclg51qMxGJXzUIjCI7shDogrQXWo+Ejd
	 1zM6ALKZaZI1BYA6M2zmX/JSbLjtaAiPEM6BQ3B2DEllhG6Q+edwiEMCSZdIeGcJ1O
	 yGJaUsb1HlDfQE3k5It79aqatc4WEp13VwT7T9QNxxFvm/pwqeEOJQf9mj1m0hHmA1
	 wqhvo7YYLNrQ466UW01miTRa6mV8A715Y8okxh0l79yeH2iBiboxya871CGmYNjdTn
	 IC8c13XIfFc0w==
Message-ID: <sashiko-outbox-274966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v27 2/8] coresight: tmc: add create/clean functions for
 etr_buf_list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-2-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
 <20261217-enable-byte-cntr-for-ctcu-v27-2-a74e60dc9011@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 10:15:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] coresight: tmc-etr: data race on drvdata->etr_mode with
  tmc_create_etr_buf_list()
--

commit c851c28c076db94a9b6fb9c5bbe690269204b5b4
Author: Jie Gan <jie.gan@oss.qualcomm.com>

coresight: tmc: add create/clean functions for etr_buf_list

This commit adds tmc_create_etr_buf_list() and tmc_clean_etr_buf_list()
to allocate, wrap, and clean up a list of ETR sysfs buffers, and blocks
generic sysfs reads and buffer replacement while the list is in use.

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hw=
tracing/coresight/coresight-tmc-etr.c
> index 361a433e6f0c5..c32cec14477d7 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
[ ... ]
> @@ -1918,6 +1920,205 @@ const struct coresight_ops tmc_etr_cs_ops =3D {
[ ... ]
> +int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes)
> +{
[ ... ]
> +	etr_mode =3D READ_ONCE(drvdata->etr_mode);
> +	if (etr_mode =3D=3D ETR_MODE_RESRV || etr_mode =3D=3D ETR_MODE_CATU)
> +		return -EINVAL;

[Severity: Low]
Is there a data race on drvdata->etr_mode with concurrent sysfs writes to
buf_mode_preferred?

tmc_create_etr_buf_list() reads drvdata->etr_mode with READ_ONCE() and
calls tmc_alloc_etr_buf() unlocked, while buf_mode_preferred_store() and
buf_mode_set_resrv() write it with plain stores.  tmc_alloc_etr_buf() also
loads drvdata->etr_mode twice without READ_ONCE().

Concurrent writes trigger KCSAN data-race reports and can let
tmc_alloc_etr_buf() see two different modes.  Using WRITE_ONCE() on the
writers and a single READ_ONCE() in tmc_alloc_etr_buf() and
buf_mode_preferred_show() would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-enable-byt=
e-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com?part=3D2
