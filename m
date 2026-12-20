Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743336;
	b=06ucu5GPK3ForuLzrMY5n8QMzeS0tmCbu5073R8P0iGCQQLciVEWjzu8R/yKd42uTcwi
	 DSuUdfHYHOzkY5IVxUmov6/qoDizZ672L6buOt7/Hlkh9R9Ph34V02UER1QuIfbFSojWF
	 2L4FSI2fu4m4uMlcBKzwWbu91tMgTqilTZ+ZbULEhx4OORvkfw/O2rxaz8tAicRlc2cbR
	 mfVzfN3kyMqvUOJfMy69lrG5WUsSk609BilXyt6GB5ZqBfGHHl48u5r0FHUJtJ8DDj2CZ
	 DQNKQXKuOrXD/7GHwkGE3LBMh9ai+LHMLYr7ybQteU6/Mb7BdHT3v8qpBuAQVs9vVhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=u4ZSTPeSxKtRlmrIQC/rWa+9Uaw8vwpEVsxu9yrv9UI=;
	b=hrh7tO4bNHbqW3R6XEuq7TPQ+LDt0b4jM/UMe18U9I8V32pzgfHzImW6hUolYGvf36f2
	 GYVQYbqWQGwwtY0q451qoe0SAQfh4HQyN3TomH9Xzj/Hco28gbIrvnZDeOwH27LCYWKae
	 UIs9BJaoL1gFKoXAEbXeN2JWsMXqFerl0dXxr0xgOiTpM76h72HvAWSXXfOroYGRAJ8pM
	 4wrgy9e/1nAh7ndtihrt0GCiis5Sn/M8Hezdi/w9J+mABwRSzdcb8yi9Ies+2X+pykLXB
	 F9lOBa/IVkPZ0PaKs1WqTpGQN5ySI8qeGMKdwimb1IHsTyQmMTtdqn6jZDyMJd5DLlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0R1IhBoX;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDDC606A325
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 05:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDDC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0R1IhBoX
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so33973711fa.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 21:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743335; x=1798348135; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4ZSTPeSxKtRlmrIQC/rWa+9Uaw8vwpEVsxu9yrv9UI=;
        b=0R1IhBoXHVEYNn7Lwoy17S+gzuPGuatZOOM+x8eDpfWtGorSeggq5OpInBGqk5Hgum
         vTK9qCDoEWIgVcFpyBLlvvNr0emEDlP8bR1a/s00Gg5T8V2uNaa0DG85r3T3ofNREPdV
         khp2fj+eBA3bPJXPhUypToa1gV+3l0XmKqwKZ35cC8419VWK+3adHtpVALRjvqLS9Jfn
         kv++7D2l6Foimd6sOmeAEF3GsyxND9rZeg0bY2Ki3pnUrMj7TfZahnc5t38Bwmy/jNZA
         9Jt1JXZTFxi2v0h7FheFVRV0dqNYRk17X5HRnqTAFZ1gpwVpgV/A7/1fLJxQtQwLjG1n
         5ZIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743335; x=1798348135;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u4ZSTPeSxKtRlmrIQC/rWa+9Uaw8vwpEVsxu9yrv9UI=;
        b=we0NMGPyanoS2rBTtMyBZtFhvsrbkl9L4JsJ1j+kljp2vwnwF0VpEwPnE+yOWzzMIB
         +zMXZ1Mz/9rL93H/2jmRJ923w9Dm0a/ZW0Hf3pO6dm4fnCa0PIzUHg5s0P/Pv6P1EQFd
         sINodzvkhrhMmzjCO08I2Hefxa1gpx3cA6N1gTsnl7Ya8hb1F4hTd8m1LD7Sc+Uz8gJK
         SNTLDcptfOPDQgnJWH7F6jl9KVpPgQxGGzQD1Kzy7BFUxxreUJVfyvy7pJzj2IiW2AYO
         v/ZnRKmAqDiFdlFWFm01z+3cU1x9Dx/BYNW2hRnOKmhqYJLEbs6tS28J1FT8kew6Mo3S
         eNqQ==
X-Forwarded-Encrypted: i=1; AL+hErH4sQpucCXReCOpwUv+DPzDcgWQVA3usykd+ab5rn8U2XcATUNEAbiDq0u6Eg7PxFzwTlDqFyeTHB5G@vger.kernel.org
X-Gm-Message-State: AB4q+uFJMVn1yUrkquVA8sE6VzhFzxmPBeolkpiW1bu13cd3f0wFeqV7
	b6+g8CUyeWsOA4E/ve0I9FgPrSY9T4xH7+FBOUBDolDal71BO4/GQeewZKhDhERJQuw=
