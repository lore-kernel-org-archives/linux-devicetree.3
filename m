Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505475;
	b=dKvebYWDXbW+GHqDsQQdMKl5+41507qjz2djhOSwHhd8CLTfnXc5imjlZU1SGnYnfWls
	 eSB9q4bivH1FWd14RfnCJ1cFNWgkE2HVP9zaqp2vPK8B9V7jRN/MuwY6tD11z6BZwFhCF
	 HSz2V5R1MqYdQaNnAz71SYxEALyuk9GsD0u7e5+Po2Be9rF3jl/flcL02LXjS7sO8GKMu
	 Joqy88b7m+05r1LAstIE/JugAiZZhd+pipj8i3BIc/euzZJqttli/6vwBxiF69Slp1S8/
	 /HGoECjhbdMXtYTabVIGKmCcWP85ulBDHzNzxobiW3AavGxik8MBd9Lm8xp11SZXgrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505475;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kFjMzN3Z59m41J0Amlg1Lig9mvxnHCJqigC2Nuh6owc=;
	b=kzKwcRktYGIZ8no8esknRl+3upgbRELMqWr5R4o+8XKVhdcnQvjDDs9jhh/kRDC43XLo
	 Wv1cV8PbqwipvfUbqKYODJVVubt84HqLyIfVajPAGkdsqjAuB0EsbYYFwqY+u5Gg2ZedZ
	 wpZVABdlzqpXZQFXWVkkQuT7pBq9zQQPqpo3JpIB9zAf3/dUKbLyu5+ngEE1ziOhfNlCA
	 myc5hR1ZHB3UTQKajsdDqBfVAfkZhNvzEn+1lN/FB3rs+8CHE2EMpqVY5c23pzQNKF5zF
	 95mRazYe3dmGQkvSAc63K5vIYWoslKQqCBVAMbBec/o6Fx1eg7zGirwfrrgDS25eYyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="DdH/0WWe";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dfSt1W10;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0440606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0440606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DdH/0WWe;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dfSt1W10
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797505473;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kFjMzN3Z59m41J0Amlg1Lig9mvxnHCJqigC2Nuh6owc=;
	b=DdH/0WWe1hS3zmev8rtb2VmzjjZm6oSwSeGQ9AmMy+4yL2Blj3+jD/Nq9LYjWX3Z9uH8MM
	h0eme6/2d1vxc8KlkPtx3xOqNTelH5ke3gHlCoFqdwKKMJrJsh5/Uak5QR/ntoBZSRi5KW
	SGb5zN8C7OpR2RDzEMEKYPpnSHbdkDA=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-645-p2vpelrsMAaIU2QxVSOaMw-1; Thu, 17 Dec 2026 11:04:32 +0000
X-MC-Unique: p2vpelrsMAaIU2QxVSOaMw-1
X-Mimecast-MFC-AGG-ID: p2vpelrsMAaIU2QxVSOaMw_1797505471
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4deca7972c7so563914f8f.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797505471; x=1798110271; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFjMzN3Z59m41J0Amlg1Lig9mvxnHCJqigC2Nuh6owc=;
        b=dfSt1W10FVEbHcfAR/2I8VB80ONQh2FI/mLdEA5LPvDPd6h1tZVOcmLbzgZPdkxnrC
         otPrLIn6cGYCoZntv+UywQ3sxQTXG6ZfinWyTjUFP4bvMLQSQRAj2M+ESuy0c96gOgcP
         LgScihYuVGixw/Fq5z18PQdgn5tO1VAgmaP8GBgWs8XoACee8E92YOJ1zUYdQ1xOJjsn
         Vpx+aik/e9xNpOIaCmQf0JJ1aCX6jZiwfPHu3txvZQf43unhKB1mgG7Koh8Q5VdAEheF
         4SGNI3zz9o3DSfRUFZaguZRSOZKJi7QaJfltoF6Jf11T2Cso/7O2bAobf2ROl7i8hlln
         WMnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505471; x=1798110271;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kFjMzN3Z59m41J0Amlg1Lig9mvxnHCJqigC2Nuh6owc=;
        b=ijK4Pz8TeBkdB1iPhA/6JOWiQG7VHZBuzIEvN7kHnhQFn7e6rnRAErOTvIsXFRE7Vx
         zEu41oyXCGos319bzQ/tP6qjEvk7oPLPoPwB8V6K38Z5ZFR+tr4ZMZKRZGCgqN5nmFOi
         xeWr14emXIORM//+YT78A315PCvdX0b2L15JgiVAqvpAjXsxx7ZCHYRDrAvPyxiqhsYx
         M8WWAzqBLBR+C8geIcTspqOq11qBW1eE2c6XOD9LfOeeygeB89uk041JAkS6/33sbGPg
         hku/Wmoa46Hv2bc955KIyP74ItOeN84Et2oDOMiJZAttG29dgCH3jNjn6d3vDbFQ1RCG
         q8Sg==
