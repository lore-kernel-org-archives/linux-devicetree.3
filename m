Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798052017;
	b=AIrJFbyh9XLRcIKYZQYCR7BTElnFqkuFQ3uOkGBvMxo6PX5o3+AoMQ95ODXA/uATtXxS
	 9jCcOsmuiLvUW+TEOvDvrNejxhrtp+dnl9FzbnmAVTU5QLdjqAauAFyBuyu0S/9AMnWiO
	 bKiFqmniB3GGGJrthC9JDrBTNaR68SsiNHKPX4+XNnQIyixbJ+iA0KxI/YLvUSeea248v
	 nJcnUCmXysICPI3aI5URWyYyJ90UFUpVM5bKynr8S/kFvDSzodAjGzX+Fb6cH0922uUA9
	 rXeFr+o3Ig0WdX32dKmxMGY9xzePerGpO2JewVjYvmLQRK21F1y6g+Sr4+oQNyM8RUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
	b=mnGYpQjJOiFEQbDIF7HmH1925DR8s8R+NHll05zLMZFVIN42rHEwjlGFYbNcFpH8tnib
	 CGydxbN3P5grvcjYBgBFavlCfBcEC1FmYEX316vTUJKUM8oy+6xJIE/I4CV8mO8z8smJq
	 poJLYJIYpW8BLlUxTyCEXbeVJk8+hNUf9auG6ykCQVskSjvbWh0CiKZdwe2a1aoDp+3QM
	 n/nlr3qWCGWTaZV5CJzE6cPZt4oE6C6T+ZUTq0p1LP3PZIEIP+tgy9YD0CtacSJs068vp
	 qt1mBlz5HrmBiLIeyZ6fHUWwwsg1qh5v0o8zXhAsh08JlGoTtPPaJV/Ekq++ipPavfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cR4Djr9g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E233606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 18:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E233606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cR4Djr9g
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b271e573adso1031475b3a.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 10:53:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798052017; cv=none;
        d=google.com; s=arc-20260327;
        b=D8vASa78bQQbkV5ug2yxDQzcI8GxKhW4jF1VMtTVQvO7Yv4thU1eDakhhPy6rN8eJ5
         Xj2Q/SKgvVUaUj2alIJL4VXFZOm0++/vkQisfK1h5ulpXCLrfvgaMiPuyGpltqO2kkUT
         WNF7mGqAEZxWIuyOoWStP2XAqgGuJrymlEnQimYV4tO0YRgrQZdMzsn8qzmcQ2RgRj23
         78T5ZsrUh7JA/xhFlbL2gI2FhoH04/nQTmwlbkYmUfMAnLpyjMZUC7sfXBekUT7gJg32
         0gfp4lvL95b4ealM09xef2CLi0yC2X5bKSS4oTlGLBSKDe/LplfQH3a1QAv0Esfif+zs
         hz8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
        fh=wFdRZRvnOdUpKgTEwoTmET0H1na85+d0Xnaz4oIr9lU=;
        b=hunnTCi3nFvvmVRQJAmWdY9flddeGtOFbDht74SEZsjXnhX53W72A4iFcaikeno2dl
         W49m6QKC1QXGAi/9OfetkunIX45LZjfnCOTOkUxzZ2pI69MNTxbQ5AHY8DH9ulAepL7o
         KwxOd60sy1Ycz/AtfJyGa4rmHUsz71Csv0YJJltfS63UK/gfbJ/APUaGaB1gD2zYHyhp
         wzp9xISrOEqcfCr0ELsWHTlFrcnqCD/7fCyAC+RhUZn2T9V8ZH2tMf7vvIitKsgLvvj8
         u/IyQyIfwrZUE/1o4msi/neH67L+BiP4dcesN06lZMt6WXUucp9/qRLP09+4Cijyry+m
         I+sA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798052017; x=1798656817; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
        b=cR4Djr9gGYNviLrNyQUD1kcMdrl1DizN9NG+VNT9o0AC9OFRrqMjaKVMkjq0LeDrm5
         BPcBFQyLQ0kEIhaUiEdkpH+pa4YtLlXKOKTfzZZQGHjgNaOYt8fJPe8mWuKPEBt9hnrQ
         I8HTYclncrHdue08rVYRRYhcfvejmb/VkURCWN0T13cKd9To2LREIBs3RWqZolxWSR94
         hFoThHxQocHhCS81p+oSPkdcMZ11UaC1VyhHl13Je6YWJkJBkS7KHUeopFLxTEPNvO8x
         t42T6ppXx/PyYsOFa8xKfs5kAh3gSn5WHnkZ+kwRiTZHcW1emolGXx4X2id0a+8wGIvN
         +ZAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052017; x=1798656817;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
        b=Y/PyF4V1p3ijuloZ5lvjIFBvLZfMFBHvYwx79ABpC+J0f9kYmiQOKKcbnVxSxPjoDG
         kEw0RVr5QcbxZ2i87m3OpDejOdRUSW0TevXLPCOtWiNjImXHbXUsSpbxIiBq9ero80CA
         FvxYYVeWPL62lsaBwv2rxMV9JD8mDBaoMWMXNZ1HxHMDqK5qKR40xWDwR0mC3MEAnfhw
         APCoddA5/lb6OC3rCpSmJhS9Bjs5PZn1o6ZZsWwETtY8HNcUfTIhw5pU/bEPub2xTIVh
         vtSYChbExlFv8bvq8U7zBwHLZ7HfdmID9Fitz7PqYwR1BZTGyLAuwbThCkBBs59jOZZm
         XIxg==
