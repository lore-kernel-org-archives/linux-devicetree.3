Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825769;
	b=Y/QpQfub3tVDYCxWRyD2qw5EUWXIY7vXPVdG57hIECESKKclOF5oYndu5XqZWFw4aj39
	 z1cMUn78D6XXlaT2mZg9REFE8Y30XUk/waR2/CHOsCnoK70jK0KuwkUc7J1MUQ9K6kFkt
	 ZBVmY+AP3njx4vYJE78Hj8lglzY+yW+BrcV0/dLXU55zQ1M2TBlZlGUyZM3+FW2LzAT1z
	 ow9FlVA6mN9wEQTesyChK4wjdhr6BjP/ysgJTkBQRatmomIYYXIANk2H0YyrPTss/jP72
	 q/1IhhI7xwLFkSfvaS4zImzwul3ZjSvoRNeg1gRxRI7lW95Syvj/Ji1nMx/ckqQpfwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O4Sw+2BP1AWcvVHyG0/fiK6vfNc1K7LvhbW0qea0EPs=;
	b=1W6ev9SAJtj4+qCQZaO7weBUUPV6ml3+RUpSQxBtYD0stYTMIv5qpTASUp2XKyRQm2ee
	 p25NbxJhyju2b21taNJKj2Ie2CV658A9sr8SGjrYHlb0Omkz2lPhzqXLp8w8ZTqRGTycG
	 eF/tCiMzffDvDk5M4RlSDsOi8F30NBdFzKAlcdOrG6sRYYbaRyZzHCelp0DKoTzgaDHkQ
	 XlPBLmLZh2FNKX2WzO7YWZ0NRFgC6cp/hii2sYEOUowfARDFwAC0Ufjdo+48T9uOJbCFK
	 b50Y7U1G09QyiDRZ4f00XvU94nTY7IO/F9mRY2eh9tuLz7rlLW/wiwUwr99eGzev7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0glaWo2N;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2885F606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2885F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0glaWo2N
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so728326f8f.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825767; x=1797430567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O4Sw+2BP1AWcvVHyG0/fiK6vfNc1K7LvhbW0qea0EPs=;
        b=0glaWo2NgL0Pj8U4IxcIXDX3grwyFJ+j0ad9ugUHN9Xgyakult5aGxvNAOLEyo2VgO
         Pre2LQajLrI2hJP7ZbyWlfbsSwgsvD6nMZNY8OluYorW+OeDKpw09quXZroNlaT4MHq2
         +OzI5mc1gZ3yPxz48l4GWhDHJiO4c3nc9w9Yn3tyAw/ePvdvx6Wu5so4GiljHSeMajGb
         ++hXuiIVq8Qn+Jynefm1GaedFHa5xv0yTU+28svhBcOnuY06LUIQuHjbE/rWhKs9iMcr
         KUzv/VqQ0ioNFa/sHt7h6XgsEo08vyu5VZ8qMQIv02xKvXJvgb0/YORjyaVz42uYiICb
         lqtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825767; x=1797430567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O4Sw+2BP1AWcvVHyG0/fiK6vfNc1K7LvhbW0qea0EPs=;
        b=KhEOhD4Zjb1YVXyvRIWHp8v2N16/y+8anL1m1ZPhQTY1+i6qVNxoP+YCk0sNBJd9Hr
         dIFQLbpRfFlCvjUTDS8Qia7pLmQhpv9VtqkuK4kloiWYfQqqbW+fp4XNNdMhjzGBz2y5
         47SnN+G1yhL5nNjulKotKB31ACsIDYyf14JvcGDvGtDrqiJm1fGihfN0RPXizBnzjl38
         TduiMMN/0lljYoqu7d0mZ4CDrDAK7RKLTlb3UVuFLYF4FL075GiPkFWwpLv/dXDw9EC3
         oQssdwLh7pKV4PluT2FmD0s3R7sROlid+3UJ8kx10ub+Yk67hUr9yjeXJVrk90pvnOWI
         alog==
X-Forwarded-Encrypted: i=1; AL+hErHtAGNKof8wTgwm+5LtC8LUgy1+3gy8UJK7aZU0ccetWui13U8q+qbPNgr6S3mSdsMdwymgBgjaCTWb@vger.kernel.org
X-Gm-Message-State: AB4q+uHQyoJe3I8eMSHYIm0SBmZZKjskVul3FRNK/YKfcMzONZjx5oKN
	ZrX9Dm6ZNqqPPRPq8TWg9a0KEoD7myVVGk1/M+LVWGaiUz9UYbrH2wrz
