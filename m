Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242861;
	b=uoSP8zWzIdWXk6xA2kdjyclRpPRMDqCDFi9pIDv09FIon/ZzlKF85aQzsRWuQOu49efT
	 CZj3BTajbl9MxWUqn9/hBapkeVcEpSwje2Ubyn4swRzkOXhEHf7BigPEg5IygvEQE1Zsn
	 S5IthoFI/nF4GXy9eHMbragg1i9bPIqsKb4emBGVrkZGJrzRsECQ+PjloxF1Le/arJtuB
	 FO+cU7Vw5EQBNnF7/kEvWtonqApY+/nv79E2KrNeOOE8Hcwrz6gFy70yUzfrt/9UVvbVv
	 4pQE/hy7PDf7wwTDzBFX2MeWkot8aXsVCAmMdPwaLHTcGWoBDRMIyfAHeuZw/Q15FGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242861;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=;
	b=D0AHO50/wrbexIT8VGMoDpXI3i7ugvyBqTkEPnHQxFQvGXigKd+eexkVBuoYDyZ1kf4w
	 gy05ROO0oVn0ycYLo0sZRKl0wVN5j/NO4IwzMu+8LrzBxE71tRBrN0nkWXKTa5FjTos3L
	 7qsP2NrYSGolJ9mUx+MoKxnsoQ7iT8nZbj5WjzUoS4ZhYWCoi7yQ3CG9NfLw31mzAl0yV
	 q9QMNczRXXj6M9LkzGdc3k/ZyyG0/Za9OsKC2O6SWdK02ii1G8y/MIUrMisfpA2Zz7IKh
	 CtmxFl2VojTUPpcfILXJ8nWGGHgIeKAYBJbqM9HDlBxKVj6K7Xl0tUqZTg52mTTVmoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MfhFqUfl;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GY6LtMmy;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A941F606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A941F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MfhFqUfl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GY6LtMmy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797242855;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=;
	b=MfhFqUfltX/mB4B7PG/RUAYVwAGsMLxR/hphWVoFw8DHCbPIhIsgQEEB33mNHauus66c2Y
	giufbIaldNwdBJL+sp6fKAQOqQI10HgaTHQ+Za3YFdIKgNBIG7s0l3dx4LXRrQa0g70E2r
	FpsAHpe1yweoCLzoiMdSrlc/a+cIiec=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-122-ekEqWweoPY2D9xX4IGCeLg-1; Mon, 14 Dec 2026 10:07:31 +0000
X-MC-Unique: ekEqWweoPY2D9xX4IGCeLg-1
X-Mimecast-MFC-AGG-ID: ekEqWweoPY2D9xX4IGCeLg_1797242845
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc0a182ed9so28592185e9.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797242845; x=1797847645; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=;
        b=GY6LtMmyrW/z20Oxm+7500PeUn5ph7L97OELWtr1obnJBId9pCMV7gQEhA8xv05esh
         b0YxgMHw8mgHW7G12A7tCncbBqfx0q60iN8qAT4O+TsevwykUzh/EGWVfBDyral90pQ6
         9HwZZ0fOezKKMxuPAiFJOYjFgwCQv7Sw8y0Dc+nfgKRJVsuOiEm+7KUu0TunAQkDjI6f
         HVl1gBWy7ayObndXrfyBFnM3oXtKsfHEnqsDiwh1TrVNJIrDh3Dt36iTIyctLpQ123I9
         ehTzkDSmadG2xnLvkXHCnnx7x8ZqoLuXrTt+nqDc6VNwvu6cNEphzUBfYzc3lioavh0Z
         Q2cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242845; x=1797847645;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=;
        b=c6kWjH7BroPWNJSdxnYGKBAXd68tMLkFsCyUkJ0dJRKRVqN/sTpZJlMwohyWnFMaIt
         0hCMr958QX8cI2o+6q2FemZzaW0EZrkH1wicuWJ4Hc90moqgK/oIClCighizmU+izZAe
         MpHDErS7kYn0Mhg959y4c5aOikJSVVZIcUaQCTT/KbFc2yb/dFQtO5Zv4qSR4QEN35zG
         d1LH5e6NnXiT7/TLZIXMEADEH4b6Dv+Sd60Au+NRti2V/yL+aYcSwHnCDBTuJfPjIrbU
         JWZpRVOZQTiZ9OTzImfB4jaaj/WhfiAp+AEg0LzuPRFsB32laToOHwUNtu3eA8aEh4iE
         Ppog==
