Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798052050;
	b=2fpebrK2Pg5v1r9N5h0vr2Hnu8fAK3JB+eUUwMgzclFoTgCG+WzDcVv8fuWYx+TpV43M
	 XXckzOTURjZKWOZVCaTeFtTHDpchF9SOn6WvNZdaYgswKvpnZD5VzPCMlxMidpj62WIqV
	 mmL2Wtfcd3T1oRIVlLkLW3joAEBo70W0OCqFoaSmqXYxLBvJ/OK5IdluFDym02ugdwmrU
	 fyccoP3Ff8utpZJN448dqwAi8t6N1hDKVqZWghgKf7zH8n3UGGJt7w39Au9cB00UpRNbW
	 R59dUifVmxeGofXFWjachMvBqKtNFTSBD6TeP3z3ok6PsrjUSdofB5TS3TCz1LrNidA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
	b=lwjPVR/zTwdvt8SDLxvfze5jQakjY/4V9vQNY/zmEgKI/Taynaj9wpKgUSWTCpsSFvQq
	 SWnXNd4mQM9aEeC5GKAez9rMyQ2h5WVniaqEkneoCNI/lcW/aKMCQdgHitdKV3A6gtnu6
	 r+J1hRsNh0KfWPZXecmNmISJnRfzVru5Uv5CAYC3YFsfKKoS5xA7ndJ54YEufFp9KkaqA
	 74Ne6aKP86IdDg+1dGVaTCKao6+iZScOBv1vWKr3rdbEhl6iSgU5TtwDiRmgX48PP0BUc
	 UNk19W0ZucOL3vh5WP8EOPukIeElzP7RX5omrgNHbL34pgCFUxOKjJKOpFFmZdrVUdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hX3y1EZL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F0E606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 18:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hX3y1EZL
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d1aec63541so927615b3a.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 10:54:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798052049; cv=none;
        d=google.com; s=arc-20260327;
        b=K42SEMzLxRBj3HNARCmFtw+0aSEFOzBMXjYKsGjQvnlgh/hG2zbTwHC5OuHtE1YyMo
         HKf8WPvX30doAvtvbmwtTSxFF431niOM0BxBdJVNkYqmvD100Zkh6Eg6iNihIln5ri4a
         Rxsd/iPBoOgVihgxQ7Wts+FyIBAM8J5QucNPbpt327rIdgx9QTUonYTzLryk7Ta+Q0P8
         r6mjdwZtvru04CAvub9pBSDispOEr4LpWZHaOzVeo5GoZpWtMt6NCAYttkCd5kp2/38H
         O1QYS6hjCmAIZaURY7+4futHl7gXPQit9N0z7BcQPJPQ6+38H94f+kPsLYBklkOz4wxw
         FybQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
        fh=jVWGI2tyu51xuqW4aa1nOwyvbNLtrwFfYVlUMcP3sqY=;
        b=n99IrKEGDJP8FFQGpMyk4PZXL8V0W4ABVF+qFUT1VqnoS3DZHZM4c8njU35mCSbYjZ
         +OVAhEgFmUeBXLY5dzwQE/xGR7NUo2Hd3379B9qTZYgPH/w4flMCkHDYOZpqpvu+yH7E
         EO9JDYUucg5XnVF/khN6TJB5KnPspDrfrWE+n50vopPN6kHTpXlVantjpvovPqUQlFNH
         s+CuYx5UTIgHxTWuutWExD3XV0YImlTP3X594pShG5sAt1x6bplba69TILN5nc6o/px8
         rWiII9QKnJ+HD/Ls0bGKJOgDnsSs2erRetUmk2i1OZQcDZQDkwQSxxmMHNgSFeMapAyT
         Qh3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798052049; x=1798656849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
        b=hX3y1EZL1a4ggZrmU9LeX6J+S0ixaudypoiqH0qQ0JGAvuvMLQbH+fK9ftTc3VmYsf
         ueC3ERLPp9cu4NBl4F2dCXwwChKWuR+Dr9sabvts8ecZ8tVCIP+VmB0EQjSlv36L29QG
         zU+FGq28k+UcvYLPlMRLsFXxuBTtMrbcsmmbZQeAqGNbAKaBmv5QFewnGEi6z18f4rXi
         YE/c9bDRXSqtfTDhNaOiZArC3s90CT3OEhI9AmdzIELuTUa2EWkLqTwwtKgX7Yz4NhyC
         8fUhB5nGVdrK1keo8Poty+QXtorRVHaRaD5p0rQ/WsHqVgdRpWx9K+tcMZ1uOt+ylYoB
         bnlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052049; x=1798656849;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
        b=GWtOyqmShVLRRgsm/PlIVsi2rorarNMjlgIl9OpVJWoi6pL8WRPbTgwjP6633MqpRF
         zA9FDaufHLp0FtdTigMDtsW9urmmu3Mu0xOytH10dMVV1Pp/w38RwJlsFCPdgudA1PTn
         vsxtih8BQJoJaKO9oIrTAtXyJkujjUJfEo9Q9wRlWDKqSOkrnvDWevwo5avy5tp7PFbc
         OhAyxxjkhgL3L9vpgaB35WEGAZPA8N8hv7uQbNXp0GAGUo6wXs5baZ39apBAhinbQqQX
         tsXKyZGQlXpwLrVw6IIUeLMfcPfdUZiFMrTyRcWqJ2b7wOPXTEEK2W7nsR6IR/XwmdIv
         au6A==
