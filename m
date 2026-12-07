Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643551;
	b=pF6SmmixV+u4gBmG91zizhm3YAW6/k5osLovwNEgamVTvYX+eRILWAFTqyJbMUDM+HGR
	 mtp44nXciFfkFl7mlxu5VFYcTlq+HSItkPA0fgDG/z1ANWrvcDimEhtFUB32DYuVwQ6WP
	 vMdxShOvYIL8SDhj2lZu4wyj1aOUj599h+wPAhxpFREflF0ppdUkmsxyun2x4nwMdsqgV
	 nxHJdTxNCXJfZXpCbX5b1C57lfjBXlJN+9uepYtMLm29szigMQ+lSAQ/VADjd43NMrsDT
	 F/psBZv5rXL+DEl1+LrpDk5NEOHzSc4u5O3YJ5N3eM2YtDxMfgUqEAxOmk4kEVrJ73w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JQIUvOKxfuRe9rykufsWN8LVGA5cbjrzznJDqfUKxto=;
	b=IqOFUERtNk7IogQM8zn1biJUlK5t2aTT9WDRg7b5bPS3+9BIOs7WeTFGZUjRQtmYs33O
	 zKZaFr1HptJxwWbNqzkkXzA16FHSm09VNiOOKSPURitMy+yF3/CGR2HfFCHVbVJIa0FRf
	 YXAOdhe2kNvQlvNgzahbyKGi8sjdGHjDrHL3EsGzDTH8NeJH2m9FxGrK1A+nP9C4KQu55
	 waixY7RVg27F5rL8yredayFgz9bcR33gYivRz0nb+OZvdJPWoGLcC1QP7b+Odrogkr0W1
	 GAFmieetY1baLAyh50c/bN7TSLlF81YiS2s4eCUlu9BmmC0tZW18IwPenbo9uRi1WUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3kfzgkL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA1F606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 11:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3kfzgkL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91DBA1F00A11;
	Mon,  7 Dec 2026 11:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643551;
	bh=JQIUvOKxfuRe9rykufsWN8LVGA5cbjrzznJDqfUKxto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g3kfzgkLlmhUyMMLSdJzwno83AcKPxsrhXnB0xIox5G73VCV0h1o9uv+7rgehQCnc
	 H43UnuaFqH/hLSxL3guUsvtLdTZt5nudNY/fegSIVD2Y5Tq7JLV9mJVSVvHRPxCI8Y
	 iAoj0nrcImUZwJzlm5ot1IGmxnicl/xPDmLV9+HKnFNxIkT0um+rL69Vv547BO0A+o
	 OSNw9l0m5H3+JBVwtKcQMj3jatVyCvblEJ5FDEbfq+G/arVfoQH5Kl67pl8JDaAv/p
	 9WfOX2OkMxhVnuLEDNnGHqiGdGWx8zOyIKI2yCm7AkdLyVamIDor3oM66BiRmKyNC2
	 G1Gjq5T7hE1CA==
Message-ID: <sashiko-outbox-253918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/5] nvmem: layouts: add Qualcomm eFuse Ethernet MAC
 address layout driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-2-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
 <20261207-nvmem-byte-mask-for-split-macaddr-v6-2-a2598b14abbb@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:39:09 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] nvmem: qcom-eth-mac: dangling read_post_process callback on
  unload or failure
- [Medium] nvmem: qcom-eth-mac: fw_devlink_purge_absent_suppliers()
  breaks device links
- [Medium] nvmem: qcom-eth-mac: 32-bit size_t overflow in eFuse bounds
  check
- [Medium] nvmem: qcom-eth-mac: use-after-free of priv during
  nvmem_unregister()
- [Medium] nvmem: qcom-eth-mac: priv on parent device leaks on error and
  rebind
- [Medium] nvmem: qcom-eth-mac: mid-loop failure leaves dangling cells
  in nvmem
- [Medium] nvmem: qcom-eth-mac: qcom_eth_mac_add_cells() rejects
  unaligned cell offsets
- [Low] nvmem: qcom-eth-mac: malformed qcom,byte-mask errors silently
  ignored
- [Low] nvmem: qcom-eth-mac: contiguous cells omit reg size validation
- [Low] nvmem: qcom-eth-mac: header comment documents byte-mask not
  qcom,byte-mask
--

commit 85ceb3e276917b05b5052d017949f2547a0c5a76
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

nvmem: layouts: add Qualcomm eFuse Ethernet MAC address layout driver

This commit adds an NVMEM layout driver for reading contiguous and
non-contiguous Ethernet MAC addresses from Qualcomm QFPROM eFuse cells,
using an optional byte-mask property to compact selected bytes into a
6-byte MAC address.

