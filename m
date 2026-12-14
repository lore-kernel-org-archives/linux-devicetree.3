Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260936;
	b=SxucyMm6ey9nmEM4qyxzXK5S6ZUzOosjRbVcWnq0RLaGttNda4KKDNxK6+4vQRH63RAS
	 5b+RsY+Hcpz4t5XxD3mIi25HOCHPQ/QVxE0rj34Tf8YMJ0RXhc7bZYF1jMArHQ9NfSZg0
	 A+PHsZ/vi+vbUZ4/F8Ny63uYHcv0VypwSChCvubP3uy1eYNpaIU4d9xJ8RSWawnBtMoyv
	 QCnZHSFsanTE6xTiLa14H1v/B8kYpwfG+Z9vcDCYLji1Rcs662XBmP9Gdmq+0x2GfwRJ2
	 HERkad+cVDmBi8Hzswc7lz1yNo1LSOgC+hnNejBUT18ZkUf/D2xN9y0+r3F5qcRiaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=neMtuBtWSivLzTZTViCkxz3/8/vZ+2vgyIed89wODLU=;
	b=R/I8/oUw+iDiNlj67uGyBHhU0ji0uJGPmDXuKBmvlEAVOJzYcbFL2QVIBNnuIdGRQ/hl
	 VnrP66N4QlHQThYBcKt2tmkSB3waiuMVRwniLB7UnIo+0dcDizF2nGhaXmpsRD8fxEOff
	 IMF0Rou5h0ZTeAFsw277KJE/foN3mx93dW/GFVCmd21BhedJbBPD4VjdX5TJIXaRP2qJV
	 D4Khx5UGbxmxMeCCObV3qj9YRMlablHqrTfTkpc6IqWRAGqToqLR/s+IkCh2lSJQHIYcg
	 283/ig/iuWpGzfnHwmzVlIEU/61SEB8YK3+iMNn8UYGKJyf2CxZFAfqR8+DqMIObVPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhioXfXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A1D606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhioXfXu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AC831F00936;
	Mon, 14 Dec 2026 15:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260935;
	bh=neMtuBtWSivLzTZTViCkxz3/8/vZ+2vgyIed89wODLU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KhioXfXuvJDcl/f7gp9lhJkcdXznBJ5aZ8p39M4RX4QtQqD/1oTxfj+klE83lngdY
	 ppzbM1shTdqo2JaMEZIGdzzjEQg4R7rGWmCMMMTHl1E/iYBcu1maaAc1uwUdg2usj+
	 5j6npyzQAOSDxkpMhJFGCiSYAo53Qbs5mNad2hu4oAkcMW5sVpbnqXTauX20fW7dFk
	 RyfqvxZilwKZ4GLkm+KKcAyzKTTNeeFV3E8wsqSdQif833R+fwxtFw7NN6pOFC2sEA
	 o9bG+cK7rnWD97M6UfZNpl2NnGzxiGgXzykJYmo9+bXiz6dL+ad4xyP/I+t+rL4Xs5
	 mt6k5BXxORj8g==
Message-ID: <sashiko-outbox-268813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/6] cacheinfo: Expose the code to generate a
 cache-id from a device_node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yin Li" <yin.li@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-2-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-2-d66399ede171@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 15:08:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] cacheinfo: cache_of_calculate_id() lacks a !CONFIG_OF stub
- [Low] cacheinfo: cache_of_calculate_id() exposes undocumented ~0 error
  sentinel
--

commit 2847c661e4d86e1bc1e8279bddb665791264ea86
Author: James Morse <james.morse@arm.com>

cacheinfo: Expose the code to generate a cache-id from a device_node

This commit splits the cache-id calculation out of cache_of_set_id() into a
new cache_of_calculate_id() helper and declares it in
include/linux/cacheinfo.h for external callers.

> diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
> index eb8a907f6d50b..a4b10f3a90079 100644
> --- a/drivers/base/cacheinfo.c
> +++ b/drivers/base/cacheinfo.c
> @@ -243,8 +243,7 @@ static bool match_cache_node(struct device_node *cpu,
>  #define arch_compact_of_hwid(_x)	(_x)
>  #endif
> =20
> -static void cache_of_set_id(struct cacheinfo *this_leaf,
> -			    struct device_node *cache_node)
> +u32 cache_of_calculate_id(struct device_node *cache_node)
>  {
>  	struct device_node *cpu;
>  	u32 min_id =3D ~0;
> @@ -255,15 +254,23 @@ static void cache_of_set_id(struct cacheinfo *this_=
leaf,
>  		id =3D arch_compact_of_hwid(id);
>  		if (FIELD_GET(GENMASK_ULL(63, 32), id)) {
>  			of_node_put(cpu);
> -			return;
> +			return ~0;
>  		}
> =20
>  		if (match_cache_node(cpu, cache_node))
>  			min_id =3D min(min_id, id);
>  	}
> =20
> -	if (min_id !=3D ~0) {
> -		this_leaf->id =3D min_id;
> +	return min_id;
> +}

[Severity: Low]
Should cache_of_calculate_id() document its contract and avoid exposing a
raw ~0 error sentinel?

Now that this helper is public, callers have to hardcode ~0 without a named
constant or kernel-doc describing its failure conditions and locking
semantics, unlike sibling get_cpu_cacheinfo_id().

Returning a raw u32 also makes a valid 32-bit compacted hardware ID of
0xffffffff indistinguishable from failure, since arch_compact_of_hwid() on
arm64 packs all 32 affinity bits into bits 31..0.

Returning an int status code with a u32 *id out-parameter (or documenting a
named sentinel in kernel-doc) would avoid this ambiguity.  Also, cache_node
could be const struct device_node * to match match_cache_node().

[ ... ]

> diff --git a/include/linux/cacheinfo.h b/include/linux/cacheinfo.h
> index 56fa646df0d12..469d490968acb 100644
> --- a/include/linux/cacheinfo.h
> +++ b/include/linux/cacheinfo.h
> @@ -114,6 +114,7 @@ int acpi_get_cache_info(unsigned int cpu,
>  #endif
> =20
>  const struct attribute_group *cache_get_priv_group(struct cacheinfo *thi=
s_leaf);
> +u32 cache_of_calculate_id(struct device_node *np);

[Severity: Low]
Does cache_of_calculate_id() need a !CONFIG_OF stub?

The declaration here is unconditional, while the definition in
drivers/base/cacheinfo.c is inside #ifdef CONFIG_OF and the matching #else
block omits it, unlike init_of_cache_level() and acpi_get_cache_info().

Any caller built with CONFIG_OF=3Dn, such as under COMPILE_TEST or on a
non-OF architecture, will hit an undefined reference at link time.  Adding
a !CONFIG_OF stub in this header or in the #else block of
drivers/base/cacheinfo.c would prevent link failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mpam-resct=
rl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com?part=3D2
