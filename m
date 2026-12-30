Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639155;
	b=IVH1T0PIm+Lg/aNappP1GptRtl3VdE1lnGGm9a8jLSWRbeh0b17D6FegvucWGx1OXnyn
	 qYNwQcZBqTaSv3IIchFJk8oOR2hq2DhPla5RUvhYlEFIUQfmptdfwl8a+EMr1+tCLccq4
	 H8ugs4AUssGICewTSPd9mK1juIrUjF4qktPJ3URUaZ42tPWvo/6gbgd4lVsF8yBZMcKJx
	 X1I5u4A/XC7qqze77XWdrB88rZTdftB4qD9s4dbbc9rM+duGCPS1P8n2RrLnvK42Cuzts
	 0Mxg7Rak4/pQlI8fmcx8T6zzsXf8pxXqqRtIc7l23fJepIZey1NpOsehciGevZkMDlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639155;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WwScwc4G3DLRJL5rWez+DwfEw2bXiGmQI/rxUZVeWNw=;
	b=WBBDjMSLDotMbha24JzOiOvFczXRLS1bNJ94dO75SJ6MlK2J8kaDJlmxYln+f+0uXJ8d
	 wQjL1NdRWPv2NDGw5nPOD6onbvo5pM++A9TIwdrbR8o+tTiAzxl5YL4KY+j2fLp+SmJZA
	 96+E5HT4ODLTqTxYp0LZr50N5cNIyvUICOsNXflCAZcL+x4uyMQhcMGnC7BLuTJczvWKn
	 JmOC4GEhfwVX1NQoDC520//W+p9Ts9PhDploveFpBM0GEUv7wqaKLy7Fqm1w0QxMOlweR
	 YuCuE7+8ii8WCD0/Rytbm2m1bxrBBEhYU3QeOZCoTvxOABDsbvrdmdcBFfQNjbxW1kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fyZLb3kv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YEOWGe4t;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30292606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 13:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30292606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fyZLb3kv;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YEOWGe4t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798639154;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WwScwc4G3DLRJL5rWez+DwfEw2bXiGmQI/rxUZVeWNw=;
	b=fyZLb3kv1GSVTDyGJMarTwjkj23rI0+do6ATuLxnTu4L2+iNr2t62AbjDbP3Et9FKI1kbj
	P/5CSpbqOgMfmJLQmMWDNQ61ncUZve/M9pckRmQCPTYA5vvykrb6NIOKWPve2XxawrREcy
	CjYvzsiqIx0SXok4kqPWDFm/1QukHkM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-27-kAgr1wlDNNaUdXFiuM7XZA-1; Wed, 30 Dec 2026 13:59:12 +0000
X-MC-Unique: kAgr1wlDNNaUdXFiuM7XZA-1
X-Mimecast-MFC-AGG-ID: kAgr1wlDNNaUdXFiuM7XZA_1798639151
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4efda21ee5aso5672032f8f.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 05:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798639151; x=1799243951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WwScwc4G3DLRJL5rWez+DwfEw2bXiGmQI/rxUZVeWNw=;
        b=YEOWGe4t7+VpCPt+FwydBR2lt4iMLKQSN/fhBeldDdyl2MeNDZu3Kt4dnMFm5OGbHl
         OEFRCYhtCPUPvO27Z5+ppM3BE6cfPy8RzrrpiIWU1zLlWyB521FD+YGmDC7FQFOMgc6+
         54D2rSyyf2Q9KCAA0EDrW5leUfzJCp2OeaeB1TVtYNoi3b2RoJITLPasFEn3Zs9HBm1z
         EgcCLJWh221F11BU0Ai42YHlQCOVMaiSpvmmxZw9+XAJXl3f4lAqd3wG35Oa/DYW8cSk
         Qyx8iNPPJf51ZXQS5d2nmOu/AOKXLV4BFSWUS6I6OiLTgcGAc7Vpq7xEKcXfP3so/mpA
         d9wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639151; x=1799243951;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WwScwc4G3DLRJL5rWez+DwfEw2bXiGmQI/rxUZVeWNw=;
        b=vAIIGIyLZNI2wfGr5BJ6/eJKct/fO2zxjkZMfC24InDMagswKFBPBZ/QPLDAbraI5V
         4nfpmBYbYpzlDKUzGA0UAx1EyJw0v8hliK6Rr+xWfPLjNQP7MK3Zv/3sTDsYJjgMeQE6
         fM3/2mumm4f8eME4BjeajbKAsK48DWhn91x1a6f6R0xwU16pgjWqK35Ok9q6mBkFDk/b
         V7m8nw/K+g+B6yIzH6Yhy5sSD+l/+u1GP7M3Tr4e0ImH4tKQPaOvxt2EhDB62IXlLJd4
         jJRmNzXWcjFEZCFfcCcm4izQW2lC41jykxaazOmjq6YswyxgSgoxOT+4+mnCkAcSRlrL
         qX5Q==
