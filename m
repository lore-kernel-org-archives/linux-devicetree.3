Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909391;
	b=yXZ3QQZjanEPFT8PN25HQY0Hi8zFwC6NKfkDj6Qjck5x1GUTVNLzx8bYZwDVVpHHXDke
	 JXCaCEcFRsCEO/HrxX71PifXekAZleBHKDGj2qkCTyTAkzBR6GokV/ZVMHy0xuU7PRq8X
	 OkB2ED40m4P6lwwH+1R3d2wVRAOTUU+i2fKFCTyx7Rrl5hC51zjw5ad6e3Xh59ECCuQ/2
	 ZtHFuqTAKWZR1GcDhptFaw0MfhevL+3/lsdxVM9u59gmyTV6gJMntStRGk2K6zOV21Jsc
	 20uh+iBn/NUYgi9kYECYMwSKZ3vcAhx8aj4s17K8PBvl5veVKW6DOFf3Sl7Kk/oPEew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909391;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wSdIF8ZqABhGdPCouz5tEHGApvOBYFc2XkqFLjxWMEw=;
	b=FjlLLrjbAZ1jZCRWM4SNd5BAFUJaT7OwDudqECF0+bA5kzNBpn8nC17yh4hoLOjshQis
	 FBKkXi742FjwgL+/AXLx8Kcbt2EGJYwOZBOZYglqQAaEfCRls6W+DKjyqlZzgzpIAnZsG
	 4iIqmHYHRX9eIL0dEEy+WovfNO4ozUass7TXYe2OUTcivhT2M4rGZCJexJC+H38JsBN+o
	 SSVIbtfhhH++bSyxQrbaMuPW9mTYA5kPS4MyWATR3QG6x6co2RItf6eDyopLajEPJ17/J
	 i77aHpWIvmM3MLWisqQD4pTc/Maqe6SlG5skW6MQPgkW0pwtnNfnFHtczVk/ZHrSRJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5Tznbt6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7144E606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5Tznbt6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9B391F0092B;
	Thu, 10 Dec 2026 13:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909391;
	bh=wSdIF8ZqABhGdPCouz5tEHGApvOBYFc2XkqFLjxWMEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L5Tznbt65r9LwnXOSYSj6hgXo7Ii5xqDrVTcGjQ63pwFUtSLkEAu8Wl5uptZzoq+r
	 LQc+Xl9lz+D2H+6ZCuz20mCqFuNGlETu0XZRxTHhuLGGL4QPO4mU167b2bne+YIg+/
	 3hHI6GoSEASsceyxNITWn9MnmVMpvegdtG47BYWaAHhwAjRpANzMTHVAtY5Z2LPcvL
	 xpjdty7wel4VEUiID4wz5wdQ1R/I8bbx9usi5LNburKqCM7CDA/NJXgps0O3Y9DkLQ
	 eNt8TZ5cyL+QtXMQO/L61uMWvBwxoQlzKbFi8/h2tlRfueuaddQJW+tRbLpMqfCa0F
	 +RnfKz9fSOG2A==
Message-ID: <sashiko-outbox-261158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 2/2] block: implement NVMEM provider
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-block-as-nvmem-v16-2-da95d4f75e18@oss.qualcomm.com>
References: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
 <20261209-block-as-nvmem-v16-2-da95d4f75e18@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 13:29:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] block: bdev_resize_partition() leaves active nvmem->size
  stale
--

commit 0f675bf76da2f0dee590481a0490f8fcbc9ed08a
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

block: implement NVMEM provider

This commit registers a read-only NVMEM provider for block devices and
partitions whose device tree node describes an NVMEM layout, serving
reads directly via bdev_rw_virt() and rejecting exclusive opens while
the NVMEM device is active.

> diff --git a/block/blk-nvmem.c b/block/blk-nvmem.c
> new file mode 100644
> index 0000000000000..6ee58aa0d0695
> --- /dev/null
> +++ b/block/blk-nvmem.c
> @@ -0,0 +1,175 @@

[ ... ]

> +/* Register @bdev as an NVMEM device if the device tree describes it as =
one */
> +void blk_nvmem_add(struct block_device *bdev)
> +{
> +	struct device *dev =3D &bdev->bd_device;
> +	struct device_node *np =3D dev_of_node(dev);
> +	unsigned int bsize =3D bdev_logical_block_size(bdev);
> +	loff_t size =3D bdev_nr_bytes(bdev);

[ ... ]

> +	/* nvmem_config.size is an int, so reject anything that would overflow =
*/
> +	if (size > INT_MAX) {
> +		dev_warn(dev, "block device too large to be an NVMEM\n");
> +		return;
> +	}

[ ... ]

> +	config.size =3D size;
> +
> +	nvmem =3D nvmem_register(&config);
> +	if (IS_ERR(nvmem)) {
> +		dev_err(dev, "Failed to register NVMEM device (%pe)\n", nvmem);
> +		return;
> +	}
> +
> +	bdev->bd_nvmem =3D nvmem;
> +}

[Severity: Medium]
Can resizing an active NVMEM partition via BLKPG_RESIZE_PARTITION leave
nvmem->size out of sync with bdev_nr_bytes(part)?

blk_nvmem_add() snapshots bdev_nr_bytes(bdev) into config.size once at
registration, while non-exclusive opens of the whole disk remain allowed.
blkpg_do_ioctl() -> bdev_resize_partition() updates the partition length
with bdev_set_nr_sectors() without checking part->bd_nvmem.

Shrinking the partition leaves sysfs and nvmem_dev_size() reporting the
old size while reads into the truncated tail fail with -EIO in
blk_nvmem_reg_read().  Growing it leaves nvmem->size stale while allowing
nvmem_device_read() past nvmem->size and past the INT_MAX check here.

Should bdev_resize_partition() reject resizing with -EBUSY while
part->bd_nvmem is set?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-block-as-n=
vmem-v16-0-da95d4f75e18@oss.qualcomm.com?part=3D2
