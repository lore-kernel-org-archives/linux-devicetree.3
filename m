Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914660;
	b=dzJ/REZVoSD0kZW//Coyku/N4gxCRP8WRcuUzFuiWpgsUgABbETEmUdvLeP3mILnC+Wq
	 jHGLwkUUA+8I8T+gS9bXMBQe7Qkwnu8nrPk3bexfqOLCfih7iCeqIhsdSqK9NyuodtFlE
	 877af+d8J9UmRLIRms9mx2AIJOnPGiyK3k6dHE2FNnPtuS2AlbP2kh4EttC5DYLDFbo/U
	 bBe/Vi5Xd8l8Fj4ecYT5UFmk79ccWoVgBukK7twW/sCKUFl3C0FntSfoz4RhJPJela8Rk
	 gUnv8yVAzkRxwVYdoU+8FshrqzEZY9Sr3HTS71jQKiJAVY3HX6hxZEv74pq1EQhJO9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=G2ickzbvLNjnlHsyl/6inQrnL+Jifs2MYrz3LnD7c9E=;
	b=M8xeL/bbLzf1n4Sgtc+4D+HRx78eUKGU+lVxvrRjtzP9o41tKJ0ur7KbfhyPIBVhtIu+
	 PNhbOhBPbN3YJ004ay9ddQ9gw1uGiJ1H+0v/57ZAAQtgl1Ef9MVgaVqOiwSPyaZBhVsH6
	 Sn+llLWklD1PmrIiWODE4dR6lE4iC4wT5zXA/yave4zHSRNaJS0ZG44zElhDd8BLIcd4X
	 IRqzCcZSe342wfTXpq1n+wb49PchMu4QLyPe0u74PMbBNoqvQyXT6rEbJ9ariNThjYTmX
	 VTjeYsX6mwACbGSI12p4kf+hzLXHXhltya6JIh1xoy7/uL1GpF3G2imU9bSp7jpo1zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oivnYGM5;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5FC606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A5FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oivnYGM5
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so4506735e9.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796914659; x=1797519459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2ickzbvLNjnlHsyl/6inQrnL+Jifs2MYrz3LnD7c9E=;
        b=oivnYGM5beLkwhTxpLiLL6onhxjSY26snwmTZv6LREvK1FHNYbP97Cs+UfTj8QKO+Q
         so/ypDKoL35jfBjemnFEVazkWZvwvkw+lntbowm5iN2LrEcu1H7nQHzDL+NMwQyBVZWY
         /5dhzseVR1PRg9ZQXu/kzWfokPahR9dunEtBiWGnlq7Hjm4TjkeDOqirMQ8p14FPCC1l
         RtMGtw1pzE7OznCeFRRrKsRbmjGqU5WR2plYGmBkD2pL8A7UgbbkI/F3C4uUKEswoVsx
         1BG84Ph9PxwPUOuhsBbRIdmEfBwdLF7RLPJ9Mxk+m5wclVND8d6o1OFncRLzKZrkdq78
         tX0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914659; x=1797519459;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2ickzbvLNjnlHsyl/6inQrnL+Jifs2MYrz3LnD7c9E=;
        b=ibv899N7Re7ESFGDSMlhSlgxsB5D25PPcj2iyLh2o25/PNGuFQIV+K+EXUidcDRw6j
         NwyTkO09kxohgCZrsBtN6Lr6cM53D2VLgDyoyIFFLl+jl4Q8QFqtqexBLZf63NUqivID
         ZkZAbaxfCLejLTdZtdWUKaYLPLkQR5cnKBGik+UeBXH50xo7migeAxCg5IT0afpzeMNz
         RqlWPXL7uaIAUmRgyMGrutXMlpZFiIZkMU17cY00SVID+Wa9f4GV+/dZ5MrYFMGX+7P6
         9/AVGNZaZG0IKK90GpUEpVJ4DlMlo6DIMBYJ7B/MbK5bjgJTUlkLm0pJTxL2mlyXil9C
         Mj6Q==
