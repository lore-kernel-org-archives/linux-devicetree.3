Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841792;
	b=jTUJUVln9BIw3o46sxwM9KVvpj75ty2QoTqSOpuTfu2zXCj0Ib8OGyFt98N7madxhP/C
	 pBaBZpZVEMceLpKp7Ugy145D2JlAteNVRwcpZy4KW/Nq1xftsWVgw+cA2syXdlcTxmFQq
	 zGth9jMfzJS9szrh4xrbx8Xy7v1VkHSseuf4Qm5Ou80yzK5meg1BtUviuxW6wUI3YLh5w
	 IGJAfLi6yMWAPrp0chlcbYtVVN1jDsEIPUygBKpj5w4iW0OlTjZrkVuyyVUDqpuLrra1D
	 z0LZEkXKSE/oKtTZkeeH+48Dd2BxWXK1Ol5ucnoLJiWNhiYjaMJIxMwCYhIHu6U0LCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kMokm/yLXbgPl9dFCkDwoDhxfzcbYO738oOOEvkffRU=;
	b=dpqzsNyUmfUM5vuyYd2gEWWa6yzUsiyD6DEmAuO/1lgsGiwlAyW+9NaBySKgD7L7CRTf
	 7j+KzgQ18JO/REmGjjJT4ggxEK8ZfOFv+zvjykUvKeiTzcT05LDzJsNXmnanrEc7meJG1
	 +I0SovCw+D6IzD5s0f8nv0a03tnfG9wCeQNlcpj+SSJnw+ZWOi5ykAnEZv3oHLXS+vYTg
	 QHwsAFjszAsnsGhr27UCkh/DRmw9gac4KJwC+6N/7+uw4h53EKLDWppS86ax63NhovttP
	 CBCLhehLAJeB7ffsV0lBy/voCLcu/GyMYDsjSAyCAJeDK8msA+bisfBDzukZCoGGlBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSMAg61P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA634606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 18:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSMAg61P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4509C1F0092B;
	Wed,  9 Dec 2026 18:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841792;
	bh=kMokm/yLXbgPl9dFCkDwoDhxfzcbYO738oOOEvkffRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oSMAg61P3jPhNmcJamKOzRw9cnsWnI0Y8hGQXGAZTPzMO8QUgC+1K4HwT+Q0AX2OJ
	 eeTXF7XhMCYkTnPX0/OZ4peWIpHIKNUYoJhB4gIN8eqjHhVTyZcjVlanX7kbkjhX6f
	 XPZs2PeiT4AZL7rWTchPGAfQcMPCLPy7wieLoZUCunyXcKJnJVhq8kZZiavmnE47vd
	 jXmQJkGVKRMJmwNkJmUIyI+TNxzkJvk6/J4JrhW6zya0cLgPxDKLyIVGoxMCHftSSM
	 ePB7pXy2jS/LtVlA0NCQ635LZ/92UWCZLQkBX+KBjur21Pztpun6DRLU+R9eLQvgt3
	 cwzwqZQaalkyw==
Message-ID: <sashiko-outbox-259376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/12] drm/tidss: Add support for AM62P display
 subsystem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-beagley-ai-display-v6-10-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
 <20261209-beagley-ai-display-v6-10-191e4892223a@ideasonboard.com>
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
Date: Wed, 09 Dec 2026 18:43:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/tidss: UAF and ordering race on drvdata in tidss_remove()
  vs tidss_bind()
- [Medium] drm/tidss: unlocked tidss->irq_mask update in
  tidss_irq_install()
- [Low] drm/tidss: data race on global dispc_common_regmap across dual
  DSS instances
--

commit 9b5aa58f00e0b9454949dfc6639d8c0b6f6497ec
Author: Swamil Jain <s-jain1@ti.com>

drm/tidss: Add support for AM62P display subsystem

This commit adds the "ti,am62p-dss" compatible string to tidss_of_table[],
reusing dispc_am625_feats to enable the dual DSS instances on TI AM62P.

