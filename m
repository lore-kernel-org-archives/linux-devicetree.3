Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517939;
	b=o3Bk5MuH6l9UDg1tereu5ph2ejL8W8ZyQHLiobR24XQrOlDZniQ7Qz7DVgpYYo0wRN63
	 zr97CNTC4/J3i/W3TFIQNfTfu+5NPCKpFLh67D3zX/QU4L95nJlkipPGu58LXMULxV4dG
	 f7OTfjyQLAsxY73B6v0HmxwTi0ut9F5+udO3bXeZhqMWOC8UzWU1qCdSqQhT8A6p7RJ1m
	 S//CbBeA5ItcYx/LMtlTEbjCO3rYQSDlARnhyGDfOUQcGKwjROUn0MgQ9Xz45qrNPXrBM
	 vHBpe0QazlPGaeFSaGNyxwDlhBxgzlpkOHcwMVaMxilGTpbBSTeBujbpxDVoLoXgpjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zcypmspZOGkQV/G1Bj004fPUTlDFwnQz+xjz2J++tsU=;
	b=Kx2R820knSoXanF7KHsDE92Rh+wV9rH4JieW92+qY6TFJqVKLSF2G4F/iB6xG2l4p8ip
	 qBqPr+rRhN2P8EHAblr2n3pfmr2NYzyAf9fyfht14ADUdPKzw9Vv+JKAsZKcGWZW6GbWl
	 /iXpN2ly+5Vye+zMCRmj8SQybq+/dcCduPn8ysBTk7H073iVNhfNcVoFLhlEtBORRq4p1
	 L7yIYP/pUX2RBLsKul85uYS8WH8D96pNDQemdERm5++Sn+fJop3C4wQiToBEqKRWghZyt
	 CHolw5d5XFR6ml+l+Bik6TlUQxfvvHW/F73aF2i2e0ufAjchQp1fdUmfKMe/3+JUOIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=faJvdKYy;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F27606A332
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F27606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=faJvdKYy
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso7631465e9.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797517937; x=1798122737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zcypmspZOGkQV/G1Bj004fPUTlDFwnQz+xjz2J++tsU=;
        b=faJvdKYyDJF/mCSyvUoz0t33Mlaun1rBGVKzox0f1m8D5ziU3N/jcLxd73zgI8Ea75
         nViQ4WgW53rYTdz2y0mYyAZwZZW4ckHsGf75OeIikPmxRin5Bh5Seoi+Ul73ruwisrfu
         2c0/RZZ9JBJCzf2JIxJW7oYk6FwVawIKhdB2+FqcYqPp7iC1CYUoUhDHRlk7n7PLVUuN
         ERhgaOcnQCDEK4v+0OnXGFBJt4MXszsoe7U6mRhEmQQBh5Ls/2BrMF6gJqLdRwX2Jlt1
         xsfyfWo4VJSH5BbUkH/WZYr14lOSGh/w0Zl8OZmxX8itscmq2VKMDv+knFMxBz92barm
         yivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517937; x=1798122737;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zcypmspZOGkQV/G1Bj004fPUTlDFwnQz+xjz2J++tsU=;
        b=zOr+e9FhgL1tvdfVzF2Eza+E44tEzDClP83NhwH/Cne48Nv5gOiNuWfkmab17VstqU
         06nFBCwBoU8huhyCHS/XYcC5++/JHKSjzDu5SUkyHVaHRoL7jNiKlRjEIkrX8iNfQSto
         m3cumN/M7O2pCHQMtzZhEot7QhvPPiZAjhvDP3W+vXuoJYYF0ufWP0IyM4n9tyxT6ZEN
         LWPhnxSoZosaW7raUI3OXEfg4Gt+Dgo/gpJXYyfYaKAlcZdNyeCxnKne0bbXEhB8vGym
         vgudp9ZDhlzu6xySnZU1+MUE81tNK3Hv7xPP1WdQLTRpZhyjUmFPVnbgZm5e8M5RHZs6
         yMwg==
