Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798645381;
	b=WmlkMw29l4A7g21vJx5MBN9Ms6oRnmiLcwzM2r6eWXHHTj6SfxUtx2WPlEEOPko9xRcZ
	 Nw9Pjhk/64APreyS9ZrdKlXye0tKJc2pOIbqpJ9zbd8tc995awDxipUm7922t5Rj2lD3N
	 ipR05meRF16LckCUIdvgFGNMIP8HySYHdW2JE/qQMYkfHecH1/yUmdpKmUTzoLtZanyKs
	 hqEwSARSYC0FAUSC8DZYyJIRNk3H57U6ACimppG6TKPlIjfihS2a1+df2LnT3p5F4KwpQ
	 tuu2xLcxZ5Qs34z5fvrGJlpLRJbkej/6afbuXwHh0IDaqTEiShRJm5EWlD0GV68LeJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=c6RYmv5QmCGquM70SHeNxv2gmxVkl2hZYpiVNoqGilc=;
	b=kUeHjzC5mWi/eO9KR2cOtNhQ4UgrS4tJtCsqXWzFHb89T2QBJt7JbQTAkj5GwoeuvVUp
	 YPfqAElSuMhta7g6YKZZUJ0RgY9SSpd6EoDpRIOhMs8Ca8TfnpDlRefaGKQnpjUCxPeL9
	 +GSe4ouFBjpUCp1QXC3NolgS+yj1FdNZTT9sJnrUfuhMFyy/gjvdXuv8acOzDNel92u68
	 vhEW6U3Yb6V/Jx8hSVptcSy9Yyu1RmpMHJeUQaIBz2cUlAtTQM2HoEQ/e/aoz29quQHqo
	 i6OlfbydUUiVP7v75zTYZo69q+Eqrkh6Nk+NYlmY2pSIeOIDkqF5ID/56PPg7zR6aXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfaLQKw3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B527606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 15:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B527606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfaLQKw3
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so100382a12.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 07:43:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798645379; cv=none;
        d=google.com; s=arc-20260327;
        b=O+hBnxx9CZ3TAsNH6VC2zhZcbGXDqgBNdE/ZueW1Stx73xrj45O8nqe59vjC5cbgGL
         h1xtNNmVP1s+5LT3l+a7vFPQPWgrnc8HmoQxhJRPBWO/Sj/ug55yaTkcphIDDE33tW0N
         zEabv8uN5aS98ZWQFmsuLaRE8jt4dtwGc9vV8EqTxMqEoN32hC6klWjUCZuwL6qc+q0X
         807PDQdx30jhCMLolJYWAXV6xqEgrU2uNGkTdce/HcJ2Q5dVChR6PpjN8CVQZe3FJtUU
         CATdDPFtq+0+vngVMJZqH1G15dBmf79vFDpHfZFXKkgnHjFkUkNq6VBfCrXVGfP9Na5S
         CuKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=c6RYmv5QmCGquM70SHeNxv2gmxVkl2hZYpiVNoqGilc=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=NxO/05mkaYiYaJdPqN2WMJjSlobuKYmBqA6PYY3aYc/4lWeVyGcsSah3tn6GSWi9r6
         nO7YAK/6I0GStc5rCK8A1eyTgFejCmSgwd2jGXbXMQ7LyZn5DscTeqWty5e6X98nsY4h
         iUd0TgmEtP+ATwE+RLiL+AE5uJaBK8B6UEKmwNHP6slFWeSURlLxC8cSFYVzvj6TtXuq
         6f40prUrPfZ7pG3D0svNEAAOA1jMsxLfWmNBVeinV6KvR61Y27ERXgfgrZ7pC83bE4Uh
         6tl8X7prMfnfj4JNh5jTkSmGzFUzmS0JFwbalbko04g1JmRogDPnZ9XSKUwA8fPKm4RS
         egUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645379; x=1799250179; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6RYmv5QmCGquM70SHeNxv2gmxVkl2hZYpiVNoqGilc=;
        b=hfaLQKw3yeEj5hkLICnVnoLWA+Xs+hatnSs0paBqq9fNpsa1aqYk+FesN3zmZCtCIN
         zdn26mmNP7EBgASNXdV9TgRj2Qujx2xkqqdrRfglHFbrGSqpTCCW2i/BVuV8QgKxkvB2
         iWVHJexqyD4P8GELzR9m0J/PpjqHm/BPFZq5jf77ek55O6KzorSpvMs8u9WSLVJHyvGS
         2rmyQF6T1QjYMBDddbr6KBsF49gbyZcUsrqeP8d2RYpuZWyvcl3LHZM/e2dcHUTcWYW6
         TWNWOcMf/jUlJEwZUHjTb3uVMF+/bKv4clUZzHc0dDoKNVuH0uIxUvvgLoGERdkK5bNc
         UKew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645379; x=1799250179;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c6RYmv5QmCGquM70SHeNxv2gmxVkl2hZYpiVNoqGilc=;
        b=EMM6tNmxCmBW4uR2x2XEAfBqAnXLlIkFv43d/Wy+mtKAQ6d1o21NE9X4fygNhIbRhP
         WxnIFzm8r6Y8sC4YMEMYW1PP1x9RrJna/qI6dFybvbgNHlRh65T7qd1T1c19XAHGrbYG
         M59ZZX4Q1uzQpzValHWu9DomDsRXyyQLaz9O0RKTMJlYRCezbFz2Fmxv488yo3VYb5I5
         xpONcP3YGbn1P6Eiz7218bL17Wl3M/xUnW9whZhh1/Os0wAeryCjI6YIuitFEUTap8Sl
         HMpnQrwIWc8ONFO7z1ya1wW8UIsrD38QGsXboXVaNL678uTIepXr4d89WgqkpF2XP6Q1
         UhaQ==