X-Gm-Gg: AZFdTZdJnFIvd3Z2Ttev2gwszXcgaNdeP97Ba4hBPd18klgOIk51eQjVFJUAG+ybzvo
	pqvqeDlQZhbyuceyle4feaLd59S/W93Wfu3srkOHZ0mKEkECgYIwHpr/kqBtCprPrwCDAWPI0Li
	7BkY5CvqGPDr8StBsFoLaq2VXTpX+Fu0rqDibYBWyKQudYIVQFCIAetme4THvgpaQvtsRXXh2I1
	Ib/fNGKJ3O0gTzQ0RCsZOFZhRhoNnysZixz0RSqOUwzuP3tUNWIdD8iKOSENOGA5E47OC+3O5u7
	EHfd7YD7Ewh8D5rJXWwC3aAb51IhEA7oOJbh6ABRKv5/1jnDgTw55xoliKdaOzJXS/6YrDZoaMH
	rQeyH7BaHxSxgYDAX1pzXbC+b/GTKubOSw/UN8Uxr35gZlglAixMAMc2GYlapw3smVflXOnZjAo
	grGMMya0TOXEx+RnmIdTqz4Yvjax/0YMBvxr7m6Mo+m3p3nx9gq4SPEUKK3Y0ZINfkA19DA0gop
	wozoEaFyHh7DpA7uhLzjsYbfKQWIJWUsdtdZHqWLXSyaAcuOv92Get7EyTZkZoFZqes37Nxi1K0
	rvOckxpXbOFz0f0v1h0zUnHJ7RoRGewXYoFITAMD9H+FG4LOobnXKIMKBHFUbV6xnQgI8mpTUDu
	w
X-Received: by 2002:a05:6512:31d0:b0:5c5:7880:4a1e with SMTP id 2adb3069b0e04-5c580a305aemr619869e87.35.1797743334465;
        Sat, 19 Dec 2026 21:08:54 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1b4e4sm729088e87.80.2026.12.19.21.08.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:54 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net-next v16 2/3] net: cortina: Add CS7542 CPU network datapath
In-Reply-To: <179744728053.3136.5983795390339355853@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-2-0cf059deb94b@gmail.com>
 <179744728053.3136.5983795390339355853@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309438.12.12360085804332987154@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> Is the 16us CS_NE_RX_SETTLE_US deadline a guaranteed hardware bound?

I haven't established that. The delay comes from the vendor driver.
The current draft waits at the tail and can process an earlier frame
when the next descriptor is CPU-owned. I still need confirmation of
what orders the DDR writes against descriptor publication. Neither
cache maintenance nor the traffic tests establish that ordering.

I've switched RX mappings and syncs to DMA_BIDIRECTIONAL. Before
returning a buffer I clear the cache-aligned range covering the
header, data and FCS for a valid single-buffer frame. I clear the
whole mapping on errors and for multi-buffer frames. This addresses
old data on reuse, but doesn't prove that DMA has finished.

> Can one unexpected descriptor permanently disable RX on this port?

When the buffer list is valid, the driver can drop an errored frame
and recycle its buffers. If the list or ring links can't be trusted,
I still stop RX on that port. Advancing the consumer in that case
would risk handing back buffers whose ownership I can't establish.
Recovery currently requires rebinding the device. I saw no split
descriptors over 23 ring wraps on Almond+, but that does not rule
out a split on other traffic patterns.

> What happens if the reset provider doesn't implement the .status op?

Probe fails. The drain sequence needs the state of NI, DMA and QM.
The CS7542 global-controls series supplies all seven resets and
implements .status. I've documented that requirement and replaced
the undefined ARCH_CORTINA_ACCESS dependency with ARM || COMPILE_TEST.

On Almond+ the QCA8337 supplies the RGMII delays on its CPU ports.
The MAC must not add them a second time. I've clarified the fixed-link
example to identify which end supplies the delays.

I've also changed TX to linearize and zero-pad short frames to
ETH_ZLEN before DMA mapping, and documented the 64 MiB no-map region
at 0x1c000000 for the supported 512 MiB memory layout.

get_device() alone cannot preserve DMA translations after unbind.
On teardown, if I can't stop DMA or assert reset, I retain the DMA
buffers. I've excluded IOMMU-mapped devices and limited orphaning to
unshared skbs with known socket write destructors. A persistent
failure still requires a reboot.

Thanks,
Fil
