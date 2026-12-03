Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320773;
	b=X7F5TupIOTVoT+rZ3w+xx0HQ4I4f+prYuMfPMWqcfl8EoWfRTIv8CLIHrsb7aex0COue
	 t8ffsLAgiJJTtaL5gIpM5mZc3UneSH7vCsRbgLyJaL+bA6F7/isPrxuaF30c7o84NyPRr
	 YhCYk/enpLrJTwAo7WcOxuxj0PAXoekGQFTWHE+imqiM+8X9KxcoEy2t5DaM+rEh5yOAY
	 xaOWjXHfBLGvyE47shINad1X3WFAnc78SV7LycnC94w3WzJj3RYyV5CQu8IKARy9hEqAd
	 GrROJtaZiZzyZfwE6mZXH60NC9Ik6krXmkhuHpi79IS77uglb4KIrkyz3LyrQWyZlnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hwUC4+ovqu1V/iMJ9+bfdQ2yNsAUk8Z+oGVBqOdexzY=;
	b=OGxS33fw9pb9P+lsBDRfvg3G8e/QDHsJE/yzb/+8G6B5RkqoJdmSlrXjVjl+GfK/bymz
	 3lGLcfabPuYmP4LI1UQbEQcKYHLfTyU4BnQqsVcwZq4Kr8wesZGNF+vamA5q0FXBBn3JI
	 xyxpj+PyQ2L2mh1GqLflISHHJviT+rJwsZFxKxAJJLWFTpCK3/yZSfLJpaaUMe4497y0G
	 bN+pdIS0yIEjWIksyRe6U8U3nhdA+4TNfMEfpp7rDL3fMiwIKZftoxGgK88d1QW5yg9kC
	 uyJuOVk3PTY9Z0WlB8aSiVzr3rh9B8i4RDJTdVOqvRdzSChhK3N91bje1jDZtizXd3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=5aTMauJo;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DE6606A685
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 17:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54DE6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=5aTMauJo
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-843cf077f10so192602a34.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 09:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796320772; x=1796925572; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hwUC4+ovqu1V/iMJ9+bfdQ2yNsAUk8Z+oGVBqOdexzY=;
        b=5aTMauJoF3Bin7m8DNuGzox/CGZoqxO29j5FTfzPwdHTbFXfEpf4BNl5IVLsa5c3PG
         UiaskIr7GmjEiF3J/v6Zn0kYbyVCe7ty1N+NQ7wvBDG4vAlbv8P0Vq5qcwcXlmZL8C2y
         G9szsx1BIFf6+574cAGVJkdp9MmtWs6SO1e1qmSsHzmAwjbspMHPMHqgVV7Fr7NNGf3a
         fQLyt9S/bHOS+/8Ee4/uM+8sK6BfaZbRfUJ0WzA0oZUdvngbBjwQh1GOXvkRBh1uvKkY
         92GljMT6HCb6eoBFrETQDSVC98PpY1bRibwumuMtZ+8PO7OrbDKbV09ywjGksp7s8zrO
         BOgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320772; x=1796925572;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hwUC4+ovqu1V/iMJ9+bfdQ2yNsAUk8Z+oGVBqOdexzY=;
        b=bqMmDT4omVyLCBsi2LkQjeLtT5ApuWoHfKxdEOa4tDueqdn/KQWqMOzWUPtitVrOR2
         yt/l8tTNzzbwfpasZWPaSZsC6EtINvQrqcsv1VjwoCoK7pgBQv0HA4sXqMWZk0R7S0cq
         tANYnpss5VNSzulhpx/2oodm/YypUPAKo88ukzREwUPWUOCJDy2+1v8P9er/X9PBI1ne
         IRCzAe0je1W7SENivBL5/YmFXaar9/vYxtxo/xrITto2GeFQcXFxiU6L3MmAlqD1Cb4Z
         Yt2Uhr7spJs6n4/I+qJ16HgRaPj/Oxvq/UUmvjwY808tbteNEmoORrvHPXlGFkuJ841D
         3VUg==
