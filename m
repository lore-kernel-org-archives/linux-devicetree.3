Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795946584;
	b=sfVUO9uDW1Sic2v1X3h8hRxohn6p830YxWxbsZxYrm/X8E+cWrFi7A8NDQ+yLJA9hFUm
	 2hQ+8e1gE7kbOhPVfgxtP9T9M/jP64Ip7l5emUZ5ZFWoePB2JR5m/YcuYBKJT6dgwJDaG
	 r05ZW66vEF3jdcwBYUMVkQmvRUvwJX6+jXq7B19f1mWTNgY8ndteLtzZBVmr2kcMOBHn3
	 MEx6kjjIyb9n2dCyPkpTp3YTMCjgn3W98i/1k/gL/M0zov60YP3pgBDpbY8W8SP4qWfQU
	 c/R3l6CgORcwDUd82LLd+JX4lvJSS75RgOoaxpylWazzR2cO9vLKgD5YWfX4doh0Pvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
	b=fpabXbqjRNH/IU3X1MR2/wmvKMVqw3UGsqHojdCJYZjvyeGa8eOAWrKatjfDnS3RWart
	 qWbAKlBUcHz4Wbrph58LbfJ2elrRNZ2auIbHUhcmGtUrAGttn84yEq4y2zT/cLZ2J3jTZ
	 VRb27f6kYLWWjxGtjsR2QeK7FHAFMcC3/Qym0uNVu6uh9KHWdOrtKneyJ/rU3/IG+WV0h
	 lnjR6wwt67P+oIA2oLSWtoRTdYCoUQa4KDMsAn5po/dkg/sDz9NksTdNvpA+oZ/0U2T8k
	 frYV7egvGSxyGUjShR0WA8iZeh+Z9CP8qSwW9bQr/SYtHd/GOmFRoznz+PrEtwy+TEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TRApcy4I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6851B606A323
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 10:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6851B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TRApcy4I
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f3c616c84so738435185a.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 02:03:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795946582; cv=none;
        d=google.com; s=arc-20260327;
        b=GaShjkgyv1YJIx3fLQqsRTWzWwnzEIzehPSAL2r4YqNz3iVLYCTlga0gdZEnvNtVAg
         OeIiV+RatyW4EyVomjbI8PsVvnXnJicmGDtBTbUXUU9CYGZScJXqaht6vzM51Wocs+Mk
         iGtKesMZOKp3BgnodVRSQbJAA9cXxP3VWy+ET9CUh61YftTeWV3/ja/nrZ+aaA72zTT/
         Z1X4RlNGuBsliBRwGAPmOlcbRVnninuB4WoMv3Jd5mujt0pZF7j60cgAGgVsDrwOckCA
         kN0e3md0z1gf5BbVpNc+CdLaPmN7yC3PL05oxpG2cJEEKYQobbNLk4RNtrNBD5M3ajDZ
         Ca4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        fh=Em8UnukrpU7bM0Ai7gP7CO9wc2WZ3cIUDTLs0NyckFs=;
        b=jdWLGUxHH4Lkbi1W1To82N7L1pLvkXmj6U4GJa3afwuTQBjF/atcfy3VbnfjAh1F8m
         jCPeba5+Kw7+lY3Oc+sDskvXqAh7LIbmtXTTHoVusERlh2NtwG2RG+UlwwvVaUwhZx/7
         3oqJ0zFZFwUCfoS8R/ZfkE4KIF8spmEnrQhXz0k6lMxcMo0caTBtT73Vs8EOUF2LMhfw
         cHd0x1qew1MPaNmGOHqshckXyPQO8p7pmxyUAdvvX7rUs0de26Ln6//CCfF0pB+F7dST
         2Qpa/WX7LhCcCTzO5SxS8PjXG6Ezgo9/B8J6gYeV1y4s3MHN33ej7/KG2llk0J/g/qUq
         jAwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795946582; x=1796551382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=TRApcy4IPpYImom3G9v4YLlp49KyK4XkjwqNZUw8pRY/wJUBMgl2QGwEDCmLFbVI7T
         103bCSRVCtV76T0FCNVVUzjhx8uBTl3dY5Qi6Ho5G30FwgyW8sEmXx4gC/UAT8jPQa+C
         riWO9ww/uuHBx72DOGnbUQf0ZmoGf5NlLepea8jhW5UA+IQ/oPj7gBfx3FSl7hvbZlon
         GdEag1J7nHyu/3xmt+DYDIbNt33/M0obT1DfX3K5Ym0MfchGPpNCHQ9RfFmw37K7bVMF
         WNYIMnIsJrmWyIAzF8kELYwM9Xv1kmtsOqtAB9PKxdVK527ephhHsfZO32rjVGrS/D4v
         Onjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946582; x=1796551382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=g27MGHtlJ2LoBlr2VydYXsUW1vjqIJYWYka7Avb4BGMik6Xk3nK2RU1vxyy/A/+Vfi
         AUArQkYIqbOqj4xcez3ijymsBP7AqYrYFEEkVgu3eFZtwvpzkE7ui3NoxX3tYpBT+KWH
         zHzIdq5G/oV/w7dRV027dENdwhYAiA2RgpShxG6hZpzh0l4EEYTJGWjOjnCZxfLW6pkn
         OA4BBUeHws/6lJcbVSV6HDUrgQyVBrJw7DugVmUdvXbfk23txvIwBApcUp/r3ypSAQs3
         7E+WMQYJ8mA1upmBaaN7wPrGPnxETJQUCgB9YqUeuVO8Cq1Do9wDsXTw2jL3Lm0uYNsS
         DTQg==
