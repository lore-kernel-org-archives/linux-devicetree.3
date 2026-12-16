Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400736;
	b=v/wrh7Fzteb4nfI1mK/GZH2AZWjaJoQO/s6CqSgfNVy+3mn4E0IZUkHFYi2MPAhcjfRj
	 6Yd/aceVWyY7nUopUfQ4bOIfBv1MYbH0RVmxsFZ/23asGEvqQIQ1dK0brz178x4QiBDQ6
	 GxA/PgQpz3lETccXA+WGrRds7arS8861fdMYMosD4zzYWJdK2YKZDERaptSsOaUoLd4oK
	 Xts4hzYCogcgGI8rocN05iuExeN/cFgX98X56cnkfyRUrheCeYj91faf6ukGW1q6xuRnm
	 8r4SEPRVBTWZmWdjSaYPo/GmSe98hT76j29OpgQeKtquZopvaOpw37wA0tJtEmpa9IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gZs05/PSB/w0bCLXpqxb+npCKYq0ZRFhRXZwmjtx5Ko=;
	b=TleZRJvDexwHkIQRPeg8cKpXFh6tfXUGA4gNYdGdv4OGUC3ekLNEgSK53NFiA/aa2xDu
	 QH4grUhJyDsXVYYZrSO7OuNdQzM6xj3yAw6GSvfs0V4faBdNRBIPn5MKGNAWPsGJyxubC
	 qkugagC7nIwyXXR7ttvPhFsfgGKgdn8Fu6g6pe9PFPD6v4lk/haFcHxE9J6oJlSN6pkr6
	 yvjknao4EZqWDMN6fDg9zeUvlziH2/TFxow9fj5pitzDmj5m3Olcqf554kBFpPeRJWv3a
	 92UDBYA4vjuEhednkZi0tFeZPg8qOaQQ7IT6wR7/uyqenJBGT9YwC9shy0qvTMCGEtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfRpeiEm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606CE606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfRpeiEm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16931F00936;
	Wed, 16 Dec 2026 05:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400736;
	bh=gZs05/PSB/w0bCLXpqxb+npCKYq0ZRFhRXZwmjtx5Ko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PfRpeiEmPThsVC6wgvj242gDmBkk1KVM1Ga1ObRToh15Xs23ykqIgcmKbBJErTFtK
	 dHG6zV16BbZzStAKv3vKBMjcvVr/v5GX9qhiWutXd/CVIdUsQMmMEG9yG5wU7S04F3
	 hhOwSzxosusciHckVOw65Ql441hT57m9Ul4rb6wkYW6+N70uA/MsducN2H14G47plR
	 +xzT3SeIKHxzvDMD86akPPK0seNa2xR62QQXbhQa8ETF9XEm1TUMss0Utwbp66Bc4E
	 Eq4yM6CfdoqrdVvbaIMb6B4gQU8MTfJLBnfWrN0Jblj2G7FM01JSVVS79jWSp2DWzw
	 8oZGRDZHQE1KQ==
Message-ID: <sashiko-outbox-272229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/3] nvmem: layouts: add Qualcomm EUI-48 address
 layout driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-nvmem-byte-mask-for-split-macaddr-v7-2-4dfa1b4e15d3@oss.qualcomm.com>
References: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
 <20261216-nvmem-byte-mask-for-split-macaddr-v7-2-4dfa1b4e15d3@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 05:58:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nvmem: qcom-eui48-addr: dangling read_post_process callback on
  module unload
- [Medium] nvmem: duplicate sysfs cell names in qcom_eui48_parse_child()
- [Medium] nvmem: TOCTOU and unchecked reg read in
  qcom_eui48_parse_child()
--

commit 1623d6d82e5f7deb45cfa1a61f2988fb8607ab6e
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

nvmem: layouts: add Qualcomm EUI-48 address layout driver

This commit adds an NVMEM layout driver for reading 6-byte EUI-48 addresses
from Qualcomm QFPROM, supporting both contiguous cells and non-contiguous
cells selected via a qcom,byte-mask property.

> diff --git a/drivers/nvmem/layouts/qcom-eui48-addr.c b/drivers/nvmem/layo=
uts/qcom-eui48-addr.c
> new file mode 100644
> index 0000000000000..a0330fdd0015d
> --- /dev/null
> +++ b/drivers/nvmem/layouts/qcom-eui48-addr.c

