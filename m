Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185069;
	b=TyRtNDo63obvOtMzKL6neIP9HOyeKe585U8gqKSHFlzDjbtmGVVrirUoFK809wtxKXdr
	 sCZZaBgdclRzOinVD08YXLroKCbVOxlX7qC6eBMMlFTS3TH6MorG8VFR2x4g9xWHH3Oqj
	 hkGYF8WHPYL2NiUcV2ciuAWGb/mjIGqhRnq9brXts3bGm0WXpoIeZJFKqz8T4AbqSG8kc
	 5fa/qAAhKbzUe0kd2CRfkundxavLWqAcT+EHldEhadRnl2GPG0JSmSpX+GU8KWE+9iJJK
	 zeujFGKSGhZwsllUUW2f5pD1BX9HWKgwvWSOdTZq51tPnj8FkaUYff8kEkwl1VdeE7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5X2A4r4da920GnsaizXGUCvvWMY6Az58OIt0hbxn4mg=;
	b=2QPszQWHnzN593YNvqJgfDIXFkKXo1KpGIV9KyxvIRuhpE8kF+AybAT/LG2ZaHyK4MVk
	 i455YqxvQ3b2p8nZZE/C9nrhxLJu0C0Gd5a9QOJYeFZ21huavI6QkXLxm4ZAfFHR/NQl7
	 AmfEwh0bC8GCzsb9mrCIjkKMqPJnA0zajHaHdn3SkBZ6zRcidKy9BcK4/IC+rCKvHMKdL
	 YIAJlY0uugtfMHEV+ukGnQkb/Sz43lmjT3c3VJ93ULKbR+64bj+YxUOJLphMYS8YehJ3P
	 NTFHwtQBBhcOf7OZ1YxPJdqQ/VJZzXhq6zwDDXvT6nwiAg3rfLA1lJcfIKAKvCTTdIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFFfQXX9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EE9606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFFfQXX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 110851F000D9;
	Fri, 25 Dec 2026 07:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185069;
	bh=5X2A4r4da920GnsaizXGUCvvWMY6Az58OIt0hbxn4mg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NFFfQXX95dUwE4M1nqBD4lHRzUUfjWRhwDDnZvh8+Te7jumMMnZC71YFzdnfyF9Iy
	 OJfS1OkBKekhZQLJIDLaHBo0yrhN0l6jEpoS3Tmwfz5Bm/Jhxt6StgUqm+QG9cXdPM
	 KQaG6sNZKvY90FpJriXvfw0FsWErYh6Jvx1hMGQWokin0yQ7+pp+NMBC8cR6Ef4jbV
	 w2NbXMgW++T9HqvlP6gZAn9YZwvRdgCy93DHzEO6Xal0eJedBr2g95WsVRl0j57G3C
	 8J4f1HaaZc4ficND7CSIs+Crnf6vo0ZqidqOm3wiMBi9tDcoCvNFl+Re45+6Ed2NoN
	 SPk9jtuCDEBjg==
Message-ID: <sashiko-outbox-288011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/7] EDAC/versalnet: Fix potential NULL pointer
 dereference in RPMsg callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shubhrajyoti Datta" <shubhrajyoti.datta@amd.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225065339.317471-5-shubhrajyoti.datta@amd.com>
References: <20261225065339.317471-1-shubhrajyoti.datta@amd.com>
 <20261225065339.317471-5-shubhrajyoti.datta@amd.com>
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
Date: Fri, 25 Dec 2026 07:51:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] EDAC/versalnet: UAF in rpmsg_cb() and rpmsg_remove() via
  global driver_data
- [Medium] EDAC/versalnet: DMA double-fetch between msg_is_valid() and
  rpmsg_cb()
--

commit 8a05168141342442b4ace22a71b63ad0f7a32d01
Author: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

EDAC/versalnet: Fix potential NULL pointer dereference in RPMsg callback

This commit switches rpmsg_cb() and rpmsg_remove() to retrieve mc_priv
from amd_rpmsg_id_table[0].driver_data instead of dev_get_drvdata(), and
uses the core-managed rpdev->ept instead of creating a second endpoint in
rpmsg_probe().

> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index fd1372e33ac1e..43744abba4b5a 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c

[ ... ]

> @@ -671,7 +669,7 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, =
struct mc_priv *mc_priv,
>  static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>  		    int len, void *priv, u32 src)
>  {
> -	struct mc_priv *mc_priv =3D dev_get_drvdata(&rpdev->dev);
> +	struct mc_priv *mc_priv =3D (struct mc_priv *)amd_rpmsg_id_table[0].dri=
ver_data;

[Severity: Medium]
Can reading the global amd_rpmsg_id_table[0].driver_data in rpmsg_cb()
and rpmsg_remove() cause a use-after-free on mc_priv?

mc_probe() overwrites amd_rpmsg_id_table[0].driver_data before calling
register_rpmsg_driver().  If a second platform device probes while the
first is active, register_rpmsg_driver() fails with -EBUSY and frees the
second priv and its mcdi without restoring driver_data.

Any later rpmsg_cb() or rpmsg_remove() on the active channel then
dereferences the freed mc_priv and mc_priv->mcdi.

rpmsg_dev_match() already copies driver_data into rpdev->id.driver_data
before rpdev->ept is created, so reading rpdev->id.driver_data and
rejecting a second probe before updating driver_data would avoid this.

>  	const guid_t *sec_type =3D &guid_null;
>  	u32 length, offset, error_id;
>  	u32 *result =3D (u32 *)data;

[Severity: Medium]
Does re-reading the header fields from result in rpmsg_cb() bypass
msg_is_valid() and allow writing past mc_priv->regs[]?

virtio_rpmsg_bus passes the shared dma_alloc_coherent() RX buffer
directly as data to rpmsg_cb().  msg_is_valid() reads TOTAL_ERR_LENGTH,
MSG_ERR_LENGTH, MSG_ERR_OFFSET, and ERROR_ID into locals and validates
them, then rpmsg_cb() re-fetches those words directly from result.

If the remote processor modifies MSG_ERR_LENGTH or MSG_ERR_OFFSET
between the check and the copy loop, rpmsg_cb() writes out of bounds
past mc_priv->regs[REG_MAX].  Passing the validated header values back
from msg_is_valid() instead of re-reading result would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225065339.3174=
71-1-shubhrajyoti.datta@amd.com?part=3D4
