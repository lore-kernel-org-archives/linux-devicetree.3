Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698748;
	b=HEP73hXniUiy1ca4TUK6KO8vuLje5/y2dmDc5ylNTUfq3RYkIsKiT8uhoicwfFGnbwrk
	 mNBI7yy3pzJC9W/3ZaIE4C+iEuC7XtoeSOEf0Ygaw+8HzKKmZ9kcS3LFPci9TYmztpcwE
	 t31mAwL/V0G5EkH7CsvL75mk2Zwp6qnIOGzZSw3FKbmEKXxFVB0nIHAUPDjiL2k2eRRdr
	 PNceucR4K3Kzap+8RjXrJIm+0iV1VslE5QZfAPo5KMhVNKsA6meO26OfO8+KqYN3kXXuT
	 55EGY1PaCJ29HgQ6lY3V7tHuYGrFsZ4GT3+VdIAB0JyT2EExJtMcnin08ehlWVaVwwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XOBL10S8ipFqsIMvV3QR+cHbrUZuRmzZ7r2b5qbiQb8=;
	b=1E8cAoAG8OAxP2LhZ1UkaV5Tua8EwRZjxUfpDwE3vj0LQO9VZX2m0kba1AEuJEp3goJ+
	 aZmpoKdnzqp5vy6Lmv+NV2tQIZzJI3Ziz/eVmNKM97Q2jz3weAOt0wE3WPjP8GVfEOjwm
	 amg9L/c03n/oUKGjYUd3Pa+Rlqi+qMbDSo219W3FLF6EfGYNZvp+RPYuWItmN3Fmz4KL3
	 07LdDJ4K1Q/dUnJ6wdTMXiQWVvyNXWCG2+kQpQo+HoDMY1FGPDb6qZsex8sr31L0NbmfF
	 PliZycRwwIDAFXhvkx7Hd4T03mHzWJnlgrMOp5zI+pswmGeEZ7PuLQUjzc0i+ndt2hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GaO0uLMe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D97606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D97606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GaO0uLMe
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67da564d9f2so4526444d50.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:59:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698747; cv=none;
        d=google.com; s=arc-20260327;
        b=WRSp0HdcBU2C5UuI5CIfsi5IqULUAVSkUXtMb7z7KAxxcc4ftfchD9Pk4kuVbh05kd
         v8wFanq3ls4/hCR7ahwaoBharFqJUlUy76OlqjCMZK/J09LmR1RAY67QG9P5Sc8XllbM
         60PGf9OEVN3rGOV0POhky7AmRfV1LDqSnnM8f5gEj8/0EDv9JyxnBSPv8b+MnP4ahFJC
         SPFDmdLNIXdqu6PdcfPeswed7XVWaHqTmc1mQswABm0F1enO2Vk+wFiDgqykv3Ws+rOx
         qzgpvzfZHcw93vPmO4+/7KtuuRiDXuILv7P0yw7wCCja+0LW+BYWk9PLNLGnhAaHPK/c
         w6LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XOBL10S8ipFqsIMvV3QR+cHbrUZuRmzZ7r2b5qbiQb8=;
        fh=61pEyRGQWXdvwLxGcvwPuxSBCWmwHbm7ldu48yIiSE0=;
        b=DZOJtNj6dO75EMxG87QmaACIcu7+XyJsIc9H+d9hs8N7VE+S4wst2KZnBMOr74c2v8
         GEncppGV+s/5xR2x/cwSJkvCZYjTKEtNL5jCq7ZUAV3ywynrV+OXn1dY273qrpzDcE5L
         a57q24eHyZD8sQRUbh/6dcOKRf6zhJgjBUm++PIdT7bkHxsSg6qqCt2JUHbElpSfewpV
         wT++CuXXPadJtgek6frKBYx7w+f4PS5n0Nz4QME8aQ8fia/7d3QcwF34/hoEJBWRccmp
         7Jrt6oqf34Ui6soAjbEeltm+6hNmZDj+Hw1/m9up0Vlc5Sl7kjF5Q/IfN906V8JcYEiE
         lbBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698747; x=1797303547; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XOBL10S8ipFqsIMvV3QR+cHbrUZuRmzZ7r2b5qbiQb8=;
        b=GaO0uLMebERzFO6RVtWwjy5tLY2Qu7Ie9RcLSA3CgwUriaW4czHqrMu4KZYoaXJYsh
         biP2hzwg9+1TGfTY3e0jpNS/B5PAxKRsmdACDWSC/b6xHfEWm9rAA7AAgxv2bVgG0DOk
         ksKexWjUf6tsuKihR3wWQX0p8BxhptpsdjuMuPHtK0HiNXK+Z5aSgJHT+jcfk4vmTjaq
         xcXQQME27rmw9F/h5JPX1ADw0hTa3e1+BjCOY9NwNvyw4XvkPD6Rz0FI08S6z8sGXkCq
         /1Up9WlFxqqBg+T6c6yiJDG03BxJy2FCqNJEwoRpGxZLBK5Gvy5KZUN0dUTWgMLy2SUV
         amHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698747; x=1797303547;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XOBL10S8ipFqsIMvV3QR+cHbrUZuRmzZ7r2b5qbiQb8=;
        b=MvDh1+2ungzre/H4OgBTsQryN2/usCfmzGQGCd3F8C5s7RHWvFEQKMqeEOqvA5lJdT
         Ma+9qAe6RMWo850nY4OUQRCc5T2azcTtXuzLVjaPDqlnUxof9gTcQfdcOzMM4qtj5n5f
         oiWc0/HPPCj70YEG21yBgxY9GvFPMnUklyvLDVZhmmdMeCLnGyBNX/4ICgkOpX5pyuPf
         FhKKxlxOIpX4dOzDnoxVw++KA4wZBecDAWvxSFzFodYW8kgxWLQ3Be6a3hAmryeiGGGh
         Wbd4j4uGkasdzz1rU2K9w5c5lSKSw7yuV0ZvLo64u9jcjfUEBaCm7VW9GSdMJaJG7fXS
         r29Q==
