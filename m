Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798083940;
	b=LvilW8gqxqbEcw0vjBKKNEzT0v48xxiHnXzRsDLBG15YUwcS8xbucTdOJ6rEXQWuPs5n
	 kfKnTkR+yVVG0smLgqKiiklJLD0TwkuoYSKkygS+GEaGCPN1QJ9yVONrzWfb2KhcmCnuv
	 QK5703Ne4iGnQY8+zmFUFn8vVYvmlI8CmcYKqPIVoxuyRx0hGgOeMRhfbuQK8KEKFjVKr
	 f1gTO63gLlUl+DhTWx4DslIFajwWE1lrFzqQ2t+Ubum/1yrBpgzDuikF7N+/FXoYqkwGR
	 r6Z4va3gr3Cy/DIWkSTZx5CacYJKKypLlrskjW823P7ZLf898e68Dblicn5vP/eHegQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
	b=yh0/0bdvObAJLwuxwUIqSqSLRDRY1YOqMsMhSEVo+tVJdpy6W6equR9TjWPWUpHHGJq6
	 SUdg3ZNBqadrRULUg6+db9bKoQGfevL5pq9shhtvkp1ClaRsdjPP+L2dV81uFPNHBCS++
	 tTmJypmb6JyCaN/SRX2il6spZoj/O6QQRqB21h5SsZkKMGuTd4RAqOXe/ixWw9mT9oS0L
	 6fKpNbcb29Pmb1bFIDDfpz8OQfFcEIFvKtDY4lW8d/yVXE0aTyu5NRdzBjON4SlsOdt9C
	 8hIOiHj06NBQpxHdAar4iGLwvHQnVKiCE8XtZfbXXWjCIn3v5djzXM951knh2N7gfDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa2uRjVf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA35606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA35606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa2uRjVf
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87040a20bso317945a12.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 19:45:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798083938; cv=none;
        d=google.com; s=arc-20260327;
        b=OIgsq2xdNReg/nwqngTurzFFi8dSda0KxyDrj7B5g5AFO5RHVjy9xr5wyIbO+tGgcC
         Yt1t3etd0YnmY36bbMjJ2EY5dape0//UwEaqejKh4n0mECtqL1dc3A21L4VsRB9gyRNY
         BzMlGafEGt90AsdBHy4bR5fKuTeElYQFKzw1bpQnAoJyo68Ge2oiX/0hO+XtiR09SC0R
         lVC4AAXbI4kGwfLqakv2Sy7r7uyG2Uoct3Bsyla6Rw/eUBxAtn61PeARHaWnv2kwlFV+
         496ay6KdM5Zs4u4uMKMi8TqWwV+d/WbA5XAg1CBnsRCRT6T92oTtvOWVUhW2pKBC5JSQ
         GuGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        fh=+/ogGTYarcw4GVPuK1BkyM92NPuACChntl6EPszJ1bs=;
        b=dfxx5fUOHqNmmw/9w+wGSixfgWyTbL65AfJwSCir+wLUSVtCJ58UVaw+b598HpJMzz
         6MW4k77OJ9HKO7O5srjBia1e50DlNT+d/vsIe8R/CdFoF2XMc3CWkUypIUKDNLOIGT/C
         oCH9i7k6ltW+A36FNOOroQjJCQQzC+6mrvY1ylBqw1y44eqV3Drv+b1BuRy9/RxaIskX
         f07myWanIhQYbK0UTZb3rpp6KEIkw/CUyDfhE5UMhWEZk17G35upfa/QXnxpAkkFq2fi
         H2VOgbpTC86j2Cv08IStJBDNntJV5sp+v5xv1Z/PDg1CvDpnQir40lyF4a7dvF9PwJEL
         hrXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798083938; x=1798688738; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        b=aa2uRjVfXybhR6hoM/L9LZgm57rckrdQZ6Hx/BnL6pZcy+xTFtC9+mUS1GbMBx61YK
         aLgtG808R6nd5EBNaygNWh7FBhDx0OVQv1a3iAHTtL9gpMF2mEWq9PuljkA2sYrQRu8w
         GxvStfVoqJfyPdjfzDKvERdSGPsleGRTQ1Ez4N12Zw85cF3VgINK9+zv1gpvStIxirjZ
         hBO9Mhv9A/GBr+VkYOi4Xz2ti1jnvQv7tlpWgwd8D6N+iMsL3tb5Mxc+IvNJLxZJz/YY
         m3pEy6RJythiDQirR3mrJthNuON6ENakl+PxJGr7gDAaelr5CzGjd87aWhMmgxtbU/Yg
         ioJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083938; x=1798688738;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gMPTCkAy+JIBypDS3tWrNmTMHzjGs6JW1YUy1VG2zs0=;
        b=AlO++66neV//7efk7cS1I9uVK3jhv+Grvj+NvoirJjXPjSjxryki0JakfcJcKOKJqd
         3IPmSnhh1t9PZfCwFTApXLXYDGZPfNmWxtmuhiocPXvaZQ9ylbuZ1SVYdNR4IHI/ihnc
         F93fJlEPativTlXz7qGhD0ALhv9wK3RUvzAPkBqeea8KYkp/+UztUIUHazV2ToFfQ87A
         Celmhhm5mZDD18OWgZ3ovEFBETBKysxUgl7xhAOpnuqNFWs/1xRc6WEBhVxnXjHNi6GT
         dYEdbN0cNtuW1jUEiB1Lf3LfokYLucUv6iHsVxOYo5Sh4uts0lSYsqT9ZMfF/y72ldsv
         UxBg==
