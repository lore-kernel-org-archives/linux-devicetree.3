Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383050;
	b=dnChYwx52XC8KsJ10ctE4rSs93tpZjf2+7zsH54tQaciRLegOYGaX9mdSf4/whQtdfC2
	 Ap6rA6LLbPiWsUl2mirR/dglZiYsSgMwuiJ9QlZRcTSWLiI9dUDB85SETvZ9eJ2h7X3oe
	 NEu7wbuoJPY7cz+KgMHJF9X+pZPDVx7G2QVCEfoBiw6TsF9aSQw+TU8DXq/t20eeeJs5i
	 JzSzdxq7OgXD98JCyrzY5XpZ+LX/hYKHAAp778yyazp9lXl/Jkro8neI8G/ISE0nXHpUt
	 BUACMapjgXPZk/4rGk//qd+Hi4Hp/x8W+XCT9X/BmJdk201nT+26UtmlntIWqrCgaeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383050;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=jYXJr90Ee9gKAKjHY3zmHJEdgpNwrpS7GruZE9hAG/M=;
	b=FK9xfWI/QDTllTmN9gd3mXzMBHVrKXEihk/hnE8TpOztB9adPHpIe+CWj3CSWShcglch
	 2iHfj1Cnz4+bDJIjoxWLhHa+IJ7bODQ4fk1gezhR5SUY37T/yDqmF+tnZEA7L4MefEctB
	 aeUwKTfzw9IW8qd1v1y4Gac3KzaoiZdpekXLRyC0ypmBwTe/73rrexzqud9An3Krpf6Ec
	 JmiV41T1ZCcHYia1ibZG2TwcqHQiWmTyyR0Rs13nFHsXjQ2Ks7q0B7SjDf9YV3jjggykS
	 NwnIYHjiWz+4kBryvA5Lz36m1VWcqsidWjiBFg3WhC8X58+0NKxpdCCYbTOceR8FZZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stek29.rocks;
	spf=pass smtp.mailfrom=stek29.rocks;
	dkim=pass header.d=stek29.rocks header.i=@stek29.rocks header.a=rsa-sha256 header.s=fm2 header.b=DVHYv2UU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hMkNz98H;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A6E606A335
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A6E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stek29.rocks
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stek29.rocks
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stek29.rocks header.i=@stek29.rocks header.a=rsa-sha256 header.s=fm2 header.b=DVHYv2UU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hMkNz98H
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.stl.internal (Postfix) with ESMTP id 713E813006C1
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:17:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 06:17:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stek29.rocks; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796383045; x=
	1796390245; bh=jYXJr90Ee9gKAKjHY3zmHJEdgpNwrpS7GruZE9hAG/M=; b=D
	VHYv2UU0Hby8bB242fbz5vk4XE+kzje/6UGdPRxYQNtcDcxFX+zkYAwsmnfsPJYo
	S/P8gcAzU7YmQdulcg/A1lOt1YoNXjnMOCq234ukyv8Kfx8+oYmgXrFuoXI6IWbl
	H5dPq/BqsMOmH9c1fXRN6GyqovM9l2rzDF3wVQaSG0BC5x6zFqN1ZatYJ3we8HCJ
	L6fFDF9RO/vQKbuJSkkGu3fWq5P9QxVUvmNdhf1Q+anLcCupjdgccNQ0pNYneYy3
	AY6jv6H2XiBN0uEzyz8p6+CUzX79P1kDNM+IpjNDSfmQX0+xIuHOsThOpFCSuj7E
	dCb289F3G03VSzAxB3lUA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796383045; x=1796390245; bh=j
	YXJr90Ee9gKAKjHY3zmHJEdgpNwrpS7GruZE9hAG/M=; b=hMkNz98HiF/IGQNUu
	hJBkzMNbbsQ4TO86f/Oy1RphF1XmUdAS5ZyperU6uEDUINwcGRCjTjMvsoev1JBw
	jOxGP6u8pLWLiNy4WMmglY8lhhclrcweQLpwusRyf8XE31UZHute/GbXpOpsJjD6
	Jv9dWs7U/59aLQiUm4Te+kzFaIBpjklrb/5pLORKIHyklItXeAw4Y7xacbL/WgxV
	MsTAaKRZQLOKFlb3GEVgmgG/aVpWwTot2FEPikUbGXHK4YXW6dgvWgZKjxgV1CG4
	JReumNKKxWQgG/tGSJrRMP6VcH/RbpYEh/jiuPn+ntKG5byOzHkMztrVAB3e5Yyf
	51dIA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=stek29.rocks a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796383045; d=stek29.rocks;
	mf=PGltc2VsZmlzaEBzdGVrMjkucm9ja3M+;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:NWfwfzXQcsTZwh/MBzYy/KXLCCFwAYZEo8skhC80Pi8Voq9
	SBnJ+reUomg+W/axFfOjFeyCwP4eci6UCg7Bz6pxgX0zBQ6iWJdBnpv/cKU3omzt
	tgkYZ2AwgOdOTuAK+r+wihhSrTlOXvmE9MvFmztm1E7klKrhwUoHFqDxuj2oX+/4
	l4otXDZ7C5p6/eWK3wcMQ+LfwP1nWkNs/0Oh/5TnpH99/+gBDTjNXfNrw2siYnGB
	locku19ZOwkQCCq1QUuxeZQYSiVRMwOHzd7HYNjGGfYJZWZgVdsVX31v5Y7JOeaW
	hD1cr1AaSEsX5ZNuYQtHzmU3Y5QimdDoxQmZ9PQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/rNdLjg8EZ1gKZNd/hSlBhElnTAZnBqTY7V2eAZXzaw=:zBqDveRzDZE9OeUXByAlT2k3SlSzQUztmRMeEDuUxvo=;
