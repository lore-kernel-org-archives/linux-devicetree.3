Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838804;
	b=U9EL3w3mRBkp7xnIayHypB4PFlAbosHVxsAYx5Q4WfGO0RJAnGPhgxJT6T2ePf6Xk3JF
	 U5/ZIts9DZSB19ParIXiJU3pe89zOOSnV4/SfTJIxFQgDhtTWEC204UBROMvtK3J8UfzF
	 bvRF/TnQf4KwzkA4k5+wTU/f05TzKE1LD/abV4KQ219jsudH7/5U3goxhrVWN77wPs64g
	 VwNDyfWRfA28Y4GWnxIdbBfh3ONC+7rC811m1Dml7PmnVtJWmLC8/P2onPFcJ6+6ElxUl
	 IYbzsiZ6RZlodiv3xbvay18Gv8rOVloJK8cCI963bSe07nugrBi4n7aB/jrgDNVTsOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kWKuZiUvKZg5r0I6q/kqT7e/EwHuzE97bzshmRtj560=;
	b=Mxh16ilshjlyx6utlqUGhgwzNXhGyObhiQdeCsKUhOFOZT58HdqZUeedLgDLL2xN+uMO
	 cNIDc/hH1CJProWoWS9IZCgdnJoGCX/PMIsh1kMYdx/qeW6oXfXw3mek6kTs/JZSWqewm
	 WgNbFOlTU4NJNmiS2IwhRnKoeDjx78/BK5LTOMvnXFoVmWisbE4M1HcrnSVhtDEwE7cR9
	 llwbWMZJCNnxgIGTo30jrAJzRg24PC8VALpDYpoHq2TjMYVAiAHndaZALe8n/3+qNWH+j
	 807WzOFbqkx0uMYg+mcys2dL3yfiiNR9Pi+HMRpznF3Y4KG4XuqSlJWwyI6uJn9fNpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atDCtloX;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D497606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D497606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atDCtloX
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso2303418e87.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797838802; x=1798443602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kWKuZiUvKZg5r0I6q/kqT7e/EwHuzE97bzshmRtj560=;
        b=atDCtloXFyvzzGv/8Voh2UEK8XvyEqNYIUwBlV+ZgioP7r4D/b3+gNmDkZbtNVEeX7
         GfMxeF9WKachfDgbwUfm3QeMxNP6KyT85boPyp+QFdYLzv4xH2sPM6ELwHmbEQqzEQ5o
         +Ox2zo8XgcW/C2M/D4Hv+iJTv8dsG32BfuGC9HhvRTUMvrOFCamelGdU+gGu/Zpk0ybX
         oBLAxnshv35WroWawExZiveu0suOZ8ii1Dt1ZYXOuYmEKGc6X3RWIQEmDwz3QEzmXgt8
         hw0mdWFwaen7lzk7yyoUEJEKMLrGs4v8zObyLJxXAyPNmeZoDWpAvF3IDD5iUp9Fs5dq
         fhfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797838802; x=1798443602;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kWKuZiUvKZg5r0I6q/kqT7e/EwHuzE97bzshmRtj560=;
        b=ZIajGSxJrZ4jZh2vwW3qWsimUZzIVbUyWAJ5exo34+otdoMvCcJCbpwGINZ/wewMLH
         UuwUOTlZ3Jl/aLoLcJNJ+HjAiXZw5Ptqj1eCkD94aR7ZHmyaboT78Lzti1qVqJncXy8U
         3n5t6tO3lirfPhzX46u0+QluUy586V0uaqvloHunr0G72Pv+R7ucTiILdNfVYDiW2OSE
         wXR6CWLR15WPv6ZQe4jZlZHgmw6LLMVO0Eof4Gdo4hSlYYwwFYyn1Ooj1vOypePRvUh4
         FR5mcQdK99s1b1z2WO2vslKk8ksDIhkuH2Sm0nXrtArqY/6glqM7N/NkAaP9nV9aLnYL
         epSg==
X-Forwarded-Encrypted: i=1; AL+hErHzIfpZo8BTbOPIbXSkEVVHl4TxGA1gpQopmrMcu9xOlxuwqU/epGzpw6EyXSgodaca2Deyweflme93@vger.kernel.org
X-Gm-Message-State: AB4q+uGuzsE/O+QSq3Ho/yyZDxs0GnRWCO1fd+V6Z5ak3XevTOnZytN6
	pW91iO08SCf1Zljwhzepud0+eb5yU+0y7vmhepoo7BxwyzaHTVl+Gggi