X-Forwarded-Encrypted: i=1; AL+hErHlzfp/3RLkuaCV6ku86HwX3iT+Q3Qr/wHmTyk53/qoYbEUmVABHBeXAdPZEBgGcZwp2at9eVo9zFUt@vger.kernel.org
X-Gm-Message-State: AB4q+uFtkcfYmjKOq3iAQLXMXjwcCSVUOTtLLn517s2lEX8UzzsVciuL
	IDFvs5X9fu2qULdFfqiaGJzXaqtLxqoy5NlcGrUXQkZvFOgG1Yur6K5fadD/FEinTGDZqzr7yG/
	HmSQa
X-Gm-Gg: AZFdTZcajK6rBxwLjDajBiG9g7K7+IiPeKkI4+cdENRl9pd0mX6dHGWdmQ6fHXFD3J/
	U+AhDv37jyizq7Xt45Rk0cd5o11zlm8yK8r9B6PexNYu3hvPW5Yb6wq9a4pOlotR/kmsAx2PKcL
	nDd7UJBZgvRdLLQ09BtlhIRUcuREmEdQ2glkOgrS5zO5zfv6MIZBARZOd0G3VJFc7aApgrLmEOa
	k/nHw2Rxj2i3CfMb23iwL5amNzCTZ1lxoXbIETNy3hqNuNugergTYcfHshn3yWTcYq5hO/UMRwW
	nFUGcB49rKuo0QzZFB3R8evN5W13jk+jWBOv530K+Vvduu1LJykyBeqs4Zz0fV6avURI9hT2ni9
	th4m0ZWDYDLY4cw5opbkwtT5GhcS6TmCCzv8XDWpskGIsxl9xsVOMjAerZpAANciFCLheGLRh9X
	/3YvMEEW75Ipyu6bkZBURwYLAg+UYqNDfkCh3CiEut0uueVVsbwoHgh8PCjGTpbSg02hUt4JzhF
	1QL5ZRvlU3uZr1/p3Bm9yjjQdaeGOJsf48MNSUvijE1R1MIH0iSLp/jG32exsAeEsjFjMs1oc3d
	Ui0QVFy7K20PkAh3PCZPD//STG1ES5RdVR7OSFMRojLptS43l8m1BqakvNKAJacJrYtl9R+ng15
	U35YkY2+8pnT7QvkLHq/UT4ckE+ptcgdS9k6mJk6KpsYu4aeRjAo=
