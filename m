Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261209;
	b=kZip9t2Uod3zEVUvJP4e/LOhxyEUiZlGwsURLfTwrTsc2G5hvD3dqPxTN05g1ClwSkTI
	 /S0k+47k5rguXUn5uZDokkJqyR4Qw6DDc8+IjOE+PR+t4FPJOOOZ0ezliApnKO4ygVJ9W
	 6fSRzyyfI/LemWi84THgD1d/Gy/DYKYwqnRBWJ0Fr+V/NfCfc3rfRoQiHGijotquojW+o
	 Z19pKErJrxWoiwj9fY6wvr8BXoREmveMG85HxC/DuH4xcsWyK+goHGkT9ANV5lBGaSJRk
	 coQZXgs83Rwn6Oe0pHJmy6Shj2fxRqMwBKAR6+DnJF1oyUmFvtF9f8mijhB5g1wFTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=blvtqpoXikLbs6tmaK6BerJWQwh33B8ZueOWHRXV49I=;
	b=lH+3f/5Nebk+PV9LLeolpzyzbUkE9o7xps706E4xd87E2Uf3pj04Dudajy4Hvf71aTsV
	 mHVwqHtfUEnfA3t1WcTZhC5tJZASwbvkF3ASUBgLtdPS+RYMBlBCMw0QepBO27EJ+MzkI
	 H/8RMk8WXiPA3usiDl/j3I1Wo5iSgH0PEpuK256QxrChbhVsc1wH5X+QkiCajqRdv5lA2
	 rA+GMiek4QrAtdrUmA4Ynm3yQc1kLyF9CyT21GqPMivHOUp2HLfXVWd+0/YAMNDzgikc5
	 vZ+3TT8S0bWPsONYH0dk90qpGgb2R8Nqjd22QVIX1M5Tdii4oIb3ESCChfuzBze0Aag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4Sh1LY5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128DB606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4Sh1LY5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C71F1F01563;
	Mon, 14 Dec 2026 15:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261208;
	bh=blvtqpoXikLbs6tmaK6BerJWQwh33B8ZueOWHRXV49I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l4Sh1LY5Xw+/IUh7CtK2Nxb1dj48FycDq1PPTKfbB1xPp9SRi4rwezXdZ6hvBvcne
	 1R34+n8Ab4nccAdSSCn66IgvdRsDhfoTfBI0VfyQdKt/T3OaMy7Bfg3+GKA7vwUZ2I
	 9kZHrPynXP5KHuQHY6Hj7M0bbMZ3bLM1OXceYaZ5IGLJzgDaZf7AgW6tR4aeYbROUU
	 wY5O4+3PSwPZJmy/BGd7LmVacNjPRonTGNoaFiHxGtWF1l7FtrDPW9+PYtyihMlpeA
	 B4YP2RMauk9NAI0AoKcHNj8FDprw0dcljGvz8TIO4vwRrZZzmIhXMIIa23dEAPxfJb
	 9nom59yszRgbQ==
Message-ID: <sashiko-outbox-268825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/6] arm_mpam: Add device tree support for MSC
 probing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yin Li" <yin.li@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-3-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-3-d66399ede171@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 15:13:28 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] arm_mpam: DT MSCs all get id -1 and collide in mpam_vmsc_find()
- [Medium] arm_mpam: DT MSC counting and accessibility mismatch stalls
  discovery
- [Medium] arm_mpam: DT MSC discovery and counting ignore disabled
  ancestor nodes
- [Medium] arm_mpam: unbounded stack recursion in
  __mpam_get_cpumask_from_cache_id()
- [Medium] arm_mpam: O(N^2*L^2) per-call and O(N^3*L^2) boot DT cache
  traversal
- [Low] arm_mpam: ignored error and partial cpumask in
  update_msc_accessibility()
- [Low] arm_mpam: redundant __free(device_node) cache variable
  initialized to NULL
- [Low] arm_mpam: unvalidated u32 cache-level truncated to u8 in DT
  parser
--

commit d956174ae477027ed9b732f8e53e2dc699701975
Author: James Morse <james.morse@arm.com>

arm_mpam: Add device tree support for MSC probing

