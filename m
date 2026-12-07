Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674620;
	b=z/lweXKCKfLe2jXrnctyh5zQrq0h7p/tcXsK4FXsy7OH1yST2s6kFQccVb6AU/4B096V
	 NtMkNU5Z2wIIEM1hkS244vDYRofr2SyHp2OPKAGgwbdQQOjnRxi0b4COHrVEEhSzMPYa/
	 d7/NuviFObeiFGi71SwXpFOLziPikqA+EXxXbUOc0to85YVcVnPBzp1cr+4doriSBCmYi
	 CVKwJz7vOB7J/9Am2CrMab9TZL5E468IjM1f8cWpXyS/tXnjOlvLqTR/4PD0A1BQJLHX7
	 bWXhy9xPQGsnCHKKIKia9RVrbnpzvpDHLsVFpTBY2xCrIWGQ/0qRekDwGjodt5qHiiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
	b=Tvn/rwRu7V2iHstqPNcJ7DaA3Kry/3mHw0HzPFEQnIEucqB3ExMBoS5S/h4u2R34/kQV
	 kwluB9Bw7RsTWPejLGbN9PA9cHlJOXGdyeIgoOlEBxemqtSmmq2/Sl39NzYsUqU9yTCvU
	 yUbuBkEspPauRkfxNTFnrPNrLHSRniPtn87MZftKNrgKBcPPdpXJEt7wIauNOKxKgpnpA
	 Sh1O7TAgryRACm1Sn4hFDM+dl6OFNo8YZqYK68gbtabUrOuunCI3MgtpcvnyfUkSLllTm
	 d4p4TtPPeDjX9qrTJtCfIytP4Tck8ED0pVB12BAy3th8AlYOsIEdzVtmTfuxygLyOjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EL7T8e3Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A19606A31C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A19606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EL7T8e3Y
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so540329a12.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:16:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674619; cv=none;
        d=google.com; s=arc-20260327;
        b=R15905ivLUcY1V+BSQHvLf0UDLJzSSggU7Uh35ii34MorqSoAthoRQHMBrH7lV0M0w
         3MQfP+jV/m0AqLwXr8NT2iKUT2g27hsfYARcTGcTgVc4G5uVct4mJ+Zxyc9jKUp53Ldb
         k73gm797yotCnQpLkxfPGN0hnx/YmSMVWIqV2BUrODX7W4Ufh9vPmkjZz3HWUPMYnhgw
         mfH0Ihd65G8fVGd6vPUKASMRJ7GK+SaQBqoyI2Cd3HJWgXGwu1rlfPIsJ+pJNHffS5WR
         aEHFohDiMMg2FbnJWE1JTzc95r6AgH1HO/lMnbHPNdinNB9NfezjPr5nvEYKsZ8mueIA
         5dTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
        fh=eQSqTrbvfm8YfPpBgJnokfiNoLz9XWzmJufH6QJRBM0=;
        b=NLDTopePkzkMai27FQV94g/nhD1Cll2UP4zpwgUbpz1st6NXPweybsFhoVXwoA5efD
         aoTdjg5T9gRk/rKa+IC8LtGzdz4SNRmbKCSboGqYY5hh/N3JCu4M3B1gkmsxxlLIwYyR
         IeAuQ38yrM7004e2cHZLNFO6h/HkZrsIjt9oN5pk7AjfBVt95DCbEXh5viBMK29uBld8
         TC42VezvgygRRTc3iwaGLqL7BfrOgU4cJ7UeVXjTihTJx6Wp96KkhaKDhWpvB8PUOBvu
         BqE5wMlLxm3Q/tNgFpsfJHfkvR3kT1/SYE7cuBHRsPMcxhNN3vxvac22wpETZ0Jb7aWG
         tW1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796674619; x=1797279419; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
        b=EL7T8e3YuwrAvU/WQ0S2VfMnf2pe3YTSwMwwFdaUmQYFpXG5mQFqN7H3gOuEAo05hy
         mQzXyA0VNqO6tXlDRzZKWWYc2BXtiC7krwYTnEp9ZcRfA2NXQvTp3M6bNv9igYkCFqRH
         kvaGzFE+4KQkGpTJ5FavTZoud4U76qoGJGkRThF72WsTcxViAZU6rE1tIelK6LAeTj2t
         70NzJC4vjVIpvyFyFLYu4HyHzWGwBsUxXKoF2XcrDkgqQa5F2vyavoPUVG/8z/dOjk5V
         T7uy/WPymXOYApIhIWa3Ei5oidBSG2oIGSV0HcRHo/Wl8IWGPnosqh+SyrpHsMCZzvv+
         eyUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674619; x=1797279419;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
        b=KVt2ynM81AHbZ/7ZGnxGSSe3QUCjSsQT3KgdTBWOpAcqVMeHXRdwAdk0o6xmXe5Wr4
         7ST5Jz6OQvtIHhpXrx0JboYHNZmUuf8rQfv2ad/1HaIVVp2vg6v2jiUP+vh3LqDTn5Qu
         vGRDYCxE+kNnRN+M7VDHk71CUwlus8i2hJlZ8gYHcc3lLSuzxw+UGu15YmTOpLacZnj0
         9oLOIGvlkBz6ONueO6PwnCpaeFJ3hIwIXjPnCGKJlbWxdAs88O/qrXJ4fXuzj/is7//E
         uHJobMEtnpEmQQu6ExGzAp3RR8ZcvpD7P1agxzOxwucfEux7WHzEtTF9dTlIrR3KXxQR
         atIg==
