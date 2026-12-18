Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568742;
	b=Q7X60Idw0YmXWHjkL4CRq8Zhgzp65dTy9WcnoY4Zm0kiDenBFNCgxTYNiz7cpfGAPCy1
	 gRbixOC0rddJKx5zLBAMf3fvn/htntzctt258RhnBHMz6ruLre1VYULaTpt1PAofmV6KL
	 Pf4ugsMUaYfsEA2iy5vcvJ1nu3j3kfUvep30e0dn8/i0xfX/lU5U+ALlpfGfunRCbTXHt
	 E0sPds2Lmnhwt7haR8/yUOB3sQDydxa8T61OVw+sOhOV4HIQEFA4gOenMYRcJzL6g/7Fq
	 pOrnq/WNzngiAjLnedC5wNPFM3WoVrRFxp1Dpq66FHXbqdot89DdnkurWoYseD9bC+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YvoADi+vztjEkNJ2k7AgvqvCuojfzjcpi/7xF7ggY10=;
	b=JF2vQB3xMrpVTZbwx6uaBmhB79ZUyj0onI6AFTnCBFl7e5HiOEbC5o1KoMQ5LgZFU0s+
	 nqdCM4ijuG1Olq0IfZoAymFpeRSb/W7e4hZQ2KoENhleTO8sv8skHENXtCupnNccvhu0B
	 KNqS8VMANa8OtkrsEDro3x6qgzr4iwVQxQAy/8LbYyaQbTXUXiPUw5WBkWYfGVbiRQs2o
	 AN5bCpUg/0OoXV/Gi8cY0oNnOUDGmqCGwzqodNF46SjXhiZI1i0PgS1EBVf+UXeOuQxx+
	 mwE+0XNF6ms6aoZQj0caV6ek2Y/gEJtKczC7yixDG/ZYsG/O4Z+uqG7IuZV3NwMyZfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPUYNyGw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68AFE606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPUYNyGw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE3351F000D9;
	Fri, 18 Dec 2026 04:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797568742;
	bh=YvoADi+vztjEkNJ2k7AgvqvCuojfzjcpi/7xF7ggY10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OPUYNyGwvezgH8RApi9DlLweRboqYzl8vjv/7LDgsmucKxSQC8rX4uTZOyrzdoTrF
	 U2fHipxpgKacaiPNfSK5voQlmr0fO/iczohGdO/Lcrjvxuk7I5D27SNEZgvgOJpfaX
	 vzrlOxLrybTZJhvcr218D7xRQmKA7Cjgi9A2Ymv9yqjA8kJZzPh04zryGuCtBWr5Y/
	 olE8kzq54sO9NFZ4XC1FxVJkLOVbtPjHxDnfUJbdROLrsja6RQuGjm8W/RNoJBzDTi
	 yG8uGzOJ3fg0ODfLQGsbZuP/NvQyQYOmyrXaCkpfDCEEKE2nuAOuj+7v9a8tVeGXqG
	 +jAn4BUMoPp2Q==
Message-ID: <sashiko-outbox-276705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/3] nvmem: layouts: add Qualcomm EUI-48 address
 layout driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-nvmem-byte-mask-for-split-macaddr-v9-2-9529640df916@oss.qualcomm.com>
References: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
 <20261218-nvmem-byte-mask-for-split-macaddr-v9-2-9529640df916@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 04:39:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nvmem: qcom-eui48-addr: dangling read_post_process callback on
  module unload
- [Medium] nvmem: qcom-eui48-addr: TOCTOU and unchecked reads in
  qcom_eui48_parse_child()
- [Low] nvmem: qcom-eui48-addr: pointer packing causes 32-bit vs 64-bit
  DT ABI split
--

commit c14232d775ac948c6ca1189c934643b66b2ebb18
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

nvmem: layouts: add Qualcomm EUI-48 address layout driver

This commit adds an NVMEM layout driver for reading 6-byte EUI-48
addresses from Qualcomm QFPROM using a per-cell qcom,byte-mask property
to select and compact non-contiguous bytes.

> diff --git a/drivers/nvmem/layouts/qcom-eui48-addr.c b/drivers/nvmem/layo=
uts/qcom-eui48-addr.c
> new file mode 100644
> index 0000000000000..d563193ec6b41
> --- /dev/null
> +++ b/drivers/nvmem/layouts/qcom-eui48-addr.c

[ ... ]