This commit adds device tree support for probing MPAM MSC devices,
computing cache IDs and CPU affinity from DT cache nodes, and creating
RIS entries for cache MSCs.

> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_device=
s.c
> index 27abf60f4d675..bc8d45a3a392a 100644
> --- a/drivers/resctrl/mpam_devices.c
> +++ b/drivers/resctrl/mpam_devices.c

[ ... ]

> @@ -263,6 +266,140 @@ static void mpam_free_garbage(void)
>  	}
>  }
> =20
> +/* Called recursively to walk the list of caches from a particular CPU */
> +static void __mpam_get_cpumask_from_cache_id(int cpu, struct device_node=
 *cache_node,
> +					     u32 cache_id,
> +					     u32 cache_level,
> +					     cpumask_t *affinity)
> +{
> +	int err;
> +	u32 iter_level;
> +	u32 iter_cache_id;
> +	struct device_node *iter_node __free(device_node) =3D of_find_next_cach=
e_node(cache_node);
> +
> +	if (!iter_node)
> +		return;
> +
> +	err =3D of_property_read_u32(iter_node, "cache-level", &iter_level);
> +	if (err)
> +		return;
> +
> +	/*
> +	 * get_cpu_cacheinfo_id() isn't ready until sometime
> +	 * during device_initcall(). Use cache_of_calculate_id().
> +	 */
> +	iter_cache_id =3D cache_of_calculate_id(iter_node);
> +	if (iter_cache_id =3D=3D ~0U)
> +		return;
> +
> +	if (iter_level =3D=3D cache_level && iter_cache_id =3D=3D cache_id)
> +		cpumask_set_cpu(cpu, affinity);
> +
> +	if (iter_level < cache_level)
> +		__mpam_get_cpumask_from_cache_id(cpu, iter_node, cache_id,
> +						 cache_level, affinity);
> +}

[Severity: Medium]
Can __mpam_get_cpumask_from_cache_id() overflow the kernel stack on a
malformed DT with a cyclic or non-increasing cache phandle chain?

It recurses whenever iter_level < cache_level without checking that
iter_level strictly increased or bounding depth.  Because iter_node uses
__free(device_node), of_node_put() runs after the recursive call, preventing
tail-call optimization and keeping every frame on the stack.  An iterative
loop requiring strictly increasing cache-level, as in init_of_cache_level(),
would avoid this.

> +/*
> + * The cacheinfo structures are only populated when CPUs are online.
> + * This helper walks the device tree to include offline CPUs too.
> + */
> +int mpam_get_cpumask_from_cache_id(u32 cache_id, u32 cache_level,
> +				   cpumask_t *affinity)
> +{
> +	int cpu;
> +
> +	if (!acpi_disabled)
> +		return acpi_pptt_get_cpumask_from_cache_id(cache_id, affinity);
> +
> +	cpumask_clear(affinity);
> +	for_each_possible_cpu(cpu) {
> +		struct device_node *cpu_node __free(device_node) =3D of_get_cpu_node(c=
pu, NULL);
> +		if (!cpu_node) {
> +			pr_err("Failed to find cpu%d device node\n", cpu);
> +			return -ENOENT;
> +		}
> +
> +		__mpam_get_cpumask_from_cache_id(cpu, cpu_node, cache_id,
> +						 cache_level, affinity);
> +	}
> +
> +	return 0;
> +}
> +
> +static int get_cpumask_from_cache(struct device_node *cache,
> +				  cpumask_t *affinity)
> +{
> +	int err;
> +	u32 cache_level;
> +	u32 cache_id;
> +
> +	err =3D of_property_read_u32(cache, "cache-level", &cache_level);
> +	if (err) {
> +		pr_err("Failed to read cache-level from cache node\n");
> +		return -ENOENT;
> +	}
> +
> +	cache_id =3D cache_of_calculate_id(cache);
> +	if (cache_id =3D=3D ~0U) {
> +		pr_err("Failed to calculate cache-id from cache node\n");
> +		return -ENOENT;
> +	}
> +
> +	return mpam_get_cpumask_from_cache_id(cache_id, cache_level, affinity);
> +}

[Severity: Medium]
Does this DT cache traversal scale poorly enough to cause boot stalls on
high-core-count systems?

