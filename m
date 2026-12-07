Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655089;
	b=p3czC7kE3Ye7VXqx/NPagTdY0FkWUv9DLZqz/4a9wFPA6IjJmZKU/2m+BffxrC3c4D5V
	 HFemhufD3JN21ipzu8Sef/SvO6LAlbft0I2jFZnWYnwTFunwnubKtlSanHrmd9WPSaL0T
	 RDYNZA37z+RofZDLeP4b3lRqzL54B/Q58zkf3B6HfiO1zKVWKTLTxqQ9iw2uEm0MWfCH8
	 TE6Pf9IUUR596BOA3bG+OqcSLZwKLG+ZsMplzdT597KizznBMPLBteQqTc9bsQC938TlZ
	 XbKqIZ3DCWuYT27+WeuPiAiclnWQRMUXHXBYUpZ1WmyrbhYMMe7WaDpIT6JDp4U+PFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XO4g0VWSknd3Ig8zgwBmZbJTyqlyVixHEPcE3H0h3iY=;
	b=KkHlDVLhr8THgcz7xPGtFQxIMuzqsXPYEuq5GSHMoL2g37EYyNdkXUvoAi/xZ0fTd3MD
	 v3/hFxVlduoYrrrWGa4Zj9FIAAa3Fo6ds+0FXE36JIIUNDr9kBImoSsr49oaGReKu0zO0
	 BEl0EwZNTiLUi8K2UAxGgqARKJN+0197M/7BoL7l7u4HTYUIF0isw2Yd4FwJeLDlyWsov
	 zD57WfUttTYy8OAJxLFljwYt9JA4QKlGNExDZ66HSVznxhBvK98oW748HpMjeErr1WPmH
	 qNSpbefYJ/xb7LtRmlaZdxCazbrCnnnRlh3Qlm7+ifP5Zqitxj+EQ0iZdQLZDT5tRuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eoRGy+TL;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1627B606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 14:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1627B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eoRGy+TL
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f22a8515eso281986185a.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 06:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796655087; x=1797259887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XO4g0VWSknd3Ig8zgwBmZbJTyqlyVixHEPcE3H0h3iY=;
        b=eoRGy+TLy7r3hRB/JtbVAhXgzOLLmP50W8YPiqqij/eoWG6unoAmhBINrHxqBHYBkk
         IodQW0kI3I724R2QuuVoPjSwCwT76Ye7nLSJEtGgm2B5QBXeOag0CSG576djMPTC9EEQ
         EO/LvCiKrxHbd+uz+rHdEnbW5OpjjzqnrRLcU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655087; x=1797259887;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XO4g0VWSknd3Ig8zgwBmZbJTyqlyVixHEPcE3H0h3iY=;
        b=b11ejwcce8bm3dZjkLh4oE45OWYM3khb8sOJeLoQCNLW9qLBc0EwfYYWMLD1NzBm/q
         kVvIUChdJLijG4w0/pYyELt3uxABSQ2JKSiIPtUb4/ypiYYae9tCyW4iROaaisGfhQWJ
         BRuk2uiR2DSEzuhJ7qGx4iKCQcF8Jp0lER0lJzHjHxRL/qsWX9MyP7os6KtXwy17sjhr
         KtSZxFwnJHWR4WgQpHsoTMUMNbPs08j3ESwQdbS5bfgHOgNCm7AXlfzdM2dFv6WQ7Icb
         c01RvH+bL/Yd8o14AvX2/ovvcU3M70WDfh5xoz3xVNSckQQt7SZyA33ndjcQjxgOpPSf
         eDkw==
X-Forwarded-Encrypted: i=1; AL+hErEHafKkr3w0X4lo3DdRrhG3L7S+HOHVGUfCug8s1Jichqqkitufoa3teZlwVUKN881htlHrplC21S3R@vger.kernel.org
X-Gm-Message-State: APuU4Z/KpDpBjPCMoz2exZruofPj/IAuCBgjOH+L0ZSSwweMWj4Q8cdF
	dI1mJjTL7onE7qUHALUz2Fukvy7Wa7EFK09Z1DOU6KPzxvBtocBwSUbxCWjS74L9aQ==
