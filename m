Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269152;
	b=IDvVYOfDxIKNsllDpgQhWdUHGlnf9fkzDTqkKoVWylF9kU/ArmXErJSZywvjPfwgWiHH
	 T1YRTpPXRyT/7K/CrcaWp6TiSjISxPkcjFlkMVcFboT0vACiKsM9lDKfIGtnB9fvRHa2o
	 T0PtG2ag7kRHXyphEg9WYQD6HLdxSG9qjKS4sdAqvl1DNNRQCSQYBu1e6nifEgRa5IlMJ
	 tx/VQftggOoRK9AuE6xEjMOHuU0Z/h9xspkyhN83wH4Cqlw8xzrGxyE0/t4TMbDs2KIXT
	 iEktRokDxl6kXBf6l84Nymth9jI9Tl8/jzb1ejZ05T3oiFjyW4tFqXax2/kMgeqgJCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269152;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=Zzh+0a2hCHP2BoA/nZfx8J0/ewsFLek5P+vZr71EVC8=;
	b=loxH8xhj5oPmXVsUx/N0xMgMbhhJcNyn1AGDQotQDUCM+9GfuMv/EZIhGBlkJwJqaKGy
	 lpP/C0tWXZcYu7OeTfy0bQkBkpYtIiAJB6z3iMIIUfkfTT9Vyy0CGemwfh84iLRXVWRTQ
	 aen2UE7bFSF+70Z96V2+fyyp3nXjbLQu8h+IRDaXmbQvn2Z79M+wnDHP24hG/uNWwJzAz
	 w9vA6MIFIBN1wqNpuDcVJ2hltI+LfBydqKo5JpRKswBVMBxhJdwYNEh5acm391xF6w88k
	 Jz8eCtCLXQIOVVjNbioXd/NYzYUHoqsdwBNwmi4Ducz5xg640cziy03gTOEvWpbYj6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RHbUMtmp;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07EA606A32F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07EA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RHbUMtmp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 49227C0A2BB;
	Mon, 14 Dec 2026 17:26:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id ECB2760223;
	Mon, 14 Dec 2026 17:25:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C212A103C1B35;
	Mon, 14 Dec 2026 18:25:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797269148; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Zzh+0a2hCHP2BoA/nZfx8J0/ewsFLek5P+vZr71EVC8=;
	b=RHbUMtmp8VfgcNwDE/eqPqSKS3WPCxi6vtY+5Fz76ca2Qbe0gvNySVg19H0binFjHeTcsJ
	tfjlmqu5ejuovx6OGyTydXbRFSF9ZX+cIm2rEqGcyMuE2AiRuwdagoXy50EApHsqOeYncL
	YFwuMv5iYMw5PmHcas6pl7KOCC/78LNXmMDgssg8IuIXEfJ8T5NXpvu1VWHCN9jP0exgBM
	MLzcY15lgiwhFl6y/B9UC0xOn8WLXa8KXTQixZ+5k4nnwIeF3lr1Lp4/soW+soUCDNGoQg
	vhAqg5HU/bzP6tp1t3YSa1UHeifi43+XUEaamL/TeCndb6UKrTlVZdjWHshwvw==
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
Subject: Re: [PATCH v4 3/3] drm/panel: ilitek-ili9881c: Add Saef SFTO340XC
 LCD panel
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, luca.ceresoli@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261208-feature_sfto340xc-v4-3-f1d2d843788f@bootlin.com>
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
 <20261208-feature_sfto340xc-v4-3-f1d2d843788f@bootlin.com>
Date: Mon, 14 Dec 2026 18:25:38 +0100
Message-Id: <179726913803.265576.10384971560866059376.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 08 Dec 2026 16:22:42 +0100, Kory Maincent <kory.maincent@bootlin.com> wrote:
> Add support for the Saef Technology Limited SFTO340XC LCD panel.
> 
> The initialization sequence of this panel requires a delay after
> programming, so add a per-panel delay field and apply it in the
> prepare path.
> 
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