X-Forwarded-Encrypted: i=1; AL+hErHHnfpkcfaIMFE3zTkZEypGmsM6fA4KIOOqzbkCCel1MF4QurhsVAzdeCTOJc6w0X3Cc+zxa/TlDRX9@vger.kernel.org
X-Gm-Message-State: AB4q+uH679Duy9tW7bd1PrQi7dic0uSEYbn4nyHZQ5+OzQwoEzKQ34zk
	ooOJ06xnFMmhIlD69s6Q7xtfMXMt2oXKQxvkRvkAdEWJO9CpjYKNp9oKuXykiDKYDvtNQzI3FTe
	TTw+BXgkddW+I9kIVUigTUzzpxjIiwTo=
X-Gm-Gg: AZFdTZeD5LM0e89xBj1iqbX+KiBj9GOAQgk/H6mjrYYBu2dt+r2SG7O4Uk0uRzjl0p9
	kClZ1Tx5HItP8T/IT1WUHA+ApwX9tJT6z/0dtXs8Ow2lep/z4UbtWzRVkZ7QC2RLlkR4YMn1Gio
	CWZ4TRKCIFCbQv9Wf2HDfnaSIk2YgRQaAHi9HFwbGu39LEb4SMr6D6BOe3aOinfHQDg00hSYDrL
	F6/ECRFGfAinZDIuSUxTRjcn+RNuPb9SjQsu+WieiatJGCo4d44egw61FwU6P+h8jWuN38IocQC
	S+v+Ra7cZsalVTgoZK53ut468mKuueSS3ThJVO8vp9+Bf5uNL3IdnER+ynaOxuO6H7qMYQkRpUg
	HSGeRfJFjz6CstCAL9OLug/+5b4inY0ldswoKLNQGmrUrXbplCnH8Wh2ulqi/nBdOxExTlysKZq
	7JV4W7/Pv07EAqXZkFbQ==
X-Received: by 2002:a05:6402:c4c1:20b0:6b7:c8fb:53cc with SMTP id
 4fb4d7f45d1cf-6d2fcc6013bmr4811301a12.1.1798083937951; Wed, 23 Dec 2026
 19:45:37 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com> <ayv7V6zJ4fMbToWq@debian>
In-Reply-To: <ayv7V6zJ4fMbToWq@debian>
From: =?UTF-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 11:45:25 +0800
X-Gm-Features: Aa3M54rurr894B-XTDe9dPlPauAj21FPcUa5FlveJyt_JWgwAXdMZgw5oZNwJr4
Message-ID: <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com>
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, Quentin Schulz <quentin.schulz@cherry.de>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mani,

On Wed, Dec 23, 2026 at 10:18:52PM +0530, Manivannan Sadhasivam wrote:
> > + bool legacy_mismatch;
>
> How about 'type_mismatch' or something more descriptive?

The design comes from the v5 discussion [1]: phy-type defaults to D-PHY
so that the existing DTS do not need any change.

This is also what leads to the mismatch case: a new DTS that uses the
PHY_TYPE_CPHY cell without setting phy-type.

I would prefer to keep "legacy" in the name, so that anyone reading
only the driver can tell the mismatch comes from mixing the old and
new forms, and switch to the new form by setting phy-type and the
direction.

How about legacy_type_mismatch? It keeps both meanings: the mismatch
comes from the old cell, and it is a type mismatch.

[1] https://lore.kernel.org/r/94d47cab-10c6-4ec3-84a0-3bddc9d67f5f@collabora.com

Thanks,
Jason
