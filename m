Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193803;
	b=uQoWNYH8ZySa+EycUriDADZbmehdC/wBOubmdXUxSqH5+kCB5Fk7AbOEGU3qnulBZL1T
	 N/ysOSBeSHikXMQWHs4QZF/NxzxqwOZPJ4LfUWumH7ngfU0pKO31H2nA2TJLeug1Ilrfi
	 v3lf1yLf3zhO6DMsL2G9hghScldQpmgKZhRtwqVV3+A2pWT1RZHl7jHGtiTMIpf/VQgbj
	 eS88h5nI/hX+dqJBMUiMNAKKn5xGAUu8eU41RwLlG6y5QnWrXAG0EEgN6QnyHY/9kULSn
	 7/lcTD4oGmXKvm5CmjaUXAUPqvnzFD46c7Gm8Vi8Dqj+ehbu8m6p/bo/UHPQWta5Idg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NdLVTGUGYLn0DaxKOefjsxn6dPRyWG2b+CxaFsDiUfY=;
	b=ys//pxzEuJr7BkgGB9SlhaYHpauUDeGrii155iXPqa7EJpiz0G2i/8BSvek0xx7SE2XD
	 D71QwAhc3KpET6SPqhn8P31OlUQfE7I9qjH/XdDz2H4rzHf5qCxcx5sCDKZTGhmPdMQxD
	 Yti6F8VPpuT4GBhMqSNEBQYr2Uejp3j9TOsklVd/iPLxN4NrWbi/0e1cgg86fHGz8qWZ7
	 CLL9mZkYfkCVZtwJXhfwzd3ljsi5THVWRpfviA3TZ4HjVmLVgvKf+6kMXyryN4MyMoxNT
	 8UOZ6YfRVwC1sPX6aoJRlsEm7U6KYptScQhpWjb5ExJcKB/KWqlLTINtrEEuJxyIhUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tw30Ygv2;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E5D606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 06:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tw30Ygv2
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so120682235e9.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 22:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796193801; x=1796798601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NdLVTGUGYLn0DaxKOefjsxn6dPRyWG2b+CxaFsDiUfY=;
        b=Tw30Ygv24qqikQpEBBY4EShvSE2qIxaJuuhGztyzCYqqwJjZWClY0y7ykL5xHPmvJ8
         tX2ZC9q67XRcjoILRRe6829Fy8mnl0B93JXWjl5UHm2IzLX66omdUO6eI78Bqe1KuGt8
         SHkTA09toziXpfenPfy4s9kHCQcEKtA7Ra0Fd5tjlzmo7Ka1o5UeXXXjjKk6niynG5WY
         l6KzoivUuuJtAAji5Dhx0GR2Rn2pvVS0fIdEMMNYI+1AxIEmp06E+PFOAN2mIp/pDyug
         7UchBCMW7tp1xVo1qdyBvPmvmG6ENh8YeWI7KTmyjcEow9M08O36sl4DmOMGFaq2APPA
         T3XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796193801; x=1796798601;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NdLVTGUGYLn0DaxKOefjsxn6dPRyWG2b+CxaFsDiUfY=;
        b=yWNHLc2MvUr+ApV8wqeH2lU26C69TsUrmXjaNMRm7rSDauNBZFTxIpEwmDFJR8tyhv
         7gaVsOTsarv+v8MBWdJdZgI8Id4ZNBUiR7bhDlQBbHSB+idkYKf9m0QEiqkVlcTxNByQ
         LSnsOnABPYsJz5mSsFscnsF173Lm9Rj0dgJhotPItV5ENfYabWltovPMh/J8B7d+RH5J
         shixB72ACCbDbnNNvaLRCrKUvVf2NtyycTD0ntpVAdvyUOGIPpKMd4bHYu2J7VSp9Rd1
         Xrki5lDyQjPZbumHZ8CC8oCQFfDoizmzMglyW61JG7kj1ESYP/79QXsQZDDSiSzjNf2e
         a1hQ==