X-Forwarded-Encrypted: i=1; AL+hErHLj0eXXAno7dAyhjXyjyPtXS4P9ULGh01sAReNsW5mMEW3aJkUZzZwk4vAGq7EEqJsyJZx42Dlai2b@vger.kernel.org
X-Gm-Message-State: AB4q+uG2DYOh6xTm5FTNy0DjPdX5mZmUR/nlLGVlNbkHPQBpWoKSUH9g
	6Iau7/jOei7l+bCxkthw5+6/POYNMLi5hfqWj7UV//WYnoge+dagCF2Nso9Douf9+JhHBSqgTLA
	55u7UuvUSb5OA5/UXbiW011DNDwcwZXU=
X-Gm-Gg: AZFdTZe7UjwxtVGN8a5IBh31vqpaCnQ6A3B9R4vCsiLhEg4oUDwbeUqGj7ioyPc5TpK
	TrONDMlVfAtF3zdH0zFYQFOdORO9jOV7+bLtNhye522Q1Rxo/3du1BgJFbLl21hmsHi4SSwhjxh
	Isu84f6VPwq60KTreI8j3TnHPn08xI4PDFvZVOotlx7cWB822WYUcI+gV/XgR/LAj1Vgwewiqkh
	GlFavaVWcH7C7reH55xJghlbHCoznAOYaVGtAcbgGpVHQLiHNu6eaTZ2T0leaaMr0GO70I99ByT
	8BbY9CJ/88+fd+Xuzur8x7aBTGqWxLEIEF8RYRHsOQMCeMluf3dpypdLQYTyJm0ywoRGHAQ2c+y
	XVi4RmkxiS8Y/40oHm7gr5fVw6vFb+NkMHK/MVzMA5LstNIQZEMmBsEunfzUlHc9JWTmHtRdjR6
	NJFfYEcRw82bM1cVHYClx7mCd8pm+eno8OSlE77Yy25RyzKjSDSW+NFUjUPmTnh3GX/Li2QgwLf
	CjxcQpLMCO/GvXeoeKU2Momya4U0xNiiZMP6Q==
X-Received: by 2002:aa7:8885:0:b0:8f2:453b:5b72 with SMTP id
 d2e1a72fcca58-8f274e05239mr5344379b3a.42.1798052048960; Wed, 23 Dec 2026
 10:54:08 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261201-dw-hdmi-qp-bridge_attach-v2-2-a00c3e230898@gmail.com> <2ipmidVaTPeMzhICxvxcVA@collabora.com>
In-Reply-To: <2ipmidVaTPeMzhICxvxcVA@collabora.com>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 23 Dec 2026 19:53:57 +0100
X-Gm-Features: Aa3M54q_XuJwDN9LGGD8iWOTrSMt2qvzaxxypLBkb8icvqZRvIDzRQbGm0ek1R4
Message-ID: <CAPSPb=sj1Eyhr-eXvbiHNaGLvqfN4SsYHas6isQ_uM9TL9nELA@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] drm/bridge: synopsys: dw-hdmi-qp: Attach the next
 bridge in the chain
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexey Charkov <alchark@gmail.com>, Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Nicolas,

