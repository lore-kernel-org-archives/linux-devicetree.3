Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046098;
	b=ou3hRjM6cUiTyE7ix7vhC1FGRovwjAmHDkiBly5MZ3Y8sDm6jwo9RkUBrFnzKmyqcRKE
	 iACvUVj4mQ4+bIZJmGoEjdngeaCI2dIVaetjse1moWwKAL2lb0nxbsuQb6jkKhPNGpss2
	 LNlGx/H3hTMVItVeuBut/WRi6w+ohOtEwxCgzYeZdSH1nEP+rnBqEK6+oLReM4JcSVCh7
	 gqBTqceOOku2Vur+7ajy3PvDmyZetaHZyCO0eSVpMnuaTBClhGPCG1jidkI9BDRdWUNUu
	 ZJjHa9BT4x5xuw6iQMX83oUddfF/Te59HR1ZpKaykfjfV/hU4MDIDQloG9OCPRqvCAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046098;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=knTcXULOxdM9USUREcm0Uv7AOkMzZpYyQgWklqSDhIg=;
	b=GuFGs17EzEAF1NHrgx/DEZ7w5aSBOA5yQ5BU45Oz9U8vqjQXkJ3cJepNcD85ANi00OBJ
	 JMzj+cmMalnHSDUcdNY9vRUu1igKj+Ihbn7NukeSyJezOuu4JjdyZ2+930ZHS8bk+/Mco
	 /UHG3yTJm1kWsZE09jGYXqJ5adht0VxGQIzEWxrqOXYjO6cAa818ANJJnKsR0l9L/uKjz
	 gQvU0RnHb0MOUJFWMJq8qRDoIjPiTdG2ndpW1wx19gZPV02kqUzphbqGvsH5WUxtA/zBy
	 S3XKLO2vQNxfe9zcEJIvz6qZy+o1X/8zrq79ZyyoKZ9EIWI95Ye+/PlEEwDEQsLPbfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNM+2GLt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8440606A32C
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 03:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNM+2GLt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4841F00936;
	Sat, 12 Dec 2026 03:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797046098;
	bh=knTcXULOxdM9USUREcm0Uv7AOkMzZpYyQgWklqSDhIg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZNM+2GLtQEMcAqRUgkjUOnzt50X041tIiit5leBe7nxIJgwURqRloIi0k79WLcd7w
	 h2Zd8CTNlL9TJ3OB0Dy2K+mQETPLneAzET4vbPE35yG/gTJ+sLVAwpTajVtnyJdZ4f
	 4E3BVHqUuIUsL3gqaH7+3no5Ioh0eqOlAe2fQ0iExv67igErCIUxPFvMvp5UmxIL6i
	 3Fw3aow1IT/rVfxbHiMbZszFzkGDVRjPOo0TgRv2NCl6fzj0/7F1PFP5AoOvLoUL9X
	 HAdl5rnCz6mvzl/T3TcX1+KLH24StURHKpaa5Nsuo5I0xSZ95vy1RPKx2FAtyQpkn3
	 UOY4gxmsrHwGQ==
Message-ID: <sashiko-outbox-264936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 5/5] riscv_cbqri: Add CBQRI capacity allocation
 platform driver
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RHJldyBGdXN0aW5pIChUZW5zdG9ycmVudCk=?= <fustini@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-dfustini-atl-sc-cbqri-dt-v14-5-bd3fd85c9eff@kernel.org>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-5-bd3fd85c9eff@kernel.org>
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
Date: Sat, 12 Dec 2026 03:28:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] riscv_cbqri: cbqri_capacity_of_cache() skips offline clusters
  at boot
- [Medium] riscv_cbqri: devm_ioremap_resource() violates permanent
  mapping lifetime
--

commit 8d15c135bfca0deddda68ac3fed955eddfdab6e7
Author: Drew Fustini (Tenstorrent) <fustini@kernel.org>

riscv_cbqri: Add CBQRI capacity allocation platform driver

This commit adds a platform driver for RISC-V CBQRI capacity controllers
attached to L2 or L3 cache nodes.  It maps the "cbqri" register block,
resolves the cache ID through cacheinfo, and registers the controller
with the CBQRI core.

