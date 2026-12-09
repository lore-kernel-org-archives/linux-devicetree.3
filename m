Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833541;
	b=p9ZK3uQ/5X8PRg2qh1B0p9Jzd+q8kGbEQVz2bcm/kQbYe/CYUxy5z6o9ZCz7Tdu0NGAg
	 UYqjayaz1efCOtCQhNpfa6HlTv6gEFycTUxwcHF+rClexRxt0uFXsWEJVzjjppIfhG/X3
	 Ymo57m/7J65uhMHh8nv9NfL7vLpuMmw3MeCoWbT2i1tUjIDgt6lByZ7/BKjAF0PzQLV0V
	 fnPZuze+voTzpiXAoRhVM0N0k7PB9hoViOVwbL9xlA9ZwVpKj5jttK2p1VNOvdOJkWXhT
	 gU/+O9PGEqi+fxnkiKHk6BHqcN3h9aCV6yLkdlJyc4HjRivh0dj2JjQatJLmtKEljrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qZR5Kc69+HBGmmJwGEmypqqGN5dOxnz6WhqS9LE4hSE=;
	b=1vLx7TdSTFN0ObMEUHEuexrkqEJgQEkN56DM9U/DD/b4kRlxaUg7Qb4+FjBi2d5BG3jO
	 7TsvedCFvbc9HQ3ptWRehDEJQHpmW1I6eG/wstF1CLMVIUqgc9mHftCmjVpFQk3YMsr7O
	 SPQ39d9qGmFOqbeTdbduajMXHOS/jNVcJFlayDHkniT89OzNvEpl7Nrq6KRa+W4BAgvYt
	 wK+coqyRFrWofN+KJj+uqTBNUDJsnvMlbxmGaMYk5C128ZX3rVlwd4rpB7ykJDH+T5hac
	 ukK4UFlhYdhWgytzljQYf4yx3BW1bcNOzxkHDh1zgCb17cvxm2sMkwdySKAAZ9xMKWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YhcIDdNk;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F719606A338
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F719606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YhcIDdNk
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-4d198f1a591so1057701b6e.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796833540; x=1797438340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qZR5Kc69+HBGmmJwGEmypqqGN5dOxnz6WhqS9LE4hSE=;
        b=YhcIDdNkhEAT8sgoSkgFjqH3XfEIdO6DFlHM00poNEHWUTB2QkxqDO/u/kb9Ut9Djm
         DMdpyvW2OvOes7qalmVOrbFzrHdwKnt6pMyxTre/Ylw0cZGVwWK9qQ5iKnKKnc/d5uEi
         79PIOKzlgJu2Uz8rR8lBOlPi9z2pnWgQKplv1SmKIAZfOxnNakDAaA2fGjWf+Keiotn6
         waF+/htQQMym+yhDv830n1jLf98k3YvzQrZLg2lK7Od/ZJWo4ngx77AlUnDtyCFhJYk7
         QueAD0bJbFIs1KvfQ0im20tNpeGRXSx5oE2lRlQ+McnLr5P4QvxQ1/ZCRFmvqGHAsuhh
         3ivQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833540; x=1797438340;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qZR5Kc69+HBGmmJwGEmypqqGN5dOxnz6WhqS9LE4hSE=;
        b=mDXpN3FUtegX+6rlIKCi8Ginx4X5Kox/gLyFS1S1h6mncT69mHKuu5G3ubmGvpaAk9
         a6SFQeQfFIOAT6WaRRHcxCcCzUSnFawcsFPNJAHfzuCJWvbEssoFygVqd7lp+C2SQmzz
         OOMf/bw94WJ313X2iHYBOVu9sy6udhDw53wmlG+7zQJlbxSsYkP5M2h9zI6fJio03sHu
         TjGCNaMK1HaJmpY436GfzIHfZLdPc4PbVnee+8OZwYeKGMQS36hpMLEbZtLuJu1oHjQR
         u9FSFxF+FWvxOjC1fUqaNZMSJoD2qbKqOS6rk7qmobqpXdAxRf8APaKBb1MpwSPVXmjV
         VeIw==
