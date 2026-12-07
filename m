Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633206;
	b=FcoDGvEoVq4TeC/2T4V1TYqvV2YyM1HExuF4QxsYVxGir4TmNvrrc1f/h5pITMIuXK8D
	 uQg2SkC3JgtqKe7MjXW6mMr/nv15UhU5JlP9itYAb3NmwZ0yKkX1z3KuFjNjv8yz5Vlv/
	 9/8kRPzquJEQoRg14/RSWMHBom/qQPAdDcVyOmcADYv0dmYPqJKdoPJuN9hxE0SQlxFBa
	 NP5ZjiUoM5jNqpnhNXMYeRLC8nyYHoXiKuLcap4TtQ6orw7HZXqj23QlxlwNkms3Y5JE/
	 434eiKl+QM4XhJ/ucvDs6z4g7A9Uuad/jJmPlQhzZQb1Q4jGAGGk8lSf/m0QGbS770g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=7yRr4cvbWuOewXw+3sa98OZ+VJIokrAz0rzb+P3CO8Y=;
	b=Bb/P3jD1ALhvxk515uOmNoGosusGSsaICqwFqpR7oURlIajjCONPRGs7SQYhQ2aK782Z
	 mNNmjKShBFIdAJXRUC22XWnW/5b5PWw6iT+E+63yIpjfQuS21Go9WjEEjPS22eERJj7q3
	 oirkVb/ek0qsVHsTHwgH8cEifVl0QNBupzer5r/2LXn/JXwNd2cUnAD6oWqmTB1gabW1h
	 0v+nqwV+LIJVLUYlfE2RRMebe5AV6QKHuxxCfEeqpF+g4gbnfqUoGpu/uFEW941QnZbjJ
	 h/ZfTOiUl593Uk/h/m9ufrcsmEbUrZPTGpwREej9wHl74WHADJH/cFwQfkCgD2O5Lmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="RBDqP/jq";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653E1606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 653E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RBDqP/jq
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1959579f8f.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633205; x=1797238005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7yRr4cvbWuOewXw+3sa98OZ+VJIokrAz0rzb+P3CO8Y=;
        b=RBDqP/jqBS6ZzM933evf08O4Ih1WMhzIbPBTqIOMZ4L1xeK8VyZaAT95yeX952AD2x
         Fm4IBEVULmUl7Ax9I3YO21YQrYxxvJLjVDyFSYYgdYF6SIIv6Dl8S4jTHNB7E3+Fd/Bj
         dbNeTduk4XAchvyNJFPmzTZcO80q4GffQcg2UhMyLS7tvbHAYDK+ivF5dwnY7ktuWJko
         DhMIBEbknV1ClljJ9qSVs9JUOPu1tTzxZS20Wos+AMKsrnKvQPdG5TywPFTLpwXouVQG
         k6DeWPwx04mkBsBTKQRtc4UzhcSLsxyXPOTuYgc0rF36d/YhkrcUKXAxNFHtCCNj08Qc
         idlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633205; x=1797238005;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7yRr4cvbWuOewXw+3sa98OZ+VJIokrAz0rzb+P3CO8Y=;
        b=EebLcikEt25Vm3i9vYZMAu4xNpyrQqjGKkKae1hS5rpGQggKZKlJIa4BwT+HA40S0d
         1dStles0F0TSwUyAVxi5ogkquQ3aCIv5655hFqLxCIpedGYyI04XQ+1Fz8IKmH6buYnc
         F7xPNxzloHmCxT6K/fGxd22xHzZmJcZIGWYJuqjRUg2mnr4zvQd4619uNF9ZC36oM1kj
         oJsaisRzbur/Ja1w12+y/LhdsMq3AxIdrl404OaQRLbgvzx7AbhFmvojDFDwy0xaaRbr
         KYGJrCjdj594rMJESGr95DUNWxfc7Sd22SEDTqFxkHFLWRvhZTmXPomLdZq2N0GoVvfO
         GGXA==
X-Forwarded-Encrypted: i=1; AL+hErGcyRYum+Qb89eqo9s8UDSKz/WrDuwjisu55fpY/0iOAKmovX5PXtKxkYs4MqE0MFBQkCQjdeqEKTk7@vger.kernel.org
X-Gm-Message-State: APuU4Z97+nduR2WPZo4Z6iMT8niHxpON9E61KaRnO5zdotgUU46Meu+v
	3njFEODN3U4yLBVOloHgWxlR35z+yQy1euf2LqF2jHUpPIAHWykgEY4yrD6Ik+YZXNk=
