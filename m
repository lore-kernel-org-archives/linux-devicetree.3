Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315346;
	b=v/IhV5nOAOpSuU30s6Y87eqLf4Xb8HjQ7ynnKrdMuttriBZmGHEtRRjOSbwYa/wBAMc/
	 TH1oWcj2FxS/UGZ4hKPbVOGIyMUc14eSEmSNEYX0V9GkETC8NWE4bmeGeMhgcYNk1/XF2
	 Nuczamk6AJOpB5hIl0fg+IJtkqhyyOSEJr02EE+hB1807v17GHAlEVMpdElPrTOgiK4Av
	 6GTClzM5oUSby7NwcoGkXhK2ABoiLsyVlrq6+1gBKv/KTlXdPwSTnpVegTdWvCMPh8pIY
	 yfGpxeAZaTA/iUXwICgOoL+7bqY48v1qb0BkDupT8DgZkTBZLDjl+rv9f7MuwFb5B3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=csDRKAdrICA6xVSexhjZ2he92qPw4KlPlOisGKiyhkA=;
	b=P74Uw2xfN3v3Hhes89oI0IalWxgjZXkB4u/9+dWC0Ww9neZPCBx/Nk5uE+KIr4XO2GMh
	 nsZ7/o7Sisgn1ssF3/qPdMpah6BkZU6Drlp1CsoUZNTNSXvkzE18+EaZwTnpVysoYUMEh
	 cruO9vle5TwJi5rPJKyZuk4GqW15yWe2A8bZAHVML2m4+LzqhRcFPvz+2DlAMAsljMD0O
	 5rHoD6ldlivA4xKzruOycqb2tRcP5bu2NUz4/3r+tdzjwbiltzKIfjViGrP4fPoCB+uiT
	 0cQfArVWguY0ZxMWKoUCYgw/ILRJ2AdHVSLJ9LbGuMsauZ6WBIL2ucpv/1xwb3FnwFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=d8cu7FkY;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA04606A333
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA04606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=d8cu7FkY
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4a76f63b243so906576fac.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796315345; x=1796920145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=csDRKAdrICA6xVSexhjZ2he92qPw4KlPlOisGKiyhkA=;
        b=d8cu7FkYF2biEOxsKnhvYf6RGBPXqnFI49KlT9aYUjFUnsBIOwaWm7IBDK6Rim7msz
         M3gYcmbfyYVhDRxyslC7gl+qUs6W/DGehb4+sdIBF5QKV+kq2nDn4WSXWV0kb+iJDbtU
         dIzWCiNfK+gyTKWNpfpqPIqytvP78cALMgk6xapp7lp0Jfs/ru0K6BONaGlPCGysFvyo
         0ASTh+zfcL8d6DFNhWojpKPqV8VelSoobci1ErZ7VJEJsCK8iNLnqpRsKdFUIj4/6D8a
         ddABxl3Q3hUZ8q7uPs/ySbutEWbdZVt/E/cxtKSrxDlRJhSOHx3zhHeBkkDZiw6wLA9Z
         vhCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315345; x=1796920145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csDRKAdrICA6xVSexhjZ2he92qPw4KlPlOisGKiyhkA=;
        b=zFyYWcFw9jtN512RucREbd26DcoMJbWYYuhbE1seBefR0oyVg3uF8+vkN8auSXuX1M
         3GMHKZLS+Yj3jCHMzVggjqEDBMLoQZOGKIebMnbAgcUpOxZ/5e+KQxFOGCn3RPHCas0V
         f6jaZaWixlI4dS6T/CuV4GKhS5/vlmgTGqMxXWnepMerH1RdW+YkDgIIbj1JK5SpTD4G
         uEaApITg8aTpKq7B3uAZ7FqpwCw0zIlxVoSUNPUUgRJtCK5bsCk2dpN7bGjVGtaqr7fI
         7aRQ9VIU1IxV1sLpPUZYXS9jSzRKl3CNijXcPTQV1YAX/1LntzYyAAlIDJbIXBZc3kGJ
         K/OA==