On Wed, 23 Dec 2026 at 18:26, Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Tuesday, 1 December 2026 17:34:42 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> >
> > Implement the drm_bridge_funcs attach function so dw-hdmi-qp will attach
> > to the next bridge in the chain. This will allow the properties on the
> > next bridge be used. In the case of hdmi-connector this will make
> > properties like ddc-i2c-bus and hpd-gpios can override the on-chip
> > functions in dw-hdmi-qp.
> >
> > Select DRM_DISPLAY_CONNECTOR to ensure the functionality is present.
> >
> > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > ---
> >  drivers/gpu/drm/bridge/synopsys/Kconfig      |  1 +
> >  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 30 ++++++++++++++++++++++++++++
> >  2 files changed, 31 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/bridge/synopsys/Kconfig b/drivers/gpu/drm/bridge/synopsys/Kconfig
> > index a46df7583bcf9..16360325c50fb 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/Kconfig
> > +++ b/drivers/gpu/drm/bridge/synopsys/Kconfig
> > @@ -55,6 +55,7 @@ config DRM_DW_HDMI_CEC
> >
> >  config DRM_DW_HDMI_QP
> >       tristate
> > +     select DRM_DISPLAY_CONNECTOR
> >       select DRM_DISPLAY_HDMI_HELPER
> >       select DRM_DISPLAY_HDMI_STATE_HELPER
> >       select DRM_DISPLAY_HELPER
> > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > index eed249aca1e23..200229e5d9afc 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > @@ -16,6 +16,7 @@
> >  #include <linux/module.h>
> >  #include <linux/mutex.h>
> >  #include <linux/of.h>
> > +#include <linux/of_graph.h>
> >
> >  #include <drm/bridge/dw_hdmi_qp.h>
> >  #include <drm/display/drm_hdmi_helper.h>
> > @@ -39,6 +40,9 @@
> >  #define DDC_CI_ADDR          0x37
> >  #define DDC_SEGMENT_ADDR     0x30
> >
> > +/* OF graph port carrying the output towards the HDMI connector */
> > +#define DW_HDMI_QP_OUTPUT_PORT       1
> > +
> >  struct dw_hdmi_qp_i2c {
> >       struct i2c_adapter      adap;
> >
> > @@ -1024,7 +1028,33 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
> >               hdmi->phy.ops->disable_hpd(hdmi, hdmi->phy.data);
> >  }
> >
> > +static int dw_hdmi_qp_bridge_attach(struct drm_bridge *bridge,
> > +                                 struct drm_encoder *encoder,
> > +                                 enum drm_bridge_attach_flags flags)
> > +{
> > +     struct dw_hdmi_qp *hdmi = bridge->driver_private;
> > +     struct device_node *remote __free(device_node) =
> > +             of_graph_get_remote_node(hdmi->dev->of_node,
> > +                                      DW_HDMI_QP_OUTPUT_PORT, -1);
> > +
> > +     /*
> > +      * The HDMI connector node is optional. When present, chain its bridge
>
> Is it? rockchip,rk3588-dw-hdmi-qp.yaml, ports property. required.

No, you are right.

> Besides, wouldn't you want to act on the DRM_BRIDGE_ATTACH_NO_CONNECTOR flag?
>
> What's the actual thing you're trying to solve here? It seems to involve hpd
> and ddc properties on the connector rather than the dw_hdmi_qp bridge, but I'd
> like to know why they're there.

The goal was to override the internal DDC and swap it out with a gpio
i2c because
the internal ddc didn't work properly, and this patch was the only way I managed
to do this. Without this patch the ddc property on the hdmi connector
was ignored.

Note; by fiddling the pinctrl for ddc scl it was possible to make the
internal ddc on
H96 [1]. So if you don't see the value in this patch please don't
spend any time on it.

But I think I would be nice to override the internal ddc by specifiy
another i2c in the
hdmi connector properties. But this approach might be wrong. I am not
very familiar
with the drm subsystem.

[1]: https://lists.infradead.org/pipermail/linux-rockchip/2026-December/082517.html

best regards,
Joachim Eastwood



> > +      * so that properties such as ddc-i2c-bus, hpd-gpios and supplies are
> > +      * honoured by the DRM bridge connector.
> > +      */
> > +     if (!remote)
> > +             return 0;
> > +
> > +     struct drm_bridge *next_bridge __free(drm_bridge_put) =
> > +             of_drm_find_and_get_bridge(remote);
> > +     if (!next_bridge)
> > +             return -EPROBE_DEFER;
> > +
> > +     return drm_bridge_attach(encoder, next_bridge, bridge, flags);
> > +}
> > +
> >  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
> > +     .attach = dw_hdmi_qp_bridge_attach,
> >       .atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
> >       .atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
> >       .atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> >
> >
>
>
>
>
