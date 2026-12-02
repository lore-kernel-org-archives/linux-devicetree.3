Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174182;
	b=PN24GI8DXDwubdQrT6ai2M+PVDc7e10EFYpvnGxOep9SANtGZuVLv6a+5nDnhHNRKq+W
	 HARSNjfoeAef0Gub6m2NtpIr7QJwxuHjpkSSFbfL/F0kWKbqceO4uo5HWSv3MoXsBu2Bf
	 1U1uhEZCMHgik+Xny6MOgxSJZnYmB0svJNFXMnLAsT93oiSYx39dFPXMlJgGVE7tlLV//
	 ODGo7qpUl7ho12ag0MXPstS7LVXUHUgB1cBvMHMQYZDAY8SSYwwKvNsTfimxxed72/THB
	 7y82OkBzTAUWu4at+sJ8j9l2buabMnwneWyg/S9FHY7aF4tJxxxN4PweUilpvC9BKiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Message-ID:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To;
	bh=WYliAX0g5E/3miLNcEeRkUilb9aTyGr0zwblMMBX7xc=;
	b=35vkiV8nVwFFSCFsqUm0Sf2qx4ncHdA96t+fqUp5p7w+/gc5od3dyYiDGA7h4utAhLnP
	 6VXZn//G5nLrZCmfQFzDw9XO9DBKDS8ZKqmpOVNGwmGO2g91EMFiUbcEDzJqcyn/6tn8v
	 LObzsynZXfQADyDOVWjGrhM874iQEbyBfQBuBo/I7UPKsvoQb6Ya3fHaIC3mpjCNBiJVF
	 7qfugyCgqElEzMS063j2SRdGi6AijqPBpvomku55TTetuBI9wgvy8lCFWpgEkyqFB6alU
	 LtHX1oUN48am6iSGdhomDZIcGFkWe5egS+/2vI274VecXYnmdLk9e6A7pfxzcgLosEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZfYOtTY+;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73253606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 01:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73253606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZfYOtTY+
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so5865175a91.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796174181; x=1796778981; darn=vger.kernel.org;
        h=in-reply-to:cc:to:subject:content-transfer-encoding:content-type
         :mime-version:references:message-id:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WYliAX0g5E/3miLNcEeRkUilb9aTyGr0zwblMMBX7xc=;
        b=ZfYOtTY+PU/0FRRd+ZcAmGZZNcBoyFEU6conualoosjPSFo/oIBb5l9BXHRW7qgWmZ
         RHOnJR6n8FrFRBTZjT2+aH29ShX3Hvikzw4FAI9baWewVwSytuXvJ7eHSBQFjqg7VDWd
         9nxJaH1DWFnnMvrGK1acJ05RCPLefkMKH3hiE34Wi7m2WvtSE+nWFGmOu6gDk+plXL1g
         uodAlJD6D6jxf+XmvS0PwESh7b1AxttWo+dbmFeD7DrH2DIfqE/dhjY4+xMAyWiXS3R1
         Z3hl+ST/Jbp5OEwTA+/yU+hUgv3vtfXUHAb+WSB4cABwMdAWnasSAEHQ8YbXyZawNopC
         3oww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174181; x=1796778981;
        h=in-reply-to:cc:to:subject:content-transfer-encoding:content-type
         :mime-version:references:message-id:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WYliAX0g5E/3miLNcEeRkUilb9aTyGr0zwblMMBX7xc=;
        b=QHEUXEA97pa9rPwnD4BWmB+mcu/PIH3TNU1+pJARQAKFamQkpgCCBm/Y3w7BBzxNUD
         unD3x8BDVB1eqGMXQoQjmuDTR0kvsE6MNmAoZ4JYjaF9BOC0lVuMrUi3fH02XwvFWpDZ
         8ON6T+sxHlY5tte8ug+T+PQBLH+VLJQqkIw4AY/GkIeTufDHz3zmjv1rDopQQUFmdW4L
         uxVtvqQl+ikuyolsm8JPkqfx5HasZNg2kkXCvhDNy9e/+mgOssRb+DGWRU17jcBb1BdC
         mJLVKzmo1H3K9Cec9rH+VlGYddffEmq6SDC84fhaxAalt8RwiCBorRVGemM1TcwXrREW
         Cf0Q==