X-Gm-Gg: AZFdTZdSU4lpcNEh5TDvBNvl56Pn4u1HP4MFWJzcm7fPPkYKbKY3MEvxs1dbRQeW1m8
	2urmG8mQWxYb585DDJA6q9el/U8KIfuiDgQ9pmbwXcJped6P8GywJReFb0sMfScEaxh6Urklcs3
	BG22m7TiHFYJHufXVbW6YPbz5yBBU0ojmgAyFZ0pCzC87cZfljTVxBV2Xa8yCfLerC7+5tbGcFQ
	6fClCz57Je2ElL23FSHh0kjT1ZWK59Q0U2w2/kMW+0XhQtigdTeREcYdJmj+kwEbJHaiM8Y9Rwb
	kxYPFs6RmG3IzOeDMr/pdVQcSS4OZjcAy9xPONojyUUnwfJUFlAntXdPH6V6vVPzI3M2k1lMEG4
	XYby7Q1rl7I/jrHzS3YB06P1J5S03J5djTPprBwcbIUtNzG5BPmRUKlwgycWZtuHsvaoy3Cw0n0
	zBCkfGz1WQkvnitRrZ8cfG5W03qLAvuq4XPARAmVFb0Bah0ehOVJm/qMCdmMI3sTX7IFl7Ey9G1
	TS7LMjeKztNM18r1xfH2BVr5vKYXeZPebp5ir6lVs/5ugintZfHjmH+l20jcenuPCBNIqyqZv/p
	P0pTnLet6zqE2rjZSolrBRdC5g==
X-Received: by 2002:a05:620a:2586:b0:949:c60b:7b5a with SMTP id af79cd13be357-94a82df9013mr1506586085a.52.1796655086882;
        Mon, 07 Dec 2026 06:51:26 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id af79cd13be357-94a7f4eb49csm937164585a.30.2026.12.07.06.51.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:51:26 -0800 (PST)
Message-ID: <89cbc3c0-d507-4f95-b83e-907c734e8640@ieee.org>
Date: Mon, 7 Dec 2026 08:51:24 -0600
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Robert IJtsma <robertijtsma@gmail.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
 <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
 <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 7:18 AM, Robert IJtsma wrote:
> On Mon, Dec 07, 2026 at 01:26:53PM +0100, Konrad Dybcio wrote:
>>> Delete ipa_fw_mem and the IPA memory-region property on sc8180x-primus,
>>> which does not enable IPA and maps adsp_mem across 0x96e00000..0x98a00000
>>> (matching the existing gpu_mem deletion).
>>
>> Why though?

Do you guys have a policy that states that unused memory regions
should remain defined even if unused?  (It doesn't matter to me;
I'm just curious.  I think the definition *exists* and the memory
is unused whether or not it says that in devicetree.)  Keeping
it defined is probably a good way to ensure nobody else tries to
use it.

>> In parallel, I found that the GPU mem region should be the same too
>> (i.e. undeleted)
> 
> Only because sc8180x-primus.dts currently defines adsp_mem as
> <0x0 0x96e00000 0x0 0x1c00000> (0x96e00000..0x98a00000), which overlaps
> 0x98700000 (ipa_fw_mem) as well as 0x98715000 (gpu_mem).

That sounds like an error.  Shouldn't both of those regions be
carved out of the adsp_mem region somehow?  How does ADSP use
them?

					-Alex

> Would you prefer that I mark ipa_fw_mem status = "disabled" by default in
> sc8180x.dtsi (so boards enabling &ipa also enable &ipa_fw_mem, leaving
> sc8180x-primus.dts untouched), or simply drop the sc8180x-primus.dts hunk
> in v5 if primus's adsp_mem size is being fixed alongside gpu_mem?
> 
> Best regards,
> Robert