X-Forwarded-Encrypted: i=1; AL+hErGWs82VPDa2mpokB7mqKC6WH9MqS59L0nVGsKhdma2ZQGlCdNgiTSKqIxZy3JPbQyOVls2hk3ljCAGC@vger.kernel.org
X-Gm-Message-State: AB4q+uGG3W8qEHW/4SYhpG+nlaTGuLgDJA6KCuHgm/235cBcPY3uJ2DM
	QeyUBo5+aJvbNR1lH4zSDdgNhUgB5rxSNHbutF2PgaK9coQEacuDANKG/eg054d0ePWHIIISMhu
	GZjwYlmXsf5pNeGs/9n+mVs1CjuKzuXxsbbq/O4wWhcqtJk4JaaevQ4ULA9qn7+M=
X-Gm-Gg: AZFdTZfqUpph2Lqy7t5R8ETEveg0KMW1MvjYWuFrScVou1duFb95vv9+vxXRZoFTqwD
	EsWp8p7Jk8js+C+F78jKoqqQGYq65t8vUXvBRxIWSnFoaAB/ZUYEcgwF2+CCVZGGjRHSPob9oZY
	9VlDI2MjclwavayRpF/tnQCKKN0yvMrf3Bcnc0x96UqB1LubSe7jNL/C2Jr9IwculG++ssaNtwO
	apJCSZtu4hOKm8xCFTQajJy5uf5y5d/4lWwqpqkW3Vg6UBbf+WtPcR21IGxaqG/oG8lP9tnuyW2
	yd18l+dvgyicA/QHjNmArjHvqzKw97PZoVcRiKp+/ofAvjE3q5taCf/O2X4X4hZKVrFSIzGcg15
	XnH8LjQoDW1bDzEVZ3lEza/VfDKU+xivq96VKukY4a6l+RwpAZbdqht1SkqSkR3Lq+qoMKyFmY3
	cxFgmVTv/WNXmUBZYrpgadgfddI5lva1St0Egep550wIyQgcDJA0/pe9tqyBTCljzMjXkV1EcOC
	q6NYusR9mYSTuouVDg8PTLy5hR9r1H/ws6wF8aNHtFRZym7IT3Tgg8tm/rGBsDJEg==
X-Received: by 2002:a05:6000:290a:b0:4f1:3f54:2c5 with SMTP id ffacd0b85a97d-4f13f54033emr35507596f8f.42.1798639151218;
        Wed, 30 Dec 2026 05:59:11 -0800 (PST)
X-Received: by 2002:a05:6000:290a:b0:4f1:3f54:2c5 with SMTP id ffacd0b85a97d-4f13f54033emr35507563f8f.42.1798639150828;
        Wed, 30 Dec 2026 05:59:10 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm39076457f8f.5.2026.12.30.05.59.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 05:59:10 -0800 (PST)
Message-ID: <08c78320-fef3-45e4-beba-d14cfc104509@redhat.com>
Date: Wed, 30 Dec 2026 14:59:08 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
To: Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>,
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
 <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
 <azTyEARkeDs4jrC9@inochi.infowork>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <azTyEARkeDs4jrC9@inochi.infowork>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 30/12/26 13:02, Inochi Amaoto wrote:
> On Wed, Dec 30, 2026 at 11:26:24AM +0100, Iker Pedrosa wrote:
>> On 28/12/26 23:17, Inochi Amaoto wrote:
>> The phy_ops themselves cannot be reused directly, though. The common ops
>> operate on a lane group (one mapped base with lane offsets inside the same
>> region), whereas Port A has two independent register regions (two reg
>> entries 0x10000 apart, 0x200 long each). 
> 
> IIRC, I have left the room for initing the type-C phy by registering
> two groups. Is that possible for you?

No, that still does not fit the current model. Lane groups hang off one
mapped base plus intra-region offsets, which works for the combo matrix
because its reg covers the entire block, whereas Port A's copies are two
independent reg regions with unrelated address space in between, so here
is no single base to hang offsets from. On top of that, registering two
lane groups exposes two separate PHYs, while dwc3 expects a single
struct phy handle that initializes and powers both orientation copies
together.

>> Additionally, the common ops only
>> implement .init, while Port A also needs .exit and .power_on/.power_off
>> to manage the power-down override and the LFPS RX filter via registers
>> the combo driver never touches.
>>
>> Because of that, the driver keeps its own ops wrapping the shared init
>> sequence.
>>
> 
> Good, this is fine for me. According to my knowledge, the combo phy and
> the type-C phy share the base things, maybe you code can go directly to
> the common ops? So the common thing can also have this feature control.

I'd rather not add .exit/.power_on/.power_off to the common ops. Those
ops also back the combo driver's USB3 lanes, so adding them there would
cause dwc3's power-off path to touch the power-down override (0x18) and
LFPS RX filter on combo matrix lanes that have never been programmed or
tested that way.

Supporting Port A cleanly in phy-k3-common would require extending the
group model to handle multiple independent MMIO regions and opting lanes
into the power/exit register writes, which adds unnecessary risk to the
existing combo driver. Keeping the ops local to phy-k3-usb3.c while
sharing k3_usb3phy_init_port() avoids disturbing Ports B–D.

-- 
Best regards,
Iker Pedrosa