X-Forwarded-Encrypted: i=1; AL+hErHJG1TgAtAHRvjgcAA0c+4PREYcg9L8QepY7X440HwTIoEFI8nKRoS4h/gjkcvzEFr4yc0EZWY/V/yt@vger.kernel.org
X-Gm-Message-State: APuU4Z9XlbAPgtiQ2bhpv5NiU+4erD5QHO+L3BfZRpsw/7FtNIQLG99V
	fxKPglpd/83pAVkJkXWfjJcpAIXKwCJyTEPrGj+avM9wqfJDnApxY4p+hLn4gFJ4HZ0PJtmEiqs
	goLlGDE3Qbz1CsGxgPbwilIda8+UQnuKVRBjLksFIqhbZAbsqTEyf5WEcosNe8dA=
X-Gm-Gg: AZFdTZe2VUDh+RA8GWsnTPntPpWGkBs5sJG2n/i5qMwn+hQXDWHrUFgdX7r4blviUw6
	D7LE0Yp/dXxYJmCORlMMe5l7pBRfDYKjnIBDJg0R6y/oAeYiB6eLo8tRVOHe4JPafRNWi5H8Gmk
	xXP6g008h4DAkYIF8rLCuVNX7wL7LMXADD18ccMsvtlBG5axHIvJ61Gr13MZNZ3YvyjG5RMBZkO
	a+7Qd9BX8O4A3/FGwNoSm85VWaUnWiP/IIPxpj8aODwdiJ3iSJwjdHdrX80owhnPczzkYqT03/U
	/Jlc0H7WhMk8XArJe+cRSJe64+luNrr1UvqCGFqLDvuBVSJGR1eGnd9CFj49PqtRXTRhD7i0ESe
	lovcWTJrl+P/hetmX8AmpVbmu+dRYaNiOaPbblutAgEnGku5+hSaKOVFx10FGUqMc1Vxo06qQV8
	5s+eB6fm3X2qsc5zbrxhl4fOTgt5HL6rgCRyMdSms=
X-Received: by 2002:a05:600d:118:b0:4bc:3a74:5ccc with SMTP id 5b1f17b1804b1-4bc3a745e5bmr53722335e9.14.1797242844958;
        Mon, 14 Dec 2026 02:07:24 -0800 (PST)
X-Received: by 2002:a05:600d:118:b0:4bc:3a74:5ccc with SMTP id 5b1f17b1804b1-4bc3a745e5bmr53721665e9.14.1797242844300;
        Mon, 14 Dec 2026 02:07:24 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8681acd0sm33289535e9.14.2026.12.14.02.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:07:23 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: "Thakkar, Devarsh" <devarsht@ti.com>, Maxime Ripard <mripard@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Menon,
 Nishanth" <nm@ti.com>, "Raghavendra, Vignesh" <vigneshr@ti.com>, Tero
 Kristo <kristo@kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "devicetree@vger.kernel.org"
 <devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, LiangCheng Wang
 <zaq14760@gmail.com>, "SAHU, JEEVAN KUMAR" <j-sahu@ti.com>, "Hegde,
 Yogesh" <y-hegde@ti.com>, "Sadik, Shaik Mahammed" <s-sadik@ti.com>,
 "Bajjuri, Praneeth" <praneeth@ti.com>
Subject: Re: [PATCH v3 00/14] Add DRM driver for Solomon SSD16xx e-paper
 display controllers
In-Reply-To: <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com>
References: <20261019213726.4145532-1-devarsht@ti.com>
 <xlv1o6bweu88.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <avMWcdpHuf8CX41p@houat> <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com>
Date: Mon, 14 Dec 2026 11:07:22 +0100
Message-ID: <xlv15wwwp44l.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Thakkar, Devarsh" <devarsht@ti.com> writes:

Hello Devarsh,