> diff --git a/drivers/nvmem/layouts/qcom-eth-mac.c b/drivers/nvmem/layouts=
/qcom-eth-mac.c
> new file mode 100644
> index 0000000000000..91ec5b513a521
> --- /dev/null
> +++ b/drivers/nvmem/layouts/qcom-eth-mac.c
> @@ -0,0 +1,205 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> +/*
> + * Qualcomm Ethernet MAC address nvmem layout driver
> + *
> + * Each cell node carries an optional "byte-mask" =E2=80=94 a bitmask wh=
ere bit i
> + * means physical byte i in the eFuse span contributes to the output MAC.
> + * Valid bytes are compacted in ascending bit-index order into output
> + * positions 0..hweight(byte-mask)-1; remaining output bytes are zeroed.
> + * Without "byte-mask" the cell is read as a plain contiguous ETH_ALEN b=
lock.
> + *
> + * Example (SA8797P eth1 =E2=80=94 physical bytes 0-4,6 are the MAC, byt=
e 5 belongs
> + * to eth0 and must be skipped):
> + *   reg       =3D <0x0 0x7>;   // physical span: bytes 0-6
> + *   byte-mask =3D <0x5f>;      // bits 0,1,2,3,4,6 =E2=86=92 output[0..=
5]

[Severity: Low]
This header comment and example refer to "byte-mask", whereas
qcom_eth_mac_add_cells() and the DT binding use the vendor-prefixed
"qcom,byte-mask" property.  Copying the example into a DTS causes the
driver to ignore the property and fall back to contiguous mode.

[ ... ]

> +		if (reg[0] % QCOM_QFPROM_WORD_SIZE) {
> +			dev_err(dev, "%pOF: offset 0x%x is not %u-byte aligned\n",
> +				child, reg[0], QCOM_QFPROM_WORD_SIZE);
> +			of_node_put(info.np);
> +			ret =3D -EINVAL;
> +			goto out;
> +		}
> +
> +		info.offset =3D reg[0];

[Severity: Medium]
Should qcom_eth_mac_add_cells() reject non-4-byte-aligned reg offsets
instead of aligning the read down and shifting byte_mask?

The DT binding in qcom,efuse-eth-mac.yaml does not require 4-byte
alignment on reg, so valid layouts such as two back-to-back 6-byte
contiguous MAC cells at offsets 0x0 and 0x6 fail probe with -EINVAL.
qfprom_fixup_dt_cell_info() normally handles unaligned offsets for DT
cells, but calling nvmem_add_one_cell() directly bypasses that hook.

> +		mask_ret =3D of_property_read_u32(child, "qcom,byte-mask", &byte_mask);
> +		if (!mask_ret && byte_mask =3D=3D 0) {
> +			dev_err(dev, "%pOF: byte-mask must not be zero\n", child);
> +			of_node_put(info.np);
> +			ret =3D -EINVAL;
> +			goto out;
> +		}
> +
> +		if (byte_mask) {

[Severity: Low]
Can a malformed qcom,byte-mask property silently fall back to the
contiguous MAC layout here?

of_property_read_u32() returns -EINVAL when the property is absent,
but returns -ENODATA or -EOVERFLOW when the property is present with
no value or fewer than 4 bytes, leaving byte_mask at 0.  Rejecting any
mask_ret other than 0 or -EINVAL avoids silently reading unintended
contiguous eFuse bytes.

[ ... ]

> +		} else {
> +			/* contiguous: use a full consecutive mask */
> +			byte_mask =3D (1U << ETH_ALEN) - 1U;
> +			raw_len =3D ALIGN(ETH_ALEN, QCOM_QFPROM_WORD_SIZE);
> +		}

[Severity: Low]
Should this contiguous branch validate that reg[1] is at least
ETH_ALEN?  Without that check, an undersized DT cell span such as
reg =3D <0x0 0x4> is accepted and reads beyond its declared span into
adjacent eFuse bytes.

[ ... ]

> +		if ((size_t)info.offset + (size_t)raw_len > nvmem_dev_size(nvmem)) {
> +			dev_err(dev, "%pOF: offset %u + raw_len %u exceeds device size %zu\n",
> +				child, info.offset, raw_len, nvmem_dev_size(nvmem));
> +			of_node_put(info.np);
> +			ret =3D -EINVAL;
> +			goto out;
> +		}

[Severity: Medium]
Can (size_t)info.offset + (size_t)raw_len wrap around on 32-bit
architectures and bypass the device-size check?

NVMEM_LAYOUT_QCOM_ETH_MAC only depends on OF, so it can be built on
32-bit platforms where size_t is 32 bits.  With info.offset =3D
0xfffffffc and raw_len =3D 8, the addition wraps to 4, passes the bounds
check, and leads to out-of-bounds MMIO reads in qfprom_reg_read().
Using check_add_overflow() or size_add() avoids the wraparound.

