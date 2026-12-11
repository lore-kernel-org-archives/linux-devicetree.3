Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998196;
	b=S+7FOvewDuFAnQd8WSOcSDvEXeuKmT80+KBx/XkaJy4lP1+ziguD0ycDxCfzddnayLHR
	 pCXx16C/4/SAUu8iCTCNyTFrJKTVbE+cmsgazYDMMtOrOZThxoOKd6xsnAu/y4U7tR3xw
	 mI+S9XBpTI3RoqFgsZpQsO3ZpYBNIx5Ib23+S73qINkJ/6AdflmfLaIBL1R475GuIJVmB
	 aiODr01TKbLiKl33URRbh25Z1CPUBZs8pPjvxRCeJFNVazHoSVl638zE3o5OUeyuallEc
	 R8FMW4xrWNtTEMShWCvTZIi9PROt/JC0aJHH3ITfQUZBteBPqvDEePh14yMB7Zso0kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
	b=A1cf7RbH9Y9nuvwi9+81hlzNSvAA0x4zhGxSdk1HwWECWMxQiUvRBVrmnUwpYwiIRk43
	 SiX7OCs2Yiod//9+NlvXIoIFxU97n6zSPVZnU1N82ik8iiOfGypNSHVJvsxgNHgxmi1dz
	 Km+OrZC0n/5RwkGlEIYbrk79HzGY1bNHnNzkGs+0gWvbAm86kX+DwjjnS24MCWwCGGjBQ
	 GcKdVfXGqudhT8/lTPh1exIiq1bwLbrGB7fIOTAon+n024jPjpN60lkh32fWipscKMYRH
	 Vra39cp+/jUDUZDIr0d97IoQpdbtE0oY2Dwz4NclL2VBRSAg6gu20GEceYR+eiYAVBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=WX2SNIqS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C80606A33C
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C80606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=WX2SNIqS
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so2141128c88.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:09:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998194; cv=none;
        d=google.com; s=arc-20260327;
        b=lasrguiKxi4J9cTQizljiT0ITOChrYU3lI0YTpTJPhjmJqfveoxnx2csxdVJ/pCQqr
         7z4KcoyI96n9E6pAPCuTH/wAQgUTX2YeNOm1/wMbfQ7FajDy2tnk1dqZPhh3vQxk3iLE
         NjZKBQHi/2IRqlOXpT6d+z4z/ECiRDz7RGFhOGcpB4zv661fBD5cOjNWhV5qQoXiw1WJ
         0+oCUaEZUQSqhbNTpdWXtI4HpGdx6tK6cwAtywlitk0b+Ua6dUF35KaEFYdnTUYQjFAI
         ZEouwqhJ+E6ScKfIiu1V+C6BbaDbgkqm0fPPhR0IKbckdGj4FLxN8xfzCV7R7aYKHujx
         CBLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
        fh=E99OeaoJh+aHGDfFUMuJAv7pDDkwpv5LKXgcy36BAKE=;
        b=Ips8vdQKDm63kUQRaJrn1jP8qmc44Uq4UNXwcHjiFX9nG1EBbG7XOUlYp+jxgWLnf5
         E0bFh5u/K6Pb2FxXsbNDSmuN4EkbEGxKHCZ0AT5vPm2Gs73f17ovMQ/A2shB98prbTc1
         Nrk34TZzKOqhDYFPBJh+Datuyh3pxT5ypmu58CbzY20jANq33mYv15Th+laJ6QIwRwh3
         IgnRl4si2WrQTHYmwGEiw+hTKsFhEBESdYFfR35XOhqFv4MET1TPKSpsDQe8puvPrLcG
         4QLkqv0eflZtR/e7/24PqgEmrc70ICx/G0sOoRDeYls0QFfAA4lOaOYuVZ5LLB0mrzNs
         +33Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796998194; x=1797602994; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
        b=WX2SNIqSZrMJig1q73Vqbvs2lbYT96G7ShZ9bIVvVCmgTqB/Qn+Rs19L9caOF5/VaI
         zxXpL3dgeVJxdPr8xfbqOTki6fbO78xv3nsbHkMpbtFCBkK1bgPHSE3jf52Hu6jtN7PU
         9YTyv6FybttxvlsN/u4uvlL7RFcbvvxBim3N0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998194; x=1797602994;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
        b=CaB5KdgxbcCRc7oj5Tf5b9nE5ZhPehRHKrd0KEfVRLpXFbYUpYjU3QP5SeLubAnNDM
         xljMZmA5sFXEJgszqD3qgOjkrwvqb8e7WjHL+jzZwKdcA8bHQ4/hOkYJVlpJHe+YCL/y
         VOvSnTLbsDlaMk23sbXb8/QWAGZVpCQF+tr/VauzPBCYDk3K4CysNpPZLmtfdv74PHYb
         KccUQMmEPBqgoJPDVNZcCashTP9A49nAOYT8WU5MVEMMb25I4d+EevyHdc7r1pvE6Uvt
         eGcRgGLXwF+nWNsAy9FdMz5C+ZjP1qY2a3WckrC/uIJI+FzfbbuRXj3e6/b/asjXX+A8
         KZiw==