mpam_get_cpumask_from_cache_id() loops over all possible CPUs via
of_get_cpu_node(), and __mpam_get_cpumask_from_cache_id() calls
cache_of_calculate_id() on every intermediate cache level before checking
iter_level =3D=3D cache_level; each cache_of_calculate_id() walks all OF CPU
nodes and their cache chains.  get_cpumask_from_cache() also already holds
the target cache node pointer, yet delegates to
mpam_get_cpumask_from_cache_id() instead of matching the pointer directly.

Because this runs twice per cache MSC during probe and again per component
in topology_matches_l3(), it performs O(N^2 * L^2) work per call and up to
O(N^3 * L^2) at boot under devtree_lock.

> +static int mpam_dt_count_msc(void)
> +{
> +	int count =3D 0;
> +	struct device_node *np;
> +
> +	for_each_compatible_node(np, NULL, "arm,mpam-msc") {
> +		if (of_device_is_available(np))
> +			count++;
> +	}
> +
> +	return count;
> +}

[Severity: Medium]
Do mpam_dt_count_msc() and mpam_dt_create_foundling_msc() account for
disabled ancestor nodes?

of_device_is_available() only checks the node's own status property.  If a
parent bus is marked status =3D "disabled" while a child arm,mpam-msc node
omits status, of_platform_default_populate() skips the child, but
mpam_dt_count_msc() still counts it into fw_num_msc, preventing
mpam_num_msc from reaching fw_num_msc and stalling MPAM discovery.
Similarly, mpam_dt_create_foundling_msc() does not check whether the parent
cache node is available, so it can instantiate and probe an MSC under a
disabled cache, risking MMIO accesses to disabled hardware.

> +static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_no=
de *np,
> +				  u8 ris_idx)
> +{
> +	int err =3D 0;
> +	u32 level =3D 0;
> +	u32 cache_id;
> +	struct device *dev =3D &msc->pdev->dev;
> +	struct device_node *cache __free(device_node) =3D NULL;
> +	struct device_node *parent __free(device_node) =3D of_get_parent(np);
> +
> +	if (of_device_is_compatible(parent, "cache")) {
> +		cache =3D of_node_get(parent);
> +	} else {
> +		/* For now, only caches are supported */
> +		cache =3D NULL;
> +		return err;
> +	}

[Severity: Low]
This isn't a bug, but cache is declared with __free(device_node) =3D NULL a=
nd
assigned later with an unnecessary extra of_node_get(parent), even though
parent is already held for the whole function scope.  Using parent directly
avoids the extra reference pair and follows the cleanup helper convention
of initializing __free() variables in a single statement.

> +	err =3D of_property_read_u32(cache, "cache-level", &level);
> +	if (err) {
> +		dev_err_once(dev, "Failed to read cache-level\n");
> +		return err;
> +	}
> +
> +	cache_id =3D cache_of_calculate_id(cache);
> +	if (cache_id =3D=3D ~0U) {
> +		dev_err_once(dev, "Failed to calculate cache-id\n");
> +		return -ENOENT;
> +	}
> +
> +	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
> +}

[Severity: Low]
Should level be range-checked before passing it to mpam_ris_create()?

mpam_ris_create() takes a u8 class_id, so an unvalidated u32 cache-level
from DT allows level =3D=3D 0 (unlike acpi_mpam_parse_resource(), which rej=
ects
level <=3D 0) and silently truncates values above U8_MAX modulo 256, groupi=
ng
the RIS into the wrong mpam_class.

[ ... ]

