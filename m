Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895851;
	b=LDJ+K5zU+bDYuGYuVZKt099bC1BYpIZpjoj25DibcxuLHC30s0cwNQRI5UAzPP5XU+Me
	 c3q9uOYe0SsbDoIRRNZyVCXV3roUCkcCMmSpR6LwAqyE+r1kT7u6MOQxSakrsBEHXPzSX
	 B706iGQKhYya4M2An+fbdhWNOTwkOCUKBD5aWGlbrdBdKMzFyPXkliYIZYFQHKS54A1mm
	 LWpk8/AMqco/WZ5eWAIVRYpwaHkTaXM/u8rTgszrCqXYD/SDttcpxqRIDaRU+JdqYc/7O
	 7w7BJZjkf7dZkYorAU3nFcWRtxVa15AI5DXicU8Hjxx+nqz9yC89LM+w4ws5APgG1Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QyZ5+kNAqKWc/um0r7cDepgATWOqfPHJs9u+zg3TST8=;
	b=20KP1ViVA2n5j77aS6Qa0aI0gZQLbl7foipjwsiE79wHyg+uvyQUGJLuriydQA3CGzcg
	 ImTcoVAsHJENa9+3JiothV3t8e1lwz3UdUb4oM+OBYnyhMRvWdzWDUvvoszIPLfmfFCl2
	 9brFV94YJlziODvaFC/YNPay24ai4p4eeDu1A9AABzbbyP9r5CogEW4OkcKKRk+VJLLyu
	 pucgbd5oFpw+6HpMrA4zdBejaSGMipL+Dvz9BOhAG1FUVQ/lyW6bx4JHrBmbORoF+6kGd
	 F1QMj0c0zcWl4OzURoTkCrK6iD9gXvqVulLmdFHVkNa7AufWuz0t4H5E69zKOjrw1sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJ9cKY0E;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868F9606A683
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 13:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868F9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJ9cKY0E
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c56ac34384bso156344166b.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 05:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895850; x=1799500650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QyZ5+kNAqKWc/um0r7cDepgATWOqfPHJs9u+zg3TST8=;
        b=nJ9cKY0EIP3XpjFGuX3Kf2RJYdlbmeikjyjUcsN4fCsLYxL7x/Ydqzz+gz3EPO3fHV
         p1wz7DisomWTh4FehsFHNDbmP/P5pLabo0cTq21uyZKzrjYrWyY2g16qW9R+oUg+QEix
         1qtsf6FKxNPEwiEfi1PQFrNX31iMA0wFtb4pWFkYrdvJAKtGAqwTyVvEoD8CYDg/SyNw
         rWF/dmsaTwCFTahBQ8lqaU9Mul1iFfXntSYeShp1ZV3wo/2WaMrGIXagSMLojtcWeEU3
         cdIpghbu/KcfMPFkggPjnSuubI584XMdTuEv7GNBWSHq4UUQAbrowlU1r939zxXTjlzR
         idJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895850; x=1799500650;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QyZ5+kNAqKWc/um0r7cDepgATWOqfPHJs9u+zg3TST8=;
        b=YlwWYUhTs8bC3NOgvaxnYJSdPUX70yj6QG/bLXl0A0/E2lHyInoVs33t/tFr73oskX
         Cl9KqhtnaUrx1aO6A+T4kigRvQayDNGLK+x34nW/cXyulrq2SXFa7UH9bz6nEcUApVFz
         SbaYUUCEbCyd1J/T94tswFe8VbeWW1UQAmYy0r+97ENDOW9nIenkTZhZoDDucGAOhVGe
         OEQRhqrsQ0WJkavCOSR/ogpuF5wNhcTAHBruYxv5Z1Fz335ZCAtn9AyI1NQJBZp8M0iV
         dLZi45Za34a02rxMm88XYSCkwnBkovVSpWVkyTcRQim8pd+f1vGTnpcphudsA8pvZykL
         v5tg==
X-Forwarded-Encrypted: i=1; AL+hErFfv5UyW0FPZQyqg5m3+PRC4VUgb19jiNYkaaOf03FIvr+TLPC1KV7ZzXuBOUL4OOlr5AGOhbIARQbj@vger.kernel.org
X-Gm-Message-State: AB4q+uHwJnS8wsgtgp5o7ZTBNcA2XIrNC8es5d3evwcwHC/RyrQBUlGg
	QYQyPNptVwme/fBKiIBAaoUj2nR2M0vXQawvTrtcfBlXgvV91+a1DkLW
