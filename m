Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215202;
	b=dZfxgrIYIc0l/zKkDzoESV3P2MS03L9gRwMdwrytT/xFHnOCng6qxVExRGdXJfASbCcP
	 SFyyjHHNng7/QMw2HYuQmQIZ/+NJMIbRpDRa/c12IfihR1xc6957Z4WXAvm7OYBnIOFwt
	 DyaNuge+pnRG5ZVN0VKUepzFOEE5LAbg0hRkQsT/CdwDxiYGHy53p8a1HC+9hIsbnGChx
	 APMwUFASi8SX745jk3TGvkMWnkDoLP8eaD9uRJ8bms3Ds9UaAo0Zr749Xxdi2szGjOOYs
	 4uukzLhHmiJ3UuidlyGkr7Y4nbx3om1DClCqVya2LPYOnA7M4qAwtjUHzo6453aWSqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
	b=i7sCwlRdf5KA3o2Td2mIcx0VUWWosJhWWX2IB4UwS5/E40pWefxB9mJr+57DHrxmdcKn
	 9kf6IlWIDsfzDh31Hr9NYpKTpYETgmt0ln6RMA9QAMZGmEwp2BUPN1QPmMt7oSUOvN8Uv
	 9yJLAsUndTAIxAcDmNrmIqBtph6fEpRVOuIjdWAAmLRosEdmHdD/KEDtAoYmEW2g97hij
	 C/XFLIh67V4SZEpcGSCZ9jh29GQyIJTGunMqMwLs6EllRGWz5CiA/MYeyxArBOsj/ygvG
	 XoMkOnQnFlBX5lo0fU+OJWIgT9nocVsxqiI18C5ASrKWZ9a3YsHs7oqqRNWy3bwQ62w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMn5Skxi;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30C1606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30C1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMn5Skxi
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so4660742a91.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796215201; x=1796820001; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
        b=fMn5SkxiO0+x5ipYOodokD8DHKXAEswd6pMDEXQPmBsfFmajSRUH1ggS2vNMeRrIDL
         l85dzVfS4/9yxGFgix87gQ2P9Vgpc6uuc7Xl3ncV836V8qPbsqMHqHD1FW2RKn6Ma5X1
         wpwOySkTZcon/Fh5N0p4sBnBrhVOhQJq8XlFeVbVGgHnrv14iofNEpho3Jh4WlZbWz0p
         vMVg7QAv49YmFvllLcMHOqeIiGZEag2J17XdyMtjTHyvsZ2Qyc8qILK3SCwgMzTefcBy
         nqo92IEzrh5+BAhO5WN7SYE+Lydn10nX4cQWsbRflVnCM7qaW1CBIZ3g8+DvDnBR2tjL
         OiBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215201; x=1796820001;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
        b=1jmg9xkwIoCjMz78N2vgyUVYLZnU/oo9XvY6QJG3CuiSMvKktNg/23TptJtWaPWcRA
         mW9/BhKC1Ovcgy6eFgdRJTxBEkMYV6HwqkyjWXhX3w90CMedz1FFUOqBkJquZ/+hUnjo
         ayApvh7+/ZYybF8a+QHouM+T+Pg7vrEjKWrBbyxChr0uu18+Mgw/gTOjAXyDOf1bCF8K
         qaeBlFBCaLx9xD4l+K1m5QUTnkq1KFbEKFrZsVDJmVN5LD2sgye8K8cCioUi0Yf/2jKm
         DkDuYpzXksaagZWjsryLFh8L2q/K+Rt767wZvl7S7uCJD9DoJTJTShmjLG7ZCFJTF2AD
         x6mA==