X-Forwarded-Encrypted: i=1; AL+hErGXFOapH2p2DrStro4uwxXVIQdrwyTpYVlxlvGL3zOAw0Ob1uWsvI/cB+TaNlR5CPQEsOhB5kudC3oL@vger.kernel.org
X-Gm-Message-State: APuU4Z+ih6LzfqpsBgegR5F2uqpzS/aeJVCOjMNLgJVCPAcU6PoQc20S
	fE7M10etJ5gMjRpYb+qF0qbBdCKtzpLAgUjBiy0mt19ljTAP9IVNwdi2OoAOGAX08buZ+xZVPcp
	UtzlIhD3V2EK3TQBc/FySpGgjB5fMYh6fVfgrCqgTRQ==
X-Gm-Gg: AZFdTZcnwByvHLy+6aSqmJYV88EpY9YnVb03RAtuTGufX9FO8OaJa6AOiwikAKNDRjB
	er+rFQcuyu6ES3H6fLlclGhTrU4Gphygc2K3JW7g35exFOdqwsHwc45+izADtROjePl3exnkwMA
	lZaDZOxJANR6UFh5Kl/3kxhLVzu806aECAefWDNSeRklwoHRlq2Ew2HmtwzfUxs4pUBR8c0UsBr
	ybCZ+GEK/z7EAGGFyi9RgL+3mKMCK3VGMt3Td6coKJHENT+ObAm9k8M/85c2p8NH8DBL9gAnWZG
	iANQFrCQs7vX30YtaGM/sqzjcadpTk3uc07nxwclFphEJX6jvBGfZdghhiNPdwZLJSd19kfF6Z0
	ppHLXaxvBJQo/SG8igYGhzSnUedykw54h4RdJpWxP2UgiGY4itdgBwkYPIMXz0qPu+c4G+yluEj
	hhahgJ3AVlrFWfSrycBIbG71gCCxzlVLGLNdatxb59
X-Received: by 2002:a05:620a:8387:b0:947:8f04:1c1b with SMTP id
 af79cd13be357-949ba7e4216mr4863537485a.3.1795946582229; Sun, 29 Nov 2026
 02:03:02 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-7-3ab40aa17157@tomeuvizoso.net> <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
In-Reply-To: <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 11:02:51 +0100
X-Gm-Features: Aa3M54prkYx1d2s0G0ortxXu9zHoF1bc_-aVPDtAWe7JsSStISzOXNWU4ZYeCkk
Message-ID: <CAPsqS2TuMqariZXAHj8tCX7MYjcLEif7J0zQXVZLiYvK7uX3cQ@mail.gmail.com>
Subject: Re: [PATCH v3 07/16] accel/thames: Add IOCTLs for BO creation and mapping
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Robert Nelson <robertcnelson@gmail.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Jani Nikula <jani.nikula@linux.intel.com>, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, 
	Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 11:07=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 10/23/26 08:39, Tomeu Vizoso wrote:
> > Creation returns a handle and maps nothing. The client maps a buffer
> > with DRM_IOCTL_THAMES_BO_BIND at a DSP address of its choice, as a
> > Vulkan driver would; the kernel enters the mapping in the page table
> > of every core, because we cannot know upfront which core will run a
> > given job.
> >
> > We use the SHMEM helpers for non-contiguous memory. Contiguous memory
> > comes from the driver's own allocator, which aligns a buffer of 2 MiB o=
r
> > more to 2 MiB so it can be mapped as blocks; only the GEM DMA object
> > and its mmap and vmap helpers are used for it.
>
> How exactly do you do that? IIRC the SHMEM helpers can only do 2MiB alloc=
ations on a best effort basis.

Only contiguous memory was aligned in v3, and that doesn't use the
SHMEM helpers. But I have remeasured the performance impact of
alignment and have decided that any gains are not worth it, so I
dropped the custom allocator and I'm using the GEM DMA helpers in the
soon to be posted v4.

> In other words you don't get a guarantee that this always works and when =
memory is fragmented the 4k fallback must work as well.

Yep, thanks, now that I have dropped the 2MiB alignment and am using
the helpers, we allocate contiguous memory if at all available and
error out if we run out of it.

Regards,

Tomeu