X-Forwarded-Encrypted: i=1; AL+hErHG7mQLKxLYcO8YmuM73sT05rUpu5zeSBHz6Hl7FodRNyNXDTGeCX4Nz03ApvbaV92mHLMIR6OYM6pY@vger.kernel.org
X-Gm-Message-State: AB4q+uHHTHhZpte/GUOMP76NEp1nx7mt4dxy8nsax1BoBdfxBYqoIN2n
	4wh5rhRjBHmL3DjihQbuhRD5mZ6FKmYJDmAlFouxFvGj+ImCATGuPuGvDyL1Vsh6sj0QJpN3k/q
	Qvhy4YZC+nojK0n+jBOFinyopc7raHT8=
X-Gm-Gg: AZFdTZc4NuWN0BJo93ogwXw6Jg+msK/0IW7eAYaMxTvipxG75ZZM30YEqNgnCXVUZf+
	xEkDdz0DHuSGDAVbMJW2KcatyNlE/fEDD9gcax5NbIA0rbeOIaPKqbTWi0DEiuxeBvoULbpjbeI
	cEM5a10tKLy+QDGkcImbsCVfhdV+7MhEaT/D7BxtcIGIu8laTm5dBGSxI/C9DNYxAWi5jhUFjuK
	1Gch2bpJdwMOl/q7/EqMKQ4irAUcS+TTc/mK+2nKzGyCZr6RuIlpSSWMUaEGQ6VWtSA8CWAC3o7
	2iJGazeTLv1zdEjWta6J6ZKOro309S+FISyd6rU9kQnNanaf/V/l2E2pyZmRh+3wiIWvi+IPTBp
	BiROhQBH8WLhh3AQs/ucs86jBk+76tUa+fNfwLgaQP57ZRv9wh+1Vq/hA2zaPTDWq4dpURhnTdQ
	N9aRP9Hi3CExr25wQ5ySQcztFFhUIdbWWZ8jvKTGSo7vnIim4bWwLtVY5JQgAHY8WWn2hj/Bi4B
	EputlVa6YdYcwvKkU3Ab03Sp7B+D5aE/Vw9lA==
X-Received: by 2002:a05:6a00:288c:b0:8f2:50bc:d284 with SMTP id
 d2e1a72fcca58-8f274dadf44mr5540357b3a.52.1798052016580; Wed, 23 Dec 2026
 10:53:36 -0800 (PST)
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
 <20261201-dw-hdmi-qp-bridge_attach-v2-1-a00c3e230898@gmail.com> <t2Q4iuKtTVe_1xb2exldCg@collabora.com>
In-Reply-To: <t2Q4iuKtTVe_1xb2exldCg@collabora.com>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 23 Dec 2026 19:53:24 +0100
X-Gm-Features: Aa3M54qT83zu-G6IY9fKqgQoLIfVQu5J2Sy4ZWQExTn0mU55dQ2jjB7Zrv2wQHs
Message-ID: <CAPSPb=sSLJLyg63U4X4W7Ar2HmF26-xmBeNfY9sCkj+g6DanWg@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] drm/bridge: synopsys: dw-hdmi-qp: Propagate the
 bus format to the bridge input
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

On Wed, 23 Dec 2026 at 18:07, Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Tuesday, 1 December 2026 17:34:41 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> >
> > Propagate the output format to the input, so the negotiated format is
> > available no matter what follows the bridge.
>
> Why? Wouldn't the MEDIA_BUS_FMT_FIXED case already handle this case?

This is error I got without drm_atomic_helper_bridge_propagate_bus_fmt:

[drm:drm_atomic_helper_check_modeset] [CRTC:83:video_port0] needs all
connectors, enable: y, active: y
[drm:drm_atomic_add_affected_connectors] Adding all current connectors
for [CRTC:83:video_port0] to 00000000bb6b4cd1
[drm:drm_atomic_add_affected_planes] Adding all current planes for
[CRTC:83:video_port0] to 00000000bb6b4cd1
[drm:drm_atomic_add_encoder_bridges] Adding all bridges for
[encoder:84:TMDS-84] to 00000000bb6b4cd1
[drm:drm_atomic_get_private_obj_state] Added new private object
0000000065d096b1 state 00000000558f815d to 00000000bb6b4cd1
[drm:drm_atomic_get_private_obj_state] Added new private object
00000000903ba0d9 state 00000000e0a09c87 to 00000000bb6b4cd1
[drm:drm_atomic_bridge_chain_check] Found bridge chain ending with bus
format 0x1018
[drm:drm_atomic_helper_check_modeset] [ENCODER:84:TMDS-84] check failed
[drm:drm_atomic_check_only] atomic driver check for 00000000bb6b4cd1 failed: -22
[drm:drm_atomic_commit_default_clear] Clearing atomic state 00000000bb6b4cd1
[drm:__drm_atomic_commit_free] Freeing atomic state 00000000bb6b4cd1

Note that the HDMI failure on the H96 has been resolved by fiddling the pinctrl
settings. See [1].

So if you think these patches for dw-hdmi-qp is useless, please don't spend any
time on. I know the drm maintainers are swamped with patches already.

[1] https://lists.infradead.org/pipermail/linux-rockchip/2026-December/082517.html

best regards,
Joachim Eastwood



> > There is no functional
> > change when dw-hdmi-qp is the last bridge, as the glue already uses the
> > output format in that case.
> >
> > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > ---
> >  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > index 9842209288369..eed249aca1e23 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > @@ -1026,6 +1026,7 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
> >
> >  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
> >       .atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
> > +     .atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
> >       .atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> >       .atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
> >       .atomic_create_state = drm_atomic_helper_bridge_create_state,
> >
> >
>
>
>
>