X-ME-Sender: <xms:RaESaxGAMcIKpKWtaP6peSODXqD46Kts1uPNgOr9IhOMNAZIKq1Siw>
    <xme:RaESa4BoK4keWiUQQOa7flU6gdNxz098_4hrx4xrIoGu55uikGUpfw-4a7HE-b9G6
    I8GGumHn0Il-DMzkNkSiq6vDeSw4x5pTy2_kUZhFKTieJ518GTpM_huiw>
X-ME-Received: <xmr:RaESa2kvXbqOY-Ul-eKCM3rkw0Ne7nhUCv2czRikiDaysgt7GlNbw6xlDuQ>
X-ME-Proxy-Cause: dmFkZTFjSC+cQ6yxAs4SKPP+m0PCrDDnsEZ1b6fQn/BLD4Wb+iU5yrDg7e3PK48+yGMnzi
    FGEVswOYntwlCm/btvbyTlpkH2sQxwibJ6Kf6nFOBtJ9yuZSM7Is6XNihHJglIen27enKM
    SeUTRFbdAI4voGQtma9MffqgoGmrF2HJh9c9vg/G5dqp7cRhtC0Pou/dwcAraD0YQgqsIy
    dCBLeY61CtRzOqHjkQXEWunQa9RYMmXoc+pJrIwFjiGX5mgOZtly1sh8reVOqKaz9HKkLc
    I+WutIuF+ZRBcCkmLRPnv0hrLRPcTJuH1DWJigRR90NkJStHJJ0jSa5lgZhbSD4sgsqSPE
    0AVuulW4a5PkKjWA6/QEz1NMhMt76PRe4yhNKlBmr+3k5TI0Ebm+CLeKNHRYAHvCk7uNQS
    EO4Hold9ohZ4FnX2sm/YmOs5VDsNcQ95Y3+gxiPzYOWllPo4hjGaH+YjmWU9veQ7u/KNbh
    K1Wcd1Hddz2+cBeBbTyANtnrZZvm3KXtQALli+hBM8ao6PL5eDI7Jf4EUCKI/2irEoNNAD
    XvdvYUxehojMdaCbzvY8BNWDHDZYS9oVuX6JPKt4tRspPo2xrpAt1FFa0NvL2ZTmeMWge2
    zs7Se9sJwpbSOF8BpkYuRWeAiQvui4U4Oe0/DOW2IuN9Mj+989P5eRGmZRVw