X-Forwarded-Encrypted: i=1; AL+hErEN8/R0Qv/vpV/H/qd/f5pmPqfaEtdi36q6qRq5YbEla1ShoqvuFIvsHl1DMR9wI2IyU5RdZI19kSmC@vger.kernel.org
X-Gm-Message-State: AB4q+uET5wTkz8tIqH3UrnjtBPSkGDmvV9xH1dJWUsLFFYVkvkmGK27a
	JyDmHdsqZE7rChi7CU6n5Tzw96dMk7M9DajgL5xjN/xIBzNcquRnlHzIVDROFidH8dQhRxOD6HJ
	2RbBb7fCnMeYg962GP4ump8nZiYFvtailGXIsaKN4CkoG4bQXX1htFESuo03IiVw=
X-Gm-Gg: AZFdTZdQDj0DMtSWtu/BKV7qU8d4M6vHsZiYKugxm33aoypGGZDsz3dxYnI4uFEjVBd
	DeQkxq4H9EyTCuj8jOaTl5R28zxLANvBg6nZga45FBjK/LFwocE3jDZTJtEMWPiKa804f7FHd1W
	SuWJ+4pmd+cARSwNv/3oxCrZNBIshXQajJJaqahU9KCy7MNNeBaInWSBX8yNZABcd4AuOVevXSC
	43jF0pMYcq5DXdJYtuDzm16XUEj6RIufyInzS4Kuipvi9vE+Z0vyye7QzB7qio+DyFWEZEgIA4a
	qUqSRFw7NydZTK8SxfYZSJnVy5QuihI2/eL9Fq448+C7YzlsRSRnoWGvQ+4WQL2tjkYbbNgL2KK
	NrbDniBTxLelvDH4YIQj+ak0AeLZ6iWBLlzBqOKjKuFTfx4BHvyYw9jw7a7yPd2MPIDVusL6zHo
	5mbPU0sMPB1AT64zBjaUnoB8WQ9UAQ0ZzEor4/KiPM4xoxF5/k6w==
X-Received: by 2002:a5d:6f0b:0:b0:4e4:7bb0:8ffe with SMTP id ffacd0b85a97d-4ec1d79c43fmr2430770f8f.12.1797505470831;
        Thu, 17 Dec 2026 03:04:30 -0800 (PST)
X-Received: by 2002:a5d:6f0b:0:b0:4e4:7bb0:8ffe with SMTP id ffacd0b85a97d-4ec1d79c43fmr2430697f8f.12.1797505470154;
        Thu, 17 Dec 2026 03:04:30 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm11719282f8f.31.2026.12.17.03.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:04:29 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: =?utf-8?Q?Nicol=C3=A1s?= Antinori <nico.antinori.7@gmail.com>, Maarten
 Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: =?utf-8?Q?Nicol=C3=A1s?= Antinori <nico.antinori.7@gmail.com>, Brigham
 Campbell
 <me@brighamcampbell.com>, Christophe JAILLET
 <christophe.jaillet@wanadoo.fr>, Jori Koolstra <jkoolstra@xs4all.nl>,
 Shuah Khan <skhan@linuxfoundation.org>, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 2/2] drm/ch1115: add support for Chipwealth CH1115
 OLED controller
In-Reply-To: <39277a7a51b0bc59e0aa6ec570e86076b6b64b4e.1795008752.git.nico.antinori.7@gmail.com>
References: <cover.1795008752.git.nico.antinori.7@gmail.com>
 <39277a7a51b0bc59e0aa6ec570e86076b6b64b4e.1795008752.git.nico.antinori.7@gmail.com>
Date: Thu, 17 Dec 2026 12:04:28 +0100
Message-ID: <xlv1fqvwnp6r.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Nicol=C3=A1s Antinori <nico.antinori.7@gmail.com> writes:

Hello Nicol=C3=A1s,

> Chipwealth CH1115 is a controller for monochrome dot matrix OLED panels.
>
> Add DRM support for this chip using i2c bus and the MAINTAINERS entry
> for this driver.
>
> Signed-off-by: Nicol=C3=A1s Antinori <nico.antinori.7@gmail.com>
> ---

[...]

> +static void ch1115_prepare_buffer(struct ch1115_device *ch1115,
> +				  const struct iosys_map *vmap,
> +				  struct drm_framebuffer *fb,
> +				  struct drm_rect *rect,
> +				  struct drm_format_conv_state *fmtcnv_state)
> +{
> +	unsigned int dst_pitch;
> +	struct iosys_map dst;
> +
> +	dst_pitch =3D DIV_ROUND_UP(ch1115->width, 8);

I think this needs to be after you calculate the rect? And then do

        dst_pitch =3D DIV_ROUND_UP(drm_rect_width(rect), 8);
> +
> +	rect->y1 =3D round_down(rect->y1, CH1115_PAGE_HEIGHT);
> +	rect->y2 =3D min_t(unsigned int, round_up(rect->y2, CH1115_PAGE_HEIGHT)=
, ch1115->height);
> +
> +	rect->x1 =3D (rect->x1 / 8) * 8;
> +	rect->x2 =3D min_t(unsigned int, DIV_ROUND_UP(rect->x2, 8) * 8, ch1115-=
>width);
> +
> +	iosys_map_set_vaddr(&dst, ch1115->hwbuf + rect->y1 * dst_pitch + rect->=
x1 / 8);
> +	drm_fb_xrgb8888_to_mono(&dst, &dst_pitch, vmap, fb, rect, fmtcnv_state);
> +}
> +

