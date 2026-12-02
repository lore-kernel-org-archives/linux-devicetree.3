Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216842;
	b=oTaH1/H8JQytdtn5GgZOvWEOIHbA47oLn9/Kf0Iv7riAXrZfyUjYBUaWtAi/c/xwMaJH
	 eAEF91xp1pxE/4aHXPnHERIKCUbUbhlfMw6pMtngDzDQ5fC6Ya24bzZgbGQHzGyszvFFO
	 CN0H9JC1EfWNjQ8UUv98AzhYivjZ/kFcOo7GtkqK3xC2KZCkDIawGlBAbSTS9n2IZdY69
	 1HFxPrsIevGR5bBN5pEDLskEhy85Zxo7wYAbpyIL3JizGMkThBYEoYY6NzdaYFlP43oGi
	 Qpn+iruvkHkzkjKvvW+eK6sgGRVUScWUXEpmzOekE8KNUz9XBEecvNhDYLyB1a+rHew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
	b=AeTNnpLG3I/UztDUW4q1aezKR/a1L1SuacP9Y0E6nwcGU42WrHaqWVPAtrV5z1g6hnQf
	 RQeoy+eE1NvDeEUgHMHANWWmgdbXuRCx8FuzQOnVQMbBP6JEO8bDMyIJ5HumQFUtzGm1b
	 rIu+vPuNzlxqJnOPMovMTVeSrucepZiB01sazxfdIU7oBvEwkzOtlkg4k5bvSLkvecnAX
	 okXFWzF6d7KCP2sIl2kcGNv8DXcimrJgdRZosmkJEQHUXeasPI6w2EibqY8/OMBddaTZ0
	 JY5mtpk9MVZASO60n7YBQf4cwCpmVtpiH4KhTmDPbsuLkdrBtIPJvG62Zv+dpmZxabQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KB8AETq4;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE25F606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE25F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KB8AETq4
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso33635615ad.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 05:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216841; x=1796821641; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
        b=KB8AETq4kpcPU2xr0922Y2MnO/5ZzXRxogY/9O7jHXO3LLH8DxMn0pGh/iHJZDfZnM
         8FHYZF+OOLkNiQ/BZUDJr7UuBYC+6xATdLBj4EUByRVtyYOsYCIyrVKq038Qi/r51bJj
         LmKsJSHCWSnLzTEwVV5vBwiu5lBWH7zwn7DsmM/kqhsJON2fpc1pdpSRZ1HFm0MUTaLX
         iqAgr98ZDvIeLnA8+WAxp9FVOT+5hDuxeKpeARuPY3e6XYJV16d0d3rD5kDIy7hoax2/
         9sTYtGT6x7Bsc+I5DVT+L4PJKizmutk9UksnxyjOMnPLBogvEteMwDiy+UlSw7GU/7m7
         xbuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216841; x=1796821641;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
        b=CSm0Q8VZ2DhAjKCcefcIJEJ+hNuyl0zLzPJL384WSEfNYUGKwmkYJzDoSed2hXB8tX
         i43JMDEASbtxFs0bQ/CfL74S0hP8RzGuw78T09RIIEbPrv6BORqtPgUj4+KZDOjOH1bV
         OUOxrUvHuxKuASS/kfJN+UoNRatEU3SQYFfDdR2dAsQg/WaRaHMmG5nHp3InaTsJKDk9
         CL0nrBMoB32tp90X+Ljz2fAWyJEgkYIa3dhB5lJ/BLAS+jS5VGI9rz7zcNVvU5LK1hSZ
         uymnJH4IEMwMoYLGMXEYy+7k6+dk3TWaW/+nebAs9Zcma9eI4FsAOSp5GHBNAOoF00Lq
         55PA==
X-Forwarded-Encrypted: i=1; AL+hErGAczVNIICKXF3AUcfZMb04GtZbBRV2YYaQ9PnCyYnQCf91WsqJ7Un1Eh6ocHrWEHL3YZe0S8swgaPJ@vger.kernel.org
X-Gm-Message-State: APuU4Z9pfxNSpqemIASZwKT7DnJszgDzjG7lNP0FK6HIeUaPJMXtHz18
	M3IbcvlYnLzzNE4F3EQ50ejWvOCxaSliKFxRRX2gNnLpX9kpLtz4qvv6
X-Gm-Gg: AZFdTZevkRVotJtT/G7pUVNRUfboYnBgLlPxMYYt5vks7gWDNarPPeYqHvL0IvmNA5t
	6XrpfpA1yiZVM5RAtnvYp2g6NCvX/R2hwBlJNDLxfLyAi+uO6kSPrMn+m9H57LBX5aEF0GQwR2B
	B1BiTr57XopXrfiaTsO0ONdL5jFbWWXIdK9mQneAWWgtePw772scvm9O4VIoYt4pM7xu/ZS384T
	z08YmulHzVekvOjtAhrxwenDG72WX74Olku9FFJ3IQUddJ4W9n2ak7dOwk5QCYpCxTwJH4vN3A2
	BanS80A4uurNO9nMZlPNMQkUEG8jAV5cUKOv8voUqkMSRrraqk2IdGPEwooG5uUIPhilC3B14rG
	d6nnu4rHkQQEThEZRtgLIp38T/jGwQ3AMvTJ/FgCZ1OMGN2SDs1InVLmUg8vkqKI9W2UJ8+ZiMl
	+dBOM1nVoEmpD3k628Qk/SLS1CYmF97frpCFiXufxfhFoxZ2TPhuWKsiQNfuXlKin2w74WpkKYW
	uoRSefZx3jWXGmVK1PJF0TUzTXOn3/YtKUFqJp/qmvCQ8pJ3VRFMx11/uMJu/Fye6Zv69C3SSqp
	S9cVwkLfQM0COPmX54KesP/xZJKXVW/6IxT9
X-Received: by 2002:a17:903:2984:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f03f1ea587mr410109805ad.55.1796216841227;
        Wed, 02 Dec 2026 05:07:21 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120769sm203363875ad.57.2026.12.02.05.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:07:20 -0800 (PST)
Date: Wed, 02 Dec 2026 21:07:16 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 01/16] dt-bindings: display: spacemit: add K3 Saturn
 DPU controller
Message-ID: <6fff3e7d-fa23-46ca-a537-3c696212a731@gmail.com>
In-Reply-To: <sashiko-outbox-239590@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-1-ce6cf7988202@gmail.com>
 <sashiko-outbox-239590@kernel.org>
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

On Sun, 29 Nov 2026 12:36:55 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Low]
> This isn't a bug, but clocks and clock-names are normally listed before
> interrupts and interrupt-names in the properties, required, and examples
> sections to match the canonical property order across DT bindings.

Won't fix: there is no such canonical order. Most in-tree DTS nodes and
bindings list interrupts before clocks, and scripts/dtc/dt-check-style
passes on this binding.

Cody
