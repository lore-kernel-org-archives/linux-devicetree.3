Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721895;
	b=qy2XOPWN89J9bkUzilhCHmNoTz5rjzWxAdaPgtPQbscAWLs9Mu1vNroWFIX7bU56RWo7
	 RCHK5I+OKRiGimsdUYQA4hcTvNNoC5zSewSGtgP4AzHr4ZWSjxCkVshVxCpAQNfoYxB62
	 m0QfE1P51sQPwuoIgkevcvGDC+2bS4jfCqL44Tuf08SQplnf2fD2W2L6GVZd7Y2k0Fs8m
	 UVbBieALRGSN66WqSuy2/XuHYfvXp7XhealmjY7xkQf+Xw2yw51DvfbMhy3PwM5khMLPW
	 6ya9C137qxY8oRRPU8GDzSgyUuD6XshEOdk/rMHytz5Apc/pMX0DGqYbMHretwkmFJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721895;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pGprgt/RrK1aMMRSS4TWAWlgOqKBwzoH03Vx64MQSc4=;
	b=i9QI/urNHSfFhpmkSr0RJuH6R8TjCNQiQ8YoXTQ++J7ct9bNwZgJ1WaUxrjVvRXhdVRm
	 01tKuZu0wInaey6+gv4byAMM+9ND8PBgONc6XvNoJnm2zzLMf+Ve7fd9DuwLoMlZP/qKS
	 FCxsGOYFXC24mc72p4iZoHbUR9K1r+4o1FSOIxhGemX5j9LOTwKU1A0A/EVGysRBlvrYv
	 sTdh2r+sMfLAqEVVP+piBBpc3TGgo5t/7u1AMxpKD7i8Jm4FrlTaMEvHQDtlbw9dc4Wlp
	 4KIdXQLMHMTt9y1F2Lsx/tioobyawQH8FfYrTXIiMrVEoCA+luF6qGVHSiT50mdBPsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcO00PrR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573F6606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcO00PrR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7171F0092B;
	Tue,  8 Dec 2026 09:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721895;
	bh=pGprgt/RrK1aMMRSS4TWAWlgOqKBwzoH03Vx64MQSc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dcO00PrRyBUSXczAGHGYT7+4TSGMjSRLWoyfm2g+gqPhlPea5HlPPjxz85ssL3q7E
	 T+6lZC8ijN60iF844LsysZDoHjz3qrJZtBLVn95L4FNtqliucwW7/LAuNEKX9+sZ5X
	 0Yx6HvC1Apc8IU8pdHf5dKqQq1tbl7esX+a58jTSLftc80eF5TaSCOOyUsjf81rb1Q
	 o8/GzDNMeUYDlDrok+t+ndFrLaOxd0lhvf6HGCUGYJf0lzCpni09wk/cvpltIcjCAG
	 4fBibnSZm9NMIieBD5c0HHGqAVhJ/3hFhsbqGCSj2TgbXoyT2YjvFHYD8ZUlE/oxBL
	 DPzcULg9w3ehg==
Message-ID: <sashiko-outbox-256073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 1/2] block: partitions: of: Attach partition fwnode
 to the block device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-block-as-nvmem-v15-1-3beab20f0f95@oss.qualcomm.com>
References: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
 <20261207-block-as-nvmem-v15-1-3beab20f0f95@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 09:24:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] block: add_partition() claims fwnode->dev, breaking fw_devlink
  for NVMEM
--

commit 58e8c7463a15df4515d2364271b752fa49400080
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

block: partitions: of: Attach partition fwnode to the block device

This commit carries each OF partition's fwnode through the partition
parser and attaches it to the partition block device via
device_set_node().

> diff --git a/block/partitions/core.c b/block/partitions/core.c
> index b5c59b79ca7cb..eee954df1ac6e 100644
> --- a/block/partitions/core.c
> +++ b/block/partitions/core.c

[ ... ]

> @@ -343,6 +356,7 @@ static struct block_device *add_partition(struct gend=
isk *disk, int partno,
>  	pdev->class =3D &block_class;
>  	pdev->type =3D &part_type;
>  	pdev->parent =3D ddev;
> +	device_set_node(pdev, fwnode_handle_get(fwnode));

[Severity: High]
Can calling device_set_node() on the driverless partition device claim
fwnode->dev and break fw_devlink for NVMEM cell consumers?

Because pdev is a block_class device with no bus, device_add(pdev) sets
fwnode->dev =3D pdev and pdev->links.status stays DL_DEV_NO_DRIVER.
For a fixed-layout partition, nvmem_layout_create_device() registers
layout->dev on the same node, so it cannot claim fwnode->dev.

When the layout driver binds, device_links_driver_bound() skips
fw_devlink_pickup_dangling_consumers().  Meanwhile, the host
controller's pickup walks past busless pdev and sets
FWNODE_FLAG_NOT_DEVICE on child nvmem-cells nodes.

When a consumer (such as a PCIe Wi-Fi device) referencing a child cell
is added after add_partition(), fw_devlink_create_devlink() resolves
the supplier to pdev instead of layout->dev:

drivers/base/core.c:fw_devlink_create_devlink() {
	...
	if (fwnode_test_flag(sup_handle, FWNODE_FLAG_NOT_DEVICE))
		sup_dev =3D fwnode_get_next_parent_dev(sup_handle);
	else
		sup_dev =3D get_dev_from_fwnode(sup_handle);

	if (sup_dev) {
		if (sup_dev->links.status =3D=3D DL_DEV_NO_DRIVER &&
		    fwnode_test_flag(sup_handle, FWNODE_FLAG_INITIALIZED)) {
	...
}

With sup_dev non-NULL, this bypasses fwnode_ancestor_init_without_drv()
and checks FWNODE_FLAG_INITIALIZED on the child cell rather than
pdev->fwnode, so marking the partition node initialized in commit
"block: implement NVMEM provider" does not avoid the link.

This creates a DL_STATE_DORMANT link to pdev, stalling consumer probe
for driver_deferred_probe_timeout or blocking it permanently if the
consumer is enumerated after fw_devlink_drivers_done().

Setting only pdev->of_node (as mtd_set_of_node() does for MTD
partitions) would avoid claiming fwnode->dev on the driverless class
device so layout->dev can own it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-block-as-n=
vmem-v15-0-3beab20f0f95@oss.qualcomm.com?part=3D1
