Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016039;
	b=um03I3Emk7sp3WTPd4pSweLvyf0/27kIYqatnHBZqF/LNd0NrzzQQMwARqoamVpj+3wd
	 oEHB3E8Dui68GGf2/mld510gLAfZXsAOnW0wOJWyEcNnbRRPH/kQvBtro2Ke1AM6Vybja
	 zZUO5ff2ZE4k5/ml+hXn6J5eBkWFz8AXByyuD0IptVPoOqyq12qBfA+0dSeEKYYvSxqBT
	 1DQ37QeUj3VX76kZMnMQlF72T6JrG6Eyy88X8e3auTAqXVsepldXHofRM2Xx/CmNMSL4H
	 amenyNbPC7HU9905CvZo3ZYQOYy8Jw9qbU9jmHNu58lDTBkXTTeqbWsJQPqJEbqLd8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016039;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=6cjR+pEFKNS7RvM60FAwOeW7CSAyJsJ958Rahm5OS6I=;
	b=QKs60bFtxOTNvDhpiRdUbSCXlXPXtbDfnL4Vl0c9tBK65z5vhVmWi4rf/j1qqCg1MPXB
	 aDYcqzKDZeYwoxf8SRphyrgh47oOuphTo3zdS/zwCus8HHt+uWt7kFFW9PbNbFfgt2OtU
	 tOglrCGD+wfh/ct96g2OxigN0qJPmjZjQpEVl74uCcpmnTHee8VKv0AEGxduf70Ngx632
	 RdjHIehusixX3h9IFrRyu3+29QCCz7G5BevFLdJd0pWgLBVU6nlvSHRXbbHx7+TH/wvti
	 Q9OtfX/j3eflF25TQORZOIrBBOwFQVgnzV4QMweyKfvlDYZwptLeJE26aUTlncyNsPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HUwGPJLd;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AA9606A33E
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35AA9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HUwGPJLd
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A5624C0D608;
	Wed, 23 Dec 2026 08:53:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6402C6088F;
	Wed, 23 Dec 2026 08:53:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C55F1103C1941;
	Wed, 23 Dec 2026 09:53:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798016035; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6cjR+pEFKNS7RvM60FAwOeW7CSAyJsJ958Rahm5OS6I=;
	b=HUwGPJLd9WMWDKsMIERqNRrkcmz6V9OXlol/zQ45Nuw0eQFgMr6WuNcCquc+4gbXKu8VOV
	/UzMpjP7hUfUjVMnT5Vk9Sak2T0+gScUqmWWn/vvlyHF/3ZhpYMIpx7bmTj33wXmeJkRF2
	1kwfQNPOuBhhqF+RlOhp3+omDrktQb5VVAM+ieC0W32QH39mfoixft5Y27kN9JPL9+aMA2
	jYVW4rLT6ld1IZ4EIx7o/9y6wLRXtUP17MJYQEbe29jGslZwafGlP5SH+on7vOS7hdlxRI
	AugbP9zyGTvypUNdIFoBmdGLI5AOEkXAbo/VkrTdT/I8vr5DjlBav3iK4p3DEg==
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/4] ARM: dts: imx7d-colibri-emmc: Add Toradex
 Capacitive Touch Display 10" LVDS
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261005095006.20290-4-francesco@dolcini.it>
References: <20261005095006.20290-1-francesco@dolcini.it>
 <20261005095006.20290-4-francesco@dolcini.it>
Date: Wed, 23 Dec 2026 09:53:25 +0100
Message-Id: <179801600544.362218.4135479306664276361.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 05 Oct 2026 11:50:03 +0200, Francesco Dolcini <francesco@dolcini.it> wrote:
> Add a device tree overlay for the Toradex Capacitive Touch Display 10.1"
> LVDS connected through the DPI to LVDS transmitter on the Iris v2 carrier
> board. The panel is a LogicTechno LT170410-2WHC 10.1" WXGA IPS LCD and
> the touch input is provided by an Atmel MaxTouch capacitive touch
> controller.
> 
> The LVDS transmitter, panel, backlight and LCDIF description is kept in
> a separate dtsi shared between the Colibri iMX6ULL and Colibri iMX7
> modules, so that it can be reused by the Colibri iMX6ULL overlay. Only
> the LVDS transmitter control GPIOs and the Atmel MaxTouch controller
> wiring are SoC specific and are described in the overlay itself.
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