X-Forwarded-Encrypted: i=1; AL+hErEIYW/n71Eq+ZxdSCsMh3xgnx3KmfE52WNGDH0jMgQr3o/5O1oWcHpalATmLMacS8wbsMICekKRogMe@vger.kernel.org
X-Gm-Message-State: APuU4Z/73xEacGAeiY54s0ObBHbVsvHTxyz3ID7hc1A84T5e5g9h0Z3U
	/YtfRUJKQdV8gv7bSPxfgQc5VL7KUMrG1zISCUZLQ9PfYXEdUpcinnohVRaQfMfRwrQ=
X-Gm-Gg: AZFdTZcO5VpWtGhmjtx+HKsHHbLijTTM8ubF3n+hCdiuMYf73EIHXk3hUJebnXIkQfy
	hsqrYp+DZSvQk3SK4CM8Q1DOpJ7/GuEwpTd6RH1X18ciORP/qL5WYKX/F6y9pXJf+UfVlJGgOaf
	rypDXqzUrj9ggi5zDLZNzVdBVShob9adWVqfs+BnZI4Gtbg8Z6De5zNxMf07nydfcvbTvO31rGy
	DB4hM9ZDDdabFXAvMk3+drlJJPDrEl8qslzXvMte77pdTxbpwtmC/UeIce2klhXjr5fYjWX6caB
	aHChJhAlVMGfhUjAWfbRfNk/fCQIagNZJmN+WM4YQk+riRMu5DsgettPvVAarmxUQjroUbrvCUx
	4RsMiw3KZvV67udz/1f4f+iNJGQqhRJWDdoxWPI4BbprZcSXyO2luL5SKYCVwhMiMv8Gmt/gdt4
	tbbMrlaZDTrNGVh7BmugAZwHX8l27qE+CguI+8Flkp/cxgkRrI6n6P7ANDCW0GzIKbT5gU4LW+0
	D7f0XK6mcZeU8z/x6BNghjsctKLdea1gJz0VG+Ti3/ZVWjMXTN7p7n07dAV7aQHBMjHKLaabgsk
	AykJhxaPpDQIgII9ho537wdAmQ==
X-Received: by 2002:a17:90b:3c83:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b5aa21c791mr2796372a91.49.1796174180713;
        Tue, 01 Dec 2026 17:16:20 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b41ad0a34asm59790251a91.3.2026.12.01.17.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:16:20 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Tue, 01 Dec 2026 17:16:19 -0800
Message-ID: <20261201171619.4193809.khilman-81486b70ebc0@baylibre.com>
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org> <20261102-patch-ektor5-dm8168-dts-v3-8-9bd6d1d128f2@linaro.org>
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v3 8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
To: Ettore Chimenti <ettore.chimenti@linaro.org>, Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: Andreas Kemnade <andreas@kemnade.info>, Christopher Obbard <chris.obbard@oss.qualcomm.com>, Roger Quadros <rogerq@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, linux-omap@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261102-patch-ektor5-dm8168-dts-v3-8-9bd6d1d128f2@linaro.org>

Ettore Chimenti <ettore.chimenti@linaro.org> writes:

> From: Andrew Goodbody <andrew.goodbody@linaro.org>
>
> The SD card lines use external pullups and so the internal pullups need
> to be disabled so that they do not cause contention on the lines.
> This bug was revealed by correcting the effective bit mask of
> the pinctrl device. Use the correct macro for DM8168.
>
> Also fix typo in comment SD_DAT2->SD_DAT3.
>
> Fixes: 86800ffe84055 ("ARM: dts: omap: dm816x: Correct pinctrl register")

This commit id doesn't exist upstream; it was probably from a local
tree. The commit with this title is:

  158ecce9c32a ("ARM: dts: omap: dm816x: Correct pinctrl register")

which was merged for v7.1. I've applied the series with the Fixes: tag
updated to point there. Could you confirm that's the commit you meant?

Kevin