X-Gm-Message-State: AB4q+uHu0ovahqzsYOrdaOZ1Nd8XUywS16OieHYvnuIHmTh1BhJ2vnBF
	8U+egDh4IF6DVFXZTrWC671Z6RFrMnl03DHvL/yLwsglYWuCqZXxapYariN/MdhfZ8sN0H8m3Wv
	GDK8ci+lpYlvsWixyLOVuNfuzuoBjEg==
X-Gm-Gg: AZFdTZe7Am0KfUh2Q6tvxf8x8glv3jj0HZeu3Whyi8VE3FdPaimqoIZCn4UKta4MYEQ
	tYDvC12kIUH9POkYiGckWBKGc1yUJC2MLPXSG1gkuU83bq/LkZAQ6Q0pB48bltjwGhUnwhas7II
	nNR36GaapaO+BWTSB0XU77GGN5TQXMSX0l3r2+Oaj2zHo55tYESLVDOsV3s5t1XS9MfbMFtdlVq
	5nK/OvfTHfHEwnPSfZbnK6DChAr+C2aaOY3d0p3C2BmAA3qXXRUGxsuMQQEjrRaEVupJFjsVb2D
	aZLTcQSkJ7OMMw0C8Gq+42SsJf+LY/MI4U63KQfwXmUJhVPj4gnqhhf8W10DVMRe5NEqpNnhuam
	35FBibkIkoqAtp6iQDghAVc2RSrbbv+x5TNj6ZxZ4+dJ6LYMnve9QV7lJrM/oivn5kSy9pefsYs
	sjbGB112L2F34Mjbc=
X-Received: by 2002:a05:690e:1916:b0:67d:bda2:a517 with SMTP id
 956f58d0204a3-67f7246f7dbmr5843399d50.90.1796698747337; Mon, 07 Dec 2026
 18:59:07 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
 <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com> <sashiko-outbox-255641@kernel.org>
In-Reply-To: <sashiko-outbox-255641@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Mon, 7 Dec 2026 20:58:56 -0600
X-Gm-Features: Aa3M54o4QSeS4gEaYsMPTv2MtH29b1UtZAdPsObsk4lLZKSekbaaV2EmHl3G0Gw
Message-ID: <CANxy8yS4VMuAdN51m85RFm35QaqkVN_rfXbuZPeVfwJEekB_AA@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 02:31:00AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does cpufreq fail to probe on this board when the root compatible only
> lists "allwinner,sun50i-a133"?
>
> Adding "allwinner,sun50i-a133" to sun50i_cpufreq_match_list and blocklist,
> as done for sun50i-h618 and sun50i-h700, would let sun50i-cpufreq-nvmem
> configure the speed-binned OPPs.

This is already handled by my cpufreq patch (applied by Viresh Kumar)
to the cpufreq tree which is also part of linux-next.
https://lore.kernel.org/all/20261104-a133-fix-v1-1-d0b5ad3d4c5d@gmail.com/

Thanks,
Rajan
