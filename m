Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320922;
	b=ia5kQr1cU9dC/ufMxZ2rSkHz475Rrt+kUzRM7+UfqQVSz4AN9gMk5NNw6CpQ4IvrCuvJ
	 7p9lJ/BLl/wNo3HmqRNsKrvCKdSEKWUZbb3ZVYdHHKCGxq/JzKMYRRDPstZI+2OoCkQ7I
	 OuZ4bjSBbqL2u0/SFBNE2bFiZD92NN0Autb3tNmhZxJkQmh1JRVMbreM4HiPThsTBQuMb
	 iaFbdvzqr0HcHVlYxSmzak0QbqgjfZmaXYNnKXYf8K0s5izYQlhtV7qKfnrfPzCzFEgw4
	 eXzf9ZifXgS+dGC7f1FnvTisOCB6/i5XLGgxmbUaLLZi8oMWkkHUUeeHhZ+thbRiZsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UeWB0Nlvq52FJL7E1jj9HJ+e0wHsWPbW5Sp+p6yBy4w=;
	b=TJH0ClCpwarVqHpUe5HuZcZCjdZxEbIz9AkCAfZJiGSJHG+P+vKVUlO4hWbrvPpVOFrr
	 wDyyyE2WPa8DIuSlW6LkCjK0drMzRZaT1Z+OOBAYB6A1kzx7JmatERDnrUSZk9+KfbzPo
	 ARP0zR4yK82FWHZ2Phk8pBGBNUGKhpHdkcZcwY9L57tHiVHG3Dg4T2iqGL6ObqBK0B87g
	 uKHKzDXMuUiQvzKxlVtnQqh+zBC8vF6l5zXLHeN4VQx/jK24ikurYPlRD16W3ZXa8IUwM
	 Xk9JHYBCsViqfLPARpta/BE2juqqdmjrmIn19pArJEynTVJHlLAQgOKoT0xpVgPm/lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="A/70PS3I";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39996606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39996606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A/70PS3I
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4e8cea62795so183221f8f.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797320920; x=1797925720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeWB0Nlvq52FJL7E1jj9HJ+e0wHsWPbW5Sp+p6yBy4w=;
        b=A/70PS3IrSQ5kwX6IUfrJmWPUBIYu7UdBL5svKzNV1qVRunZF8IQhdY5Xx5CQjZlnc
         Dy09TMuz5iFiFQdzjfkKLKNaiKkSUvRaj27S3/kaKaYLR5xwDySMLKcBKFmHGptM/xc2
         XRyVqri0e16sq70/f3efd3roL+BAd8b9nxEn9MmjEBv50md764lNSCW/9GkcaJuoJs6u
         +b5peTFFhoTVf7gtdZlijtVpXh51rNP6oXND3ZrS/2coa1Iv0KRnS2uuMhS/bLZRTZ5B
         tnTOEyfXJpmmoXNk8voCZ9iXgxLeAO5xLbXthvTj1yMDPM7TaEk5hpeykV3ENgWmawBs
         JB6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320920; x=1797925720;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UeWB0Nlvq52FJL7E1jj9HJ+e0wHsWPbW5Sp+p6yBy4w=;
        b=A/LRVvt3mYNpX24wl1F/Wa+MDU+jIWibFviJr5XTx82Iq0hSxg+fUN4zUu4/Kn2dde
         8TE24JXa8sZqG6K9AWuCnwMNYcvFPA/A/YY2/YIKMZSdhVah0+Ygkt71zGiJ7Rx1dvdL
         gmMzdlOT+XsCOkbF5jZoen6k7byLRVMNdJ6OZLK5IouarJS8LStGfiD+RffbO8bArIIr
         cRf32JwjxQ9lH6eadnn60BFGVhWik5HCoWVLtD5VtBG2mW+8gHbKvqMuDuuSFfJFLNMv
         NFz5E+Kw2Ibp89Mz5In0mpwaoELHk6ElgZIjzf8fAQ1Hut7n4RcSyORxGwcW0IEoHGQ/
         rpyw==
