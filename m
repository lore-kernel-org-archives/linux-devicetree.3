Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438548;
	b=ViD70MD8OSjteA6pn27VDUEeiksaE2KhBTkKsQmK/nWm99/Z1lwXS7eDFm8elgLSzHm9
	 DpHsjI8kGAMT8CS3haUeVFTAEcqiafHm7Qr+hVcZXf18015Aj8Qvp3jpJ57rWQ8A6NrSU
	 ddxkmI75siRMfTM8ywh7MJhorniOnRxySkLKEf+APgQGKNLrmFsu8tk90aFZkmMAEa834
	 QUj8vXsmQXDzik9YZMfhOz9FmTNVnjLn8NfTZ6DxrKWqPHrVY39+tnQR4gISHGmpyzaL2
	 WPM9/GkEjvV1Qc654riSEx2mXPz32vUktjdA7+ZZIprGy7Oac/nOg9F1Gv78NENTrNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PxQmRKP3Lz7M8obp+tzsSTOqI+Hy3A4QaQJqggxnZnE=;
	b=CT6gKsTl6sgIaIII88avOydRNPLcLD0H7yc34LB/k8CXiF/4w72tIJPwo+E6Ey4KFhY9
	 3P2qb++hnn9/CdkKtMWlxkNe1vbhSBIRwCxvgQR+bUJtdNRWbCfpsQdgIGh2IDeGVhLzY
	 M0+eOHrPC48HGq9VSMXIaSmvx1GzzHZoB2ujfkm5wXuLF9rD9/W94tTKkc3qaRX5IqKZ/
	 NflHBHkF6J8iPuL1q9970lOaFrOaw7lJuBfqa31tS7MYbkm3SGW9oMp2gNIhKT41VWb64
	 fOjAV6V3zxe9o35D6sO2qBxwnKU3e9KnleX/wtV/tiRj09EUAjG2mxlw8iZBkkMrNLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Zn1E4F60;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8653A606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8653A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Zn1E4F60
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo495979f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797438547; x=1798043347; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PxQmRKP3Lz7M8obp+tzsSTOqI+Hy3A4QaQJqggxnZnE=;
        b=Zn1E4F60illWn74tvF6s32N8md3WkSnFWUxaPprIQ3X9s3S+F/e3rFb/FIWlBGHtuR
         Ykmriui2sq3RhyrRlsNGAOX6R45H4O1bBSysWTjH3A738jA9WHnJFRji21WhpytxmtmZ
         FEufOfNOKbQi6SBDm0t1NHP39QjbtaaP85tnTh+5AzzOMJeVfowC8m6apbPoi/8oYOnh
         f5hs9e1cTmIQEj2jh6v1DIKkwLtpAq8yLf6P9nMFRVS4mF0EPcTBv5Dtn2L7Txdf6ozw
         ZDfC6rzU7WxuubjMSWNDcLdGHbPnKqUGgxbQqKsBkUA2WFM96eqP699+Dkr9Moj6tZvL
         k+LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438547; x=1798043347;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PxQmRKP3Lz7M8obp+tzsSTOqI+Hy3A4QaQJqggxnZnE=;
        b=S7Ic+ywCTEZz42VlXyyg8ZQfH+8qgGU1OiWNQcZXY0uyqFa41+vDA3Ks+nt+tpdn2N
         pVHe4mNPT/7mnKoVsnPtC87hMVZXwA9G0ow1HWQR4p8OZzgRH584HGswYMo3K6NoT3w0
         33IBtjn2+BdDGRhR7+siMEwlub+BVAPEsQgiEifTiHvTMAi3xspJ9m1E2BhD8pMl6Mle
         OXl7lackEfcL4Bpsxhti4rQW1hGpKLVzoqs/MABTasXq8Bli1pB1gUySVQipg1+t+Rot
         cqiyNxt+lZ85hzz7i/Ei0u8sLkeis0iGTeT0BmCt3aM0ofnwAqlxcUcDcb6sJe9LTSPL
         byWw==
X-Forwarded-Encrypted: i=1; AL+hErETr1SrfWEHFLfMfVc20MljVtE89GXEtcDmVJ/zynaLrlIPJj9Ul1tNMFsjiVMSkb4MZo/ntsfkbDyn@vger.kernel.org
X-Gm-Message-State: AB4q+uEBEVOQxqOEMLNsQZpgtkLUrc4j+Klnez5a6aK7W5nAq/V84I8Z
	P/1iSCelEJPJoM4ZSKuGlz33TBVxLmDwMWCeSlhBgN9hakqzyr9MChK9q1P3Te+z2y4=
