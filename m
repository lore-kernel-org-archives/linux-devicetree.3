Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089885;
	b=1ASQcCemit2BLcWG/vPpiZqROtXckSgK/rULD3q120SFKDK5nBr9kb5mG6CGN2iuOL+B
	 lm2bdEH8/mumlcKOmbmpr93DfI/KpMIUASSfNOXzPCVLjdkh9jrazTUjbsWEvUbetpk03
	 XOZL0K0vBC+GvNjVPUBUr6xhSDMEgT17Na8NDDyFsBJ5J7iqHQwbM/pv8N0ZF7cTtdBpw
	 EGpmTWUecM0azQcpmKtarINMTK3CnFTPD/atvb3/Q/vPYQ4YBOybXIpIU6i44y63gCoRV
	 q7ELFYn7TgmAM2tSSZvW5bcA6V4c3BveTXhG6ihetnaOMoQGxBhWZnoY/TRBYAnO6pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089885;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kBokLvqTm0lDBsgWNbDfNPlF+b5cH1RDUQ73fHJ/LKQ=;
	b=VDrxzoArNhX30N1OIk71YWH6D+e9BwqL4O41HfC4X+VjCLJ8opH8qVBQfI+8BJA6MmtV
	 FsTraK8IhC6T34/BMtqGUUuGNvsbIevAKzLFFaz5kAdYzVPqkjTp4fE9n/pl8Xk8OT6QZ
	 9iRjfkUBuY5vT5CRJCR6qz/K4G2kKR/JReVOMyHwOaZmub7SWLTO2Xzkpt+Ad79k22cNp
	 r9HxFHZ0IJsBcHA3v8TxWYao7te6GsLF/rMOfZJlXvpsV6cSO4XN49zwFV695U9UOCYtY
	 MmVs+TVlVwmaxLdus/LciB8GiQQ4hQMT+M9R3l10Np2T0V/DfOPPLrm2Lw5fAyGNvsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hE4/DvQA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BAA606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE4/DvQA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8D361F00936;
	Sat, 12 Dec 2026 15:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089885;
	bh=kBokLvqTm0lDBsgWNbDfNPlF+b5cH1RDUQ73fHJ/LKQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hE4/DvQAnzJoUv7UsrkB0w+gH8iTt5RtlWR8DR+yJ8Fpw3yZ3XS/6CGpZxQd2fIvF
	 1fzzMbCav1DP80j+4P0OoxsGG6DeXztZ8zBmjEcVMBylMWbQUZWaZfq3fqD1/NA4en
	 7EzfJJnstWBtKBhEVRQeyqjGWFndEHueYo4ChjRUkLch/myFvCKlYq/y19kOZew4iO
	 Cb3tbMpF8n5aawdIxL3Au0J1zxpXEHAruU7O8VPQTwID0bogiax95rp3k+/p8tQo7T
	 0Dd/uS5e6XynY6TNriulbulJyNObT8qf6gyieb8aWCK58b9jo5wRdpGxAzlVSUSIRq
	 M0w2QkgBPpP+w==
Message-ID: <sashiko-outbox-265742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 1/2] block: partitions: of: Attach partition fwnode
 to the block device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-block-as-nvmem-v17-1-ffddcc5eeb74@oss.qualcomm.com>
References: <20261211-block-as-nvmem-v17-0-ffddcc5eeb74@oss.qualcomm.com>
 <20261211-block-as-nvmem-v17-1-ffddcc5eeb74@oss.qualcomm.com>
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
Date: Sat, 12 Dec 2026 15:38:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] block: partitions: subject contradicts diff and wraps of_node as
  fwnode
--

commit d07ad3b4afbbfa20bb413098058564aec0c297a3
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

block: partitions: of: Attach partition fwnode to the block device

This commit carries each OF partition's device tree node through the
partition parser and attaches it to the partition block device's of_node.

> diff --git a/block/partitions/core.c b/block/partitions/core.c
> index b5c59b79ca7cb..d609c424331b7 100644
> --- a/block/partitions/core.c
> +++ b/block/partitions/core.c
[ ... ]
> @@ -343,6 +357,8 @@ static struct block_device *add_partition(struct gend=
isk *disk, int partno,
>  	pdev->class =3D &block_class;
>  	pdev->type =3D &part_type;
>  	pdev->parent =3D ddev;
> +	/* attach the device tree node only, leave the firmware node unclaimed =
*/
> +	pdev->of_node =3D of_node_get(to_of_node(fwnode));

[Severity: Low]
Could struct parsed_partitions and static add_partition() carry struct
device_node * directly instead of struct fwnode_handle *?

Both are private to block/partitions/, and add_of_partition() is the only
producer.  It wraps np with of_fwnode_handle() only for add_partition() to
unwrap it with to_of_node().  Using struct device_node * directly would
drop the round-trip, the fwnode_handle_put() loop, and linux/property.h.

Also, the commit subject says "Attach partition fwnode to the block
device", which contradicts both the commit body and the comment here
leaving pdev->fwnode unset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-block-as-n=
vmem-v17-0-ffddcc5eeb74@oss.qualcomm.com?part=3D1
