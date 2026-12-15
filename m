Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343453;
	b=2nPdb8hEW/aKPpm+C4j71cir9TBm2nYfRPGmqpo/lxNbTqu/rD82iI+/FDLjsZYFsJwQ
	 WFbqgbcR1x08mzDs6/iGmQJUgqWCq1Rs3skZCmmibid7Vh6FVvYuhD5ydsMGHqbk34ggm
	 H2frtEDg67ipdwhUqmLeM5fQ7+BaOoewYYMoLcqroG3qVcTUiUdyQ+V+ZSWfwzDKEyxwW
	 t7hko+cyAMwwgJ1OOzhgd2RQ+rNK9iUGhvvQJEV6AalHlJLHesH7MC28I/YCs5y6dgLhx
	 4QOumaGJ3lfc/7eQdwH20JTUjcMIz0nXBqkrNg4xxg7Vb7n4uYfl2IzoFtF79CFug9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xsgFyj3GXm/2KXHw0cbMqpcaW353aE11ds7SIfOaUEo=;
	b=GeZ/9Ix4M5t+fDINqYlS8zYDj2oSIBkWpD17YLeTMUxXeeWbgZwRLxTjpzoK4f3FoLfU
	 M509Qwn3kfnom5ka0eRWhzwhtQ+hYRzkrxSsH9C5eq7GwH/Fq3xYn36PqjX578cv0jcjn
	 5/nXo9IcpO9qCO7yfERJx44A9RWtybyfP/g9/dWWhhR8mdrtrS0UeiqZ5IQCTR+BCNiHu
	 hskcZrBqH+ptjoiR+dkMiUQA9O4LYIHf/LbInyaFFU8TmFdlpvVF7b8TDEX+sOACAw4v+
	 KAGFU6ICI7ByZIutHm0Oca4SogSgcsF2pd5QuY0UTTRTsleWh8TZ/Pg2zvVWNw09Rmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEKHlgnt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73303606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEKHlgnt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2515E1F00936;
	Tue, 15 Dec 2026 14:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343453;
	bh=xsgFyj3GXm/2KXHw0cbMqpcaW353aE11ds7SIfOaUEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gEKHlgntftGUNAHtHsoYlj1NzVyQAyCEoy6ClTvJ1vAOo0PopsfWxrNGf7i6aSRol
	 fca9KCDyoyb/d7VBwzam7PAlk8Vxm6fKbp9QqVsWhVjhSTPcgjsHl+HvJViUD6halA
	 U5Gn+/2JeKTyvVojyMM1OP5DSaU5+Z/XPi09VhBZRCPU6zFKbmW5LOaqgb11LoVkso
	 s/uidCwEMOBMQMohbLl9l0znSTWm5CHlolopjvVLRqQoGfkKYLmMyiSiqxd97eEBJO
	 4eWt4QjEN5a7qt2dwVeEMGGnx4dch+vBe8rDD2GbUl2JWAiwuS2mowT/i9WOq2+992
	 xhLFm7slx7OFg==
Message-ID: <sashiko-outbox-270762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/4] soc: ti: k3-socinfo: Use device managed
 allocations and unregistration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Moteen Shah" <m-shah@ti.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215135147.1094419-3-m-shah@ti.com>
References: <20261215135147.1094419-1-m-shah@ti.com>
 <20261215135147.1094419-3-m-shah@ti.com>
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
Date: Tue, 15 Dec 2026 14:04:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: ti: UAF of soc_dev_attr in k3_chipinfo_unregister() vs
  soc_device_match()
--

commit c66f2a9e1a48812a9e4b29b2850b8200cdbae4ff
Author: Moteen Shah <m-shah@ti.com>

soc: ti: k3-socinfo: Use device managed allocations and unregistration

This commit switches the SoC attribute and revision allocations in
k3_chipinfo_probe() to devm helpers and registers a devm action to call
soc_device_unregister().

> diff --git a/drivers/soc/ti/k3-socinfo.c b/drivers/soc/ti/k3-socinfo.c
> index 48dbef3acceb4..55580dd7e44e2 100644
> --- a/drivers/soc/ti/k3-socinfo.c
> +++ b/drivers/soc/ti/k3-socinfo.c

[ ... ]

> @@ -158,6 +158,11 @@ static const struct regmap_config k3_chipinfo_regmap=
_cfg =3D {
>  	.reg_stride =3D 4,
>  };
> =20
> +static void k3_chipinfo_unregister(void *data)
> +{
> +	soc_device_unregister(data);
> +}
> +
>  static int k3_chipinfo_probe(struct platform_device *pdev)
>  {
>  	struct device_node *node =3D pdev->dev.of_node;
> @@ -198,20 +203,20 @@ static int k3_chipinfo_probe(struct platform_device=
 *pdev)
>  	partno_id =3D (jtag_id & CTRLMMR_WKUP_JTAGID_PARTNO_MASK) >>
>  		 CTRLMMR_WKUP_JTAGID_PARTNO_SHIFT;
> =20
> -	soc_dev_attr =3D kzalloc_obj(*soc_dev_attr);
> +	soc_dev_attr =3D devm_kzalloc_obj(dev, *soc_dev_attr);

[ ... ]

>  	soc_dev =3D soc_device_register(soc_dev_attr);
> -	if (IS_ERR(soc_dev)) {
> -		ret =3D PTR_ERR(soc_dev);
> -		goto err_free_rev;
> -	}
> +	if (IS_ERR(soc_dev))
> +		return PTR_ERR(soc_dev);
> +
> +	ret =3D devm_add_action_or_reset(dev, k3_chipinfo_unregister, soc_dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can unbinding k3-chipinfo cause a use-after-free of soc_dev_attr and
soc_dev_attr->revision while another CPU is running soc_device_match()?

k3_chipinfo_driver does not set suppress_bind_attrs, so sysfs unbind runs
devres_release_all().  k3_chipinfo_unregister() calls
soc_device_unregister(), which reaches bus_remove_device() and calls
klist_del() rather than klist_remove().

Because klist_del() does not wait for active bus_for_each_dev() iterators,
soc_device_unregister() returns while soc_device_match() still holds a
reference to soc_dev.

CPU0                              CPU1
soc_device_match()
  bus_for_each_dev()
    klist_next() /* pins dev */
                                  sysfs unbind
                                    devres_release_all()
                                      k3_chipinfo_unregister()
                                        soc_device_unregister()
                                          ...
                                          bus_remove_device()
                                            klist_del() /* non-blocking */
                                      kfree(soc_dev_attr->revision)
                                      kfree(soc_dev_attr)
    soc_device_match_one()
      soc_device_match_attr()     <-- use-after-free

devres then immediately frees soc_dev_attr->revision and soc_dev_attr
while CPU0 is still reading them in soc_device_match_attr(), which can
oops or misidentify SoC revision quirks in K3 drivers.

Keeping soc_dev_attr and its revision string alive until soc_dev is
released would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215135147.1094=
419-1-m-shah@ti.com?part=3D2