> @@ -2392,15 +2519,34 @@ static int mpam_msc_setup_error_irq(struct mpam_m=
sc *msc)
>   */
>  static void update_msc_accessibility(struct mpam_msc *msc)
>  {
> +	struct device *dev =3D &msc->pdev->dev;
> +	struct device_node *parent;
>  	u32 affinity_id;
>  	int err;
> =20
> -	err =3D device_property_read_u32(&msc->pdev->dev, "cpu_affinity",
> -				       &affinity_id);
> -	if (err)
> +	if (!acpi_disabled) {
> +		err =3D device_property_read_u32(&msc->pdev->dev, "cpu_affinity",
> +					       &affinity_id);
> +		if (err)
> +			cpumask_copy(&msc->accessibility, cpu_possible_mask);
> +		else
> +			acpi_pptt_get_cpus_from_container(affinity_id,
> +							  &msc->accessibility);
> +
> +		return;
> +	}
> +
> +	/* Where an MSC can be accessed from depends on the path to of_node. */
> +	parent =3D of_get_parent(msc->pdev->dev.of_node);
> +	if (parent =3D=3D of_root) {
>  		cpumask_copy(&msc->accessibility, cpu_possible_mask);
> -	else
> -		acpi_pptt_get_cpus_from_container(affinity_id, &msc->accessibility);
> +	} else {
> +		if (of_device_is_compatible(parent, "cache"))
> +			get_cpumask_from_cache(parent, &msc->accessibility);

[Severity: Low]
Can discarding the return value of get_cpumask_from_cache() leave
msc->accessibility partially populated on error?

mpam_get_cpumask_from_cache_id() clears affinity once before looping over
possible CPUs and returns -ENOENT if of_get_cpu_node() fails for a later
CPU, without clearing bits already set.  Because update_msc_accessibility()
ignores the error, do_mpam_msc_drv_probe() passes its cpumask_empty() check
with a truncated mask and continues into IRQ setup and MMIO mapping instead
of failing immediately.

> +		else
> +			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
> +	}
> +	of_node_put(parent);
>  }

[Severity: Medium]
Will MPAM discovery stall if an arm,mpam-msc node sits under a simple-bus
(such as /soc) or another non-cache parent?

mpam_dt_count_msc() counts every available arm,mpam-msc node into
fw_num_msc, and mpam_msc_drv_probe() only registers
mpam_discovery_cpu_online once mpam_num_msc reaches fw_num_msc.  However,
update_msc_accessibility() rejects any parent other than of_root or "cache"
(making do_mpam_msc_drv_probe() fail with -EINVAL), and
mpam_dt_create_foundling_msc() only instantiates children under "cache"
nodes.  Any counted MSC that fails probe or is never instantiated
permanently blocks MPAM discovery for the entire system.

[ ... ]

> +static void mpam_dt_create_foundling_msc(void)
> +{
> +	for_each_compatible_node_scoped(cache, NULL, "cache") {
> +		for_each_child_of_node_scoped(cache, child) {
> +			if (!of_match_node(mpam_of_match, child))
> +				continue;
> +			if (!of_device_is_available(child))
> +				continue;
> +			if (of_node_check_flag(child, OF_POPULATED))
> +				continue;
> +			if (!of_platform_device_create(child, NULL, NULL))
> +				pr_err("Failed to create MSC device for %pOF\n", child);
> +		}
> +	}
> +}

[Severity: High]
Do all DT-probed MSCs end up with msc->id =3D=3D -1 and collide in
mpam_vmsc_find()?

of_device_add() sets pdev->id to PLATFORM_DEVID_NONE (-1) for all OF
platform devices, and do_mpam_msc_drv_probe() copies pdev->id into msc->id.
When two DT MSCs attach a RIS to the same component (for example, two MSCs
sharing a cache, or two MSCs with unparsed RIS indices auto-created in
MPAM_CLASS_UNKNOWN by mpam_get_or_create_ris()), mpam_vmsc_find() matches
vmsc->msc->id =3D=3D msc->id (-1 =3D=3D -1) and aliases the second MSC's RI=
S onto
the first MSC's vmsc.

During mpam_msc_hw_probe(), mpam_ris_hw_probe() then resolves ris->vmsc->msc
to the first MSC while holding only the second MSC's probe_lock and
part_sel_lock, failing lockdep assertions and performing unlocked register
accesses on the wrong MSC.  On teardown, removing the first MSC leaves its
vmsc linked on comp->vmsc because the second MSC's RIS is still on
vmsc->ris, causing a use-after-free on the freed first MSC when
mpam_ris_destroy() or mpam_apply_config() later dereferences vmsc->msc.
Assigning unique MSC IDs for DT devices, or matching vmsc->msc =3D=3D msc in
mpam_vmsc_find(), would avoid the aliasing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mpam-resct=
rl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com?part=3D3