X-Forwarded-Encrypted: i=1; AL+hErGxLJB/iezTt93deH/c4caLFei56dSAHhiv8BHHs6jcIUm7ugXot+R26bcp02B02jAoc0aFO6PY4qma@vger.kernel.org
X-Gm-Message-State: APuU4Z82pPUF+fzhd3sgMeM7gWbKG1DefhgO1ulxu4gUERIx1tU8suE0
	O0CdS7a8mcJ7tb2iZWU1TGrtMq4Qd28AfjWUUW7+rirqSKTdxpaVk255/S5dglkxb/C4kVTkkbb
	rMoVyEhIRxnikrzT/HUPHBE3RD3GHGw4=
X-Gm-Gg: AZFdTZeybvHJBslhZ6iE35QACsjC9EDveJFWzbmtPul7TQ3xq5bkv9jIfKy/XgVUYEY
	vmp4YghirCO5frPRVQEgaC5FIYlk0oTc8P2BAB76ABqxaLOnk1quGyXJL6n2zlAWRDmJ5T61hga
	iohatlIHKw7Qj6yF/vSllkF4OmUJ/7DBIf1YZ+7CInDfKj1AiOJXqOA+DdCFem/4IivuZJdbqbg
	+UlQ5OZtOaHx1dtZs0TNye0XLhbZRXEFHn6Q7xCuU7TLPU1y6VWcuOkqtkUgfhxxEG9+f9cd8Mk
	1ddgpnRofPeaghrWP5LoAaWdT3CqWzjhqhL80vA7f3Vhlhf9d/DBMC4UuudbmS+nSJhJGzmnY4y
	1kBz939sgOkogQaeMkf0arliWONgc/HKxuyVSSUA0/mdoRltKYF5tfYMQpKAnhRBM3528dMg8t3
	eX0Q6wlb9WpAX9vS9A41vGudhMtxdcHFnAfS9jBQPK+W0/W4RIXfc/NMe0ExAavDea2WkIsNLyD
	xfQVor2ogj6VN3dObEn/nF4b/bzm2tcG2CyVJE=
X-Received: by 2002:a05:6a20:6a0c:b0:3eb:5240:b62 with SMTP id
 adf61e73a8af0-41562f108b6mr11349255637.78.1796674619036; Mon, 07 Dec 2026
 12:16:59 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com> <20261204111712.14198-1-imselfish@stek29.rocks>