> diff --git a/drivers/resctrl/cbqri_capacity.c b/drivers/resctrl/cbqri_cap=
acity.c
> new file mode 100644
> index 0000000000000..4eb79e4da93fa
> --- /dev/null
> +++ b/drivers/resctrl/cbqri_capacity.c
> @@ -0,0 +1,144 @@

[ ... ]

> +static int cbqri_capacity_of_cache(struct device *dev, u32 *cache_level,
> +				   u32 *cache_id)
> +{

[ ... ]

> +	cpus_read_lock();
> +	for_each_online_cpu(cpu) {
> +		struct cacheinfo *ci =3D get_cpu_cacheinfo_level(cpu, *cache_level);
> +
> +		if (ci && ci->fw_token =3D=3D cache_np) {
> +			*cache_id =3D ci->id;
> +			found =3D true;
> +			break;
> +		}
> +	}
> +	cpus_read_unlock();
> +
> +	if (!found)
> +		return dev_err_probe(dev, -ENODEV,
> +				     "no online hart reports an L%u cache with a cache id for this n=
ode\n",
> +				     *cache_level);
> +
> +	return 0;
> +}

[Severity: Medium]
Can cbqri_capacity_of_cache() miss capacity controllers for clusters whose
harts are offline at boot?

When booting with maxcpus=3D1 on a multi-cluster or per-hart L2 system,
offline harts have no populated cacheinfo during device_initcall, so
cbqri_capacity_probe() fails permanently with -ENODEV for their caches.

cbqri_resctrl_pick_caches() snapshots cbqri_controllers once at
late_initcall.  When those harts are later brought online via CPU
hotplug, cbqri_attach_cpu_to_all_ctrls() finds no controller for their
cache ID and leaves them permanently outside resctrl control.

Since cache_of_set_id() in drivers/base/cacheinfo.c derives DT cache IDs
purely from static DT CPU and cache nodes, sharing an OF cache-ID lookup
helper would allow cbqri_capacity_of_cache() to resolve cache_id
regardless of which harts are online at probe time.

[ ... ]

> +static int cbqri_capacity_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct cbqri_controller_info info;
> +	struct resource *res;
> +	void __iomem *base;
> +	u32 rcid_count, cache_level, cache_id;
> +	int ret;
> +
> +	res =3D platform_get_resource_byname(pdev, IORESOURCE_MEM, "cbqri");
> +	base =3D devm_ioremap_resource(dev, res);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);

[ ... ]

> +	ret =3D riscv_cbqri_register_cc(&info);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to register capacity controller\n");

[ ... ]

> +static struct platform_driver cbqri_capacity_driver =3D {
> +	.probe	=3D cbqri_capacity_probe,
> +	.driver =3D {
> +		.name		=3D "cbqri-capacity",
> +		.of_match_table	=3D cbqri_capacity_of_match,
> +		.probe_type	=3D PROBE_FORCE_SYNCHRONOUS,
> +		/*
> +		 * The controller is registered permanently into the
> +		 * CBQRI core for the life of the system. Block unbind
> +		 * so userspace cannot leave a dangling controller.
> +		 */
> +		.suppress_bind_attrs =3D true,
> +	},
> +};

[Severity: Medium]
Does devm_ioremap_resource() leave a dangling ctrl->base pointer if this
platform device is ever unbound or removed?

riscv_cbqri_register_cc() keeps info.base permanently with no
unregistration path, and include/linux/riscv_cbqri.h requires the caller
to keep base mapped for the life of the system.

Setting suppress_bind_attrs only hides sysfs bind/unbind on this driver.
Unbinding a managed fw_devlink supplier (such as an interrupt controller
or clock on a vendor cache node) still triggers
device_links_unbind_consumers() -> devres_release_all(), unmapping base.

Because ctrl->base remains live in cbqri_controllers, any subsequent
resctrl MMIO access, such as reading /sys/fs/resctrl/schemata, will fault
on the unmapped pointer.

Using non-devm request_mem_region() and ioremap() and releasing them only
on probe error paths before riscv_cbqri_register_cc() succeeds would
satisfy the permanent lifetime contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dfustini-a=
tl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org?part=3D5
