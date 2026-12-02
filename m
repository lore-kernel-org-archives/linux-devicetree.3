Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229395;
	b=J+Q+0TQF5KXOvnJ2PZOcPLMdiOQRp1Eo0+OO5HYuwKgL0zxbM6OJvbnvxcJXpFUSu+2T
	 pPXDBGG7LLnG+CG2jiWzXH5eT1qhQ9inaRrq/w4gjxpblgNqwEWsL88uUKf5sJImWuBCY
	 40on1iyyu15rCyOk164C7AHzamp+YlXpbRe8q8A4HURX/GvTbSejWcje229WHroBQMevU
	 vOPFxEf++Us56jrFXox6MPWoe1dQhfwmVLQQN7Tjs3s0R154Y+913H52YEWaF7xscoXKE
	 DycpmjLX9wvAYQZ0WLVbN4zX+sALmuZuK4ZjDdbNdV+qgAcd/wEgYb31BUhlS6VdwLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=soaI0syHAjPoiyOBQpgVb0kuBZGYZKNcgOYwV2tXU/o=;
	b=f8XRHTDXve1uTeOdOBBZeVJ8rSew/j7yaXLfafkImTAl7owgjEwlpLir9YMVdjXPz4Md
	 MOcYIr2Pk7mQjw/IfDhtrjpue5aygTnqZGSM6ZxsyPEcbMiUqhV9roRv86H59fEEuwu20
	 SIie135baPDw8GLwt3dmcgrqmQlug6K6UFwKvwoMiIzWzWNGrWtjkn9mRFDlvoNwT/FPh
	 gBFMhq6PEfPnFg9NPidQbM3MRLTDELDHaNZ/0EIWGck5uMmAgm82M1FmNgti0f3lKYddn
	 seC9HU5w70pIs2IdqQL/lHMn3OsxTYrjp1S7dUfk7LsEqcAfJxGbKrVVJ+qzIs47Qaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbhXME6y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F83606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbhXME6y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 521951F0092A;
	Wed,  2 Dec 2026 16:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229394;
	bh=soaI0syHAjPoiyOBQpgVb0kuBZGYZKNcgOYwV2tXU/o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BbhXME6yhGhYsPrxTAqP8dlFdEw9hks2rdq39raJpJxOCUwRkk33xHyA81Bf4CbPn
	 Pyw9H7X/yG23xqlw55DBi2tfm15ug711FWYMTws21pX67U77fzqSnqIwoX68Wo7/Pp
	 FxM7mgDjoo+rUAICeM4pnr5b6waswDjtoHUzIGjjjsARoYXOF20iF2YDYExAcR35sq
	 V8CFYSQx4VdyT+5WSbVEuFAwrsCk1/GPdY6rcmez2H1pBTrFKFUv07MAmEzZX3ZJv8
	 wjMyUZB+KVzwjiTc12ZhuFY9XpNFEHpECA0uykeP6tp7Uy7pOcaTh3e8PS7kqJIfs1
	 MwTzkEgxr5ssA==
Message-ID: <sashiko-outbox-246230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 07/16] drm/bridge: inno-hdmi: Add .disable platform
 operation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Wilczynski" <m.wilczynski@samsung.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202-jh7110-clean-send-v9-7-6e546abf0ee8@samsung.com>
References: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
 <CGME20261202162823eucas1p23bffd32acd11c19158cd713c91400a14@eucas1p2.samsung.com>
 <20261202-jh7110-clean-send-v9-7-6e546abf0ee8@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:36:33 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: inno-hdmi: LIFO teardown inversion in
  atomic_disable()
--

commit fa1076c5905c14ed22ffc675387f7daefd68b005
Author: Michal Wilczynski <m.wilczynski@samsung.com>

drm/bridge: inno-hdmi: Add .disable platform operation

This commit adds a .disable callback to struct inno_hdmi_plat_ops and
invokes it in inno_hdmi_bridge_atomic_disable() for platform-specific
power-down sequences.

> diff --git a/drivers/gpu/drm/bridge/inno-hdmi.c b/drivers/gpu/drm/bridge/=
inno-hdmi.c
> index b1087f3e86a6a..556edb5282a78 100644
> --- a/drivers/gpu/drm/bridge/inno-hdmi.c
> +++ b/drivers/gpu/drm/bridge/inno-hdmi.c
> @@ -881,6 +881,10 @@ static void inno_hdmi_bridge_atomic_disable(struct d=
rm_bridge *bridge,
>  					    struct drm_atomic_commit *state)
>  {
>  	struct inno_hdmi *hdmi =3D bridge_to_inno_hdmi(bridge);
> +	const struct inno_hdmi_plat_ops *plat_ops =3D hdmi->plat_data->ops;
> +
> +	if (plat_ops && plat_ops->disable)
> +		plat_ops->disable(hdmi->dev);
> =20
>  	inno_hdmi_standby(hdmi);
>  }

[Severity: Medium]
Should inno_hdmi_standby(hdmi) run before plat_ops->disable(hdmi->dev)?

On the enable path, inno_hdmi_setup() runs plat_ops->enable() in
inno_hdmi_config_video_timing() before powering on the controller via
inno_hdmi_power_up() -> inno_hdmi_sys_power(hdmi, true).  Calling
plat_ops->disable() first powers off the PHY and gates the pixel/TMDS
clock while the controller is still active, and inno_hdmi_standby() then
writes to HDMI_SYS_CTRL and the internal PHY registers after their TMDS
clock source has been turned off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-jh7110-cle=
an-send-v9-0-6e546abf0ee8@samsung.com?part=3D7
