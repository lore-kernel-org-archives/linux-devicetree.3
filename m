Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017955;
	b=3nGgv5Rer7DBhXxAe4AnL6tvm+Hxhbgq9rdefc5EhhRzjwGRdRhme08n22p/UXoFkPBs
	 0MYne9+5VpKVK2nw1n0CiesgFQTS9ynzGL177d/6dBGqYCkfIOV88ZLBdzpPD9nOkR7MA
	 eDxjUpzkCNXPq80PXtpoGP9mbp5OgMW8SyBs+YNTuZg5E9dQ9XoulhP7jbeQl1O7Ivbuj
	 tpC9HDkNQN1P8HXWZ8pd9wRlkDs4F+kh2Gw+wqMGcOUtszOprayZLsICjKlRaoyf46jKP
	 eNVDSGc54hnazz3wsIHAMKKELSN5RZQdaXmUo3cMP8k5E8sPnmkG5zG1vzA6NJ5VuHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OBFuXm1lHHDQNOxpUklWAUlUF53LFyi1u7uuBfZP8w8=;
	b=4/6w/aWq44aO8OVxEnMCrkjlHtvO+yraNnVcEkQu3sq8/LQWq9kRm1SA3gdAPIe3Wqzr
	 4EW3XPL8ZwaQzrqJ+YeSJc6Gjda5zg5Gvv33oBr5udM477F7ye+SQ4vEzux6Gf44mUnmH
	 iCOJYhaF1BPS45VneZbxjISvpo0WBoDnrdBXUxmEICsZDi/fbC97iR/Fg2uhyiuUvXhZM
	 SECRD7CKo2Vt+cYUtGUCR6GwRTPQ2ex4Ba/FgaW+S+DnJrw3LU8I7orpm8N2o0rs0Qc96
	 KRuMIN4/QnX8IkZd8JVz95HfAMFHjkx4zjhc10Fa6+ajmjsGaQbzIXslLHJpCqry0wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjgUfG50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3DC606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjgUfG50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78E71F01563;
	Fri, 11 Dec 2026 19:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017954;
	bh=OBFuXm1lHHDQNOxpUklWAUlUF53LFyi1u7uuBfZP8w8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZjgUfG509oStMnFuP9gkXmWA61vsI/LjRIsjiaJfmIsPdgUSJDroieghy3/UWjIm7
	 0pq/WXWWW3ywaJ2jxv6/sP9i93drSflH27D6tK/kCuIlncr/Tpj5LcQlBN5W/zZCTl
	 p2lGYKtHICoZ1RbclMModGBjVeVYvA5IQasU/pQOaVppPDFkheJ380wQpp2I7r1wPm
	 a+9Qk+Ch9KYjpXdjGhUGHL9hrQNMl66EeU2/BiB8jrKA11Od8n/s3OSvwd3dO5ghtN
	 MMG2KryTAQral4BUSXEbA/FRAyNxX9fxGZ2bDYohdxJ8vN9sqUdCYWwVAuDWc6RoKU
	 G9zYgYqHa3OMg==
Message-ID: <sashiko-outbox-264441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 5/8] net: ethernet: qualcomm: ppe: Add
 IPQ5332 QM configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Til Kaiser" <mail@tk154.de>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210193823.1419650-6-mail@tk154.de>
References: <20261210193823.1419650-1-mail@tk154.de>
 <20261210193823.1419650-6-mail@tk154.de>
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
Date: Fri, 11 Dec 2026 19:39:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: qualcomm: ppe: IPQ5332 QM enables absent-port multicast
  queues 280-299
--

commit 2d3b0373eb0c12624b9516848a9073a6b884e3b7
Author: Til Kaiser <mail@tk154.de>

net: ethernet: qualcomm: ppe: Add IPQ5332 QM configuration

This commit adds the queue manager group0 buffer limit and unicast and
multicast queue threshold configurations for IPQ5332 in ppe_config_qm().

> diff --git a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c b/drivers/net=
/ethernet/qualcomm/ppe/ppe_config.c
> index 1b69c94e095e9..4bc6eab376fd4 100644
> --- a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
> +++ b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
> @@ -376,6 +376,33 @@ static const struct ppe_qm_queue_config ipq5424_ppe_=
qm_queue_config[] =3D {
>  	},
>  };
> =20
> +/* IPQ5332 QM group0 buffer limit. */
> +static const int ipq5332_ppe_qm_group_config =3D 500;
> +
> +/* IPQ5332 unicast and multicast queue thresholds. */
> +static const struct ppe_qm_queue_config ipq5332_ppe_qm_queue_config[] =
=3D {
[ ... ]
> +	{
> +		/* QM settings for multicast queues 256 to 299. */
> +		.queue_start	=3D 256,
> +		.queue_end	=3D 299,
> +		.prealloc_buf	=3D 0,
> +		.ceil		=3D 50,
> +		.weight		=3D 0,
> +		.resume_offset	=3D 18,
> +		.dynamic	=3D false,
> +	},
> +};

[Severity: Medium]
Should queue_end be 279 instead of 299 for IPQ5332 multicast queues?

IPQ5332 only has three PPE ports (IPQ5332_PPE_PORT_MAX =3D 3: EDMA port 0
and two physical ports), which correspond to multicast queues 256 to 279.
As noted for ipq5424_ppe_qm_queue_config right above, multicast queues
for absent ports are unavailable.

Setting queue_end to 299 causes ppe_config_qm() on IPQ5332 probe to
read and write PPE_AC_MULTICAST_QUEUE_CFG_TBL entries 24 to 43 and enable
enqueue and dequeue for unscheduled queues 280 to 299 on nonexistent
ports 3 to 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210193823.1419=
650-1-mail@tk154.de?part=3D5
