Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827995;
	b=hUDNVnmfaBdKm61CZsrf1D6ZydozgWQhcwoCrZEsyUJv7/0glWrp9im1zpovNelKQW8A
	 CtT8TFQIRz1dgMWsvd1xaFjqUPzfUTIzRDYe9ogXkZi2A5Fj+gpLSqCAIP4sK5JETbuv9
	 QkvckTJzQS/ErmB8DRR9dMSsS+ftPzT2bTjC1TxJXy6Bhs1HWOPm2/ULtj4AIfUMX7x8x
	 KUyDvSfwuSpBYkUphuThujTd3iLlDmt/kFPGtPkTBYn0V9/HF9XdSs67HMl7uOrXs735l
	 JsG3xo/SprzsyBAK3A9U6nkFD+LTIR2lfgymJ35pyZnP+DG8gGJi5WK/e1UbgJkru1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FsSGTgRLnWE9Vs/8lQC4RZp6Kk1rsKx8ottmNcMrKh8=;
	b=nAiUQ5iETSD7HmP0wUyrLANT4PXEPchmPTOn3n6BC9szZ4zynTHxk2T2nZjkqeYWKS2V
	 K23Q+lkKHt/m0+OvJmy7JqMGbZQMf7rjMoh878gPjv6/7ag29BdBY/F9WUzqwxzzXdyst
	 vUXIUdcuMFtn2zYRahN03y+aozZtrM32i4ryUbbyy5zoC1mSopgmBc8UmRAELj1eK1g+Q
	 RkPPwNifJyCnc9U0O9JCNhQQGRhdh3ofZFZ25raUW8+IikuNA9SUKIPpOdFeLkBiFWf7I
	 ABR9X2c1SevRrA94k0prSh/dgiNAjeERfRsqUOFqZHhDdh16eMGIVx5ii0yZYjh+Sdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=TMs7Q7Qt;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216B460A6F4C
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216B460A6F4C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=TMs7Q7Qt
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8633b750a12so536070a34.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796827994; x=1797432794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FsSGTgRLnWE9Vs/8lQC4RZp6Kk1rsKx8ottmNcMrKh8=;
        b=TMs7Q7Qt5+iEVZgaRLyr+Jzlxifk7AUnLkniSDVM0orVfYVp94DKv5kmMOhIiYWkjU
         4Py4rY4/zYlYx+CmDOQmiqh+sA7VOrr02aqQYtqf+/ma3sb05xqkZPAqkMd/PJuE2ncg
         Ve/FCVs/CG/UYBTcEZ0LTFLFbu+tEMKOOY2/Igx6MsERR+Auo0a8cyEyk9QJffl/xPZv
         B2FUm1qAguAqRI+BF7PjbkSe2MKkZLPBfxg/M3Tbz2wcK5GqB+R0PVDn6Xuo9brdifAc
         V46E83dl+IXcY4+O2EYInnIGUJ48WfandxdslVmE9mhSYHPbJf3c7qde1wNQ1FDO0Gvt
         DINg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827994; x=1797432794;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsSGTgRLnWE9Vs/8lQC4RZp6Kk1rsKx8ottmNcMrKh8=;
        b=A+nql2FTAD0dE3eNFTlqz3G/oz+8BlASii23+RYcLsy81j+m0NbO0lyeQTUurN5IZ0
         2rr0p2V0GO92jDIe292b3H4sG6tC43KEIlEbiM4II1qTm9p02YehdhJEdJaqySBqeNFt
         XUfSa2kGj1fXe4b1mrLX6SJOKJIG9ek+bupicVracx7owI+uR0H7NQetaMwMoWk1I2Y6
         o+NsJX3AWOJ2xuhWoZd8oR+j0wfNHoC0CMq+0yUE3TKqKWrligNXAjsU2AcN6nlGe7i6
         kFl3CDstiC+4YvTY9Hy92+nWJ4ao6qDSai9xNTy5invDgOhhxWSmUFY6E1p84OppZqPG
         d4Yg==
X-Forwarded-Encrypted: i=1; AL+hErGi3c3TsDDEOBGoRQdpMEWkO7LOSQf248cDVjGh3nYpBhc0W4thmu/X78Uv4hZf/JedYP92BYxBAmQ/@vger.kernel.org
X-Gm-Message-State: APuU4Z9athWyh6KKmJ3aqTKnYiU9W3vYp7rSN0w1YBoFxZNK7OR3jKpG
	lk9tAMSmwA8PYaQrUB+5nGYivAvJ4qd2P3NgJGotRfrsAb7cNIV07eutx8rqxe0GGKA=