X-Gm-Gg: AZFdTZfwyrScn88xBSvZo0rwGdwlD8jakpLGV64ZbkW/Kd5uJXH30EiNhU9oDNuNKXG
	73WXOk0THTNnH2HPEf9b0RcdrkNJNTowebimnvFkjFlH1dMtsfGocz6c9jRt04w8EhE7P+7jUDE
	BORPWVXm23m43H6hWTn2TuPMnegl/WPPOdjrRE5xks4oJO3fM8y77BKYAuQUGrYI910GfA9TvG5
	809RLXm0uf7bhUaV1LmmiNhHe+Ln1wHNNeafXy8T79OdVHbiaY7Drrbt/PHFlBJX+Cu0oCv0ZbS
	w+WNBLwpugfzBrlYcJSzm0RXrUFNyTkTr+6LDiF9B0nseVeZZgcNoO98NpU7vE7lO7pGuGTQEY+
	JHyirCs9d85FafjqsPaFkEMN62Ol9tXktqtKbOebt/OLMwEj9zkpBXQEwBqkf+Sgu+fuMrBIKE6
	C1Ixx4CBAbSJm9LbYU0qjXnw0fsETskRaNsK+cH3RKskSjNdMqx1yXR2nyMCoIMHc3A+sG/8pKB
	tQvtC0RU4hGY5ftbcm+z8HKgvDhMnfcnISA3DhI66pVRuOfFB07HQZD67DE+5lKkZNvfUOwa6WR
	1pZN9JfP6yNhw6xpZdfECcYVwiDQF1JaK7QDNUv5rwIGz9lQdaK+30zSFJeFm2A1KWisnE0kIDI
	yhg6z
X-Received: by 2002:a05:600c:a49:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bbeb8cf03fmr186378865e9.5.1796633204690;
        Mon, 07 Dec 2026 00:46:44 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17c68f0sm124391895e9.3.2026.12.07.00.46.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:46:44 -0800 (PST)
Message-ID: <441a371e-9ed6-4684-b9a8-5fa13a6d622d@linaro.org>
Date: Mon, 7 Dec 2026 09:46:43 +0100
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
Subject: Re: [PATCH v3 14/19] ASoC: qcom: lpass: support LPM memory type for
 I2S LPAIFs
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
 <20261204-topic-sm8650-el2-v3-14-8384ef0ac751@linaro.org>
 <sashiko-outbox-250264@kernel.org>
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
In-Reply-To: <sashiko-outbox-250264@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 18:08, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ASoC: qcom: lpass: duplicate MI2S DAI ID switch in
>    is_lpm_mi2s_port()
> --
> 
> commit 7c76ec9c8122717240b213ce7bf7296a867709a0
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> ASoC: qcom: lpass: support LPM memory type for I2S LPAIFs
> 
> This commit adds an lpm_type field to struct lpaif_mi2s_desc, stores it per
> MI2S port in struct lpass_data during probe, and adds the is_lpm_mi2s_port()
> helper.
> 
>> diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
>> index 70d64bf3f0737..71f1274dfa892 100644
>> --- a/sound/soc/qcom/lpass.h
>> +++ b/sound/soc/qcom/lpass.h
> 
> [ ... ]
> 
>> @@ -261,6 +269,19 @@ struct lpass_data {
>>   	struct lpass_sstream_ctl *sstream_ctl;
>>   };
>>   
>> +static inline bool is_lpm_mi2s_port(struct lpass_data *drvdata, unsigned int dai_id)
>> +{
>> +	unsigned int port_id;
>> +
>> +	switch (dai_id) {
>> +	case MI2S_PRIMARY ... MI2S_QUINARY:
>> +	case MI2S_SENARY ... MI2S_SEPTENARY:
>> +		port_id = mi2s_port_id(dai_id);
>> +		return drvdata->mi2s_lpm[port_id] != LPASS_LPM_NONE;
>> +	}
>> +	return false;
>> +}
> 
> [Severity: Low]
> Can is_lpm_mi2s_port() reuse is_mi2s_port_id(dai_id) instead of duplicating
> the MI2S DAI ID switch cases?
> 
> sound/soc/qcom/lpass.h already defines is_mi2s_port_id(int dai_id) with the
> same MI2S_PRIMARY..MI2S_QUINARY and MI2S_SENARY..MI2S_SEPTENARY ranges, so
> calling it avoids keeping two copies of those ranges in sync.  Taking int
> dai_id would also match is_mi2s_port_id() and mi2s_port_id().
> 

It will make the code harder to read and maintain
