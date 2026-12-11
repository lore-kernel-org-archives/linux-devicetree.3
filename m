Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017955;
	b=rZ3Z90+9UHWF26+AesYcLBGfob9YlikbWjKTtKm+tBR3wW62qmvO73fEG9hX/0M2t1Ep
	 Me8BGhcirLJaWTXVsVPR3KPh2sY2jui63IxmNy4PU9JbCxidGuo2gpC//b0HDaptovH9+
	 KqKFow/xwm+zOrccshNRrcRmO5TSeLDgAG91lxf6Rb9GOI/AP4eUs7V2voFuCVeZDtRY6
	 zSwY6W1/YD5UyIPzp35SKO5PjjksHcEEWa2p0dN5/mzTbBzs8iOM2uWXZ43Y3Pp+u9erp
	 9gBK9ogrMG3C8q8TQ4fNq7oyRj7O6roLJI8ZI9zCGYgHzGFeTtCu0z9x21PHngMK7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ls4tK/dl5GyTP9I2+w4JsII7S7Z30/yKeG+jvLhVhfM=;
	b=y87BjBKvmaorJSrnSu1LaX5z2aZ2nIJoCmEuOljZWGrh4u3lqyMegXFaVlp45N52eZXP
	 8SexS55wD3szMyAhri4yF/AcRWx14CHitMMbWT0e5GNLMVBrX4oEO++tuttaTfBOv8luG
	 3o8Tk0GbSn0eTBDKckKUCjgLOe9BVsZgc16XcyFYTFtt3pND5ksC/mx2yDQKEZPJmKYr7
	 cN84pfPlDD4GhThjXaZvlA8q/oEUttKFBH593rsOrQDe9JwrdAPkLZ3DT8LEDclfplT1K
	 +u6QZYYAkV+qI9At+Anaf8FH0cqW/G5RHINHJN3oifCRq5eBRpcokr5a52oowQUcoFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bL2mUam9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C026D606A334
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bL2mUam9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68FD81F01565;
	Fri, 11 Dec 2026 19:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017955;
	bh=ls4tK/dl5GyTP9I2+w4JsII7S7Z30/yKeG+jvLhVhfM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bL2mUam9uMA3SpB+hjl9QvR2fgyvdouhQvPJg2hLeJJbIAu73pqH7BqASr/ktm80i
	 UIS9dtejNmUR6fe/E7Wu8yIty0XIcXnmCLPzJHFiZyO3CqUFq1SvNCCaPD7kvfO7D+
	 EvrwNhqwRTxwqG0orQQb1e8IzRci3oV18qJU4azp4+JjJOGnrx+ZCN5sMKSrlsi7ZI
	 Ng3+hmDzbTIjruNHpFkm4xjzOeeegXxvNfs62ADWSuEThqBUb6U1ypbAQLt7gew/a2
	 EYrTvtNirDD6DyxN0y1i0UgQ29kIAhIKEuIA55fxML2HOt84XPUzPD7xqWLqKVXzG9
	 A8joFFGqgiBbw==
Message-ID: <sashiko-outbox-264442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 6/8] net: ethernet: qualcomm: ppe: Add
 IPQ5332 scheduler resource configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Til Kaiser" <mail@tk154.de>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210193823.1419650-7-mail@tk154.de>
References: <20261210193823.1419650-1-mail@tk154.de>
 <20261210193823.1419650-7-mail@tk154.de>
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
Date: Fri, 11 Dec 2026 19:39:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: qualcomm: ppe: duplicate scheduler resource table for
  IPQ5332
--

commit 9e1c0416ee75e4ff20e3cf112f3e9ba0741848a1
Author: Til Kaiser <mail@tk154.de>

net: ethernet: qualcomm: ppe: Add IPQ5332 scheduler resource configuration

This commit adds a per-port scheduler resource table for IPQ5332 and wires
it into the PPE type dispatch in ppe_port_resource_get().

> diff --git a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c b/drivers/net=
/ethernet/qualcomm/ppe/ppe_config.c
> index 4bc6eab376fd4..4fe129e51a473 100644
> --- a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
> +++ b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
> @@ -1231,6 +1231,53 @@ static const struct ppe_port_schedule_resource ipq=
5424_ppe_scheduler_res[] =3D {
>  	},
>  };
> =20
> +static const struct ppe_port_schedule_resource ipq5332_ppe_scheduler_res=
[] =3D {
> +	{	.ucastq_start	=3D 0,
> +		.ucastq_end	=3D 63,
> +		.mcastq_start	=3D 256,
> +		.mcastq_end	=3D 271,

[ ... ]

> @@ -1481,6 +1528,10 @@ int ppe_port_resource_get(struct ppe_device *ppe_d=
ev, int port,
>  		scheduler_res =3D ipq5424_ppe_scheduler_res;
>  		scheduler_res_len =3D ARRAY_SIZE(ipq5424_ppe_scheduler_res);
>  		break;
> +	case IPQ5332_PPE:
> +		scheduler_res =3D ipq5332_ppe_scheduler_res;
> +		scheduler_res_len =3D ARRAY_SIZE(ipq5332_ppe_scheduler_res);
> +		break;
>  	default:
>  		dev_err(ppe_dev->dev, "Invalid PPE type %d\n", ppe_dev->type);
>  		return -EINVAL;

[Severity: Low]
Does ipq5332_ppe_scheduler_res[] need to be a separate table?  Its port
0..2 entries match ipq9574_ppe_scheduler_res[] and
ipq5424_ppe_scheduler_res[] in every field, and the trailing reserved pool
at index 3 is identical to the last entry in both existing tables.

The only SoC-specific difference in ppe_port_resource_get() is the index
of the reserved pool, which always equals ppe_dev->num_ports (as
ppe_config_scheduler() already relies on for ppe_port_sch_config[]).

Separating the reserved pool from a single shared per-port table and
returning it when port =3D=3D ppe_dev->num_ports would avoid duplicating
these tables and drop the per-SoC switch dispatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210193823.1419=
650-1-mail@tk154.de?part=3D6