X-Gm-Gg: AZFdTZcGoKjEfy0C1jT6F5fa0dVMyRF4io+8R62zEzsbEmUi85NPDRGaZHhI/GEEQeS
	njeSrTlU820YFBhuA9sphJCCRqIuglnxMJOsv/nP55UIReWQIKgMhWXKAHukcInj04yTNMv3URf
	qumhhvvNk4zZPlzDbtiVDMYKwNbRcUKFtIidmYI0Ss5TNqeWnCd95K/e2esYgjohFqpq5iX4GUi
	PjkZLPT/0m9O9BwHC2edaaLQouhO7DveVFp3aXc76AU7nIIsoZAbQjxdZGXrbzPxWEEYnMfecJa
	gNNJ4LVBediGzBWVSpxsv4I2phJA5AqAezoMIIULnwUMCpvn207kA86wY0rCVERVAilBizZksmq
	nAmPIqKbyAc8bFpZRUw3PrrGkENcZLt+D4jo0+Cfu33CUrY0ewl0Cav1jz+Hag618ihsop7KCMO
	3dcZEksfRbLzFuNLXBlIHqE666eHETT/aYo8zjk5loH4fXuTirC+f6rbrSmaqzCdrPtQtIDaFvg
	NmvrYF645dvhyQQWGkE4kryEPph6ZJnkOmBx7lMC/YaTwkTq0U7yo3r4zGqSv66+v0CEHFUcnNF
	Ir9N9R21d55YYGxvc9skuJABOo20KI4=
X-Received: by 2002:a05:6830:7199:b0:862:acfe:9281 with SMTP id 46e09a7af769-8643c4d2ee8mr2214602a34.15.1796827994068;
        Wed, 09 Dec 2026 06:53:14 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9838d2sm2454330a34.22.2026.12.09.06.53.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:13 -0800 (PST)
Message-ID: <85098e37-bc7c-4823-b879-d6373397caa8@riscstar.com>
Date: Wed, 9 Dec 2026 08:53:13 -0600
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
Subject: Re: [PATCH v7 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564
 clock node
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-5-elder@riscstar.com>
 <sashiko-outbox-258918@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-258918@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 8:31 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: qcom: BAR4 translation fails for TC9564
>    clock-controller@1004

The above is a known and expected problem, fixed by this series:
   https://lore.kernel.org/lkml/20261105212412.591931-1-elder@riscstar.com/

> - [High] clk: toshiba: direct int/pointer casts break 64-bit builds in
>    clk-tc9564

This is simply repeating the issue reported in patch 3.

					-Alex

> 
> commit f2fd9e33ccfab50083de967ab8bd2f4f555a73f7
> Author: Alex Elder <elder@kernel.org>
> 
> arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
> 
> This commit adds the TC9564 clock and reset controller node under
> pci-ep-bus@4 along with its fixed 25 MHz crystal clock node on the
> QCS6490 RB3 Gen2 board.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
>> index 6cdaf5d235461..dc62fc487645d 100644
>> --- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
>> +++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> 
> [ ... ]
> 
>> @@ -979,6 +986,14 @@ pci-ep-bus@4 {
>>   					#size-cells = <1>;
>>   					/* Map 0x0-0x1fffff to BAR 4 */
>>   					ranges = <0x0  0x4 0x0 0x0  0x200000>;
>> +
>> +					clock-controller@1004 {
>> +						compatible = "toshiba,tc9564-clock";
> 
> [Severity: High]
> Does the driver for this node fail to build on 64-bit architectures such
> as arm64?
> 
> In commit "clk: toshiba: introduce a TC9564 clock driver",
> drivers/clk/clk-tc9564.c casts directly between 32-bit int and 64-bit
> void *:
> 
> drivers/clk/clk-tc9564.c:reset_adev_id_free() {
> 	unsigned int id = (unsigned int)data;
> }
> 
> drivers/clk/clk-tc9564.c:tc9564_reset_auxdev_create() {
> 	ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
> }
> 
> On 64-bit builds these trigger -Wpointer-to-int-cast and
> -Wint-to-pointer-cast warnings, which become build errors under
> CONFIG_WERROR=y.  Casting through unsigned long or uintptr_t avoids the
> warnings.
> 
>> +						reg = <0x1004 0x10>;
>> +						clocks = <&tc9564_xo_board>;
>> +						#clock-cells = <1>;
>> +						#reset-cells = <1>;
>> +					};
> 
> [Severity: High]
> Can clock-controller@1004 translate its reg property when dev@0,0 is
> already a static DT node?
> 
> dev@0,0 defines placeholder ranges mapping BAR 4 to 0x84000.  Because
> pci_set_of_node() binds this static node during enumeration, the Toshiba
> 0x0220 fixup of_pci_make_dev_node() sees pci_device_to_OF_node(pdev) is
> already set and returns without calling of_pci_prop_ranges().
> 
> When tc9564_function_probe() calls of_platform_default_populate(), 0x1004
> translates through that stale range to 0x85004, below pcie1's 0x40300000
> MEM window in kodiak.dtsi.  of_bus_default_map() returns OF_BAD_ADDR, so
> tc9564_clk_probe() fails in devm_platform_ioremap_resource() with -EINVAL.
> 

