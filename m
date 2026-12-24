Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105361;
	b=cARDTyBZjDefJ8QROgegDscBZmbnt5is7uFdMW1yJlrTcag8LWvbp2YcZskE81jM7mEk
	 FstdBtD8vvowmGMg7BgednxaZuGmzRW9BBF9z27Fa6Kc6qCe2ojzuFiYnfNYcv4/Pu122
	 oZEoCojipeGzuVcp9veo2HeTo/AoscQgXRzjArjqShXoRI2KBJrXpOuipMlfVJjJO1IVQ
	 r5civZqYDzbc7TpTmOOmM6jU5z7pGb9MGd+Dgny3b5J9yEeJV9uQQAlFXYSVqxEz9LlAD
	 eHJxHAsOw+6VUZCyABEMUBGpQr2RM/+yytPntjYsAxDW5OJVRY3GdTRmzUZugSGcXJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ihnnLb4Z3G0MqCCbgidCKvrVRcMKP215nAW7vJdHhWk=;
	b=bbeN44xaQLF79yx2tPDwSW3BZKyc9fYmOD/N+KQ2r0CsUtcePBExgXfo/YgaK/Vg/hf8
	 uXTAadZGeGAK5astYvHma3cR0zukL2J9cTZs9RHPAy58/13rJJPDfthaNVfrjPXpXCb75
	 kvVBCtOKEvKrGWZ6XpdhessHxG5dlBFlRJOTImfWRtFAGzoCvlDbPa4hVIioeQn+oCeNE
	 QXhXEOc4glLZF31NYPoNzplz9atXBlWtz8fI/BA4QyRXGHfQeaodrksPOJMCEObaiok5O
	 aplrJLFEdaPS62iEX3z4zSHHbF943LJjGnK4vc1lfBrgmmoYmvlV9qoaE0TkXhK/z7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVex60gr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687DC606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVex60gr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1771F000D9;
	Thu, 24 Dec 2026 09:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105361;
	bh=ihnnLb4Z3G0MqCCbgidCKvrVRcMKP215nAW7vJdHhWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gVex60grqXGDyukYrB9RigPBBJeBWzuBKTEiYhvhccBY+lnmsFsjd5CLglaOInAq5
	 i4/egctfUQ+Z3nNVGlj92NyLr0ziaBStCxwyeEF4LLGf2g2eTMEUuJZ7z+6H/io8n2
	 P5EhHNtlV3eLoMU0d74ConUqn/d8ca/Oo36IvNYfy/QDXva3ePU256EDWbIVxlmlBk
	 YJ57m4/rsG9eBTx3OsiT3BcJORYTxwYzFVUx/3sgmRFe3axutPSeX3j4zF/xoL769p
	 cV2rZxeUHsoPbPVj8v/3Q3u8iimx5P1597R/bpLtGAzrBVJO/dKRntTzsNsZOibtPi
	 gy7826X5Neucg==
Message-ID: <sashiko-outbox-287151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 05/10] phy: rockchip-samsung-dcphy: Move block-level
 setup to runtime resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason Yang" <jason98166@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-dcphy-rx-v1-v10-5-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
 <20261224-dcphy-rx-v1-v10-5-cbec238464e8@gmail.com>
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
Date: Thu, 24 Dec 2026 09:42:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: rockchip-samsung-dcphy: missing sleep PM ops skips
  resume block setup
--

commit 83128183dc688f6d72474d0a931e943b4b27a4be
Author: Jason Yang <jason98166@gmail.com>

phy: rockchip-samsung-dcphy: Move block-level setup to runtime resume

This commit moves the APB reset pulse and BIAS block setup out of the
PHY power-on path into samsung_mipi_dcphy_runtime_resume().

> diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/=
phy/rockchip/phy-rockchip-samsung-dcphy.c
> index 7a009d87a6656..d6acc3e2d4486 100644
> --- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> +++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c

[ ... ]

> @@ -1667,6 +1662,12 @@ static __maybe_unused int samsung_mipi_dcphy_runti=
me_resume(struct device *dev)
>  		return ret;
>  	}
> =20
> +	reset_control_assert(samsung->apb_rst);
> +	udelay(1);
> +	reset_control_deassert(samsung->apb_rst);
> +
> +	samsung_mipi_dcphy_bias_block_enable(samsung);
> +
>  	return 0;
>  }

[Severity: Medium]
Can this skip the APB reset and BIAS setup across system suspend and
resume?

samsung_mipi_dcphy_pm_ops only registers runtime PM callbacks.  During
system suspend, device_prepare() holds a runtime PM reference, so an
active DSI2 display calling phy_power_off() from rockchip_drm_sys_suspend()
cannot runtime-suspend samsung->dev, leaving it RPM_ACTIVE across sleep.

On resume, rockchip_drm_sys_resume() calls phy_power_on() before
device_complete() drops that reference, so samsung_mipi_dcphy_runtime_resum=
e()
is skipped.  If the block loses power or register state during sleep or
hibernation restore, the display can fail to recover.

Registering LATE_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
pm_runtime_force_resume) would let the PHY suspend after consumers and
re-run this setup before consumers power it back on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-dcphy-rx-v=
1-v10-0-cbec238464e8@gmail.com?part=3D5
