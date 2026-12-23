Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010000;
	b=v5DCA4q3cyR/7dfSsUEFisL84PAQ1zegWNsL/aU8b9zCGKBGWL15CpoByAJdZvNuCmGp
	 /jH8EHDahfpQmOoaVf0NvN6dSc/vFDd7P2cy+b9aA+hJLHwt04ujY5LAFkh6V0NhIdGN2
	 ntZCo7ZRUKU41RYnEXKPzeZkr8R8i6NSfNH+9JBfQpDLMA6OT5GqNk+EI6HNYcrD46uje
	 WVHlDN4YGBqSyblmEGSzC2TUsvve3s7NBFKFlaHKH7N31gsCKLvzvzUiK8c5qRCy2fbph
	 nVMyWEz5LsvPrgBAUHT7FOHazchGp4os9xrAoLNkDhPk+APxdslNtZ0jbqudzxxlseg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bwdCqZOU+RSCSq/HucclS0NzFhMqLbj2/Mzdxg8eImc=;
	b=LcPxanzNG8bSWtiKV2AxkriZXvMAArURmzYdSfS9C2ykbYNqBHe9o2zlvN19q4ogaWC+
	 OzSDOqB51TCupbi492g7VRbgDY7fs3tSqzFd6JhXSL2Rp0oBe6XpoTQiWe70wSqffbD4S
	 ddL0d9plISYp9fZ/T4TQW/+sUXPWARcM6IwYbGSy1I5wj70k7gqvWWLsa5fxFGwXgrqG0
	 JX9mrsyFhUh0/InziuBQAx9pqWrp/whVXt6SMcZv32twddscgAoJevhw6GMQD5hxWD9/B
	 9LwdrEPIcntqXmTCKUpHUdo/ShT+my8XFAOlVK37yDxPrqWFnLZFp2mP/amYhZwQijw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sjsdcnqo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CD3606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sjsdcnqo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74E871F000D9;
	Wed, 23 Dec 2026 07:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010000;
	bh=bwdCqZOU+RSCSq/HucclS0NzFhMqLbj2/Mzdxg8eImc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SjsdcnqoVVmqkyQAVWktg1dzAtUE67Cq9UPRTSXt/KMcEMctgzAYZJ8Fr5iveQNxT
	 GVzTs1EQGU8SvrokNZ4VBa2NWGg5CKkybY02klRVjOFeddFvKDRn2pRwOtD01KEMYC
	 /0TDcPAghGZ2vs4X6xwQCEMaFkHZK4lFwWpCYHnUSb3or8iJatB3CSkMureyJ6TU1V
	 WMQxByMVjwE4nVWwKV4hA+tlc2IEzu9aSo7ud6zzAv+xgufjfTgUzoaxcD+eQ6nyW3
	 eMUKweMIjDl4eb/z6n2gCiHaiXzYtHW1bht9xykUPkLrhWsqT6Xoo6IirbAUKSNp5A
	 ShP31eoDfedhg==
Message-ID: <sashiko-outbox-285698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 net-next 1/5] net: dsa: motorcomm: initialize
 dsa_switch based on chipid
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222071251.3430711-2-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
 <20261222071251.3430711-2-kyle.switch@motor-comm.com>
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
Date: Wed, 23 Dec 2026 07:13:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: dsa: motorcomm: commit message factually contradicts diff
  and baseline
--

commit 141e6766c33e722fcaf5d4bd17bd80b605d69aee
Author: Kyle Switch <kyle.switch@motor-comm.com>

> net: dsa: motorcomm: initialize dsa_switch based on chipid
>
> Add a new struct yt92xx_series to describe the basic capabilities of
> a chip family, such as port count, LAG count, ageing time range, DSCP
> priority mapping scope, assisted learning on CPU port, and the
> switch/phylink ops tables. A series table indexed by an enum
> yt92xx_mode holds these definitions.
>
> Add a series_mode enum to struct yt921x_info so each chip entry in
> yt921x_infos[] directly identifies its series table slot, and move
> the series table declaration before yt921x_infos[] so it can be
> referenced from the initializers.
>
> yt921x_chip_detect() now resolves priv->series directly from the
> matched chip info instead of recomputing it from the major ID, and
> yt92xx_register_switch() derives the dsa_switch configuration from
> priv->series. This removes the need for a separate lookup path keyed
> on the chip major.
>
> While at it, move the SMI state machine realignment and chip
> detection from yt921x_chip_reset() into yt92xx_register_switch()
> so detection happens before the hardware reset, and replace the
> hardcoded 5000 with YT921X_AGEING_TIME_UNIT.
>
> Reviewed-by: Andrew Lunn <andrew@lunn.ch>
> Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>

[Severity: Low]
Is the commit message accurate about what this patch changes relative to
mainline?

yt92xx_series_table is newly added rather than moved, and yt921x_infos[]
only stores YT92XX_MODE_YT921X, not a reference to the table.  The forward
declaration is needed because yt921x_chip_detect() indexes
yt92xx_series_table before it is defined.

Neither priv->series nor a separate lookup path keyed on the chip major
existed before this commit; that paragraph appears to describe a change
against an earlier patch revision.

Finally, yt921x_reg_mdio_reset() and yt921x_chip_detect() already ran
before the YT921X_RST_HW reset in yt921x_chip_reset().  Moving them to
yt92xx_register_switch() instead ensures detection runs before
dsa_register_switch() so struct dsa_switch can be filled from priv->series.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222071251.3430=
711-1-kyle.switch@motor-comm.com?part=3D1
