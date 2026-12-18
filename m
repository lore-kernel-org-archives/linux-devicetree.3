Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592730;
	b=cFhEUohf03NDuuKFMnvRbkmJdCJocD41Dv0Fj06zfSJpgJQtvrtPISKVFeB0mxQqNbUX
	 r9vd/cDnuqoZoVlRAP45+HiIiY8SswnxR+PKoHH1szF1pw4IqAbjnzcf6SKoNLOwdLeT0
	 hG1OCgWh7GgbdFhExokNM6VI8xO3xBUd7O66pr8Ho+3pP9Kt+30lb22sO/xzRAU5QshLy
	 sEmk7yNj4mNzFqdoh7WiNNcCYgo9GVLruLJQGPuXZSHpIYoPFY4Wp3iOpHBcW5Bgho/v2
	 mIBdhoAu4Xn2/dd7KPIa23JMamEoxorrM4qhEaVEmS5mHcPQJ+jiBLOY4UNkaZhIMqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5MetGgRKL/MsSTBB1tSIs/UbdZgAAcJJQzSma7+qgCg=;
	b=UAecdhkruECUsHSWznnotcQXMFx0eLFukMENGHeOcY58nuU4JzEaKodyqSPq+zRqMYBV
	 hpn994yF17rvBGT22rfHy6H8hynD3IwFY5N/Hqt4aPVij7pThhQ97bt0ISCNj4eBIaXV3
	 Cm1Pfw474U1FBdygWoclCKtnFd+xuDTg24G31sH+95nUVd3ujiZ3uq9jGiIn4RCaDaj0B
	 v+h5tMK+p2VErWo7J8NfVDJYRCiuyNAYGsn+Ja/yflz2l8tcr78FtFLYoXrmqWUQG4Yk8
	 0Io4Lo0l3NYZOGJTEMTBeNZRwHanME0x3xxXzDPTgPY6fc3fOIXuNRtZNzvDCwKR2Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dby/Ge80";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55342606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55342606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dby/Ge80
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f052ae3c86so9901755ad.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592730; x=1798197530; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5MetGgRKL/MsSTBB1tSIs/UbdZgAAcJJQzSma7+qgCg=;
        b=dby/Ge80Qx+YUdro2IFUZob4SA7lEM6Er7lsUiTkaKrHx3H2uIcfh0QsA8+axZhRGm
         W4QIUZXn2DD4mLRU7b1wIUJT0wfHGoFp6nBm4GTUzKmhJ+sTnOzZB4kny8og/uMf3jHO
         9eouMq0jrXkBC99z08wc9jU4c/Zu2maHSmygW5nezWTHo8Y6VUOCkYgMDEs1PyNK98AJ
         QYQBf0g/9XggBsodEWUPWNwnH/AQAIFongZnbWUyVfjMdCiw3OTYovDmm/Mafh9ziVgk
         kXY1kt7zPgsbQzSghkIdDMRACEz9wPGaeOGqfTa2iaOpOlbcmTlAmPoQiEQzVFCQZavR
         MW9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592730; x=1798197530;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5MetGgRKL/MsSTBB1tSIs/UbdZgAAcJJQzSma7+qgCg=;
        b=GP5mG2EreY4QhvIQLQhK3e5RUoYSb1CJmVJEnHKhkqWvivfa6tE3zQj+icejFXxbzX
         LlMt8XQCx9S5iLi2UpWfwLyqP18qApME1QHQIk3TwjHpOpqDDQMTomWuSBR4HiJsCXWu
         mQl5bJsmns3FWpdmK2Vz5RBdweR2aYzM2M3K6EGx6JVpV0XJn7lkNMlBBjqgEmVBzLry
         HMcbYViayQuAoljIUS+vdD/HuxLmGn8/S4Yl0wWO6OFm28gywUbPPRmCXPcqQcPjyY/w
         Y/A4EY2wYYSXckrLxSOyM+t0qPsNVn/Rd5CbIF/aqcgyHMEvJ6TLtsDcBR21zlZBEdal
         Ho/w==
X-Forwarded-Encrypted: i=1; AL+hErH3GUikV5m8cbyPxryooyhXukjKe+IbzHmQvW+gXSbBJihcxX/MDvIatXaoc4PhJCY5Y/YJWyVX0Dd2@vger.kernel.org
X-Gm-Message-State: AB4q+uFh7M+MgEj8VaVhulRNqEEv/e+kL0Rq1U69w5AbyeBi1WNbDJgD
	KPdDcabTfUDosa5+knsgUgTHfV8zF2y5iAYCDMF9nw8aqJHIcz8AKjCU