X-Forwarded-Encrypted: i=1; AL+hErFJ1c6W4Uc1HkVtsYLt2rV/vLra5tPyAp1S9y5LUSfZ1oPAcrNQHAPhTtqSvsT6xchnMIqfcMAJtO0b@vger.kernel.org
X-Gm-Message-State: AB4q+uGJtY0TUEhwLm/qsbeumhqjZ3iedNkoRSzPOMCfeAByESUzBbRD
	3niZ9u1B+aRAG/FpdohAHsfwqxfRmc4smXKHlVN290PALNxe9scHFvIlFIykKtoApAI=
X-Gm-Gg: AZFdTZeaF0m9la0Sp1Zv33D0nvKMdQzP7fCnEdrAuELSWfyrgChcHpoXVfM3YEwdjK0
	JJpdxuGcovFcbC2hDQqH6373F3G7xg42vCJOWuszmHlXGa1QIY2MZyxH0KkSWDO0iRSsECM4IeV
	FzH+IeO00e/aZwjltGOItVIvSmpijNQ/6uISRItxbrIlFbAFjqPUb2LFMisywgYiY53exTD3Huw
	/mUrn8VDcVZ9uJQNJmBcN17KidpYiHAZpbOWl7INIY2qFz/eZHlJ/GRUCWNIMmqbf3UYjCvuG8q
	ADf/B/8qKZ97hCq6m6ed4zNAV42Wa4db44Bv+QZQlrkfu3Q6FVwdplmSSCCYy5veSBbo/Kxww1g
	1d8o5LKgRhp80ab/wfkHxUWr29jooudEaKH5yQFqWXv6VErrY+1jehjEhlvACbpgFEPNs21Z95M
	OJIa3E5dkGOwf80ToOxf+PawBQU5sQbbtifOZQHBEZ8K+EZloscOqk4yw7AB8HgADsAv+WVddAy
	taA8k1x9qNvt2WEOTarOzDMkt1oFVPEk2GIjuLu3xm989HYRzWMrfwMotLo51wHP2OwU4lmAZrm
	GMzXFm9C+8JDUKoRiiur4CGPxOkXZ2afqLlMo00XN22oAWJj470BAN1btjMkZNyLghUhW/wwJim
	BaCHQntkEak85FI7NlZo5h8PShlYV8wfX7+IR8Mu2iUFHudmqM6A=
X-Received: by 2002:a05:6000:4618:b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4e9023f6f1amr2940549f8f.4.1797320919559;
        Mon, 14 Dec 2026 23:48:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:5524:ea29:a745:e19e? ([2a01:e0a:106d:1080:5524:ea29:a745:e19e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f582bsm1781835f8f.28.2026.12.14.23.48.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:48:39 -0800 (PST)
Message-ID: <9ad9e666-c4e2-4909-b6df-c65f48895ee9@linaro.org>
Date: Tue, 15 Dec 2026 08:48:38 +0100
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
Subject: Re: [PATCH v5 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-1-02f2fde714b7@linaro.org>
 <20261215-accelerated-beautiful-nightingale-d1c59d@quoll>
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
In-Reply-To: <20261215-accelerated-beautiful-nightingale-d1c59d@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 05:54, Krzysztof Kozlowski wrote:
> On Mon, Dec 14, 2026 at 06:44:57PM +0100, Neil Armstrong wrote:
>> +  compatible:
>> +    enum:
>> +      - qcom,sm8650-lpassaoncc
>> +      - qcom,sm8650-lpassaudiocc
>> +      - qcom,sm8650-lpasscorecc
>> +      - qcom,sm8650-lpasshm
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    minItems: 1
>> +    maxItems: 3
>> +
>> +  clock-names:
>> +    minItems: 1
>> +    items:
>> +      - const: bi_tcxo
>> +      - const: iface
>> +      - const: tx_mclk
>> +
>> +  power-domains:
>> +    maxItems: 1
>> +
>> +  required-opps:
>> +    maxItems: 1
>> +
>> +  '#clock-cells':
>> +    const: 1
>> +
>> +  '#power-domain-cells':
>> +    const: 1
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - clock-names
>> +  - power-domains
>> +  - '#clock-cells'
> 
> Are you sure each device is a clock controller and needs clock-cells?
> Your commit msg suggests that but lack of headers for all devices
> suggests otherwise.


Exact lpasshw only exposes a GDSC, will fix that,

Neil

> 
> Best regards,
> Krzysztof