X-Forwarded-Encrypted: i=1; AL+hErF8BuCo5JDedUPZoYyGwBkizuCqyTjTFMSzESmyAPvxIMIROfxL2fqWsMwwQA/FoDoMaRlxGPTBzrZI@vger.kernel.org
X-Gm-Message-State: APuU4Z9YRP0mbecmN+YHnHCGssGwtCMZzrJt4FMCizuPUcCXlLJRIMoe
	jhB5stRVhJVACqkwEDv7jP0L/YlJfmp1KomKNnNI5ORsmdLbqi+MeZuxsM0Be0zJ3IlkpSBArCd
	oaEcNo3FzPA==
X-Gm-Gg: AZFdTZdavWDiaIE/lKuC7AIEvE+fDKii2w7XyEMTHa6IN4AdVipEkUQqmTnztT8BIfn
	2uLlXK3MMdNJgYVT2vlj95F0wX8xCpD1uCRF6ThiHGDxNuy5hjOaHViHvly4oXF/52hIwuYoVQk
	SodG+r1ClDPPF1t7J7lBdEqDjlqdEgLnpt+vc0AjrrDUlCVUkA95FdDSAc2+zUqR3lGsUkgqyZJ
	oHSDut4usBKoT4F9nGIv6m3v2kVZOqrXXlXsxW4RvYPY9s/d12bqo4IAvAi/xEqLdHqqBOVx3kU
	8B7JYC0Y0Py/HhTHV4iQSPFzL4+EBtWRXGNVUQq6FURTLZujyBv0htspC3KqJxKeVlNPuiFN2rj
	Dff9NjTJRRW5bkqeKtwDW23nz35m0WQlvCt2xiWNeP0ZxA9pzXeiaASvfW2e+SBfMkpUXgmz2Pt
	r14cDvREvOYy1EKXVsTLB+Co2azcJsvo+Bz2upM8ism9e2JZ+WKewTTCafBkpJYrzNimhvrKPM4
	LL9KtBssczj0eKII0vFmVjkkUUW7z8ZNEIe+0K6BKcXVXgqgeBCNQu95kikoaCa+pWVqagO7wvi
	BCSjkzmxzX3NMy4bNPosHRncae3Vfh0=
X-Received: by 2002:a05:6830:2b13:b0:862:b4c2:d173 with SMTP id 46e09a7af769-863159c5830mr43952041a34.31.1796320772308;
        Thu, 03 Dec 2026 09:59:32 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690f53dsm32831942a34.19.2026.12.03.09.59.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 09:59:32 -0800 (PST)
Message-ID: <a09adc5d-2c1e-4257-99f1-ed8c8c1cccb7@riscstar.com>
Date: Thu, 3 Dec 2026 11:59:30 -0600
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
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
 alexandre.torgue@foss.st.com, marex@nabladev.com,
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <179630594987.3767986.3213089189763552642.b4-review@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179630594987.3767986.3213089189763552642.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 7:52 AM, Jerome Brunet wrote:
>> +static const struct fixed_init fixed_init[] = {
>> +	[TC9564_CLK_312_5M] = {
>> +		.name = "312.5MHz",
>> +		.div = 4,
>> +	},
>> +	[TC9564_CLK_250M] = {
>> +		.name = "250MHz",
>> +		.div = 5,
>> +	},
>> +	[TC9564_CLK_125M] = {
>> +		.name = "125MHz",
>> +		.div = 10,
>> +	},
>> +	[TC9564_CLK_62_5M] = {
>> +		.name = "62.5MHz",
>> +		.div = 20,
> I've already commented on way to make a onecell here
> If you need to iterate per type, keep those table
> just add
> 		.id = <TC9564_WHATEVER_IT_IS_DT_BINDINGS>
> 
> and fill the right index of the provider table with it

Each fixed clock has a unique rate.

The gate clocks, each of which has a fixed clock as parent,
looks up its parent's clk_hw pointer by scanning the
registered fixed clocks and finding the one that has the
rate they want.

I therefore no longer define special IDs for the fixed clocks
(like TC9564_CLK_250M).  The fixed clock initialization array
is not indexed, and entries do not need to specify an ID.

If we someday get a clock tree that indicates the clocks
are derived another way, this can be change.

					-Alex