[ ... ]

> +static void qcom_eui48_parse_child(struct device_node *child,
> +				   struct nvmem_cell_info *info)
> +{
> +	u32 reg[2];
> +	u32 byte_mask =3D 0;
> +	u32 byte_shift;
> +	u32 raw_len;
> +
> +	of_property_read_u32_array(child, "reg", reg, 2);
> +
> +	info->np     =3D of_node_get(child);
> +	info->name   =3D child->name;
> +	info->bytes  =3D ETH_ALEN;
> +
> +	byte_shift   =3D reg[0] % QCOM_QFPROM_WORD_SIZE;
> +	info->offset =3D reg[0] - byte_shift;

[Severity: Medium]
Can sibling cell nodes collide on the same sysfs attribute name here?

On FDT, child->name strips the @unit-address suffix, info->offset is aligned
down to a 4-byte boundary, and info->bit_offset stays 0.  Sibling nodes with
a shared prefix permitted by the qcom,eui-48-addr binding (such as
mac-address@0,0 and mac-address@0,1 sharing a base reg offset, or two cells
starting in the same 4-byte word) therefore get identical (name, offset,
bit_offset) tuples.

nvmem_populate_sysfs_cells() names sysfs files "%s@%x,%x" from those three
fields, so device_add_group() fails with -EEXIST and nvmem_layout_register()
removes all cells and fails probe.

[ ... ]

> +	/* 1: validate all child nodes before registering any cell */
> +	for_each_child_of_node(layout_node, child) {
> +		ret =3D qcom_eui48_validate_child(dev, nvmem, child);
> +		if (ret) {
> +			of_node_put(child);
> +			goto out;
> +		}
> +	}
> +
> +	/* 2: register cells =E2=80=94 all nodes already validated above */
> +	for_each_child_of_node(layout_node, child) {
> +		struct nvmem_cell_info info =3D {};
> +
> +		qcom_eui48_parse_child(child, &info);

[Severity: Medium]
Can splitting validation and parsing into two DT passes let
qcom_eui48_parse_child() use uninitialized reg[] values or bypass bounds
checks?

of_get_next_child() drops devtree_lock after each step, so under
CONFIG_OF_DYNAMIC a concurrent DT changeset can modify layout_node between
the two loops:

CPU0                              CPU1 (CONFIG_OF_DYNAMIC)
qcom_eui48_add_cells()
  pass 1: validate children
                                  DT changeset adds/modifies child
  pass 2: qcom_eui48_parse_child()
    of_property_read_u32_array()  <-- unchecked; reg[] uninitialized

Because qcom_eui48_parse_child() leaves reg[2] uninitialized on the stack
and ignores the return value of of_property_read_u32_array(), a missing or
modified reg property can cause shift undefined behavior in (1U << reg[1])
or out-of-bounds MMIO reads in qfprom_reg_read().  Validating and parsing
each child in a single pass would avoid both the race and the duplicated DT
parsing.

[ ... ]

> +static void qcom_eui48_remove(struct nvmem_layout *layout)
> +{
> +	nvmem_layout_unregister(layout);
> +}

[Severity: High]
Does unloading qcom-eui48-addr.ko leave dangling qcom_eui48_post_process
pointers in registered nvmem cells?

NVMEM_LAYOUT_QCOM_EUI48_ADDR is tristate, qcom_eui48_parse_child() installs
qcom_eui48_post_process into info->read_post_process, and
nvmem_layout_unregister() in drivers/nvmem/core.c is currently an empty stub
that does not remove cells or their sysfs attributes.  Neither layout probe
nor nvmem_cell_attr_read() holds a module reference on the layout driver.

After rmmod qcom-eui48-addr, any read of the world-readable sysfs cell file
on qfprom runs nvmem_cell_attr_read() -> nvmem_cell_read() ->
__nvmem_cell_read() -> cell->read_post_process(), jumping into freed module
text (use-after-free).  Reloading the module also appends duplicate cell
entries while lookups keep returning the stale entry from the unloaded
module.

Making NVMEM_LAYOUT_QCOM_EUI48_ADDR bool until nvmem_layout_unregister()
tears down cells (or sysfs reads pin the layout module) would prevent
unloading the module while callbacks remain active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-nvmem-byte=
-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com?part=3D2
