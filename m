Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624430;
	b=ck387z62areHhw4b1FY6mRbpAoBz2dD/UXsZajoq8585pUW7VRwU/QydPC2dl68U6cEY
	 nbAli6RpcgENXGG7dSC91hbqxTSUz1AIZMbUnCNDC7/ZT3/90/a4KJ7YJkrTcLT351sPM
	 a4ISfuMeZPgtZqogjb02Z3HvwYf7aRyV3d1GGgsNQVtFN9G8a2QsgALS9ldDrZJjJih27
	 hYcjdmR0ZznKozK5qKp0vzL+WibWyEw/qfi759OVUiWMLaVmix43gOckzQwFbR1R5JcRn
	 ztIi2Y+9p3Sus51DK4AEBaFH2GoC7Y/+NuhIH3YcYT7vLjAYUY3SCtWFuUooIcEXPcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624430;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6zhQa/YYjPKfOXLHTAVcUswZq7HIGMwmjQE+zBduXWs=;
	b=KlMRiVBrYKU7LfeMHBW0zBRGMk5oPesMMNPg2PBBnvF57SS/DZ0btuJ3MgP14dzIXIZQ
	 wsbKKa4wMalZqj/mp745ZLbc4X+iI03Iy3Tizf4BbIjTs9jZUuRGyvBOYZBXCS4kA9clN
	 +1cGEFoOk5BkzIQwno/KNO3wd2j+GRRgjTjtHWJUTQLE2X4wx5MyUExGDVwvDVGLOl3/U
	 O++UFtPXglyhAxSdVcWkV7sdkuFEc5HQ0Kmhr6T66XZo7XkZUCZcRoqs2uvTTeuMT93AF
	 fMpQEH12fKpffh2J1TjLoc9eHKcO4agHjnEIpiJwNC5CPkeBE2EBKyGoc62VOtUniXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CosYPMfU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D253606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CosYPMfU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 715D51F000DA;
	Wed, 30 Dec 2026 09:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624429;
	bh=6zhQa/YYjPKfOXLHTAVcUswZq7HIGMwmjQE+zBduXWs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CosYPMfUivL5Ic7VngR28Rj7O9QsERUclFI1PRKtfEN3LZdr6k679pWYrVQDcvLVZ
	 gobDG6N/VLZDXu1HRlYrNmGsyxkKIR2XYCGgqCWAvOuN16WYkDEIUiy1z5eDn27xuI
	 mGweAIorF6SHK414/a+OSbW5Gwn201yT69Rl0p0lJNadD4CVXFsA1azzE7PMJRqggd
	 OC07213b2abWSX+casld/ElIgrPZu36zOb+bb0fSOpiwCuOpo+AqNiFgzU1flyeE+T
	 dz7KyOvsvWX+A1bl8J2MHSQ7L+8QeDWZ3jWfEpyjgiqPg/hzGKXOuIK0sqKwPqA804
	 P1cpqD0FtvErg==
Message-ID: <sashiko-outbox-292645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] Bluetooth: hci_aml: add support for Amlogic W165S1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ye He" <ye.he@amlogic.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-bt-aml-w165s1-full-v1-5-1d9da20034c4@amlogic.com>
References: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
 <20261230-bt-aml-w165s1-full-v1-5-1d9da20034c4@amlogic.com>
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
Date: Wed, 30 Dec 2026 09:53:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Bluetooth: hci_aml: hardcoded W155S2 TCI addresses used for
  W165S1
--

commit 44dc1719964bc834aa5334bf859e76d0310f0fb6
Author: Ye He <ye.he@amlogic.com>

Bluetooth: hci_aml: add support for Amlogic W165S1

This commit adds TCI register parameters, device data, and an OF match
entry for the Amlogic W165S1 Bluetooth controller using the extended
firmware format.

> diff --git a/drivers/bluetooth/hci_aml.c b/drivers/bluetooth/hci_aml.c
> index 81c07bae2c122..9707d25c98edc 100644
> --- a/drivers/bluetooth/hci_aml.c
> +++ b/drivers/bluetooth/hci_aml.c
> @@ -909,6 +909,23 @@ static const struct aml_tci_data tci_data_w155s2 =3D=
 {
>  	.param_hw_reset      =3D BIT(8) | BIT(9) | BIT(10),
>  };
> =20
> +static const struct aml_tci_data tci_data_w165s1 =3D {
> +	.addr_uart_mode      =3D 0xF7782128,
> +	.addr_fw_dw_evt      =3D 0xF7783200,
> +	.addr_rf_cfg         =3D 0xf6f800f4,
> +	.addr_hw_reset       =3D 0xF6F83030,
> +	.addr_iccm_base      =3D 0xF7080000,
> +	.addr_dccm_base      =3D 0xF7200000,
> +	.addr_add_base       =3D 0xF7510000,
> +
> +	.param_uart_clk_src  =3D 20000000,
> +	.param_fw_dw_evt_en  =3D 0x03,
> +	.param_fw_dw_evt_dis =3D 0x22222222,
> +	.param_rf_ant_single =3D BIT(2),
> +	.param_rf_ant_double =3D BIT(3),
> +	.param_hw_reset      =3D 0x302C,
> +};

[Severity: Medium]
Should AML_OP_RAM_POWER_CTR (0x00F03050) and AML_OP_MEM_HARD_TRANS_EN
(0x00A7000C) also be moved into struct aml_tci_data or skipped for
W165S1?

All of the parameterized W165S1 registers relocate to 0xF6F8xxxx and
0xF778xxxx, yet aml_download_firmware() still unconditionally accesses
0x00F03050 and aml_start_chip() still writes BIT(27) to 0x00A7000C.

During W165S1 setup, issuing TCI accesses to these W155S2 addresses can
fail TCI commands or prevent controller initialization.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-bt-aml-w16=
5s1-full-v1-0-1d9da20034c4@amlogic.com?part=3D5
