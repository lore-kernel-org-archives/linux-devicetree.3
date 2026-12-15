Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331159;
	b=tpUvpuj8siXf807NQpKolGpvL5kSYPMBFUps9GVZT+WGTy5nFFTHe+cQJMgADLATB+cm
	 SB3kKZ/6tq2O3zTFv6iewB0/oDxxNJ911VikFYPOuvaFvSz/1xbmO76fC2tZYobyadEWp
	 AtWVa/E/zojVsgDHyKyx3SIAddXTYakgH+70y+zTpLeR3whVRnu7ZXtvcowP6ulsdpIR0
	 aGcgqMUrOHGPRt3OiisxR3QaKQCGBiZI33jZGky7aI1cvFnslEOZXa3ete8fBRrt1tu53
	 zV+FxA8RwU5ZhYnUpkRzD7A0I3EdvcxyyL5454qmwmBxWW7IPE6bO7B7LXT6Mh0dUAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=;
	b=ox0ffkMCJ+hjCtDUM0iQzDbWsU3uDp8BadUQKPH4hCuLEXZie3Fg6qsim7wJaRpmKV+7
	 tRUdzOm4tmgEIcfR9ytIGdm8z6Ksgv2JtMpjtRTZdEenIuK8BQbVUKJduEGwPVMp5A0gN
	 acTfHgzhMc+fEXibq7mV3rnYPruF2HoeWW2k8czry0Ze7zK133semMZTke04yOg9ZDBLA
	 7LDzdDLxbumjjTcBBB/TWdTMYXsl5p6Fb+LmRz23fHI1CI/r/K+uXpV6xziP0j3zIi2s1
	 +11YE21YdgZU/tavwz2uRDQfPdpPwKvPzcAm9RH98J8qr55O6dJ9ZVCcZXZw9sgkQ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LgPOV/D7";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F32B606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F32B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgPOV/D7
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so5001085e9.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331157; x=1797935957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=;
        b=LgPOV/D71QM2ryjOGkP4zKIPvqFWro0zRbJGHUDNrNe1LZn/czT1ePsTg6tVao3T1b
         5xc+Jxh5Qx2oOLxx2kelABP/dr+t5fNNHFAZXb2NVRY6Traj9w0OCYzG+flkTk7f7TUh
         U5+m61fwLiT5xGkIsiY2ixAPUMF6+CBRem4btLjjl0Tzdk5hncJTm56vR1bE2+q5cKBo
         soEpBB0Qet/A5Tr7qx57dWY1Z3xFp5oC4RNUcn0zCoM+7kmVdGtq0ORB/bqH5+VhwcSn
         v3lw0FTwPsqJnaqSdwziJh/8CkgBk0bOC/ckndx38/BuCr0Vm1Qju119a+/KQXRgL10J
         GGQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331157; x=1797935957;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=;
        b=UjuxPEovq6LfldyqnRheScUIaqYL/NiLaJUl8dPRpMYHkkQ/slXAjnnF5Xt15z3jrG
         tZxvXPzUOowZodGinWpV16ZE5ESPyKBgL3Op9BucfaOGmGUx//AtYPiPAkBDU0BvfTvM
         2q5qY+7KGAYLx9C9BBk28xYRIbDswoQTi8V5rdMg10mAZz25oMoB686HdQeXZy3ygrTo
         8vHl1R68j3Ymeop5ZQViI4gC6oRV8lkDlzSdx0r0L9cUqBXhIbDdQIHrOJD8XwDfNqkH
         h9NvGNvpryMV7CEU3iUExzGhgGR3k0HtmtE0X+NNG13YTFQOwuOQSQFtqkmG0E/9F6NA
         Y0VA==
X-Forwarded-Encrypted: i=1; AL+hErF43JPDY5hWmlKYAzy7AujwMBL18KKZjnR9XK9egrqULyEMeQKsMc8JNLpRATGYLpTNB+qihd8KdIUJ@vger.kernel.org
X-Gm-Message-State: APuU4Z88eIlhfVzmRdeAR6D+6Dsgm/ZRNzCh3n2bmwQc2vE71tYY9Lrm
	JoU4u/guhYhRGfnJPVdXyHM4c9NJpvYo2s6LQNG1B8OEfeWzrGndkKE=