X-Gm-Gg: AZFdTZc7PNILD2cEzuhFFpCBv0YPhBNwPRa2jwxs/ySWsbhlSsvd5/D+9mvI7QkEGik
	S/yQ2oVlS6Hhn8i+yBQqkIw3AKe0ijR+j+Rm3lo0ZlmNfU7+lo+ZQBWFoigc9kkVZEDNyrnTIZL
	KqmTkoBjsCyLwDGl0VNS6D8H2VIYJOkBxE3o3RaKlE45qihA6OPgm+vzyp11/z5/eD7jY+f0+om
	LYXz+iW8J774qrHKFv00GkiC2OHeX7A+tJTXkHjK2zZ9eb+GqDM8oR1PZsk0dMu0DSX5pVC3bNk
	k9SvzaEns94pF9vwPvg5XnOPweZCH4+PCnYizcpO8IlKdmkagsXnqpcOKtNwFZjsVOL/lj5ESEE
	F6V/IyZyeWS4FEaWwbaui+XU6+eSOSSM58dv1UqxiVMMWiL7emoIGbjCRUUaZXw38ts2EHWIjlC
	2Y5P3Ly7hJXmDOpF8MW+zflWSlAIjzDnT9K9O15l1zZ+QkoQsSIVqAMWRQLo7lFx2q01UvAyiDr
	KgcLWMEVGBEY5mzBMWFaUWho7h3qYq4kwgmuIMFMgNFQxVWQ15BSUToZ1hHYqaK7VW931ey8N/b
	7+RG1wnBeR1MljxkP+lCQ9z1EdFvH4qehoLNM7gQzg780GaV8gPIZhRlEgoqHdNBJcRNeOrmD6s
	=
X-Received: by 2002:a17:907:3f28:b0:c59:6a25:f94 with SMTP id a640c23a62f3a-c59ea7f8814mr2102807966b.13.1798895849630;
        Sat, 02 Jan 2027 05:17:29 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ebeasm1263560566b.78.2027.01.02.05.17.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 05:17:29 -0800 (PST)
Message-ID: <7e2f62b6-108a-4c10-afba-d6f97ce47b5d@gmail.com>
Date: Sat, 2 Jan 2027 15:17:28 +0200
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
From: Erikas Bitovtas <erikas99876@gmail.com>
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung-a52q: Reserve hypervisor
 memory
To: =?UTF-8?Q?Miroslav_Mr=C3=A1z?= <mraz.miro@seznam.cz>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261231014816.267301-1-mraz.miro@seznam.cz>
 <91ab3261-d3f7-47c5-ad64-fba09b3e0348@gmail.com>
 <179879076334.1342122.7894853709323411489@seznam.cz>
Content-Language: en-US
In-Reply-To: <179879076334.1342122.7894853709323411489@seznam.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


>> Could you move this to sm7125-samsung-common.dtsi instead, and then
>> reserve more memory (0x2000000)? That should fix it on A72.
> 
> Yes, I will move it in v2.
> 
> About the size: where does 0x2000000 come from? The comment in Samsung's
> atoll-sec-common.dtsi, which both phones use, gives 0xb0200000 to
> 0xb1800000. 

https://github.com/LineageOS/android_kernel_samsung_sm7125/blob/27e3ac7947d5b00296ae49abcb96ca5238690ad8/arch/arm64/boot/dts/samsung/atoll-sec-common.dtsi#L73
Samsung maps 0x200000 in its kernel. I guess they did it to keep the
memory mapped continuously? If I try to reserve either 0x160000 or
0x200000 and launch Waydroid, it still crashes. Probably needs more
memory reserved.
This will probably be easier if you just cherry-pick the patch I sent
and slap your SoB on it. With it applied I get no crashes.

> 
>> Also, since you're fixing a bug, you should Cc: stable@vger.kernel.org.
> 
> The A52 and A72 files are not in v7.4, they are new in the current merge
> window. So no stable kernel has the bug yet, and I think Fixes: is enough.
> 

Fair enough, apologies for confusion.

Erikas
