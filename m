Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260941;
	b=m+1L5igRVES3ppLEnjblSrvKtfJqctWf5mPVz6q0V0Bm5OkbCSYDb0u32T6QJWK2+NO7
	 lJcNpupbD03SW+BxJScUAcv08L0pNTHEoqfazxn2Exwg4aW+w+DuOIvoecyClAMHgCQHf
	 ExG9ORcMvEzHFiTZinseDsdR+KDDwe2NLzHyYrLWfAEF/y/UmBT9IJAqAVAPhYZPiLaeT
	 pIIdVswazdTHt06bWfjseGQmmzhyOMv5a2zLbFvThFgI/055gpXHl0WQNLSR/aQQx9qp0
	 SQK6xjbJerRaAIYYk4moN7DTD1q19dmyerdbrgUBbYkKMb0H74AXoYYGIF21HWjZ92w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XCtsg6r2HeKoERXmuxjLzrIcF1CF553IbHaOcVj3gFE=;
	b=G2Yilk5XE9+GhgScUmwDZntx10+3yDHZbIIMXS+OyFdBnT+bGfplIXc/GQaxnAAkPoQa
	 1wkYEsHkR68sOzyR0wGSbEal3sKde9Vc3DuxJBeTmntFw4ln4TRBoSuP9bz43+1lZLCmD
	 MW7C4PistHvBGOq9H8ORdH5yNlLvOU8oegwtZX+G/wW4ayiFzVm9KlEv21WhO2S6pkGS6
	 R7jNpxnHex6X2HyYgcKUrG130DMAF0RVi8fvffX4yOQo/SYAhw/95c3ZXr41CTSz/t96i
	 focrmZ6KDhy7rujnulheuuBdxq+ELSaS5T25x4q3ZLQuKLjF4ur/yWjj54ju0JuJcWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSSYU7FL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFD6606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSSYU7FL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7621F01563;
	Mon, 14 Dec 2026 15:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260941;
	bh=XCtsg6r2HeKoERXmuxjLzrIcF1CF553IbHaOcVj3gFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dSSYU7FLDN9vdMVHojHF2YZSCE3iP+ug9Nz19KDRJN4/rXRV/4x4FueYGmC5ffpPi
	 XIiJvGyOIpQW832ZMZg++cRELQUxQZKLLjq+pPo6Lxafgw4bUy1err8pUUaNPEihh0
	 EdRk+hm83qlbAY68BhMpszFxvDsxw5cMjzlpvYNaL+lhGIZk4OTTJJaVpeXcPyZPv5
	 jlVMM/bjJ/EZBvx1dBYY4hdOGRhUPLQX6L2pDXr0xUSZeCG9FIZf9kKlWGCmt8sP/5
	 +SdW8Af9Ds1JaGke12OZ/Z1i/Y2/9GTOwWHNMCx6jhz8Fkx5DYSeauMaqLxd5IP6DD
	 +gOoMHNy/2RpA==
Message-ID: <sashiko-outbox-268814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC
 on DT platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yin Li" <yin.li@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 15:09:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm_mpam: memory-parented MSCs never created in
  mpam_dt_create_foundling_msc()
- [High] arm_mpam: invalid compatible memory check in
  update_msc_accessibility()
- [High] arm_mpam: vMSC aliasing in mpam_vmsc_find() for DT memory MSCs
--

commit 74ca9c093492438e21df8235ae680054ee8079a3
Author: Shanker Donthineni <sdonthineni@nvidia.com>

arm_mpam: Add support for memory controller MSC on DT platforms

This commit adds Device Tree support for discovering memory-controller MSCs
by deriving the component ID from the NUMA node, creating a memory-class
RIS, and treating MSCs with a memory parent as accessible from all CPUs.

> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_device=
s.c
> index bc8d45a3a392a..51cb7e691e1a6 100644
> --- a/drivers/resctrl/mpam_devices.c
> +++ b/drivers/resctrl/mpam_devices.c
> @@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *=
msc, struct device_node *np,

[ ... ]

> +	} else if (type =3D=3D MPAM_CLASS_MEMORY) {
> +		err =3D of_node_to_nid(np);
> +		component_id =3D (err =3D=3D NUMA_NO_NODE) ? 0 : err;
> +		class_id =3D MPAM_CLASS_ID_DEFAULT;
>  	}
> =20
> -	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
> +	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>  }

[Severity: High]
Does this alias multiple DT memory-controller MSCs onto the same mpam_vmsc
in mpam_vmsc_find()?

of_device_alloc() sets pdev->id to PLATFORM_DEVID_NONE (-1) for all DT
platform devices, so do_mpam_msc_drv_probe() leaves msc->id as -1 for every
DT MSC.  When two memory-controller MSCs share a NUMA node (or omit
numa-node-id and fall back to component_id 0), they resolve to the same
mpam_component, where mpam_vmsc_find() matches by vmsc->msc->id =3D=3D msc-=
>id:

drivers/resctrl/mpam_devices.c:mpam_vmsc_find() {
	...
	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
		if (vmsc->msc->id =3D=3D msc->id)
			return vmsc;
	}
	...
}

Because -1 =3D=3D -1, the second MSC reuses the first MSC's vmsc.
mpam_ris_hw_probe() then dereferences ris->vmsc->msc to probe the first MSC
without its locks, and runtime config or monitoring only touches the first
MSC.

If the first MSC is removed before the second, vmsc stays alive with a
dangling vmsc->msc pointer, causing a use-after-free on later traversal or
teardown.  Matching on vmsc->msc =3D=3D msc (or assigning unique IDs to DT =
MSCs)
would avoid the aliasing.

[ ... ]

> @@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_ms=
c *msc)
>  	} else {
>  		if (of_device_is_compatible(parent, "cache"))
>  			get_cpumask_from_cache(parent, &msc->accessibility);
> +		else if (of_device_is_compatible(parent, "memory"))
> +			cpumask_copy(&msc->accessibility, cpu_possible_mask);
>  		else
>  			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>  	}

[Severity: High]
Can of_device_is_compatible(parent, "memory") ever match a standard DT
memory node or a memory-controller MSC under a bus node?

Standard DT memory nodes use device_type =3D "memory" rather than
compatible =3D "memory".  Memory-controller MSCs identified by
arm,mpam-memory-controller-msc may also live under a simple-bus (such as
/soc) or a vendor memory-controller parent.

In either case update_msc_accessibility() leaves msc->accessibility empty,
so do_mpam_msc_drv_probe() aborts with -EINVAL.  Because mpam_dt_count_msc()
already counted the node in fw_num_msc, mpam_num_msc never reaches
fw_num_msc and MPAM discovery stalls for the whole system.

Checking of_device_is_compatible(msc->pdev->dev.of_node,
"arm,mpam-memory-controller-msc") (or of_node_is_type(parent, "memory"))
would cover these placements.

[Severity: High]
Will an MSC placed under a memory parent ever be instantiated as a
platform_device?

of_platform_default_populate() does not descend into memory nodes, and
mpam_dt_create_foundling_msc() only creates foundling devices for children
of "cache" nodes.

Because mpam_dt_count_msc() still counts any available arm,mpam-msc node
into fw_num_msc, an unpopulated MSC under a memory parent prevents
mpam_num_msc from ever reaching fw_num_msc in mpam_msc_drv_probe(), stalling
MPAM discovery system-wide.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mpam-resct=
rl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com?part=3D4
