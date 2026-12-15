Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343675;
	b=aX2wLRIsp2on6vLBPmFJ9To93wBEajb/YLXHzhsgRgiE9rir/5zRrZ9ZkzDXhgITkc1C
	 NsNfXsSx9fxLZgBsWwqdA6RGe5qGdTe4qML3uJvA2WaxjkusHdJAt2G3RphJK555tA+dA
	 BQ/5s96UCoBVjSzco0KMJCF+GkFI+nlKJ115Im7T4no/cP7guDsDjfuo0+A3ONHhhnfJS
	 zuvPSNogkCbofQjFEq+K5MYjjRVsdddMqlqzbSoAMij4sIFEMLLHXj+P1xBlZjhBnlI/K
	 yKRtCn8MriCMStcGPp5ptLg05QKS7Iidsd4LCrFwHjLx6mEtsecHI4Luv/3W5YoNn7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343675;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MlbDRXEw4KwNSQBk88PoitFm01CrC9CPGDvWRZXHUr4=;
	b=AHE+SJ9DO3V1xcycUMNHRKtgEjfIMd72fBIT849ZQLrf+/jGuMoL24pP/8Cq3A5z49d2
	 31jU23BdeMb+sp1BI9vtfqDy/kGfJ2yIzIpjKoTH0h9gDcXu40BSEppAB7n1/wFhXJJOJ
	 IP0HXsz+MQMZ4A7okz8L1uAo/7ItkYK1tgiwo+zVgdOLnm+UsbHERIVjbOdW2Nj9YGdKB
	 TWjOHUuj1sYQgwRQPbEPngjNOz8qWlJShriRxYi4pP97NXMbt6EjVvtfLdhoeABK/pXIr
	 ZH+D6yYF6MPRM+PLnDuoSBzRCUzWOBvbXAIeb9QAsQ1W7L39gc6aZ/FRNhlNLZpTE6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRwPOO9M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB31606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRwPOO9M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D07581F00936;
	Tue, 15 Dec 2026 14:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343675;
	bh=MlbDRXEw4KwNSQBk88PoitFm01CrC9CPGDvWRZXHUr4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lRwPOO9MiKpU5MaUwJYL4Qt192+0pMlXp1yB0r9e/YmUXHhxKIP105daIpA1T8Huh
	 fZVj1AFDbC1G2wapfxsJOofsMaCpwtxi/lRYc5KSXOe942r5plnQsK4TBJCpeY16Kb
	 7Gd+Bvh7JEw/k6YVASbx7IGkrI5iFfJ1G6Hml5cU+NvrlVm8pJpIWOCivCrOzf9YvD
	 EJVgxq6Cs+MC6fS9s71YTzPzmd2YftjZQxaUP8ydDRr7/v/JmwtTvzQ6to4GHRoRJo
	 dR0OuPReG1zgobPt2BI1J/BLoPcGjhSCT4lxvGSj0o01YrkiS2w2BWsFf0rdMtUu0I
	 ZIlAL5EWcrcCQ==
Message-ID: <sashiko-outbox-270774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/4] soc: ti: k3-socinfo: Export SoC registration
 helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Moteen Shah" <m-shah@ti.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215135147.1094419-4-m-shah@ti.com>
References: <20261215135147.1094419-1-m-shah@ti.com>
 <20261215135147.1094419-4-m-shah@ti.com>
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
Date: Tue, 15 Dec 2026 14:07:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: ti: k3-socinfo: UAF of devm soc_dev_attr racing
  soc_device_match()
--

commit c35fe3d2aa9e519815cb9f040df456af8f55be8d
Author: Moteen Shah <m-shah@ti.com>

soc: ti: k3-socinfo: Export SoC registration helper

This commit splits JTAG ID decoding and SoC device registration out of
k3_chipinfo_probe() into a new exported devm_k3_socinfo_register() helper,
so other drivers can register the SoC device after reading the JTAG ID via
their own access path.

> diff --git a/drivers/soc/ti/k3-socinfo.c b/drivers/soc/ti/k3-socinfo.c
> index 55580dd7e44e2..3fd925b51fdee 100644
> --- a/drivers/soc/ti/k3-socinfo.c
> +++ b/drivers/soc/ti/k3-socinfo.c

[ ... ]

> @@ -152,43 +155,32 @@ k3_chipinfo_variant_to_sr(struct device *dev, unsig=
ned int partno,
>  	return -ENODEV;
>  }
> =20
> -static const struct regmap_config k3_chipinfo_regmap_cfg =3D {
> -	.reg_bits =3D 32,
> -	.val_bits =3D 32,
> -	.reg_stride =3D 4,
> -};
> -
>  static void k3_chipinfo_unregister(void *data)
>  {
>  	soc_device_unregister(data);
>  }
> =20
> -static int k3_chipinfo_probe(struct platform_device *pdev)
> +/**
> + * devm_k3_socinfo_register() - Decode a JTAG ID and register the SoC de=
vice
> + * @dev: device on whose behalf the SoC device is registered
> + * @jtag_id: raw JTAG ID register value read by the caller
> + *
> + * The registration is managed by @dev: the SoC device is unregistered a=
nd its
> + * attributes are released automatically when @dev is unbound, so caller=
s need
> + * no matching unregister call.
> + *
> + * Return: 0 on success, negative errno on failure.
> + */
> +int devm_k3_socinfo_register(struct device *dev, u32 jtag_id)

[Severity: Medium]
Can devres teardown of devm_k3_socinfo_register() free soc_dev_attr and
soc_dev_attr->revision while a concurrent soc_device_match() is still readi=
ng
them?

devm_k3_socinfo_register() allocates soc_dev_attr via devm_kzalloc_obj() and
soc_dev_attr->revision via devm_kasprintf() in k3_chipinfo_variant_to_sr(),
then registers k3_chipinfo_unregister() with devm_add_action_or_reset().

On unbind or probe rollback, soc_device_unregister() calls
bus_remove_device(), which uses non-blocking klist_del() rather than
klist_remove().  It returns without waiting for active bus_for_each_dev()
iterators:

CPU0                                 CPU1
soc_device_match()
  bus_for_each_dev()
    klist_next()  /* n_ref: 1->2 */
                                     devres_release_all()
                                       k3_chipinfo_unregister()
                                         soc_device_unregister()
                                           bus_remove_device()
                                             klist_del()  /* n_ref: 2->1 */
                                       kfree(soc_dev_attr->revision)
                                       kfree(soc_dev_attr)
    soc_device_match_one()
      soc_device_match_attr(soc_dev->attr, ...)  <-- use-after-free

Because devres frees soc_dev_attr->revision and soc_dev_attr right after
k3_chipinfo_unregister() returns, a concurrent soc_device_match() call can
hit a use-after-free read in soc_device_match_attr(), causing an oops or
wrong SoC errata matching.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215135147.1094=
419-1-m-shah@ti.com?part=3D3