X-Forwarded-Encrypted: i=1; AL+hErExLPYVYK/T8kvP1jCTUAVzaxG3Eao0Ypq7PiUhjmGCU2bSMs/xKME+RjV/efENmnnLUKWVD5V/L03/@vger.kernel.org
X-Gm-Message-State: APuU4Z96IjF+KmFKZJQAK4QR/lNWzXbRWFMDdrjpbcQu5VukcwQ8YH/Y
	UB1yt2lx0s7KZG6dHlCkkc3I6KuaEfkgi60mGcyuKOFYzhhO+UxC81mM
X-Gm-Gg: AZFdTZe4YBtVsPA4sy2TjSUmBeViZ1CJOTfYUyHLzEfEH50Ayo58bp5ak3sQbd4yqSs
	oZkmv+D6dMNyevhx7aylEx8P7ibOlTOLuXc95Q2TrX1XX7Gn+HrEeHdw7ZwnoztV/AVaJIbnuyC
	luFd1CZWKQgpwwq1KzdfWdM/zsM5huWRoNc9JBGgNNcKijq+uXEZ+HgMcDnxmfNgCD9thkv1bL6
	R4SzvBmd+dKL1+Pvnyf9XQymPxcD7PEuhrJwMdfKfHxWMz6sHXam0pj4RoXbLQMOkY9uR82eBNl
	K3bAw7EF8+jkQdps/jAOVxG5bi4EuQZmvvxVo4EhNcpxMTO8MKrZ7kiieqrVT8b9+zs5BzAdJPL
	J3sUNi2o4DKnIi89ypFMam+1F1K2Wcz2qjYnuM27aQ3rV4bGTP17LJYhbhGW1MrEDyD5JFN8eYe
	iNiB7yna2crD3uNQuAuIsSgA3IxECSOktWLtt4SdD2wvwLjXWwJWuLS+7VIB4FqagCfPby6U2ng
	vnQ3Y8ZiQIBfqpMzRsZj9YacJpNIEeVw7V2EwAOlVwAjfw9tVa4V7+RgzNNjEEn4eFipv7+QxUJ
	AEzos+Hfk6tq2hhWWMmTNZMftf6fQ/xPjyE=
X-Received: by 2002:a17:90b:4c0b:b0:3b0:a38a:6715 with SMTP id 98e67ed59e1d1-3b41c95dd5emr43192692a91.59.1796215201165;
        Wed, 02 Dec 2026 04:40:01 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm65548156a91.15.2026.12.02.04.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:40:00 -0800 (PST)
Date: Wed, 02 Dec 2026 20:39:56 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, sashiko-reviews@lists.linux.dev,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 09/16] drm/spacemit: add Saturn DPU KMS pipeline
Message-ID: <e2c0b2c3-ee2a-44d6-ae2d-7e41beaee6d4@gmail.com>
In-Reply-To: <sashiko-outbox-239612@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-9-ce6cf7988202@gmail.com>
 <sashiko-outbox-239612@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Thomas,

On Sun, 29 Nov 2026 12:54:45 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	ret = drm_mode_config_create_initial_state(drm);
[...]
> > +	ret = drm_vblank_init(drm, drm->mode_config.num_crtc);

[...]
> [Severity: High]
> Does calling drm_mode_config_create_initial_state() before
> drm_vblank_init() leave vblank enabled on the initially disabled CRTC and
> allow spacemit_crtc_enable_vblank() to race with runtime PM?

[...]

In v2 you suggested calling drm_vblank_init() after the mode config
reset [1], and v4 still has that order.

Although the race Sashiko describes won't happen, I checked the code
and this order does skip drm_crtc_vblank_reset(): the reset runs only
if drm_dev_has_vblank(), which is false until drm_vblank_init() is
called.

So before the first modeset, a vblank wait reaches the driver's
enable_vblank(), and only a check in the driver rejects it. With
drm_vblank_init() first, the core rejects it.

I tend to agree with Sashiko and swap the two calls in v5. What do you
think?

[1] https://lore.kernel.org/dri-devel/f0b2beb9-d0ad-4870-812a-fef530a964c3@suse.de/

Cody