> +	if ((u32)fls(byte_mask) + QCOM_EUI48_PRIV_SHIFT_BITS > BITS_PER_LONG) {
> +		dev_err(dev, "%pOF: byte-mask 0x%x too large for pointer packing on %u=
-bit kernel\n",
> +			child, byte_mask, BITS_PER_LONG);
> +		return -EINVAL;
> +	}

[Severity: Low]
Does pointer packing create a 32-bit vs 64-bit DT ABI split for
qcom,byte-mask?

Because qcom_eui48_parse_child() packs byte_mask and the 2-bit
byte_shift into info->priv, masks with bit 30 or 31 set (>=3D 0x40000000)
fail probe with -EINVAL on 32-bit kernels while succeeding on 64-bit
kernels.  The DT binding defines qcom,byte-mask as a full uint32 with
no 30-bit cap, and NVMEM_LAYOUT_QCOM_EUI48_ADDR is not restricted to
64BIT.

[ ... ]

> +static void qcom_eui48_parse_child(struct device_node *child,
> +				   struct nvmem_cell_info *info)
> +{
> +	u32 reg[2];
> +	u32 byte_mask;
> +	u32 byte_shift;
> +
> +	of_property_read_u32_array(child, "reg", reg, 2);
> +	of_property_read_u32(child, "qcom,byte-mask", &byte_mask);

[ ... ]

> +	/* 1: validate all cells before registering any */
> +	for_each_child_of_node(layout_node, child) {
> +		ret =3D qcom_eui48_validate_child(dev, nvmem, child);
> +		if (ret) {
> +			of_node_put(child);
> +			goto out;
> +		}
> +	}
> +
> +	/* 2: register cells */
> +	for_each_child_of_node(layout_node, child) {
> +		struct nvmem_cell_info info =3D {};
> +
> +		qcom_eui48_parse_child(child, &info);

[Severity: Medium]
Can qcom_eui48_parse_child() read uninitialized stack variables or
unvalidated properties under CONFIG_OF_DYNAMIC?

of_get_next_child() only holds devtree_lock per iteration step, so a
concurrent overlay or changeset can modify the layout subtree between
the two passes:

CPU0                              CPU1
qcom_eui48_add_cells()
  for_each_child_of_node()
    qcom_eui48_validate_child()
                                  of_changeset_apply()
                                    /* add child or alter reg/byte-mask */
  for_each_child_of_node()
    qcom_eui48_parse_child()      <-- unchecked read / uninitialized stack

Because qcom_eui48_parse_child() leaves reg[] and byte_mask uninitialized
and ignores the return values of of_property_read_u32_array() and
of_property_read_u32(), a missing or altered property produces
stack-derived or unvalidated offset and raw_len values.  qfprom_reg_read()
does not re-check bounds against nvmem->size, so reading the cell (or its
world-readable sysfs attribute) performs out-of-bounds MMIO reads.

Validating and parsing each child once into a temporary array of
struct nvmem_cell_info before registering would keep the two-pass
behavior while closing the TOCTOU window.

[ ... ]

> +static void qcom_eui48_remove(struct nvmem_layout *layout)
> +{
> +	nvmem_layout_unregister(layout);
> +}

[Severity: High]
Does unloading qcom-eui48-addr leave a dangling read_post_process
callback on registered NVMEM cells?

NVMEM_LAYOUT_QCOM_EUI48_ADDR is tristate, and qcom_eui48_parse_child()
installs qcom_eui48_post_process in module text on every cell.
nvmem_layout_unregister() in drivers/nvmem/core.c is an empty stub, and
neither nvmem_layout_register() nor nvmem_cell_attr_read() pins the
layout module, so rmmod succeeds while the cells and their 0444 sysfs
attributes on qfprom remain live.

Any subsequent read of /sys/bus/nvmem/devices/qfprom*/cells/<cell> calls
__nvmem_cell_read() -> cell->read_post_process(), jumping into unmapped
module text and crashing the kernel.

Reloading or rebinding the module also appends duplicate
nvmem_cell_entry structs (leaking of_node_get() references) while
nvmem_find_cell_entry_by_node() continues to return the first stale entry
for DT consumers.  Separately, unbinding layout->dev via sysfs while a DT
consumer holds a cell clears layout->dev.driver before
nvmem_layout_module_put() runs, leaking the layout module refcount.

Either layout teardown and sysfs module pinning need to be implemented in
drivers/nvmem/core.c, or NVMEM_LAYOUT_QCOM_EUI48_ADDR should be bool.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nvmem-byte=
-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com?part=3D2