X-Gm-Gg: AZFdTZeV3+1K/YH2loBqt5QfCU+obc59Gng2wDD0BxPLFsWKAz1ccLctOiAp8T5aEkU
	CZdJ3IhXZflqRN3xc3t7ME60V6axZXsFQ3VsZdNtAi2zbwcNMk6xX7mN6fhBnudbVoTFrzQe5Mh
	9duTNYt7bSkWnmKn/lwIxwcdTigGK7MBqkQq1sVFobod04FPYTk9Eg+5npIv8ND9P2wlBUEp4OZ
	NhZxmpLDlBjrxXGdYU0HMnTEF5G4Ko4owLbXy5SSodBJXTPjqbICBEZljuGivqAACm5kK1r2RKh
	eZ6wmtleUXSoVQuExL5xvHF18jQRpZFrdS1tc4qkmxcjfIyw/NF/3IPOD4HLm32K4ajKeo7Swhd
	+0C1OPf6JhqjwdOLdffUBhy8rSxOSki2DHPjshisTF1F+We9qALqq0h3XNSQJNsk0aRu9w7OJ9f
	0CRdmKBdJebjnSKeKFXCaEnvl7uPS0Fl9P0qjjBxL/oTNbYfNpDMR1fkWQdfI7HGm8xsc7qmaSg
	sh02UzPDavhQbZ6xGiniPssQzdXVnnx9YIJ6pIvYz8LBLh/0CrZYa9AGnPgRfyYwBHE9NUI2u6o
	9Nh74zOvhgVc1+cOeyPuiTcPnNQ1/ZtLNCeevd/GPLtqofe32iVjQFV6Z6TuxWw//+H8gCgBqqH
	kJ6koiwWFpdAaHPSPZYmU5RJMkbEaQqU=
X-Received: by 2002:ac2:4e12:0:b0:5c3:185a:89cb with SMTP id 2adb3069b0e04-5c58072baa9mr1310060e87.0.1797838802215;
        Sun, 20 Dec 2026 23:40:02 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea27319sm1274247e87.83.2026.12.20.23.40.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 23:40:01 -0800 (PST)
Message-ID: <c9a0c4e1-fddc-4d8d-b6c8-889ea0570de3@gmail.com>
Date: Mon, 21 Dec 2026 09:40:00 +0200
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
Subject: Re: [PATCH 3/4] iio: accel: kx022a: support per-chip ODR mapping and
 watermark callbacks
To: Roman Vivchar <rva333@protonmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
 <20261217-6768-kx022-v1-3-490d0ccd4c57@protonmail.com>
 <6b5117b8-80e5-4bd4-bcd2-0208fc512320@gmail.com>
 <_g6GcnIpCTqvBRFmtg8UiA7C8UnoubPGk2IJa8ndiw4MbJ9PobvDNUuwNj_joxdiA069oewXwMG4v_oFrJs6uxfJQAcP8x_z8em2wes7vkk=@protonmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <_g6GcnIpCTqvBRFmtg8UiA7C8UnoubPGk2IJa8ndiw4MbJ9PobvDNUuwNj_joxdiA069oewXwMG4v_oFrJs6uxfJQAcP8x_z8em2wes7vkk=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Roman,

On 20/12/2026 14:24, Roman Vivchar wrote:
> Hi Matti,
> 
> On Friday, December 18th, 2026 at 11:11 AM, Matti Vaittinen <mazziesaccount@gmail.com> wrote:
> 
>> On 17/12/2026 15:31, Roman Vivchar via B4 Relay wrote:
>>> From: Roman Vivchar <rva333@protonmail.com>
>>>
>>> Prepare driver for supporting other accelerometers that use different
>>> output data rate encoding, fewer G-range entries, and a bigger FIFO
>>> watermark.
>>>
>>> Add per-chip ODR register value mapping, FIFO watermark configuration
>>> callback to kx022a_chip_info struct and bump stored watermark to u16.
>>> Also, add bounds check in the kx022a_reg2scale() function.
>>>
>>> No functional change for existing chips.
>>>
>>> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
).
>   
>> If all the ODRs can't be supported (for power-mode/resolution related
>> reasons), then we might either initialize the unavailable ODRs to -1 in
>> ODR table, and do direct indexing with check that the ODR is not -1. (We
>> need to keep the max ODR index check though, to see we aren't accessing
>> out of bounds). Or, we could add a sensor specific odr_check() function,
>> which can validate the ODR before calling this one. Such an odr_check()
>> could then be the proper place to ensure the correct power-mode for
>> requested ODR.
> 
> I'm not sure if odr_check() is a good idea. With high-power mode
> implemented, it should be simple write to CNTL1 in the __kx022a_write_raw()
> function.
> 
> Also, since kx120 seems to be the only chip with high ODRs, do you prefer
> per-chip field like 'val >= data->chip_info->hires_odr_threshold' or
> 'val >= KX120_HIRES_ODR_THRESHOLD'?

Sorry for a very brief comment. I am out of the office, avoiding the 
computer, and further reviews from me will probably get delayed to early 
January. :)

I'd prefer the per-chip field as I know some of the other ICs do also 
have higher ODRs supported (as stated in the comment for KX022A - but 
ones I've worked with have had a smaller FIFO, meaning that using high 
rates would have caused heavy traffic on I2C/SPI bus. Now that the logic 
gets added to the driver, supporting higher ODRs on other variants 
becomes a low hanging fruit and it may make sense to support them for 
some specific use-cases.

Regarding the logic, I am unsure how should the decision about 
"low-power" Vs. "performance" -mode be done? Should it be in-driver or 
do you think it needs a per application (userspace) or per board 
(devicetree) control (or all)? Perhaps some more experienced (than me) 
peeps in IIO can suggest a known good approach?

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