X-ME-Proxy: <xmx:RaESa257gC4Q6YI_wLuKwMSND5qg3S8fLBox54tu_4x7oJ1ruS-0Rg>
    <xmx:RaESa9u-bW3zPfkB7tUPMTs_WzdUpwxzEiTG5xakOkKdHVSMoa4sAA>
    <xmx:RaESa2WE-S3XxuSoWa1cnDb-FEyGomx_VS4O2dqqUppV4IaeCUUfEw>
    <xmx:RaESa-EjJLo6MV0Q5cU2-6B0fcNMqGokrEY1OvwBmOxmpbyxRAgC-A>
    <xmx:RaESa-XECzpqnoUdkeEdkzfcDjL7aIVM0FmcOpMtvwgdBff6eggkJjIS>
Feedback-ID: i1161465f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 06:17:21 -0500 (EST)
From: Viktor Oreshkin <imselfish@stek29.rocks>
To: Joachim Eastwood <joachim.eastwood@gmail.com>
Cc: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Charkov <alchark@gmail.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 0/4] drm/bridge: dw-hdmi-qp: Fix HDMI output on H96 MAX V58 board
Date: Fri,  4 Dec 2026 14:17:12 +0300
Message-ID: <20261204111712.14198-1-imselfish@stek29.rocks>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Joachim,

On Tue, Dec 1, 2026 at 16:34 UTC, Joachim Eastwood wrote:
> This patch series is an attempt to fix the broken HDMI out on the H96
> MAX V58 board. On this board the on-chip DDC controller doesn't manage
> to read the EDID from the connected monitor. The root cause of this is
> not known. I attempted enable pull-ups and lower the DDC speed but it
> makes no difference. So the solution is to use a i2c-gpio driver on the
> same DDC pins.

I ran into the same EDID timeout while adding this board to Armbian,
but on my unit just enabling the internal pull-ups on the DDC pins was
enough to get the on-chip DDC controller working, and Armbian now
carries this DT change for the H96 Max V58 [1]:

	&hdmi0 {
		pinctrl-0 = <&hdmim0_tx0_cec &hdmim0_tx0_hpd
			     &hdmim0_tx0_scl_pu &hdmim0_tx0_sda_pu
			     &hdmi0_tx_on_h>;
	};

	&pinctrl {
		hdmi {
			hdmim0_tx0_scl_pu: hdmim0-tx0-scl-pu {
				rockchip,pins = <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
			};

			hdmim0_tx0_sda_pu: hdmim0-tx0-sda-pu {
				rockchip,pins = <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
			};
		};
	};

Tested on Armbian's v7.3.7 kernel, with no driver changes for this.
With the pull-ups, EDID reads were reliable and 4K60, 1440p144, hotplug
and audio worked just fine, while with the default no-bias config on
the same setup every EDID read failed with -EAGAIN.

To be fair, I've only tested this on one board with one monitor, and
without a schematic I can't tell what else is on the DDC lines, so it
may depend on the setup.

Do you remember what your pull-up attempt was exactly? It would be
interesting to know whether the snippet above works with your setup.

> Patch 3/4: Fix HDMI by using i2c-gpio for DDC and enable HDMI sound.

FWIW, my earlier workaround also used i2c-gpio on these pins, but with
the pull-ups enabled; I never tried it with pcfg_pull_none as in
patch 3.

One advantage of i2c-gpio: the internal controller can't do DDC/CI.
dw-hdmi-qp returns -EOPNOTSUPP for address 0x37, so with only the
pull-ups, tools like ddcutil can't control the monitor. Over i2c-gpio
on the same pins it works: I could read and set brightness and volume.

So for me the pull-ups were enough for EDID, but i2c-gpio also gives
DDC/CI. I'm not sure which is preferred here.

Patch 4 is the same as what Armbian enables for audio.

[1] https://github.com/armbian/build/pull/11671

Thanks,
Viktor