In-Reply-To: <20261204111712.14198-1-imselfish@stek29.rocks>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Mon, 7 Dec 2026 21:16:47 +0100
X-Gm-Features: Aa3M54o14ZBhqD4wCgIPmtB-cmueEWfLPeofZBYm3xJzJN8M35w6vulvAj1e5J4
Message-ID: <CAPSPb=ss=ztGPg+cROFA=7k9a-tDoE5PLUxgHH9dj7oYgyToRw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] drm/bridge: dw-hdmi-qp: Fix HDMI output on H96 MAX
 V58 board
To: Viktor Oreshkin <imselfish@stek29.rocks>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexey Charkov <alchark@gmail.com>, Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Viktor,

On Fri, 4 Dec 2026 at 12:17, Viktor Oreshkin <imselfish@stek29.rocks> wrote:
>
> Hi Joachim,
>
> On Tue, Dec 1, 2026 at 16:34 UTC, Joachim Eastwood wrote:
> > This patch series is an attempt to fix the broken HDMI out on the H96
> > MAX V58 board. On this board the on-chip DDC controller doesn't manage
> > to read the EDID from the connected monitor. The root cause of this is
> > not known. I attempted enable pull-ups and lower the DDC speed but it
> > makes no difference. So the solution is to use a i2c-gpio driver on the
> > same DDC pins.
>
> I ran into the same EDID timeout while adding this board to Armbian,
> but on my unit just enabling the internal pull-ups on the DDC pins was
> enough to get the on-chip DDC controller working, and Armbian now
> carries this DT change for the H96 Max V58 [1]:
>
>         &hdmi0 {
>                 pinctrl-0 = <&hdmim0_tx0_cec &hdmim0_tx0_hpd
>                              &hdmim0_tx0_scl_pu &hdmim0_tx0_sda_pu
>                              &hdmi0_tx_on_h>;
>         };
>
>         &pinctrl {
>                 hdmi {
>                         hdmim0_tx0_scl_pu: hdmim0-tx0-scl-pu {
>                                 rockchip,pins = <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
>                         };
>
>                         hdmim0_tx0_sda_pu: hdmim0-tx0-sda-pu {
>                                 rockchip,pins = <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
>                         };
>                 };
>         };
>
> Tested on Armbian's v7.3.7 kernel, with no driver changes for this.
> With the pull-ups, EDID reads were reliable and 4K60, 1440p144, hotplug
> and audio worked just fine, while with the default no-bias config on
> the same setup every EDID read failed with -EAGAIN.
>
> To be fair, I've only tested this on one board with one monitor, and
> without a schematic I can't tell what else is on the DDC lines, so it
> may depend on the setup.

The pinctrl settings above actually works for me as well. That was
surprising. Thanks a lot for sharing this :)

> Do you remember what your pull-up attempt was exactly? It would be
> interesting to know whether the snippet above works with your setup.

I am pretty sure I tested with pull-ups, but I guess something must have
been different. But this best outcome I guess. I will respin the series,
dropping the drm changes since this board apparently can use the i2c
controller in dw-hdmi-qp.

I have tried it on two different TVs now. An old Samsung and a recent LG.
Both work with no issue.

> > Patch 3/4: Fix HDMI by using i2c-gpio for DDC and enable HDMI sound.
>
> FWIW, my earlier workaround also used i2c-gpio on these pins, but with
> the pull-ups enabled; I never tried it with pcfg_pull_none as in
> patch 3.
>
> One advantage of i2c-gpio: the internal controller can't do DDC/CI.
> dw-hdmi-qp returns -EOPNOTSUPP for address 0x37, so with only the
> pull-ups, tools like ddcutil can't control the monitor. Over i2c-gpio
> on the same pins it works: I could read and set brightness and volume.
>
> So for me the pull-ups were enough for EDID, but i2c-gpio also gives
> DDC/CI. I'm not sure which is preferred here.

My main concern is to get EDID working as the H96 as a TV box is kinda
useless without it.

Have you tested CEC, btw?
I kinda suspect it is broken. But maybe just adding a pull-up will fix it(?).

> Patch 4 is the same as what Armbian enables for audio.
>
> [1] https://github.com/armbian/build/pull/11671

I see that you have some other fixes for the H96 as well. I would
be nice to mainline these as well.


best regards,
Joachim Eastwood
