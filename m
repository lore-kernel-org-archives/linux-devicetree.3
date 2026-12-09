Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809161;
	b=JKb4dfiLy1WO33K66F0PaKkBFkqYcMz6u2H4Hif/Ng5+y7AMijvI+SK60MdT/rIDDk0n
	 nZlGlDJut9F4gVSr68kYhgVneti+zn19L/ZIQr6pcM6kjjgvdQYiR6a3/RfcRQoJdTAb9
	 nseB52TId3/lvedN5gBZpaRUXuXzOymr1OeSmH1H38b57R7SpEVaA2KBuN9jnN3ChpOiP
	 Bbhsnpoy8SIrP/kil1G5pdPkSZ6B0pBWyu5yfWqJaI5FgtpQFBQnk+KtVmGxt1UZgxu3T
	 ylmBplV/z315FpiMjMEpZ/HJnm0/WLL4e8omOi/5YXOZ5jCHNudtncJgYxrM0qdLFSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N9OatfMKD+fVH8JEW3yooRZLa7R6fz/i3eiKz68Rr1o=;
	b=1prygN4/bds9AcQbncop2SD/YLxyCBPd5ptQZ771E6+dolvMM9ZELmFl2wzcRkZdvJKj
	 GNiPVQEB3tAnvhjENQDhcY0jd6jmkLigXc6K9mtSIcsWokWb2ASurJtxYe1Z+MPu2W4Zr
	 H7XD4/aoMYVEQKr9wPcyNPhYlAaY+RiuGb3sNDwmxhZ19zDYC7BAPK09cLPk8SyOTYWoW
	 tqqMFyoDkryfEtFPTb1VxlPpVuysq1m/oncWghBNeRAOTGZbIipG0hb1SrG48lFiYFFst
	 89jCtCqObOylbqYY6cK2p7nN6XDyhAV6csmC8KzFcreaFcMhxz8VO1IAfepwnMAeZMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9EshQWE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740E0606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9EshQWE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27E3C1F00936;
	Wed,  9 Dec 2026 09:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809161;
	bh=N9OatfMKD+fVH8JEW3yooRZLa7R6fz/i3eiKz68Rr1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b9EshQWEo0Y5g7LyWGZ0MYE+2IRAEQcTiBRF4myW2hrqCXAqHEoJYpg6XGFksmBiH
	 d7qxFHJjJKUezOWUgqBWm4M26ESPjlUzcFsOL6jRwh/f7Q2X5dqmAO3W/Mea3/4D9z
	 aHbnCfI+ExHnenV5rZtX3PlwV277nJkQ9gX1pTQBOzMF4q3yD+i31LSB5cQD5Auj1h
	 qEH93VL5zwO0p+UB01MU0nzkOppNSeJ3JhNo3bTht3WZfjeenfo2kvmq3cy8Yn5RRn
	 1ENKJ7R6LKokbDyuSMQ7GJjqgYHKFLet1fA3R4Xfv98cTcbiZ/DbPIO0ByHIMVFErT
	 ITzXbGZoSCnLQ==
Message-ID: <sashiko-outbox-258413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] arm64: dts: ti: Add support for K3-am625
 byteENGINE on byteDEVKIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank Obergfell" <frank.obergfell@bytesatwork.ch>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209091214.674690-3-frank.obergfell@bytesatwork.ch>
References: <20261209091214.674690-1-frank.obergfell@bytesatwork.ch>
 <20261209091214.674690-3-frank.obergfell@bytesatwork.ch>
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
Date: Wed, 09 Dec 2026 09:39:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: ti: undocumented display0 compatible breaks
  tidss_probe()
--

commit a182dc4c7d30609afe402e9754a7ea0f2be95873
Author: Frank Obergfell <frank.obergfell@bytesatwork.ch>

arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

This commit adds devicetree support for the bytesatwork K3-am625
byteENGINE SoC module and the byteDEVKIT carrier board.

> diff --git a/arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts b/arch/arm64/=
boot/dts/ti/k3-am625-bytedevkit.dts
> new file mode 100644
> index 0000000000000..8a33f21ed6b0b
> --- /dev/null
> +++ b/arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts
> @@ -0,0 +1,329 @@

[ ... ]

> +	display0: display {
> +		compatible =3D "youritech,et050wv05";
> +		backlight =3D <&lcd_bl>;
> +		status =3D "okay";
> +
> +		ports {
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +
> +			port@0 {
> +				reg =3D <0>;
> +				lcd_in0: endpoint {
> +					remote-endpoint =3D <&oldi_0_out>;
> +				};
> +			};
> +		};
> +	};

[Severity: High]
Does compatible =3D "youritech,et050wv05" have a matching binding or panel
driver in-tree?  Neither the "youritech" vendor prefix nor this compatible
exists in Documentation/devicetree/bindings/ or drivers/gpu/drm/panel/, so
make dtbs_check fails on k3-am625-bytedevkit.dtb.

Because &oldi0 is enabled and connects oldi_0_out to lcd_in0,
tidss_probe() -> tidss_oldi_init() -> devm_drm_of_get_bridge() ->
drm_of_find_panel_or_bridge() returns -EPROBE_DEFER when no driver binds
to display0, leaving TI DSS unprobed.

The node also wraps its single endpoint in ports/port@0 rather than a
direct port child node as defined in panel-common.yaml, and omits the
properties required by panel-simple.yaml (power-supply) or panel-lvds.yaml
(data-mapping, width-mm, height-mm, panel-timing, and port).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209091214.6746=
90-1-frank.obergfell@bytesatwork.ch?part=3D2