X-Gm-Gg: AZFdTZeSsKjS1LbBglvURWvSBJZ35H68EgZJtaPLTv3jzHzXO7kaBjipYD48SYK3boP
	i9Hq8vv786Mr+29HNQZ8pI5eKMZIo4m6ay9gJXIxGRllB0Kd1xOi47yTKD3m+C363oBZdAWmj2f
	1arQg0ZTOxD++7pDSwAmgftbaFy4aTzpXk7FxNp3Gl5yY9EFJO45DSIkRcUEWRZbref/1TS6m6/
	jA8vVaFu4GgeBOMJOIGwvxfd+yQfZSCHoH4L8iAPh4ZRDoJZo5CGqOfIoPWrREoN2ru+QJr4bSX
	3k3oReWjpKdnz0uTlwkqQLAyU20R2Dt35MzOBjdkHJx0g5LY5LW4z2WMwZR9W0WmV6bw2gllnPX
	d2uf/7ZnzC/PB/lbZ3oh1FsRVjTBkQXDtRgPNdxEiC+AGq3RdJIyAR8h+OD1Tctazkrjuwm0Fo9
	fWn+0apyZdsnlBR0ySbrVob6vm4c84KTsS3U9ZirzPGPrwvSyjiUlF4Q9yCyNqIicY98vgUinyq
	m56zZTDudWDoPklXcrFmb0mCHr5l1u7jkJJuWDiJnRn4bJSpQeSq+72szw0okMuh0U6S3arRIpV
	qly70R/H63CNHHMgc+8QY0UJ9J1UzQD5+ruAsl4ePUIX6bC/rljAKYUeVt/mdRL02roq4d8Ocg=
	=
X-Received: by 2002:a17:903:198b:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f5488823c7mr44050305ad.5.1797592729573;
        Fri, 18 Dec 2026 03:18:49 -0800 (PST)
Received: from [192.168.1.9] ([106.200.31.113])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e395fsm98820685ad.3.2026.12.18.03.18.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:18:48 -0800 (PST)
Message-ID: <be8d1e71-bdd1-4051-b780-3ba096d7ecac@gmail.com>
Date: Fri, 18 Dec 2026 16:48:37 +0530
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
Subject: Re: [PATCH v5] dt-bindings: pwm: st,sti-pwm: convert to DT schema
To: Lee Jones <lee@kernel.org>, =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
 <ukleinek@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-pwm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20260629-st-pwm-v5-1-a93f2bfec38c@gmail.com>
 <anmK4os44Uz27oR9@monoceros> <anmSBVnH82AE1b2Z@monoceros>
 <20260810110316.GT2869284@google.com>
Content-Language: en-US
From: Charan Pedumuru <charan.pedumuru@gmail.com>
In-Reply-To: <20260810110316.GT2869284@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 10-08-2026 16:33, Lee Jones wrote:
> On Mon, 10 Aug 2026, Uwe Kleine-König wrote:
> 
>> Hello,
>>
>> On Mon, Aug 10, 2026 at 10:32:52AM +0200, Uwe Kleine-König wrote:
>>>> Changes in v3:
>>>> [...]
>>>> - Change maintainer to "Lee Jones <lee.jones@linaro.org>".
>>>
>>> I wonder if Lee has a comment about that. In v2 the maintainer was
>>>
>>> 	Ajit Pal Singh <ajitpal.singh@st.com>
>>>
>>> and I don't see Lee agree to be named maintainer. The only rationale I
>>> can find was
>>>
>>> 	Also the maintainer email doesn't exist now. I will change that
>>> 	too with other maintainer.
>>>
>>> in
>>> https://lore.kernel.org/all/9379bfdb-9a9c-4fea-924c-6c1dc8e997c1@gmail.com/
>>> . At some point in the past lee.jones@linaro.org didn't exist either. I
>>> added that address to the list of recipents to test.
>>
>> FTR: I got a Delivery Status Notification:
>>
>> 	Final-Recipient: rfc822; lee.jones@linaro.org
>> 	Action: failed
>> 	Status: 5.1.3
>> 	Diagnostic-Code: smtp; The email account that you tried to reach does not exist. Please try double-checking the recipient's email address for typos or unnecessary spaces. For more information, go to https://support.google.com/mail/?p=NoSuchUser
>>
>> I marked the patch as "Changes requested" in patchwork accordingly.
> 
> Right, and I don't have much to do with this driver anymore.
> 
> If you have to put one, put the PWM maintainer(s).

Sure then I will put Uwe Kleine as Maintainer. Thanks

> 

-- 
Best Regards,
Charan.

