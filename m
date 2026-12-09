Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807429;
	b=3IS0Y2/bZ0h7CAgFF4YaoUjncYJwFGYLgTu/KxWPk4/PPmNPEoPvpSgY8EdfLKVyfG+g
	 ZbsSBjOW3R+raweMuR3TT2LGfcVfYB8E9nhBuUZoTjlHERSf91DEdWTP7eEnGxnqxYQD5
	 YbVzYY2j0J4U0CIX3MkAKEv9dQ7Qr4U7VGb9hjMtioY53FnzzNEw2GAp70yG/WzGyAtjA
	 RgOx2SzZcm8q4fEFHAgrwL/iVl6yElgn+QUc9KrrdRMRlM2GKGI/F48kgtYPaLeGYeNS/
	 P8gdvHd3tZ+6PTOEeBdNhUvIm9HynB5aR+bfGvmP/EJGYqc1dSDBUxsvUz/T7h/WcAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807429;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ot00aop5r9RSCLZE6Nny12FdjnBCiJaLJ2lRe2ju67o=;
	b=AqzEzbKRsa0ubEM769t6EeUQyfGbEJ+XgpwLwilNnjT3NUkTXpqJx/kiuFB0g/UDQ/bt
	 V6m8/zmb07hbnBBbkxN16OqlmkuWqJOpstDYB4S5YlsBnFmFCIX8qRzwlYSwpJ3RcA+tj
	 H6TK7ZtXYpXGOKXeuG5M3GNn3ApmQukVjiX02qemsQwV6+A+KDIs4U5NCI4W7MfXBNXBd
	 5GK2ONZCLpH8UyiVU0GddqvvVtDNgJCCmTi/UFrt5vZTgzM5gWryagkE9KHacHmgHMFSv
	 LqzpzEioUTCRg56lPhlUjncMYvMObGYBzgcV/frJl5V13D1nJ8PD3YgsTLA1LpXC5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpYMfzkL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B694A606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpYMfzkL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A8F11F0092B;
	Wed,  9 Dec 2026 09:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807429;
	bh=ot00aop5r9RSCLZE6Nny12FdjnBCiJaLJ2lRe2ju67o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OpYMfzkLLaqE8i3TbLAEZLXsmKcNGZP6tr4+8IpT4WGtnFZ+OdCycrQHXIz9sqn+a
	 l6cyPmuEPeLq/gBNUYMWGf6XmHwBO9hIB/WhytSGQKllYu3BoDPSIeRwPlYgRWJlUM
	 vk/og9uHI2PW2ncz11n8fHH+b3LCIF+YYMkzCvyaYFATnPK8eZczROrZk9Q1v4sfED
	 pjK2CG6qrs8RH/KC6NBaWvVrAtus2qmAOZtGAUlVzYqopuPFjd5wXWN4yCbWamkXfe
	 kuiZBhHFs1WD+2hBF6kyRFrt3E2Bn/bkIA5+6kZZHZmBojaS+qCUR5gnMZj8FPfRu8
	 LECyGazC/63/g==
Message-ID: <18e4944a-20b2-4c24-9363-b8b026dab209@kernel.org>
Date: Wed, 9 Dec 2026 10:10:21 +0100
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
Subject: Re: [PATCH v6 2/2] mailbox: marvell-mhu: add Marvell MHU driver
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Sunil Kovvuri Goutham <sgoutham@marvell.com>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, gregory.clement@bootlin.com,
 maxime.chevallier@bootlin.com, thomas.richard@bootlin.com,
 George Cherian <gcherian@marvell.com>,
 Sujeet Baranwal <sbaranwal@marvell.com>
References: <20261203161314.150563-1-paul.cercueil@bootlin.com>
 <20261203161314.150563-2-paul.cercueil@bootlin.com>
 <20261207-peach-penguin-of-triumph-0afcbf@quoll>
 <368be45940b59fbe2dfe97a0611c4715317300a6.camel@bootlin.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <368be45940b59fbe2dfe97a0611c4715317300a6.camel@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 09/12/2026 09:53, Paul Cercueil wrote:

>>>  MARVELL MV643XX ETHERNET DRIVER
>>>  M:	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
>>> diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
>>> index ab869769e278..62744399cdb8 100644
>>> --- a/drivers/mailbox/Kconfig
>>> +++ b/drivers/mailbox/Kconfig
>>> @@ -195,6 +195,17 @@ config MAILBOX_TEST
>>>  	  Test client to help with testing new Controller driver
>>>  	  implementations.
>>>  
>>> +config MARVELL_MHU
>>> +	tristate "Marvell Message Handling Unit"
>>> +	depends on (ARM64 || COMPILE_TEST) && 64BIT
>>
>> ARM64 || (COMPILE_TEST && 64BIT)
>>
>> The other way is confusing... but what exactly is needed here from
>> 64-bit for compile test?
> 
> readq() is only defined on 64-bit.

Ah, indeed, I glimpsed over headers only. Well, readq would be provided
by linux/io-64-nonatomic-lo-hi.h, but no point for this for compile testing.

Best regards,
Krzysztof
