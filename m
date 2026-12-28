Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463575;
	b=sx6S6XYabvIQAuGpieUujaFa8+WNQQSSVnHJa9lWVtsL5ELepi8dkXrV3v3/7vEhQypY
	 b+d49cWMBfidNPZwseONlAcPVuJd1r3VJD3k3IsuHOvDQbcmKAXTXM6TN+noh78aNxgFP
	 JvvSobRmFZ6qqa5aQEULCXBrfK6OTa51DZRXqosU4O9LG9zzhWibZHYzN7VRnXV+0QDwT
	 16uP5O2Irwpv/TgtAww4uDfHzQlsj5WXDqNlEISn2OPTioYdAs4F8vaXVqz/7TmXEmvZa
	 hTGbTfNjs9VhHOyj5ZofErIhwpSejIr9BXbAncRxlAVrZXqhl8hc7HxC9nTyZQwdoWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463575;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=osHe3SpgcbKKzwcrZkAdpTUAvGWGQZniIIEdJN4RjJU=;
	b=HatVXZwEUJel9Y4fHVclzCgAPX3G8zanDdZW98JQoRqvPY5DBdmoKmI/Y7F1BCGVsUc0
	 RSdP9ReJnXesUMIeo6GJILEbrRbSACbm6G0LsJmAgaBWQ8PDdwzoJo0l/Q0StzSKmJ3mW
	 V334+WvuQWlLtYerV7hDU0TjC9vnp+kCpdKVhTOdnOqBUawyxRKeKvylZvJIqRw1SIL6Q
	 4gIeoet6q3LnaeSz6aPun1N8yN3/eWG7M4ajzfQOjLC9b5+S9GpL7WIDSnvkFGKksCLcL
	 NQRCpJCBERfsLXWim+63dF+gc8bMyeMpdiYaKSPpWsfDv32SV9R+2Ht1BERRMRZsv6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xwuatg/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C52606A31F;
	Mon, 28 Dec 2026 13:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xwuatg/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC20D1F000D9;
	Mon, 28 Dec 2026 13:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463575;
	bh=osHe3SpgcbKKzwcrZkAdpTUAvGWGQZniIIEdJN4RjJU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xwuatg/5WPkqtQ3h1hdVfSLSZphsBwdkMvV0zcrTQ2mEV9ILVqmk2AO1ifrFH5q7l
	 I5OAdMTvvopsRo9GsPiASLuxKjpFAai8/RPdnpECu00xbBYcs+NIHRoFnFZDxh6NDx
	 1EcHpkUvyFuZZleD3NndLhAlL1wy8+29BhjVX3dL+xnR7gIFkRFGPjmwNkQYPovaMA
	 rN45YQJ+2miNuT7BzOmPSTel8j9jB5z0vot1uejkjILx9ADV9DeGLlVTZVaPF1exHv
	 nLxpyWHtaaCWUhBUtpVmfRuk3qB04MRQ90b4cWmhfHw2wmVZB96lqBi7C9YeTYsqfJ
	 4dsee7nWBaq+A==
Message-ID: <sashiko-outbox-290430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/7] pmdomain: qcom: add CPRv4 power domain driver
 for IPQ8074
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228125528.482525-3-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
 <20261228125528.482525-3-robimarko@gmail.com>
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
Date: Mon, 28 Dec 2026 13:12:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: qcom: cpr_ctl_disable() does not wait for CPR4 busy
  bit to clear
- [Low] pmdomain: qcom: cpr4: cpr_get_apm() reads private
  dev.links.status field
--

commit 1d959d7348ae8442959273e6cec4e8a7b1731b9c
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

This commit adds a Qualcomm CPRv4 power domain driver for IPQ8074 that
derives CPU voltage corners from SoC fuses, exposes them as genpd
performance states, and handles closed-loop voltage scaling and array power
mux switching.

Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@lin=
aro.org

> diff --git a/drivers/pmdomain/qcom/cpr4.c b/drivers/pmdomain/qcom/cpr4.c
> new file mode 100644
> index 0000000000000..418090c787f91
> --- /dev/null
> +++ b/drivers/pmdomain/qcom/cpr4.c

[ ... ]

> +static void cpr_ctl_disable(struct cpr_thread *thread)
> +{
> +	cpr_irq_set(thread, 0);
> +	cpr_masked_write(thread, CPR4_REG_CPR_CTL,
> +			 CPR4_CPR_CTL_LOOP_EN_MASK, 0);
> +	cpr_irq_clr(thread);
> +}

[Severity: Medium]
Should cpr_ctl_disable() wait for CPR4_CPR_STATUS_BUSY_MASK in
CPR4_REG_CPR_STATUS to clear before clearing interrupts?

An in-flight measurement takes roughly 25-30 us to finish after LOOP_EN is
cleared.  When cpr_set_performance_state() switches to a corner whose
voltage equals drv->last_uV, cpr_set_voltage() returns immediately, so
cpr_corner_restore() and cpr_irq_set() run before that measurement finishes.

When the old measurement completes, it latches CPR4_REG_IRQ_STATUS after
interrupts are unmasked, causing cpr_irq_handler() to step the new corner by
one regulator step in the wrong direction.  Polling
CPR4_CPR_STATUS_BUSY_MASK before cpr_irq_clr() would prevent this.

[ ... ]

> +	/*
> +	 * Hold the APCS device lock until the link protects its regmap.
> +	 * Check for an unbind already in progress, as device_is_bound()
> +	 * stays true while the core drops the lock to unbind consumers.
> +	 */
> +	guard(device)(&apcs->dev);
> +	if (apcs->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> +		return -EPROBE_DEFER;

[Severity: Low]
Can cpr_get_apm() avoid inspecting apcs->dev.links.status directly?

struct dev_links_info::status is internal driver-core state maintained under
device_links_write_lock() in drivers/base/core.c.  Reading it directly from
a platform driver couples cpr4 to driver-core internals; this check should
go through a driver-core helper or a fw_devlink/syscon supplier interface.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125528.4825=
25-1-robimarko@gmail.com?part=3D2
