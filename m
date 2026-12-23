Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042839;
	b=qvbaj2bI4mBUPwsPi76m3Wt7KpHefyfOJw0PrBC2kSjZE92lSAPX+X6R7GVndReGy/N3
	 XhepaTojgIPhucdFsKNy4Foj9TWGoSHldY00jMGs4dzbk3ChcVx6NwGuEvXfq42kGKHAg
	 s1AK5vf+reHyaYByGDcFPRGT+M3RgRfj8mIM2uwGPImz1Jm+MhIM+Fcp6+I8LYnGzHU5/
	 7s3TIkTANWppV9b5xHfqWfJAlNwPvZxxQgrMjLFYznPXcw2cnI2QcBPD5/2jdC/n7gS+G
	 CeLppJF6NzJ8uAtrRSFq9ZX1P5o5YbYlV67Hhq0S+P1/IMEPjqia0jtezpaVaHn57gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042839;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lyZd7bovsDOmx6nhivcume8rU4Wx98YqL7Wm1VF9ziI=;
	b=2G1jSq2A56dOVyxPPjGtGMVifL/mSau9SpAzzhGXSbPC8jIzJT2ZZ13b4kB2gComPjdY
	 o3pXaJsE9P+ry2pzW6Ud+uQBWtrEEJ2F9qI7Ey36CPQktbjB3w/a1CHkxlrUz2ds6azcR
	 E5wGmedODRz//1l3TpG0A4CWI+39f7IvdIH+m886jkrutZXCNjAZaP6/ucv3M8VIM6xUO
	 r9F0m4TnH1tNPkJrwlpAL3z9B7z/nLMd97R3OZGDDE+oA4vBuBG6/4ZrTpPas3v/ISBo0
	 0acR+mUvzjaNaO9pNuD4DJrkSlH12NBIH8dOyfyP4Pv5Nhup10YGrxmbAdG98ruuFqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nCkjl/dn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B4D606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCkjl/dn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8651F000DB;
	Wed, 23 Dec 2026 16:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042839;
	bh=lyZd7bovsDOmx6nhivcume8rU4Wx98YqL7Wm1VF9ziI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nCkjl/dnHqhGz7o9VudiFrrkKJSkWhtCFEvQH5ZrdQdTRAHauRfVjcDiSTv9j9aYs
	 R5XrihtA4zWafsjj1qzG0g9pwC4nJAmbARS5mFbcBHxd3bY/SazQfNTEjQ6ROwNW/x
	 jU8PV9jNwu6b5NTJTfwxDzlhYbc9WmLfWfa40GFSeLSbVw7AOYpy6OkPJyVins7eCs
	 qmmMdd3UynOsyfTLyycOPHqBz0VZVX0HE36H4CChJbdPMba2K4u9sbL0l9nMQb6QUz
	 p/cb/jetMOaGMLq58zLGdUu3ULG/E3i79KfUqFcvsK7rIu2Uw1FMvJPwKzpNZWq7ic
	 wotrisulLIViQ==
Message-ID: <sashiko-outbox-286374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v27 04/15] net: pcs: implement Firmware node
 support for PCS driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-phylink-generic-pcs-v27-4-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-4-b8ad23a7bcc1@gmail.com>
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
Date: Wed, 23 Dec 2026 16:20:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net: pcs: nonexistent C++ header cerrno included in
  include/linux/pcs/pcs.h
- [Medium] net: pcs: requiring #pcs-cells breaks existing pcs-handle DT
  nodes
- [Low] net: pcs: missing locking and sleep context docs on new PCS APIs
- [Low] net: pcs: fwnode_phylink_pcs_count() disabled stub returns
  -ENOENT
--

commit 3066c4198edf9db729aa085fab010419395bd370
Author: Christian Marangi <ansuelsmth@gmail.com>

net: pcs: implement Firmware node support for PCS driver

This commit adds firmware node provider and consumer helpers for phylink
PCS drivers, allowing PCS instances to be registered by fwnode and
looked up via the pcs-handle property.

> diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
> new file mode 100644
> index 0000000000000..9300f482f6501
> --- /dev/null
> +++ b/drivers/net/pcs/pcs.c
> @@ -0,0 +1,282 @@

[ ... ]

> +static int fwnode_parse_pcsspec(const struct fwnode_handle *fwnode,
> +				unsigned int index, const char *name,
> +				struct fwnode_reference_args *out_args)
> +{

[ ... ]

> +	return fwnode_property_get_reference_args(fwnode, "pcs-handle",
> +						  "#pcs-cells", 0, index,
> +						  out_args);
> +}

[Severity: Medium]
Does passing "#pcs-cells" here break existing pcs-handle DT nodes that
omit #pcs-cells?

When nargs_prop is non-NULL, fwnode_property_get_reference_args() ignores
nargs=3D0.  On OF and software nodes, a referenced node without #pcs-cells
then fails with -EINVAL (and logs an error on OF via
of_phandle_iterator_next()), whereas ACPI falls back to 0 cells.