> diff --git a/drivers/gpu/drm/tidss/tidss_drv.c b/drivers/gpu/drm/tidss/ti=
dss_drv.c
> index 01e9ed91e0f71..c94b89ea68181 100644
> --- a/drivers/gpu/drm/tidss/tidss_drv.c
> +++ b/drivers/gpu/drm/tidss/tidss_drv.c
> @@ -321,6 +321,7 @@ static const struct of_device_id tidss_of_table[] =3D=
 {
>  	{ .compatible =3D "ti,am625-dss", .data =3D &dispc_am625_feats, },
>  	{ .compatible =3D "ti,am62a7-dss", .data =3D &dispc_am625_feats, },
>  	{ .compatible =3D "ti,am62l-dss", .data =3D &dispc_am62l_feats, },
> +	{ .compatible =3D "ti,am62p-dss", .data =3D &dispc_am625_feats, },
>  	{ .compatible =3D "ti,am65x-dss", .data =3D &dispc_am65x_feats, },
>  	{ .compatible =3D "ti,j721e-dss", .data =3D &dispc_j721e_feats, },
>  	{ }

[Severity: Medium]
Can tidss_remove() dereference a freed tidss_device when it races with a
deferred component bind?

On OLDI-enabled DSS instances, tidss_oldi_probe() calls component_add() ->
tidss_master_bind() -> tidss_bind(dev, true) under component_mutex without
holding device_lock(tidss_dev).  Concurrently, tidss_exit() unregisters
tidss_platform_driver before tidss_oldi_driver, running tidss_remove()
without component_mutex:

CPU0 (deferred OLDI probe)        CPU1 (rmmod tidss)
tidss_oldi_probe()
  component_add()
    ...
    tidss_bind(dev, true)
      devm_drm_dev_alloc()
      tidss->has_oldi_components =3D true
      platform_set_drvdata(..., tidss)
                                  tidss_remove()
                                    tidss =3D dev_get_drvdata(dev)
      tidss_modeset_init() fails
      platform_set_drvdata(..., NULL)
    devres_release_group()
      /* frees tidss */
                                    if (tidss &&
                                        !tidss->has_oldi_components)
                                      <-- use-after-free

When tidss_bind() fails (for example with -EPROBE_DEFER),
try_to_bring_up_aggregate_device() releases the component devres group and
frees tidss while tidss_remove() still holds the drvdata pointer.

There is also no release/acquire ordering between setting
tidss->has_oldi_components and platform_set_drvdata(), so on ARM64
tidss_remove() can see a non-NULL tidss with has_oldi_components still
false and call tidss_unbind() concurrently with tidss_bind().

[Severity: Medium]
Can tidss_irq_install() race with tidss_irq_resume() over tidss->irq_mask?

In tidss_bind(dev, true), pm_runtime_enable() runs before
tidss_irq_install() without holding device_lock(dev).  A concurrent write
of "on" to the device's power/control sysfs attribute can invoke
tidss_pm_runtime_resume() -> tidss_irq_resume() while tidss_irq_install()
is populating tidss->irq_mask:

CPU0 (component bind)         CPU1 (sysfs power/control)
tidss_bind(dev, true)
  pm_runtime_enable(dev)
  ...
  tidss_irq_install()
    tidss->irq_mask =3D 0
                              control_store()
                                pm_runtime_forbid()
                                  ...
                                  tidss_irq_resume()
                                    lock(&tidss->irq_lock)
                                    tidss_irq_update()  <-- data race
                                    unlock(&tidss->irq_lock)
    tidss->irq_mask |=3D ...

tidss_irq_install() updates tidss->irq_mask without holding tidss->irq_lock
and never calls tidss_irq_update(), so the DISPC hardware can be left with
a zero or partial IRQ enable mask while pm_runtime_forbid() keeps the
device resumed.

[Severity: Low]
Does enabling two DSS instances on AM62P introduce a data race on the
global dispc_common_regmap pointer?

AM62P is the first tidss SoC with two concurrent DSS instances (dss0 and
dss1).  dispc_init() writes the file-scope dispc_common_regmap without
synchronization while an already-bound sibling instance reads it via REG()
on every common-register access:

CPU0 (dss0 active)                CPU1 (dss1 probe)
<hardirq>
tidss_irq_handler()
  ...
  dispc_k3_clear_irqstatus()
    dispc_read(..., DISPC_IRQSTATUS)
                                  dispc_init()
                                    dispc_common_regmap =3D ...
      -> REG() reads dispc_common_regmap  <-- data race

Both AM62P instances write the same tidss_am65x_common_regs pointer, so
register offsets are not corrupted, but the concurrent unmarked read and
write is a data race under strict KCSAN and breaks multi-instance
isolation.  Indexing dispc->feat->common_regs directly from
struct dispc_device would eliminate the shared global.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-beagley-ai=
-display-v6-0-191e4892223a@ideasonboard.com?part=3D10