X-Received: by 2002:a05:600d:82e7:b0:4bd:8377:c249 with SMTP id 5b1f17b1804b1-4bd9df4bc21mr43465385e9.3.1797517937024;
        Thu, 17 Dec 2026 06:32:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:24b4:eeac:3e65:5a63? ([2a01:e0a:106d:1080:24b4:eeac:3e65:5a63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9281374esm62644445e9.0.2026.12.17.06.32.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:32:16 -0800 (PST)
Message-ID: <e7793395-62b0-404e-bb24-a5224eaad735@linaro.org>
Date: Thu, 17 Dec 2026 15:32:14 +0100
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
Subject: Re: [PATCH v6 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
To: Rob Herring <robh@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217-topic-sm8650-el2-clks-v6-0-1007373cf031@linaro.org>
 <20261217-topic-sm8650-el2-clks-v6-1-1007373cf031@linaro.org>
 <20261217143002.GA4152499-robh@kernel.org>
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
In-Reply-To: <20261217143002.GA4152499-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 15:30, Rob Herring wrote:
> On Thu, Dec 17, 2026 at 11:02:36AM +0100, Neil Armstrong wrote:
>> The SM8650 LPASS HM, core, audio and AON clock controllers need to be
>> described to drive audio from Linux without the ADSP firmware.
>>
>> Document these clock controllers and add their clock & power domain ids.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>> ---
>>   .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 174 +++++++++++++++++++++
>>   .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++++++
>>   .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 ++++
>>   3 files changed, 251 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
>> new file mode 100644
>> index 000000000000..deb51ba4c7e8
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
>> @@ -0,0 +1,174 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/clock/qcom,sm8650-lpasscorecc.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm LPASS Core & Audio Clock Controllers on SM8650
>> +
>> +maintainers:
>> +  - Neil Armstrong <neil.armstrong@linaro.org>
>> +
>> +description: |
>> +  Qualcomm LPASS HM, core, audio and AON clock controllers provide the clocks
>> +  and power domains of the Low Power Audio SubSystem (LPASS) on SM8650, used
>> +  when LPASS is driven by Linux instead of the ADSP firmware.
>> +
>> +  See also:
>> +    include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
>> +    include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
>> +
>> +properties:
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
>> +
>> +allOf:
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          contains:
>> +            const: qcom,sm8650-lpasshm
>> +    then:
>> +      properties:
>> +        clocks:
>> +          maxItems: 1
>> +        clock-names:
>> +          maxItems: 1
>> +        '#clock-cells': false
>> +      required:
>> +        - '#power-domain-cells'
>> +
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          contains:
>> +            const: qcom,sm8650-lpasscorecc
>> +    then:
>> +      properties:
>> +        clocks:
>> +          maxItems: 1
>> +        clock-names:
>> +          maxItems: 1
>> +        required-opps: false
>> +        '#power-domain-cells': false
>> +      required:
>> +        - '#clock-cells'
>> +
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          contains:
>> +            const: qcom,sm8650-lpassaoncc
>> +    then:
>> +      properties:
>> +        clocks:
>> +          minItems: 2
>> +          maxItems: 2
>> +        clock-names:
>> +          minItems: 2
>> +          maxItems: 2
>> +        required-opps: false
>> +      required:
>> +        - '#clock-cells'
>> +        - '#power-domain-cells'
>> +
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          contains:
>> +            const: qcom,sm8650-lpassaudiocc
>> +    then:
>> +      properties:
>> +        clocks:
>> +          minItems: 3
>> +        clock-names:
>> +          minItems: 3
>> +        required-opps: false
>> +        '#power-domain-cells': false
>> +      required:
>> +        - '#clock-cells'
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/clock/qcom,lpassaudiocc-sm8650.h>
>> +    #include <dt-bindings/clock/qcom,lpasscorecc-sm8650.h>
>> +    #include <dt-bindings/power/qcom,rpmhpd.h>
>> +
>> +    clock-controller@6bc0000 {
>> +        compatible = "qcom,sm8650-lpassaudiocc";
>> +        reg = <0x06bc0000 0x38000>;
>> +        clocks = <&bi_tcxo_div2>, <&lpass_aon LPASS_AON_CC_MAIN_RCG_CLK_SRC>,
>> +                 <&lpass_aon LPASS_AON_CC_CDIV_TX_MCLK_DIV_CLK_SRC>;
>> +        clock-names = "bi_tcxo", "iface", "tx_mclk";
>> +        power-domains = <&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
>> +        #clock-cells = <1>;
>> +    };
>> +
>> +    lpass_aon: clock-controller@6e00000 {
>> +        compatible = "qcom,sm8650-lpassaoncc";
>> +        reg = <0x06e00000 0x30000>;
>> +        clocks = <&bi_tcxo_div2>, <&lpass_core LPASS_CORE_CC_CORE_CLK>;
>> +        clock-names = "bi_tcxo", "iface";
>> +        power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
>> +        #clock-cells = <1>;
>> +        #power-domain-cells = <1>;
>> +    };
>> +
>> +    lpass_core: clock-controller@7b00000 {
>> +        compatible = "qcom,sm8650-lpasscorecc";
>> +        reg = <0x07b00000 0x58000>;
>> +        clocks = <&bi_tcxo_div2>;
>> +        clock-names = "bi_tcxo";
>> +        power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
>> +        #clock-cells = <1>;
>> +    };
>> +
>> +    lpass_hm: clock-controller@7e00000 {
>> +        compatible = "qcom,sm8650-lpasshm";
>> +        reg = <0x07e00000 0xc000>;
>> +        clocks = <&bi_tcxo_div2>;
>> +        clock-names = "bi_tcxo";
>> +        power-domains = <&rpmhpd RPMHPD_LCX>;
>> +        required-opps = <&rpmhpd_opp_nom>;
>> +        #power-domain-cells = <1>;
>> +    };
>> +...
>> diff --git a/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
>> new file mode 100644
>> index 000000000000..1e37ea2cbef9
>> --- /dev/null
>> +++ b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
>> @@ -0,0 +1,47 @@
>> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
>> +/*
>> + * Copyright (c) 2021, The Linux Foundation. All rights reserved.
> 
> Is that correct? This chip existed in 2021?

It's the copyright from the file it was based on, I forgot to update it like the driver, it should be:
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * Copyright (c) 2026 Linaro Ltd.


Neil
> 
> Rob

