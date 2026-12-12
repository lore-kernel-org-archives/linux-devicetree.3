Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100893;
	b=p+Evf8D+bTCMh8B9e7LO2XFi9JV9ZDj3ir5syGpQ+RwsAGwZrCtxLcjB9PcuzsJtSPTp
	 Hzk3bR52/4QvxpePSVYlmXy5FSFQ6/X/hux0aE/hSIvLhblC1/SsNtqg4sNZsMm/OAVaB
	 SSC75lHJ+/AOa+vZYzVnILUyJAd9HzLqBpl4sqEkyxgHTdK6Imv41CtY+zztipyuvflKV
	 7jF5QXppF5yLq6f5mF0H9zOneKMsSL6HpfQsgcJhRxvj0brZnrfPkrx/MgCnUpLRAuars
	 HWH2A0LNQH5NH3AIrPjwu6ISnDdvq6Xxx1qS3ym4YgVs58yBvZam0LgjkwZdf0fNWYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y3VRJ9r5zszLiQ/dFgFaYHHTgN5GhSQzDUOMC4L557M=;
	b=GYw0ACzDGOzjLPyOV9zkfI/mjFBROrSIV8KOcYD0ybOCMkNQaSyCvANX9NqZMEAfavUY
	 7UOiE2ARxShL9mlM/FFrmbwjiK43qUcRmrAoFCQzn7Y/a6jmrTflIclAJ+juYJlNAoS0o
	 3Y8G8kKu7dQI3u55KHG3jbZMYphAqwanAjBRwcnLkjvtGNiZFQ8+sf9gXIriZSWqoTvVg
	 7Ma1EVswFK6sKHOh8hmACe3Fl1B/D2Gxp8hOFM1mePVGPMKTs9MmTP0zKeo9fglTxRb14
	 Gq5V2rZAe7X6dR2eFWsQK7SEp3fKy0La1GfAuwaKTC7BS4g4cig8j0vPAJaOscBFwrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN2OY+DA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A64A606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 18:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN2OY+DA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F183F1F00936;
	Sat, 12 Dec 2026 18:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100893;
	bh=Y3VRJ9r5zszLiQ/dFgFaYHHTgN5GhSQzDUOMC4L557M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BN2OY+DASkklHyi4zCiGbHuNOwHOiwQWJrNSisZT9+xrEad/TEgnH3AuF9O0Aslob
	 sf6Ca2cBQG5FEP6EA2lY5h65fWyOCgxftIP6aoeBynlZwI/B8MswWyDgOGIdlCZL80
	 w6iPkCJtRepOF8L5mBIHdNpMqCpgsoMF+NkoDy6bS8MK1cTuGX9ehMczuP6LAJSrL+
	 klTptM1xfmLJ4/ZcDULXpsw7eCs25nfqg9RV875ZL5W+3Ggtv7IRiGl4yS7PsEsB+X
	 8jE8DXaMs+57chVll5wJJ3A6HOjleSXWoGh8afiR8FHZW84uxzhuCJeshpOLqDNxhD
	 5fEpuldqrI+bA==
Message-ID: <sashiko-outbox-265904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 01/23] drm/bridge: synopsys: dw-dp: Register DP AUX
 on bridge attach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-1-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-1-0570a9844237@collabora.com>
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
Date: Sat, 12 Dec 2026 18:41:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: dw-dp: UAF on DP AUX access after component
  devres teardown
--

commit 7fa097384b02dddfeaf4910d7c02922a4cc9c7cb
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/bridge: synopsys: dw-dp: Register DP AUX on bridge attach

This commit moves DP AUX registration and unregistration into the dw_dp
bridge attach and detach callbacks, and drops dw_dp_unbind() along with
the Rockchip glue unbind callback.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/br=
idge/synopsys/dw-dp.c
> index cc613c7ee28d0..b31131c86900e 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> @@ -1813,7 +1813,36 @@ static struct drm_bridge_state *dw_dp_bridge_atomi=
c_duplicate_state(struct drm_b
>  	return &state->base;
>  }
> =20
> +static int dw_dp_bridge_attach(struct drm_bridge *bridge,
> +			       struct drm_encoder *encoder,
> +			       enum drm_bridge_attach_flags flags)
> +{
> +	struct dw_dp *dp =3D bridge_to_dp(bridge);
> +	struct device *dev =3D dp->dev;
> +	int ret;
> +
> +	dp->aux.dev =3D dev;
> +	dp->aux.drm_dev =3D encoder->dev;
> +	dp->aux.name =3D dev_name(dev);
> +	dp->aux.transfer =3D dw_dp_aux_transfer;
> +
> +	ret =3D drm_dp_aux_register(&dp->aux);
> +	if (ret)
> +		dev_err(dev, "Aux register failed: %d\n", ret);
> +
> +	return ret;
> +}
> +
> +static void dw_dp_bridge_detach(struct drm_bridge *bridge)
> +{
> +	struct dw_dp *dp =3D bridge_to_dp(bridge);
> +
> +	drm_dp_aux_unregister(&dp->aux);
> +}
> +
>  static const struct drm_bridge_funcs dw_dp_bridge_funcs =3D {
> +	.attach =3D dw_dp_bridge_attach,
> +	.detach =3D dw_dp_bridge_detach,

[Severity: Medium]
Can moving drm_dp_aux_unregister() to dw_dp_bridge_detach() cause a
use-after-free on dp->regmap during unbind?

dw_dp_rockchip_bind() initializes the encoder with drmm_encoder_init(),
so drm_bridge_detach() only runs when drm_dev_put() drops the final
drm_device reference.  In rockchip_drm_unbind(), component_unbind_all()
runs first and releases the component devres group.

That frees dp->regmap and unmaps MMIO while dp->aux stays registered,
which lasts indefinitely if userspace holds /dev/dri/card* open.  Any
subsequent /dev/drm_dp_aux* or I2C access then enters
dw_dp_aux_transfer() and dereferences the freed dp->regmap.

Error paths in dw_dp_bind() after drm_bridge_attach() hit the same
teardown inversion when component_bind() unwinds devres.

This regression is fixed later in the series by commit "drm/bridge:
synopsys: dw-dp: Fix incorrect resource lifetimes in bind callback".
Reordering that fix ahead of this patch would avoid breaking bisection
and standalone backports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D1
