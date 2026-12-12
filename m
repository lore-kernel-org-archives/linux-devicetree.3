Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101082;
	b=isbkWEKQo0YYkqI1J19ZGISKrCEksDE3MT7vpZ/bOgFf3Jrxh4nRUv4wvgS2uCtC8Hq2
	 I0nkzldPOOhAkXvobk81MAxrijxLXE4o7XWU2pNFDnpGbcO/xKOe+U//tk1HXDRLEBITt
	 xtrxKJUUGWe7yUxSzfDtQakb+DfvAZqfADJFO0KhRsQ+jAFiNgjQoCqTzXCwSeNEQ1L97
	 30/CiSphgDHqFzX0UpJJdaBzO+ox9uU/q+qnV8I2trCngq2+WWUQy3F0HlxvC2uv9kfpl
	 8BnXPgTjLuj1F7RVyZpoW9uYCXsc99/R0wB0cu970X+KapTYO5Df6cpowShsHNyzAVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m/Ljt9coblzGkDPY0l1wP2a7P1f5KtzoIUtFSA7YA6U=;
	b=Cg4CKMd4pu8zn9nRgbXG8c07f62tT0+NpKThuFc11g2Z2/p/MV4MASQsj0TChWSgakI8
	 HU4EVBaaqrhJqXp91zHuZXmG7vfVuIU5dzZCH6C/8I10hUQ9dTT1s6q1NWnZOI3vav6zA
	 sFwNWyi9NtLu+HD/qNyeQ4ySO5QoWzpzBbPa52roQ4khLw+PbWkFBQmkt1bWBiPWsS9VX
	 1YQ1Ugdqz0vwXyWHiufBOTasAgzg9ILCriRm4oGcnh8nsJPibXIp2OTg4vk9j7Dk0N0ie
	 /jNpxtOZrvhDTA2AEw+K9+AHqmxN+vRSISkPMrEu9P7i4ETKrHIvPfY5nCReTRm4IcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PTisBF/R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426D3606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 18:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTisBF/R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF881F01562;
	Sat, 12 Dec 2026 18:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101081;
	bh=m/Ljt9coblzGkDPY0l1wP2a7P1f5KtzoIUtFSA7YA6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PTisBF/RU30tR9o/H7hYm+q0ZnmCh/GjkMImZ8xUiOA6RPtEW74wKEJlR1kCDNwK+
	 av/Yzmtrw25DsDghmTwDIEe1aZhlGb+jBYUhdKioqHFfbELQvVYrbhY8fCjgdZTbUl
	 2FuxJhn1HUuFtsoaQHZTMgQeccnHCHY88UMENc4Psav+kbKzADIQ/2WVqjVAKl9nho
	 pCEvyaB/vuhOnpiDaNR2VlRLe9u5+kOYTLPl6kgw1Cz10r1L018ekTndFaE8lmWVZs
	 lQrmFApFC0fW6TX9KsBKPs+yFTxp0Yhi+GpwZf4ULZFpF8AIQ3pGfmvhh6PGIDwEgJ
	 1vOahDhbIFNyQ==
Message-ID: <sashiko-outbox-265912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 11/23] drm/bridge: Add out-of-band HPD notify
 handler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-11-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-11-0570a9844237@collabora.com>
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
Date: Sat, 12 Dec 2026 18:44:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/bridge: undocumented bridge_chain_mutex lock contract for
  oob_notify()
--

commit 4af567feb911d1a6c71e9a90b24ae2d035d5d97d
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/bridge: Add out-of-band HPD notify handler

This commit adds an optional oob_notify callback to struct drm_bridge_funcs
and invokes it for every bridge in the chain from
drm_bridge_connector_oob_hotplug_event().

> diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
> index a22a0bdf32515..4d54f4388f772 100644
> --- a/include/drm/drm_bridge.h
> +++ b/include/drm/drm_bridge.h
> @@ -540,6 +540,20 @@ struct drm_bridge_funcs {
>  	 */
>  	void (*hpd_disable)(struct drm_bridge *bridge);
> =20
> +	/**
> +	 * @oob_notify:
> +	 *
> +	 * Notify the bridge of out of band hot plug detection.
> +	 *
> +	 * This callback is optional, it may be implemented by bridges that
> +	 * need to be notified of display connection or disconnection for
> +	 * internal reasons. One use case is to force the DP controllers HPD
> +	 * signal for USB-C DP AltMode.
> +	 */
> +	void (*oob_notify)(struct drm_bridge *bridge,
> +			   struct drm_connector *connector,
> +			   enum drm_connector_status status);

[Severity: Low]
Should the @oob_notify kernel-doc document its locking and calling-context
contract?

drm_bridge_connector_oob_hotplug_event() calls oob_notify() inside
drm_for_each_bridge_in_chain(), so it runs in sleepable context with
encoder->bridge_chain_mutex held.

Because encoder->bridge_chain_mutex nests inside dev->mode_config.mutex (for
example in drm_bridge_connector_detect_ctx()), modeset locks, and
bridge->hpd_mutex, an implementation that calls bridge-chain helpers or
acquires those locks (such as via drm_bridge_hpd_notify()) would deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D11