X-Forwarded-Encrypted: i=1; AL+hErGEfuJVIAflPAO2HSBJqAoadQG49stAgH/Q/zk4mzg+I+Q+95oEj1nCITs9B3QfRpTDHKxSdFDG7FCF@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ipqnpr2tbWMFOxZqc3N5w0YeEipOiWSKtAglzjvBaqSUpTNB8
	6Dmqh0Yh6GJNuphtOzRbmfaB2X5J/5LAd+Wid0fCBWInRJV0+noGzzBWkSPJsMLG9hs=
X-Gm-Gg: AZFdTZdd4Cm5KtI3wW2JXK6HbC1A7nq/uSvEa//4zvSYVqB0U2QQeXk1vGS/imL/4Iu
	RHC52o37XFC18qlHgnAmgIvq3W9Tir1KOR1YyWBh6hWlvn1i7Jz8zACFJe7FnBuhJ1D/Y/Z+tUi
	Oz3KiL6x0Yr6WE9UDB2usB9YyQ754WHF1lJdkuLVp4JHBPODffFsyWQ7LnaxMygT8Uid7OyZ0kj
	X7fFHfzzEqvpkCpCsQCLB3EJqm7oBL/Wy6WuPqxqJl1YMv7zKv93/2VjkiBqXQsP7JkAuJ2WjBG
	2uElig4Ow3zqVHGIiEbdMrwGy09FwQBwtw6HuFWfhyq7T4mBHG4QPti/JvhliisemTEAiMMOJJh
	ezhMKvinLlyTezJ6wvGqF1YMxxIBYF4/Z707UmLoQChdbM1MGivXKIe/XBGfxA6+VWnt/JTCdyf
	jGcB1IjX8gKORR8bg6aTO0BlHOcKpLo1x40vtCduQmLSIHnRACbI++3DmsJjXs3RpMtbsvFATWX
	EW+em7P7zCxYw1G1Wo1N5Hf/dHKsJ9nDJNMMBQ4bwwBYXmnKkIOOmwL5sy+wcaXO9lbnulalANv
	7vUBNymDJ/6KTznaWxZ+tH3Vekwzw5g=
X-Received: by 2002:a05:6808:4705:b0:572:98b4:9c67 with SMTP id 5614622812f47-57f93f2653cmr2596222b6e.53.1796833540227;
        Wed, 09 Dec 2026 08:25:40 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609542dsm1928570b6e.12.2026.12.09.08.25.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:25:39 -0800 (PST)
Message-ID: <82563915-b13d-4846-85b7-34ff42833790@riscstar.com>
Date: Wed, 9 Dec 2026 10:25:38 -0600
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
Subject: Re: [PATCH v4 0/2] PCI: of: update endpoint ranges dynamically
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: bhelgaas@google.com, robh@google.com, krzk+dt@kernel.org,
 conor+dt@kernel.org, daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261105212412.591931-1-elder@riscstar.com>
 <axehCAXfsI3j_eNP@debian>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <axehCAXfsI3j_eNP@debian>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:18 AM, Manivannan Sadhasivam wrote:
> On Thu, Nov 05, 2026 at 03:24:10PM -0600, Alex Elder wrote:
>> This series fixes a bug in PCI devicetree handling code.
>>
>> If a PCI endpoint function is represented in devicetree, and it
>> implements a PCI endpoint bus, its ranges property must be created
>> dynamically.  This is because the PCI function's BAR addresses are
>> assigned during PCI enumeration, and a static ranges property cannot
>> assume a particular static BAR address matches what was assigned.
>>
>> The solution is to dynamically generate a ranges property for PCI
>> functions defined in devicetree that implement a PCI endpoint bus.
> 
> Irrespective of the binding comment I made, this series looks good to me.
> So FWIW,

And irrespective of Rob's comment, I will be updating the
binding to remove those double-spaces.  I'm going to send
a new version of this shortly.

If we can agree to defer updating "pci-ep-bus.yaml" (and/or
another file under Documentation maybe), I hope this series
is close to acceptable.

Thank you Mani.

					-Alex

> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> - Mani
> 

