Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566863;
	b=Q0bC2z/dnPzRiilIyICgVdJH0s6yvyQDh8REkwOqUHDJ/2nLNQoegeggksJNzXlkwyP0
	 LBhkvFISjHyXsbzOxsRogzENi4ZA1bEQXqQ6yuXanuTSHSfeBnIzFTH3EI3j2ovOW/CqI
	 XIGmqmKy8gB78+uP7D9eaCvOoweADWVidqNSNyN/UvURm1t77c25djiig79DpS9VPUThp
	 vTqZmFuVX4EiISUB/XtfRPYY7RKo7wOpL6EMm+RtYaZMw+0qEFpSCpRe7QgFG2JeDdp/7
	 i+OxXJK3XJUynza1C/L2zn/j0+n6nv7uLxZ6SvXVLKXv2Uk3V4rL4NJZw5GlSF/nteQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566863;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nMWMEuQ01zr+l/cjJbKS3qqrQX7hgIwR0dm03/LWoaI=;
	b=As6uANHZApGurv8OlRjbwOene+OAYEKbTtCTnX1bo5tx3DpFlxM//OvIwFBoHmwUMXc4
	 sNRzn3tDG2KxuvGX7cfmyH69N4gCpAumvkceDR9JdvpKlQuhcrW1ARtFB6x/iopkCKSld
	 tpExtwvL7v6p/STVn/SOShiJ2lZnGCxsvEhZ9dXa8rjH0O1Bp2HOsXNUkM+/eYR5VVXs/
	 HUXxMJ0MLcd1w8NxAItNnub+plYh7yFMn/dUIN5tBTvW7Zdw/JCtwr5GIvIdBzO0Dfq1n
	 kVhxl2Qr49F93xZuai3jorRdyzsMcZqdv1OFrPGKZqdZPjWQFXM944L7Wv+4YzWKqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClyEp1WV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C888606A31F;
	Tue, 29 Dec 2026 17:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClyEp1WV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9E7D1F000D9;
	Tue, 29 Dec 2026 17:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566863;
	bh=nMWMEuQ01zr+l/cjJbKS3qqrQX7hgIwR0dm03/LWoaI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ClyEp1WVYtYUqmb1xo7HVDJADvkebQxKQGFazYacZQ/LtgBrpzZ7Bw4CgMJObZ5uG
	 FVUBEmHAZd1pdJutTs3OjYk0+Yjs3PIS4lMpv3QTXJmpE6pzzgSRKjR+j9vRQLE3Qh
	 iLQcI0j8O2DtHyHM0qOk0pGyrq3DB0tV6Z3REUIbGAWetjbNdPaqjKBhgH2UWJ4fl+
	 Aq0LXbkMU751WN2F+MJxHxlQKJTYacA44WQ5cNzYzW5r0+eAaT/QRIkmzFdO9+/0SD
	 zfV+18++scNJxZPI4f7bTEE2egG29amdiHb+XC/LCvX0DGENyeWYehnHOSjvu04xMQ
	 ePGYv4mRtGZtQ==
Message-ID: <sashiko-outbox-291928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/6] interconnect: qcom: icc-rpm: depopulate SMD RPM
 child NoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-msm8998-icc-v3-2-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
 <20261229-msm8998-icc-v3-2-2a9e88f2cf4c@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 17:54:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] interconnect: qcom: probe deadlock calling
  of_platform_depopulate()
--

commit bbf881a03e8d67bd714eb05da6c1db64fa3d4754
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

interconnect: qcom: icc-rpm: depopulate SMD RPM child NoCs

This commit calls of_platform_depopulate() on the qnoc_probe() error path
and at the start of qnoc_remove() so child NoC platform devices are
removed when the parent NoC fails to probe or is unbound.

> diff --git a/drivers/interconnect/qcom/icc-rpm.c b/drivers/interconnect/q=
com/icc-rpm.c
> index a533f0f15fbd1..f2ed7b8522891 100644
> --- a/drivers/interconnect/qcom/icc-rpm.c
> +++ b/drivers/interconnect/qcom/icc-rpm.c
> @@ -677,12 +677,13 @@ int qnoc_probe(struct platform_device *pdev)
>  	if (of_get_child_count(dev->of_node) > 0) {
>  		ret =3D of_platform_populate(dev->of_node, NULL, NULL, dev);
>  		if (ret)
> -			goto err_deregister_provider;
> +			goto err_depopulate;
>  	}
> =20
>  	return 0;
> =20
> -err_deregister_provider:
> +err_depopulate:
> +	of_platform_depopulate(dev);
>  	icc_provider_deregister(provider);
>  err_remove_nodes:
>  	icc_nodes_remove(provider);
> @@ -697,6 +698,7 @@ void qnoc_remove(struct platform_device *pdev)
>  {
>  	struct qcom_icc_provider *qp =3D platform_get_drvdata(pdev);
> =20
> +	of_platform_depopulate(&pdev->dev);
>  	icc_provider_deregister(&qp->provider);
>  	icc_nodes_remove(&qp->provider);
>  	clk_disable_unprepare(qp->bus_clk);

[Severity: Medium]
Can calling of_platform_depopulate() from probe context self-deadlock in
wait_for_device_probe()?

When of_platform_populate() binds a child NoC, fw_devlink activates managed
device links to consumers referencing that child in DT.  If another CPU
starts probing one of those consumers before qnoc_probe() finishes, its
link enters DL_STATE_CONSUMER_PROBE:

CPU0                                    CPU1
driver_probe_device()
  atomic_inc(&probe_count)
  qnoc_probe()
    of_platform_populate()
      child NoC binds
                                        driver_probe_device(consumer)
                                          device_links_check_suppliers()
                                            link -> DL_STATE_CONSUMER_PROBE
    of_platform_depopulate()
      device_release_driver(child)
        device_links_unbind_consumers()
          wait_for_device_probe()       <-- self-deadlock

wait_for_device_probe() waits for probe_count to reach zero (and flushes
deferred_probe_work, which qnoc_probe() often runs on after deferring for
RPM SMD), while CPU0 itself holds probe_count until driver_probe_device()
returns.

This permanently hangs the probing thread if of_platform_populate() fails
after an earlier child has bound, and also triggers through qnoc_remove()
inside really_probe() when CONFIG_DEBUG_TEST_DRIVER_REMOVE is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-msm8998-ic=
c-v3-0-2a9e88f2cf4c@oss.qualcomm.com?part=3D2