The common ethernet-controller.yaml binding defines pcs-handle without
#pcs-cells, as do existing in-tree DTS files.  fwnode_phylink_pcs_count()
makes the same call and would also fail with -EINVAL on those DTBs.

[ ... ]

> diff --git a/include/linux/pcs/pcs-provider.h b/include/linux/pcs/pcs-pro=
vider.h
> new file mode 100644
> index 0000000000000..0cd5872092608
> --- /dev/null
> +++ b/include/linux/pcs/pcs-provider.h
> @@ -0,0 +1,76 @@

[ ... ]

> +/**
> + * fwnode_pcs_add_provider - Registers a new PCS provider
> + * @fwnode: Firmware node
> + * @fwnode_xlate: xlate function to retrieve the PCS
> + * @data: Context data
> + *
> + * Register and add a new PCS provider to the global providers list
> + * for the firmware node. The relevant PCS from the PCS provider
> + * is retrieved from the passed fwnode_xlate function.
> + *
> + * The xlate function MUST return a pointer to an existing, already-allo=
cated
> + * struct phylink_pcs and MUST NOT dynamically allocate a new PCS.
> + * The same PCS object must be returned for a given firmware reference a=
nd args,
> + * as PCS pointer identity is used to associate PCS objects with their p=
rovider.
> + * A PCS object belongs to one provider and must remain valid until that
> + * provider is removed.
> + *
> + * Returns: A pointer to the registered PCS provider on success, or
> + * an ERR_PTR() encoded error code on failure.
> + */
> +struct fwnode_pcs_provider *
> +fwnode_pcs_add_provider(struct fwnode_handle *fwnode,
> +			struct phylink_pcs *(*fwnode_xlate)(struct fwnode_reference_args *pcs=
spec,
> +							    void *data),
> +			void *data);

[Severity: Low]
Should the kernel-doc here document the locking and sleep-context
requirements for the new APIs?

fwnode_pcs_get_from_pcsspec() holds the global fwnode_pcs_mutex across
the provider->fwnode_xlate() callback, so custom xlate callbacks must not
re-enter fwnode_pcs_* APIs or acquire locks taken around
fwnode_pcs_add_provider() or fwnode_pcs_del_provider().

In addition, fwnode_pcs_add_provider(), devm_fwnode_pcs_add_provider(),
fwnode_pcs_del_provider(), fwnode_pcs_get(), and
fwnode_phylink_pcs_parse() all acquire fwnode_pcs_mutex or allocate with
GFP_KERNEL, so their docs should note that they may sleep.

[ ... ]

> diff --git a/include/linux/pcs/pcs.h b/include/linux/pcs/pcs.h
> new file mode 100644
> index 0000000000000..2c21472247eaf
> --- /dev/null
> +++ b/include/linux/pcs/pcs.h
> @@ -0,0 +1,76 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef __LINUX_PCS_H
> +#define __LINUX_PCS_H
> +
> +#include <cerrno>
> +#include <linux/phylink.h>

[Severity: High]
Will #include <cerrno> fail to compile?  cerrno is a C++ header that does
not exist in the kernel tree, so building with CONFIG_FWNODE_PCS=3Dy or
including linux/pcs/pcs.h fails immediately.

This should be #include <linux/err.h> instead.  It is fixed later in the
series by commit "net: phylink: support PCS provider release", which
should be folded into this commit so git bisect stays buildable.

[ ... ]

> +#else
> +static inline struct phylink_pcs *fwnode_pcs_get(const struct fwnode_han=
dle *fwnode,
> +						 unsigned int index)
> +{
> +	return ERR_PTR(-ENOENT);
> +}
> +
> +static inline int fwnode_phylink_pcs_count(struct fwnode_handle *fwnode)
> +{
> +	return -ENOENT;
> +}
> +
> +static inline int fwnode_phylink_pcs_parse(struct fwnode_handle *fwnode,
> +					   struct phylink_pcs **available_pcs,
> +					   unsigned int num_pcs)
> +{
> +	return -EOPNOTSUPP;
> +}
> +#endif

[Severity: Low]
Should the !CONFIG_FWNODE_PCS stub for fwnode_phylink_pcs_count() return
0 instead of -ENOENT?

When CONFIG_FWNODE_PCS is enabled, fwnode_phylink_pcs_count() catches
-ENOENT as end-of-list and returns 0 when pcs-handle is absent.
Returning -ENOENT from the stub either fails probe or turns into a large
unsigned count if the caller treats non-zero as a count.

The stubs in this #else block also mix error codes, returning -ENOENT for
fwnode_pcs_get() and -EOPNOTSUPP for fwnode_phylink_pcs_parse().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phylink-ge=
neric-pcs-v27-0-b8ad23a7bcc1@gmail.com?part=3D4