> +		/* allocate against nvmem parent so priv outlives layout unbind */
> +		priv =3D devm_kzalloc(layout->dev.parent, sizeof(*priv), GFP_KERNEL);
> +		if (!priv) {
> +			of_node_put(info.np);
> +			ret =3D -ENOMEM;
> +			goto out;
> +		}

[Severity: Medium]
Can qcom_eth_mac_post_process() suffer a use-after-free of priv if
nvmem_unregister() races with an active nvmem_cell_read()?

layout->dev.parent is &nvmem->dev.  In __nvmem_cell_read(),
nvmem->srcu is released before nvmem_reg_read() returns, leaving
cell->read_post_process(cell->priv, ...) unsynchronized with
nvmem_unregister().  Meanwhile, device_del(&nvmem->dev) calls
devres_release_all() even while a consumer still holds a reference
from of_nvmem_cell_get():

CPU0                              CPU1
nvmem_cell_read()
  __nvmem_cell_read()
    nvmem_reg_read()
      srcu_read_unlock(&nvmem->srcu)
                                  nvmem_unregister()
                                    synchronize_srcu(&nvmem->srcu)
                                    device_unregister(&nvmem->dev)
                                      device_del(&nvmem->dev)
                                        devres_release_all()
                                          kfree(priv)
    qcom_eth_mac_post_process(priv, ...)
      p->raw_len / p->byte_mask  <-- use-after-free

Because raw_len is already passed as the bytes parameter and byte_mask
fits in a u32, a heap-allocated priv struct may not be needed at all.

> +		priv->byte_mask        =3D byte_mask;
> +		priv->raw_len          =3D raw_len;
> +		priv->dev              =3D layout->dev.parent;
> +		info.raw_len           =3D raw_len;
> +		info.read_post_process =3D qcom_eth_mac_post_process;
> +		info.priv              =3D priv;
> +
> +		ret =3D nvmem_add_one_cell(nvmem, &info);
> +		if (ret) {
> +			of_node_put(info.np);
> +			dev_err(dev, "failed to add cell %s: %d\n", info.name, ret);
> +			goto out;
> +		}

[Severity: Medium]
Does allocating priv on layout->dev.parent leak those allocations on
probe failure or layout unbind/rebind?

Because priv is attached to &nvmem->dev rather than &layout->dev,
driver core does not release it when qcom_eth_mac_probe() fails or
when the layout driver is unbound.  If nvmem_add_one_cell() fails, a
later child fails validation, or the layout is unbound and rebound,
the priv allocations remain attached to &nvmem->dev until the parent
NVMEM device is unregistered.

[Severity: Medium]
Does a mid-loop failure here leave earlier cells registered in
nvmem->cells?

nvmem_layout_register() returns directly when layout->add_cells()
fails without removing already-added cells, and nvmem_register()
still calls nvmem_populate_sysfs_cells() even if layout probe fails.
Those leftover cells then remain exposed in sysfs with
read_post_process pointing into qcom-eth-mac even though the layout
device is unbound and the module can be unloaded.  Validating all
child nodes before registering cells avoids partial registration on
DT errors.

[ ... ]

> +	if (!ret) {
> +		for_each_child_of_node(layout_node, child)
> +			fw_devlink_purge_absent_suppliers(of_fwnode_handle(child));
> +	}

[Severity: Medium]
Does calling fw_devlink_purge_absent_suppliers() on each child cell
node break managed device links between layout->dev and its Ethernet
consumers?

When qcom_eth_mac_probe() returns 0, driver_bound(&layout->dev) calls
device_links_driver_bound() -> fw_devlink_pickup_dangling_consumers(),
which already adopts child cell fwnode consumers onto layout->dev as
managed device_links and triggers deferred probe retry.  Purging
those links inside add_cells() deletes them before driver core can
adopt them, breaking unbind, suspend/resume, shutdown, and
sync_state() ordering, and leaves the links permanently purged if
nvmem_populate_sysfs_cells() later fails and rolls back the cells.

[ ... ]

> +static void qcom_eth_mac_remove(struct nvmem_layout *layout)
> +{
> +	nvmem_layout_unregister(layout);
> +}

[Severity: High]
Can unloading the qcom-eth-mac module leave dangling
qcom_eth_mac_post_process pointers in nvmem->cells and sysfs?

NVMEM_LAYOUT_QCOM_ETH_MAC is tristate, and nvmem_layout_unregister()
is currently an empty stub.  Once boot-time consumers such as
of_get_mac_address_nvmem() call nvmem_cell_put(), the module refcount
drops to 0 and rmmod succeeds while the cells remain registered in
nvmem->cells and exposed in sysfs.  Any subsequent read of the 0444
sysfs cell file calls cell->read_post_process() in unmapped module
text, causing a kernel crash.

Reloading the module via modprobe also appends duplicate cell entries
to nvmem->cells while sysfs and nvmem_find_cell_entry_by_node() keep
hitting the stale first-load entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nvmem-byte=
-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com?part=3D2