X-Gm-Gg: AZFdTZdbDLXWMvhgCvfxKxOUDLF2aDP3Dh4K/Oswh4aDibAYqXlxHLbkhGUPXGTImGJ
	9QpWFG9ju2KfbvbgD0ZWCGB1hjQfk5Ydeu05TFwbDyl+yOlEtVV62T0C/xW5YFqWrfutv8e+Zif
	p7DF/XOkEzoQkG1QYNcCKyFBTh+KgjUdXXlsFg6yn4x2qfonH3rl+zMq9uh2dGc1gfbHFYlv95G
	mGFw+G1StmzUqZih6O1ClTYVeycxrl7QBiA724PqUJ/cETrLna3hOju7dSn624lUnVSkR6lYcVH
	9qadv/oK90T/T8ybxcDICpXVKLVpJDiG+MD2rV4UrM4c++6Yd8rUqYNeVo+rOm+0f96mfkHSKlg
	pBj87HP7to0jZaPqNNXTfCg49Z11neUKERKhK9+rGDHhX7EGtK9k59fPRoOokIIvWWZWqm/Dz0K
	gJrp354+YOidwy9ODv07JnT9VaMkt0ZwmdMxzFyg3mZGSaaF/FE8/uplduWEl4jI2jqjyZ2L2uw
	ltxPvfgrLW4XhVdB8pPba6P6C6jgx/hRcg/4ubAz3+CuYFIVN0s+QhZNn5+aRUXONOo5Oyzw57U
	Y7c6YjBmsdFxAHZzuDISwxHQr2wycxiJ7eRDUXqyxkz1ZAJKeupqJzdrfaJQS2grDoVSG72WROw
	lMTqoh3sn/1gPEy4fIloJx+JbORceNw==
X-Received: by 2002:a05:6000:386:b0:4d3:3bd9:9b4c with SMTP id ffacd0b85a97d-4e049d9f295mr5410534f8f.30.1796825767282;
        Wed, 09 Dec 2026 06:16:07 -0800 (PST)
Received: from [172.24.138.145] (ipservice-092-208-244-106.092.208.pools.vodafone-ip.de. [92.208.244.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm6163583f8f.35.2026.12.09.06.16.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:16:06 -0800 (PST)
Message-ID: <fd9494e7-40d4-4782-967e-dba59a000f0e@gmail.com>
Date: Wed, 9 Dec 2026 15:16:06 +0100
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
Subject: Re: [PATCH 02/18] dt-bindings: iio: adc: ad4170-4: Restrict channel
 inputs to valid codes
To: Conor Dooley <conor@kernel.org>, Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ana-Maria Cusco <ana-maria.cusco@analog.com>,
 Conor Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-2-18578ab50524@analog.com>
 <20261204-unlucky-semicolon-28968a3f3301@spud>
Content-Language: en-US
From: Janani Sunil <jananisunil.dev@gmail.com>
In-Reply-To: <20261204-unlucky-semicolon-28968a3f3301@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/4/26 18:44, Conor Dooley wrote:
> On Thu, Dec 03, 2026 at 04:19:42PM +0100, Janani Sunil wrote:
>> single-channel and common-mode-channel select the CHANNEL_MAPn AINP_N
>> and AINM_N inputs just like diff-channels does, but they are not
>> constrained at all, so any number passes validation. Likewise, the
>> adi,excitation-pin properties accept codes 9 to 16, which
>> CURRENT_SOURCEn I_OUT_PIN marks reserved.
>>
>> Apply the diff-channels constraints to single-channel and
>> common-mode-channel: AIN0 to AIN8 and the special inputs 17 to 29, with
>> no DAC output on devices without an integrated DAC. Restrict the
>> excitation pins to AIN0 to AIN8 and GPIO0 to GPIO3.
>>
>> Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
>> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> Doesn't this just get mostly undone later in the series?

Patch 17 does move most of those constraints. It keeps the same limits for the 4 input parts and allows AIN9 through AIN15 and AINCOM on the new generics.
Patch 2 has been kept separate so that it can be backported on its own. For example- the existing binding accepts adi,excitation-pin-0 = <9> on the ad4170-4, even though the part does not allow this code.

