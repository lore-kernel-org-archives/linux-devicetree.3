Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455809;
	b=KZMGyJTJBFK0zctpO8NyLTHQgrFV32D3tN8I1b68WShoitasSFFLWLaLKUaxXnkaa8m3
	 JaB4yiZO6f1YepT/SlmjKjdXrT/xXnfPuna57xWHz8ykUKrNK8/gXkX24YXPHi7xYv3/S
	 QMp9RXeMrkQerVHZaUoL+r4T7BaHwNIyEDSS+QADuUI620t8H2drkYIJgG3gw6lQDUtdT
	 ZZVJRPDD5D9FLvp9D0/4lA+JiSHvDYel0shh3/qyIi2CBe5P7yrv3NcRBKAh9k95/c+je
	 +K0IcmFm8nLd4HmW7+9Ejbe84zHuTAfERIxe1xTmqR9Ol4A+yRyPtdyW66XZLrfa+NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YgMosoraTxrZ17ZqcyOwLmXXm/oZKVpD7ZCsHOKe2F0=;
	b=hnhvZqx7A9Gc2aP8UY6p7bN9/Av2aMfmcrPsUMGOJ0CQLnfv9HzF9L0jmuT6YYw6Qm1d
	 kkqHzN9XCguNL3bYo3eptv+O7uL5ATaQL5PWYksHCWGsy24N6fS6MsDq282dA+gtYfVS3
	 NFpvd2+lYWXoHAxVUBEb/BvXko8aNvUcslDlZAmH7LwFWp/n0i0ovpOYpOvyzmk87agbM
	 5tf0aJzuRAhehPXrJEHPahc0wJPzK6ONoTVKInenNgHNGy9Xi67FvtQ08VWW7DV9XxlIK
	 M99RCAS/0cIPkAHSxNWeo+r1lMQ2ApMJRJzs13XbubFgm0xQQIsip6YuUDFF2owDMNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZPLuH0EV;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04814606A6A1
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04814606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZPLuH0EV
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso8875a12.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455807; x=1798060607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YgMosoraTxrZ17ZqcyOwLmXXm/oZKVpD7ZCsHOKe2F0=;
        b=ZPLuH0EVVW/1sJAhHQyySERLpu2wRAK4W3Bz2ND0HE3wWmaGq7Gnsf60s6ubqO5izU
         1sXvSMeqUNSEF64+9wgZG+C1vohde/PVOcyox/41nnTCsMruNVwRKf5o0nDwBp5UvNW9
         G+rOokRBQ2Gow+tpWhEGLtf047go8KlAqwoedCPwtnkFzmN+kIEgK/GKD2g7VKCC6K0Q
         pfxYfDg1JKo4dDy5iGMLlK+nmYedYaMIfLxgN3LP5sytwisSlQpXks0R4Og+SGDHhRCK
         wYMn0oxHSGvVHi8SE4gRdQA0LY8//mJCRea2Chjs/0wHkHuIVUktoWZTbs77wRHzyTFm
         hOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455807; x=1798060607;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YgMosoraTxrZ17ZqcyOwLmXXm/oZKVpD7ZCsHOKe2F0=;
        b=wUOKQENg69EcBJdju/jdVhou3wq3jPhgnxnky40YDOXGRhSqkgpIW8rEmlcELJBUX/
         8F4UA+rVd5lc2cSh7PSCTT57aQdLj2E9i3xbwvgDNXRjTwCuq76kDyTIt3EeUkqzXxvR
         bPShCEThHGmvo1A5lGncG0AbnGagA+WR8x2s/3PE7MR/a08RZDDYiOEEbYFr/AZwN3lh
         af/UtDM+g1vnPBBagLXawLo6CtmhQYwE7gJagFy5/IEbfJe9mkjvXQoNGZJeYDdDu+r2
         M+ldkFICIhk6chHYqyNRRfMJsP3uupYlnJJotT/R7TsJojkagl3gReNFWaeT2KbiZQVc
         xfZw==
X-Forwarded-Encrypted: i=1; AL+hErEA1vPm3XDuJ/vXAYsUGM82N69ZzbjmRQwa6gMqh/vil5XEP0FLHwdm6jUnqHo2LG0kSjThVBAZpS7I@vger.kernel.org
X-Gm-Message-State: AB4q+uFUsh75Cgv+LQucvqKxpPiiaBr+nRKMLQ/acIor0SuFWMaGbkfW
	+IuoaFuNV0AbF9SWCRjbJbqbB9nI/HEGcb+gIhKjrpIMOGEyZTr0B7um
X-Gm-Gg: AZFdTZfxP8NKSNaUGYw5OFTsS7oaY/AD3Z/KAgcNHmO9pGsMIxEiklSN9LP8jHkqhmG
	X085G89F10LoCZ57aAT7QAxmibvHAHwypOP5B4m7eCTF7eG6ll5SXU0VjDhAS5wH5S32u7jksKs
	dnNS4HvboMqTgLBzoVUD0O/uK6AaZsEBzDx84a+kLKc7q6LqbTToLgjOd61RhO9lOd8CrdJx5jD
	mEkkb9K0AggPCcj0Rlrgbrikv8mg6XKVqPBVQua3pTyzLUQpKy9eOrm1xjWyKClpf3QWc9sy7LQ
	CNIMneKxQaL1uOfGpt3jslbqfOM2qXwt10ebPFghluivPfgKdWZVcFERafeji98yFCbaMApGR2w
	KVSZVGx2VS28qFgUoHEM2nLkS+C8ajZBnZ1E2jhsotRWDZjLft1QzGisq83Y3VKFJo4jaFUaPfQ
	PWcOOlnuCSfxhsXt5oLKzR8p3Z+f7l1HTHheD8leVgDA5P8JzcvRHKCsHg0QPkZuNepKZ4IAqdl
	9sUWfRTiTUXkZLHXhP8fIlbdblCAjXTz8AKZR6dYyKRQRUZBoumKRLCrO8cFjElxeD8kMJ8JSnd
	8Yadw0VO0yCBFqY7stFlss2BN+t3kLMzzo4fGoOKkuymel7s
X-Received: by 2002:a05:6402:42c2:b0:6ba:4ca9:86b7 with SMTP id 4fb4d7f45d1cf-6c961ea0dc9mr2689720a12.21.1797455807166;
        Wed, 16 Dec 2026 13:16:47 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2113024a12.20.2026.12.16.13.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:16:46 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	zajec5@gmail.com,
	johannes@sipsolutions.net,
	arend.vanspriel@broadcom.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 09/10] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Wed, 16 Dec 2026 22:16:45 +0100
Message-ID: <20261216211645.225059-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSXgp1RWbsW+JUeAUB6p1Wvk5mDf4iLoH132TRFjcYxyMQ@mail.gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com> <20261215223908.177979-10-wafgo01@gmail.com> <CABOQOSXgp1RWbsW+JUeAUB6p1Wvk5mDf4iLoH132TRFjcYxyMQ@mail.gmail.com>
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

Hi Jie,

On Tue, 15 Dec 2026 23:27:31 -0800, Jie Feng wrote:
> > +       if (fgc_pulse) {
> > +               udelay(1);
> Existing code uses udelay, but I think usleep is better to avoid busy waiting.

These are 1 us waits. Documentation/timers/delay_sleep_functions.rst
says to use udelay() for very short delays; usleep_range() goes through
an hrtimer and a context switch, which costs more than the 1 us itself.
The rest of bcma_core_enable() also uses udelay(1), so I would like to
keep it the same here.

Thanks,
Wadim