[...]

> +static int ch1115_mode_config_init(struct ch1115_device *ch1115)
> +{
> +	struct drm_device *dev =3D &ch1115->dev;
> +	int ret;
> +
> +	ret =3D drmm_mode_config_init(dev);
> +	if (ret)
> +		return ret;
> +

Since you are using shawod-plane helpers (DRM_GEM_SHADOW_PLANE_FUNCS), I
think you need to allow the max width/height to be bigger. Otherwise the
framebuffer can't be bigger than the panel size. I suspect things like
console scrolling with fbcon to not work in this case.

So you need something like the following:

        dev->mode_config.max_width =3D max_t(unsigned long, ch1115->width, =
DRM_SHADOW_PLANE_MAX_WIDTH);
        dev->mode_config.max_height =3D max_t(unsigned long, ch1115->height=
, DRM_SHADOW_PLANE_MAX_HEIGHT);

> +	dev->mode_config.min_width =3D ch1115->width;
> +	dev->mode_config.max_width =3D ch1115->width;
> +	dev->mode_config.min_height =3D ch1115->height;
> +	dev->mode_config.max_height =3D ch1115->height;
> +	dev->mode_config.preferred_depth =3D 24;
> +	dev->mode_config.funcs =3D &ch1115_mode_config_funcs;
> +
> +	return 0;
> +}

> +static int ch1115_primary_plane_helper_atomic_check(struct drm_plane *pl=
ane,
> +						    struct drm_atomic_commit *state)
> +{
> +	struct drm_plane_state *new_plane_state =3D drm_atomic_get_new_plane_st=
ate(state, plane);
> +	struct drm_crtc *new_crtc =3D new_plane_state->crtc;
> +	struct drm_crtc_state *new_crtc_state =3D NULL;
> +
> +	if (new_crtc)
> +		new_crtc_state =3D drm_atomic_get_new_crtc_state(state, new_crtc);
> +
> +	return drm_atomic_helper_check_plane_state(new_plane_state, new_crtc_st=
ate,
> +						   DRM_PLANE_NO_SCALING,
> +						   DRM_PLANE_NO_SCALING,
> +						   false, false);

Most drivers that use a shadow-buffer also do:


	ret =3D drm_atomic_helper_check_plane_state(plane_state, crtc_state,
						  DRM_PLANE_NO_SCALING,
						  DRM_PLANE_NO_SCALING,
						  false, false);
	if (ret)
		return ret;
	else if (!plane_state->visible)
		return 0;

and I think you should add the same guard.

> +}
> +
> +static void ch1115_primary_plane_helper_atomic_update(struct drm_plane *=
plane,
> +						      struct drm_atomic_commit *state)
> +{
> +	struct drm_plane_state *old_plane_state =3D drm_atomic_get_old_plane_st=
ate(state, plane);
> +	struct drm_plane_state *plane_state =3D drm_atomic_get_new_plane_state(=
state, plane);
> +	struct drm_shadow_plane_state *shadow_plane_state =3D to_drm_shadow_pla=
ne_state(plane_state);
> +	struct drm_framebuffer *fb =3D plane_state->fb;
> +	struct drm_atomic_helper_damage_iter iter;
> +	struct drm_device *dev =3D plane->dev;
> +	struct drm_rect damage;
> +	struct ch1115_device *ch1115 =3D drm_to_ch1115(plane->dev);
> +	int idx;
> +
> +	if (!fb)
> +		return;
> +
> +	if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE))
> +		return;
> +
> +	if (!drm_dev_enter(dev, &idx))
> +		goto out_drm_gem_fb_end_cpu_access;
> +
> +	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
> +	drm_atomic_for_each_plane_damage(&iter, &damage) {
> +		ch1115_prepare_buffer(ch1115,
> +				      &shadow_plane_state->data[0],
> +				      fb, &damage,
> +				      &shadow_plane_state->fmtcnv_state);
> +
> +		ch1115_fb_update_rect(fb, &damage);
> +	}
> +
> +	drm_dev_exit(idx);
> +
> +out_drm_gem_fb_end_cpu_access:
> +	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
> +}

I think the drm_dev_enter() should happen before the drm_gem_fb_begin_cpu_a=
ccess().
And same for _exit(), should happen after the _end_cpu_access().

> +
> +static void ch1115_primary_plane_helper_atomic_disable(struct drm_plane =
*plane,
> +						       struct drm_atomic_commit *state)
> +{
> +	struct drm_device *dev =3D plane->dev;
> +	struct ch1115_device *ch1115 =3D drm_to_ch1115(plane->dev);

why not just use dev since you already have plane->dev in that variable?

Other than the things I pointed out, the driver looks good to me.
So if you fix them in a new revision, feel free to add:

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

--=20
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