X-Forwarded-Encrypted: i=1; AL+hErEPCyfSWd39ZAOg/gudHGIfde+UXsuj1fybqknMPSMqO8SxFSCAJHdyi/qFF2QBNDgkztma2VC25EVt@vger.kernel.org
X-Gm-Message-State: APuU4Z8SlijZLNWqQrHFTbXjDNZ6E0eZugaX2/ZXyZjKZ+ynSTjvdaxG
	7lZHtkDQRoeArI8TwwpEMPEhbNsInyfAXXNmdq8nNzS9v5BBMCVFkxpLpVGuQ49qm11iT926jVK
	eIjQDL9ZzaMF4U+V9SvQrcBv4xj+fdCXbgK+j41SlHQ==
X-Gm-Gg: AZFdTZekUmxB87IB6d/Edkn+5BVG6q/Nw23q/w4LN0qJZt1fkppZDsQ3HPvyoa1G/P6
	Es5LrI5SwJccBldvSCAXM2ZH2sVJCniYrDWVIefAbmuICQNfMMgbwMDO7j1CMErFzlL7aDgd/iE
	y3KCuuBNSywj7geYDpuL6wnlUWf/Fc+Z+85B2MjuzEwpF0QDo3fW6Rk3hW3dxyUV1liNnhUFtup
	hzwcZWJ1q4XNpSGFmEe0xPbD2J7SR1EgbqEFQ+gwieYDrHLyVTsZfWwxf1kOxFsHWRWF2pGGCrA
	TVrI+ud782a3RfnNHO5JlBHnMvS86XPQTsi29Nb59L+xTgbHi4FyxuXhswq8a3l73P76lU9CBAI
	b6RrxWNVGj21Sp0jretkc9yXtoLxiuRLd8PNUB5oXYcD+IoioxliD5iSZGpt9gRMSU5d9Tjl7R0
	OsHTE+
X-Received: by 2002:a05:7022:1703:b0:1a7:216d:157c with SMTP id
 a92af1059eb24-1b614f23791mr2540825c88.34.1796998193967; Fri, 11 Dec 2026
 06:09:53 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
From: Daniel Palmer <daniel@thingy.jp>
Date: Fri, 11 Dec 2026 23:09:42 +0900
X-Gm-Features: Aa3M54rl0B_KmjLCV537AxXsrguCC1Y6OCHzzGYN0G6zX6Sh9ydrt8s3gH8jZdc
Message-ID: <CAFr9PX=bnNzVOozQofh2F2UyNAikQvizZxa=rbF088jyEY48nQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/9] ARM: sigmastar: Fix DT warnings, enable in multi_v7_defconfig
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Russell King <linux@armlinux.org.uk>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Angelo,

On Fri, 11 Dec 2026 at 22:58, Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> This is v3 of Daniel's "Sigmastar DT warnings fixing" series. v2 has
> been idle since January, so I am reposting it with the review
> addressed.

Thanks for doing this!

> I am working on the mainline support of the SigmaStar
> SSD202D boards, like the Industio Purple Pi R1.

I'm not sure what parts of the SSD202D you are using but it's (I
think) fully reverse engineered now including the DDR init so you
don't need any blobs.
Maybe we can work out the bits you need and split them out of the >700
commit monster branch I have and send them first?

Cheers,

Daniel