X-Gm-Gg: AZFdTZfx7MxwF5LmXsf9JEDcgPiJ9fF8HuI5UagLDTii/cmV7NfGIN9OCizitQu9Sma
	Bbjg5gbJLzeUPHoALr27WcmmhhUD8c2qiz5IZs7xSd86xhoFjwqbgEBwze8uGkXM/Vz4J2SuZ2Z
	7vru+MHgSkzoDyxPuxonZk9e0t+nGhM6rwNARRWb3Kfk/mJVVZDr7TOw7Fs49ES87E2vk7MF6hP
	GW6WzDznRlhBkZvIu2kn/kxJPLArAOqMxaI/CgR7LsA90IzHOU4B5ERmkKuwSuEZ+nnAKeoexmR
	5Ka7sBXfzSv5SP9dSSAOvztem7l+QHN4NDD73FwcZkqNyIXRXhGEpNsj6Vs4S/uQ813svkxKj0w
	YexqZjtdWmHSlAxh0d3vXsWOQwgOdtmaswEPWQYDcsAZPvWu4QGUCR5OduuKOLkEil0s0todZhE
	FDSkCzTFEahohf58agY8toXzK8Se+acFMxQ3VQfx1ZhoaK1dcFkcSyNoRqG4jOdjyfxUJm4XERA
	1+iOyN/i082ZtbrAJ5/+bg5EXkaA/j/XD0jyFNrPES65T1EjjI+fixaovjKN11gBdSRWm6EIcoX
	68+s7PvOIM6beslks0vXzymN5Z4bbiopxXxAV1tED5sMQWKMuZIo0lISxGXLS/UPJr8yVb3Vff4
	fOg82XYMXwVbgrrN0a+lKrzcdsvy1bqJY+sDo1frU
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc368d8cd1mr166083515e9.35.1797331156916;
        Tue, 15 Dec 2026 02:39:16 -0800 (PST)
Received: from gm-5411 (host-94-89-17-99.business.telecomitalia.it. [94.89.17.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm72021595e9.7.2026.12.15.02.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:39:16 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Laurent.pinchart@ideasonboard.com,
	airlied@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	heiko@sntech.de,
	jernej.skrabec@gmail.com,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	lumag@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	robh@kernel.org,
	simona@ffwll.ch,
	tzimmermann@suse.de,
	u.kleine-koenig@baylibre.com
Subject: Re: [PATCH v2 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Tue, 15 Dec 2026 11:39:13 +0100
Message-ID: <20261215103913.10914-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <a6e2b934-02bd-4591-9dfb-5c1387b73fbd@rock-chips.com>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com> <20261214183334.133780-3-gianfranco.mariotti94@gmail.com> <a6e2b934-02bd-4591-9dfb-5c1387b73fbd@rock-chips.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Chaoyi,

On Tue, Dec 15, 2026 at 02:30:12PM +0800, Chaoyi Chen wrote:
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 0);
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 1);
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 0);
> > +	usleep_range(10000, 11000);
> > +
>
> Wrap this code with if (r628->reset_gpio) {}

Makes sense, that also avoids the 40 ms delay when reset-gpios is not
present.

> > +static void rk628_cru_init(struct rk628 *rk628)
> > +{
> > +	unsigned int val = 0;
> > +	bool mcu_mode;
> > +
> > +	regmap_read(rk628->regmap, GRF_SYSTEM_STATUS0, &val);
> > +	mcu_mode = !(val & I2C_ONLY_FLAG);
>
> The mcu_mode is very likely 0? In this case, no additional read is needed.

True, when driven from Linux over I2C it is always in I2C-only mode, so
I'll drop the GRF_SYSTEM_STATUS0 read and just check rk628->version.

> > +	if (rk628->version != RK628D_VERSION)
> > +		return 0;
> > +
> > +	if (adj->clock <= 0)
> > +		return -EINVAL;
> > +
>
> Do we really need this check? It seems no one does that.

Agreed, mode_valid() already checks the clock range so I'll drop it.

> > +static void rk628_bridge_atomic_disable(struct drm_bridge *bridge,
> > +					struct drm_atomic_commit *state)
> > +{
> > +	struct rk628 *rk628 = bridge_to_rk628(bridge);
> > +
> > +	if (!rk628->powered)
> > +		return;
> > +
> > +	rk628_lvds_disable(rk628);
> > +	regmap_write(rk628->regmap, GRF_SCALER_CON0, SCL_EN(0));
>
> I think it's rk628_post_process_disable()? Add a simple helper inline
> function for it?
>
> > +	regmap_update_bits(rk628->regmap, HDMI_RX_DMI_DISABLE_IF,
> > +			   VID_ENABLE_MASK, VID_ENABLE(0));
>
> And rk628_hdmirx_disable()?

Will add both helpers in v3.

Thanks,
Gianfranco