X-Forwarded-Encrypted: i=1; AL+hErGtXg1FozdpETw79su+ispUb4NoCmjO7+JEeC6Htr245dbFqcLCfqHFvb3pU8Au2/L1YGpgiGzI/AmK@vger.kernel.org
X-Gm-Message-State: APuU4Z8YudWcUqQrzQEd6T1ZkIHl7xIOdoDDJFkyUQ5SR5zxPN+/Cs2Z
	LPTrbOEZOFF2UYx5HS6pjfkO5zUV5Pj9n23s53p5kCHSg9rQ6ojf01AFl9rN6LH7wtg=
X-Gm-Gg: AZFdTZe78PhyXRbZfrx6+3HCnZsxDoseLOfj1CSsEnih8u1xocLIToEaiu/mvgXmMNi
	rWZV6zH6uzB+8tRqT9VofeRRNkmFRTixT57J6bgxo/OIPHDqnaRwLEDISlIx8xau7jtGDxCiEpV
	cWmsfbuEglOrBXueIk892r2k0z8fQPttoULe1EFcCUCoqxNBzXjdG6TOCsLej7g74x3zsXsi8K6
	u8/gVMsPidztr8fyZx5UQgfQAdRl8QSpDQqfL7E2sckqfg4Wnrox4cqHf9UWlDpbj+bJV1QDMOh
	iOrcMhdKf/Odc89rFCvu1BphyHlRK0F+9hPfel7mT1SnS/C+lZdvd6hncXe10ediTAb0sFstO0P
	sXKx/SCjh00puWuB47jZj67wPbOaPZi+lUXUmvjqBEsVO4o4MCSlIC0qzEIwY63CsU7aWdLazMh
	AATFn5UgM889WWtKc5OTtNTau3RP+SEPCeZrQvepUg6vFyAL/4I6PMRKcJ7GWzARuFbFlGNPDTe
	VQ2gssuyZ4nuqArkhTs8HT4NNr/f319XV03hjjJiI9g8veJdRpGmoFr7Ov+O5I0SIJ4v/wMWutF
	tu+ocg1WFKIKt/DDO12Z7rdVZ3dcvUdzqgAMAZ0XXrOhK/f+I3Z0C4ZtTKnDLgyoKOcMkxn7TiB
	uD+Inqu9WCw==
X-Received: by 2002:a05:600c:515:b0:4bc:1525:74a7 with SMTP id 5b1f17b1804b1-4bc152574femr44673575e9.35.1796914658974;
        Thu, 10 Dec 2026 06:57:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:89c4:c895:3c9d:1268? ([2a01:e0a:106d:1080:89c4:c895:3c9d:1268])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm14553205f8f.54.2026.12.10.06.57.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:57:38 -0800 (PST)
Message-ID: <9e555ce2-9adf-414a-8e55-6695e0653e0b@linaro.org>
Date: Thu, 10 Dec 2026 15:57:37 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 0/3] Describe the Amlogic S7 clock controllers
To: Carlo Caione <ccaione@baylibre.com>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com>
 <axq9PXZ3MC1KNUsA@macbook.tail959722.ts.net>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <axq9PXZ3MC1KNUsA@macbook.tail959722.ts.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 15:56, Carlo Caione wrote:
> On Mon, Nov 23, 2026 at 10:20:44 +0100, Carlo Caione wrote:
>> The S7 clocks come from the firmware, over SCMI, and from the PLL and
>> peripherals clock controllers. Add the SCMI node and the two clock
>> controllers to the S7 device tree.
>>
>> This series depends on the S7 clock controllers series [1], which adds
>> the bindings and clock IDs used here. Jerome applied it to clk-amlogic.
>>
>> [1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/
> 
> Hey Neil,
> I'm going to push a V2 of this series because I need to fix something
> that just came up while working on a platform derived from S7. So feel
> free to skip this V1 and just go straight to V2 (submitting that right
> away).

Ok sure, no problem,

Thansk
Neil

> 
> Cheers,
> 
> --
> Carlo Caione
>   