X-Forwarded-Encrypted: i=1; AL+hErGGNds4pF/XwrIOaWpLFI4VdC6ILwf1dEFz/DCfgBNawOYRYcbFetxaWMX5fjz7fAgV2Qw1UtVkiU9n@vger.kernel.org
X-Gm-Message-State: APuU4Z8llvne6R2k09hFHfTigugMWtKqIbjQJQ9mrfLClqY+sLkKIkiS
	Dno1EJeXmxAXD/pMYOndZPdfgpSJ7vk43KLf6mcuxX/AWtbLIWSvbslE
X-Gm-Gg: AZFdTZffro6cBzk57iFmoNmvMNHe+zLZzIUXsNwrtUQonmETAI8ujLegmNqYo2ctKbt
	6l/zyo3g0zLcUGwrFnpjv35grKjKBXPArSTVazVbruMvUKHofPv7/b715ffmytUvXIaC0iAaMwD
	QXVMe6cWM+lnU9fSCWx9Pxtrns/p8tiIKBa7l/fC1MOtLsp3+wWkxIG9kTqf5xNzhLgVGLtThLA
	sgabe5xPDmN9X8VVyQsS1frG8/KPgBNjVhQwG+Ltz58spLsSqUR/m79NYYZC7qlofUpRAJw8T8K
	uYh+Tc2CqCLL59BRfORj0RHywgiRgU+gNtAwh5AFhIhEKy00VuK8Qf9Udu5iIySY+YroHRIuYFR
	FvnB4LrEm0BIVVZFkOIWZg8rVlxK7ZRIA0rf+Y4y7vX31wj66PqhEJj4SXsEJhCtlo23XqcGzOK
	hzfQqCW97PgeqpAFJxLPXYE1Bg17j3aPGEi33/ahKVqW/Rr+ERzw4fXpSto1mmfHsCVQgrW+qJN
	Q+Itn31hX+mzTYMCR3Imlwh2B/V7Cyxyt7HSQbCDjTMIol6h/IA9FTmWCwVoqBVhggF8FrbE0+/
	NPElxXN55zh7zVeymyl2u4DQvKzKhHoJPy6isRLoXbQ=
X-Received: by 2002:a05:600c:154c:b0:4a2:729:f7ce with SMTP id 5b1f17b1804b1-4bb8881c378mr788550395e9.8.1796193801199;
        Tue, 01 Dec 2026 22:43:21 -0800 (PST)
Received: from [10.51.13.84] ([193.118.38.73])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b1ebsm74528531f8f.33.2026.12.01.22.43.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 22:43:20 -0800 (PST)
Message-ID: <4d006f6d-aa47-4828-9fe4-daab0b2b7e99@gmail.com>
Date: Wed, 2 Dec 2026 07:43:18 +0100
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
Subject: Re: [PATCH v3 1/2] dt-bindings: bus: Add Altera AXI Timeout Bridge
To: Rob Herring <robh@kernel.org>, Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261120-feature-timeout-ip-v3-0-affcc644af5e@bruker.com>
 <20261120-feature-timeout-ip-v3-1-affcc644af5e@bruker.com>
 <20261201204917.GA3857649-robh@kernel.org>
Content-Language: en-US
From: Vyacheslav Yurkov <uvv.mail@gmail.com>
In-Reply-To: <20261201204917.GA3857649-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01.12.2026 21:49, Rob Herring wrote:

>> +properties:
>> +  compatible:
>> +    const: altr,axi-timeout-bridge-1.0
> 
> Where does 1.0 come from? 
I tried to follow the naming from other Altera drivers. The IP itself 
does not provide any version information 
https://docs.altera.com/r/docs/683609/26.1/quartus-prime-pro-edition-user-guide-platform-designer/axi-timeout-bridge-ip 
.