X-Gm-Gg: AZFdTZclKF3Fi4qyOYDYABu12uYP3SFzPHpcNLxXzUmbuEbENClHG72xztYW8pyn+qS
	JnJ7tfyYv/fJRPncVQyo8dpj8cRWgXjOiLzn/yBdfSbzNjbN7OzXisw3U7IV6ZKzxPDrCVf2btf
	xU507lJxu/ZBgDANk6R4zek8tCardGGlSBxxcBoErqcGeVvklGDQ9abYbfFljK479hSqel1puAc
	mETbUgyRV5/v3KgrW63JZzsGAOPvG+ehxZCSGNfveoYvbM+rDmmRP6iMWD0i4M6D5aMvx4obSpX
	8/RcyjwfnqnVIc7mO88M1j/ctw9BrqqnxFmLZJX7BwrVxhCL/THszCpgbluWG8EEMhT63Pg3Oar
	OVDH8zbKPGHL5KcxQqoWIrI324A7pDksSpC+/Ft3yTQQ1xzHesfGOqVxOgxYNxPh0WNO5z55rhh
	GZlAAEfQyCE9Gpt3agVAxYUqBYibIjg+wKtj6GZ/2F71m1EryA2ABzUpxhdcG3RSb91QHNQ6X04
	nqKYtzg7hiEDlEqtoSpM2t3AtCQLRomHcY64LRwxNHBTz4GLJXwhgAqpFZgmJNa8l3F4y2BJww0
	wj0NGVF/HHv+eqhQLRdUakD3VZPYXE6+PWrsLApazJROilZN4A==
X-Received: by 2002:adf:e00f:0:20b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4ea7f94cffbmr4144511f8f.21.1797438546962;
        Wed, 16 Dec 2026 08:29:06 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm7191350f8f.59.2026.12.16.08.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:29:06 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 16 Dec 2026 17:33:12 +0100
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 20/28] dmaengine: bcm2835: Support channel subsets in
 a controller instance
Message-ID: <ayK9SNIlnMsjFjYm@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-21-andrea.porta@suse.com>
 <fbb80edd-66d2-46d6-9819-b9a218c4f711@gmx.net>
 <axlGTCowjV_hYpHy@apocalypse>
 <6547dce8-ab5c-4163-b54c-172f75da375c@gmx.net>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6547dce8-ab5c-4163-b54c-172f75da375c@gmx.net>

Hi Stefan,

On 19:02 Fri 11 Dec     , Stefan Wahren wrote:
> Hi Andrea,
> 
> Am 09.12.26 um 13:15 schrieb Andrea della Porta:
> > Hi Stefan,
> > 
> > On 22:03 Mon 30 Nov     , Stefan Wahren wrote:
> > > Hi Andrea,
> > > 
> > > Am 27.11.26 um 13:22 schrieb Andrea della Porta:
> > > > On BCM2711 the last four channels of the DMA block use a different, 40-bit
> > > > programming model, and are going to be described by a separate DT node
> > > > whose reg property only covers those channels. The driver however
> > > > assumes that the register range always starts with channel 0.
> > > > 
> > > > Derive the index of the first channel from the physical address of the
> > > > register range, which is possible since the DMA block is 4 KiB aligned,
> > > > and only consider the channels covered by it. Channel numbers, and thus
> > > > the dma-channel-mask and interrupt-names properties, keep referring to
> > > > the whole DMA block.
> > > > 
> > > > Also describe in the platform data which channels of the block use its
> > > > programming model, and ignore the other ones: some device trees, e.g. the
> > > > downstream BCM2712 one, describe channels with different programming
> > > > models using the same compatible, and driving them with the wrong one
> > > > could corrupt memory.
> > > Is this a real issue with upstream BCM2712 DT including this series?
> > Upstream DT has currently no issue with this, that check has been
> > added to avoid memory corruption in case someone is trying to use
> > the downstream DT with upstream kernel, which could likely happen in
> > practice.
> during my time as BCM2835 maintainer, I didn't spend any effort in
> downstream DT compability. I understand the benefits, but this isn't
> something we want to support/maintain.

Understood. I will drop chan_mask and relative checks, then.

Many thanks,
Andrea

> 
> Best regards
> > 
> > Many thanks,
> > Andrea
> > 
> > > Best regards
> 