X-Forwarded-Encrypted: i=1; AL+hErFlC5wg+loULwrDjlUDBUDfqJUqSUpCvLEtem09eTuJIMKspE5X0g0W97jrNanP8fUA0Xof+6q+BSL2@vger.kernel.org
X-Gm-Message-State: APuU4Z+tmvfQr4VunXhU4ydgas7KxjqixoJRD27q85TZesjPGn2Sow1o
	FiVvZ6qx3feCLsoDCw8bD+LuxZU86ZX/3x1SyXpxVaY7LkpHYYLh/khWLPXheoMmy7M=
X-Gm-Gg: AZFdTZer6g2YfB1QUi1m72kznN63M9FsTmpx1J3EiNUoQlj5J0BH3hXRTywql3Z5OQI
	RcJ9zDnX2rRMmJPFVFirvASlPezI47anNpM5an+ubrxp4r48miCHVZQqL548QKuossVq7G+I+2f
	zYnR2AMYtGQnIHeV0zLcd3UMascSB24pE5TuhpH/gKNyMnH2i+44CwjF4B4/CY+ZsxmDfWeZmqB
	CMuflhh9DZn0azQ6z4/CW5+zgp3Br8ijLQk+VPqnGPHbgTytyO02M/HjD7TccQMMi3wpdI7Bw1Y
	KNUYWA2MIXnVTeyuymHU/u3Kt6OlJqpMZ47HA/wGpL1/zTSsg/L8afkpAk59D6WeM1KtCji7pDD
	VqRboO0MlbOQyoeJmaAzDurnuB1Syps1G8Z5tK80VUGkXtXOfWTPsvvzyDt6ihURLLQbwrc9tXW
	9hdaAGl8RzWXfuNXBq2kiOudD5SStjGT3DfWaZTYgsn0jHUZ8RJ5RyGdugOsNHC7WyBmIBOJTAg
	drQpCpreUIWbfCdRK1qwtYLsB453HLpnmg7ZX5yk81h6MhkBRaQXAc+OQb9F6g+k13fvRNBReqt
	m/ghUE6XP/Nv6FENx6x1Vr1bh3FEH78=
X-Received: by 2002:a05:6820:1343:b0:716:ab86:59f6 with SMTP id 006d021491bc7-71bdf4ea39cmr1448070eaf.8.1796315345391;
        Thu, 03 Dec 2026 08:29:05 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm37222eaf.4.2026.12.03.08.29.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:29:05 -0800 (PST)
Message-ID: <2bb88b93-c4a7-40d4-8ea8-6b15b3875033@riscstar.com>
Date: Thu, 3 Dec 2026 10:29:03 -0600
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
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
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
 <20261201160810.2422466-2-elder@riscstar.com>
 <179630594987.3767986.13646328260055227206.b4-review@b4>
 <9f9281b0-c3a0-4496-8a0c-2f2ab433e736@riscstar.com>
 <179631451873.3767986.6611381674974548207.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179631451873.3767986.6611381674974548207.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 10:15 AM, Jerome Brunet wrote:
>> In response to patch 3 in that series, you asked:
>>
>>     Could you explain why clock PCIe and I2C that where critical
>>     in the previous version have been left out ? they are not critical
>>     anymore ?
> That question was about clocks. I honestly have no idea what a critical
> reset might be. I can only tell that providing an ID just to error out
> on it is odd.
> 
>> I explained (as I did above) that I omitted unused clocks, but agreed
>> to add these back again based on your comment.
>>
> The ID I commented on above is not a clock

OK.  So certainly on the resets, I will simply not
define the PCIE and I2C reset IDs, which means they
cannot ever get asserted.

On the clocks, I think I'd like to omit their definition
as well, rather than mark them CLK_IS_CRITICAL.  But
you suggested indicating they were critical might be
better.

Either way is fine with me, but omitting them ends up
being simpler.  Which do you prefer?

					-Alex