> Hi Maxime, Javier,
>
> On 11/10/2026 6:35 PM, Maxime Ripard wrote:
>> On Tue, Nov 10, 2026 at 01:39:19PM +0100, Javier Martinez Canillas wrote:
>>> Devarsh Thakkar <devarsht@ti.com> writes:
>>>
>>> Hello Devarsh,
>
> [...]
>
>>>
>>> [...]
>>>
>>>>   drm/solomon: ssd16xx: Expose refresh mode as plane property
>>>>   drm/solomon: ssd16xx: Expose color mode as plane property
>>>>   drm/solomon: ssd16xx: Expose session management as plane properties
>>>
>>> There is a fundmental issue with these 3 patches. They are adding custom
>>> device-specific plane properties, but the KMS/DRM subsystem requires all
>>> KMS properties to be generic and standardized:
>>>
>>> https://docs.kernel.org/gpu/drm-kms.html#requirements
>> 
>> And with an established open-source project using it.
>> 
>
> Thanks for the review, and agreed on the requirements. I will drop
> the three property patches from v4 and use fixed per-panel defaults,
> so v4 adds no new uAPI.
>

Thanks, I think that would be better to get things moving and allow
the rest of the patches to land.

> I would also like your guidance on how to make these properties generic,
> in particular on the open-source user-space requirement.
>
> To my knowledge, no display server or compositor targets e-paper today.
> Users write standalone applications that drive the panel through KMS,
> and ours are being built on LVGL [1], an MIT-licensed embedded GUI
> library. I see that its upstream DRM backend already uses atomic commits
> and sets plane and CRTC properties, so supporting a generic e-paper
> property there should be feasible.
>
>   1. Would support in the upstream LVGL DRM backend be an acceptable
>      open-source user?
>
>   2. Would a generic e-paper refresh mode property, created by a
>      core helper and decoded by the core, be acceptable in principle?
>      I would start with the refresh mode alone.
>
>   3. Would a CRTC property be the right object? A refresh drives
>      the whole panel with one waveform after the planes are composed,
>      so with more than one plane a per-plane mode could conflict
>      within one commit? Though in general i have seen single plane
> epaper panels only.
>
> Some background: I should have mentioned in the commit messages that
> we brought up this topic at this year's Display Next Hackfest too, where
> I presented on e-paper refresh modes and how parts of them could be
> generalized in a common helper.
>
> Similar to drm_crtc_create_scaling_filter_property(), we can create
> a helper the driver passes a default and the modes its panel supports,
>
>         drm_crtc_create_epaper_refresh_property(crtc,
>                         DRM_EPAPER_REFRESH_PARTIAL,  /* default */
>                         BIT(DRM_EPAPER_REFRESH_PARTIAL) |
>                         BIT(DRM_EPAPER_REFRESH_FULL) |
>                         BIT(DRM_EPAPER_REFRESH_FAST));
>
> and the core creates an "epaper_refresh" enum property limited to
> those modes, and decodes it into the CRTC state, as it does for
> the scaling filter property today.
>
> I have since written up an update of those slides in [2]. It goes
> through each v3 property and its use cases, and covers which ones we
> think can be generic and which should stay driver internal at least for
> now. To summarize, for now the generic candidates are as below:
>
>   - refresh mode per update (partial / full / fast); the driver
>     declares the subset its panel supports
>   - refresh mode for the first frame of a new DRM master
>   - clearing the panel when a new master opens, when it closes
>     (including a crash), and on CRTC disable. A bistable panel
>     otherwise keeps the last image.
>
> These depend on the application rather than the panel. For example,
> a boarding-pass kiosk must erase the passenger's details on exit,
> while a conference badge should keep the name shown.
>
> I see similar choices exist outside SSD16xx, so in future if new epaper
> drivers are added they may benefit with these generic properties too.
>
> For e.g., The Waveshare reference drivers have separate full / fast /
> partial update calls [3], and NXP's downstream EPDC driver takes a
> waveform and a partial / full mode with each update [4]. The out-of-tree
> rockchip_ebc driver uses partial updates for each frame and a global
> refresh otherwise, and the PineNote tree adds a private ioctl to request
> one global refresh [5].
>
> Could you please share your opinion on this ?
>
> Once the direction is clear, I will work on the generic properties as
> a separate RFC, so that they do not block the driver.
>

I think that Maxime or the other DRM maintainers can have a more
authoritative answer than me on how to allow the KMS properties
to be accepted.

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