X-Gm-Message-State: AB4q+uGKLSG336Zk1XU7ZBttRL5WuyIetQDJW5cuief3tsQczUuUunIb
	7pLHV/wQL4wapPfJaXZCzkNQ6h9Cwn17gnV1vVbZz0E6aWa26bdGswf6OjESZrajW4q4HeU8s97
	/bfltMi9Dg0yYiN3BQsrGaLRqWresTkjr6ranJWpYZA==
X-Gm-Gg: AZFdTZc1ckwP0CreGeDgPcZ06ZrWwIeFE4fuTgr2asgSyXPfIcxTCcVIgofschCR65a
	IcymqATag3akBka7q/ihbNj7+W2b1Pzu6q359e5WY7nx6w8eoBMz7A/qRXoxEwzOO8D1FAI9Ubb
	W+S6Oz65nigmk7FUiALzf5785VTB0DFVK8zFXWTYJhUlRt3lXQtiDPGe+0DvYz+VzL+DVJCiUxU
	pzIqJPC7qn5UClmCAKcVobcLrIwM4f2xvd641BySjgmOKVKJMuVnJmUVM6F3Eb9m708drHCTMoD
	6wc6w1yV26ApXPSplxs0yGvlXXPnEqXckbvwrDrkWs9IIR/gwNHBNT6ParfQ3XJfGtqdbr4lAnB
	giRsm9IP9ua64ydYt+G3hHLKLyCfdYuOiDmsTOPPHzevbXXGEM4TsWwDKJLilzxnCbkckfM9x7N
	DNUCFmVCq1HzOfgYDbWPF/
X-Received: by 2002:a05:6402:c303:b0:6b7:8b02:726e with SMTP id
 4fb4d7f45d1cf-6d266a8e96cmr10689773a12.18.1798645378620; Wed, 30 Dec 2026
 07:42:58 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-8-jerrysteve1101@gmail.com> <sashiko-outbox-292487@kernel.org>
In-Reply-To: <sashiko-outbox-292487@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Wed, 30 Dec 2026 23:42:46 +0800
X-Gm-Features: Aa3M54rE6RogjRD9ZMEuVuyCYFsuADSd2qcFGyAl3DlvYwpdg5a01s4-UUZdYdA
Message-ID: <CADOC9A9psfHx3pWB=B60=8zmE5nzXwQT_UCOce5r13H-riSKYA@mail.gmail.com>
Subject: Re: [PATCH 07/12] dt-bindings: iio: gyroscope: bosch,bmg160: allow
 falling-edge interrupts
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sashiko,

> Commit 1f22b1319a86 ("dt-bindings:iio:gyro:bosch,bmg180: txt to yaml format
> conversion.") only converted the existing bmg160.txt binding, which already
> required IRQ_TYPE_EDGE_RISING.  Should the Fixes tag cite the commit that
> originally introduced that requirement instead?
>
>   Fixes: e8379e05e811 ("dt-bindings: iio: add Bosch BMG160 gyroscope sensor")

Will be fixed in v2.
