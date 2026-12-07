Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650332;
	b=Ht6z8YvLyyssnSEHX5rl7OALuHTddqbEBqzPM7fbbX3H3/naqBkyhQytkcTMEtNybNou
	 y9xnyaUrH/wTVsSXt7RHmF5YH4znKskmktnRU3WrbLyD3xUt0FZk2m/oyuPKX9Cd4wRmC
	 9qEaSeCCUhBBFtdDp6601fiz+Osh0txA+HvbDwHuajhuTy3Qq1JJzoQ/gqr2LTcyJzoue
	 UGV1+sm1rgaJ0pBIUYtDROj9W7utgdj43Qm125cERd3+XFocL3q1zMUafAedtcOeEHr4C
	 9kwk/cjln00Pemle+hR+oKm6YDf1KwskAUdjG5n7scQjk7cpB0EPSLGHFmutlomq9EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fhYPT+TS8E0Kn51gzaNEvv13nwuJW7uyXR/dCu5mn0g=;
	b=w3G0oRBa4v80Pn7CIpEwPUo6d6zxR8ceWXNgijKPyzxwwGsVbBOefXxx1eU0aLdai2xF
	 n/BwUnKTp9ccpz4GJrSmbYjAACW+F0xB8x8rRG1BS7WjZfeiifQ9oXn782gBm+09oSPcM
	 e6GcCAFTQBLArTFcT0vdXydLPNHEgolqPXMTVbqcu0FWdKxQJeu4B51pPpvv3iycxEdUb
	 BiPHTh5KPnFipLWMamO7WZuQyoz+prMn/KPTJL/uK9mlzjDxfurPTRJ6pMLM2r/UzXdtE
	 JFyCdMr7RaAtAno9tPMgapQmRedFas/5kqCe75aAqjgZmxeQRTmXwsgO68bM5ZVnvfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNRMkV20;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A9C606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNRMkV20
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae1fd4252fso32568711fa.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650330; x=1797255130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fhYPT+TS8E0Kn51gzaNEvv13nwuJW7uyXR/dCu5mn0g=;
        b=yNRMkV205orzH2Lr9xJQdb0bcnHWzURzXG0hu3CPqMvcUIOVLFPnPHza6q4kNykCN5
         /q5MvLc3Z1BAXiFaObwRmYxb2Coh6ylx/1Hw0Bd0YVQnCJ0t5eiy6jvgmrdyS6Kx0914
         v2+EoDOYahQvJA9VBtxofkJ1V6oE4ucBeKWBDx8nvA4+pB1pwDu07Og1NHzt72IdtvLI
         +vMPMZb47Vk3F2YIiw1fffb4S1hw/DyuD+WqqH3Mwaelce6sZxp6S0z0fg72Mmtkv+39
         qBfobMU0R0AGzifPXLyqAMkZGWdTaOGGH4wbSvoCSba/zd8R1qEBU9gUCm4Qh+/SV62D
         55wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650330; x=1797255130;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhYPT+TS8E0Kn51gzaNEvv13nwuJW7uyXR/dCu5mn0g=;
        b=iy226W8Pjre+fMZk2pGFSKDP6ZtdvUR9SDMqY7Cr4HeROHyBVwoFHyzaGdYGAI5txY
         VYe38/AlECPLVHg80G8Boyydw3YxOPp74K/vphNlC5euN5SEicEdkepTy35+ZVS4Bu6o
         MwaVLhgaM4g1wYreowM8kTqUBD1QaEMC6snxSIwPo74erK6Z8NcqekKpkF2A7VeTJal8
         dz3FAHMntnDfalcjxYWDsn/+AtF927xU2o166p4/RnNuJ7HBsNuvwnfeqVox1QpxWupS
         X+9zRThevTkugsORZFen0qju7nz0cTnXtFW08UCrnbOudqOMeufoz2A8MoSer30liv2R
         8fEA==
X-Forwarded-Encrypted: i=1; AL+hErFnDu7UrRI2akP9WCzbot7wL00SDOaKKMmDC8RjmJPrhHtD+bramJ4yKZj52P8t1+/OTtUy+dc4inir@vger.kernel.org
X-Gm-Message-State: AB4q+uHJGiSTr27ZGOZDHnIA47iDCJB14GqRBAXSnbIvRtanFWPHIH4d
	cqDJ82Wq5sQ11by5CGoSwuN2uCZfbYjFzBzLISL7Ct4U2m3JdcWJPzR8
X-Gm-Gg: AZFdTZdGt2pas8ynj8TQEJoYgWaZ6maAgByY5Ga/HEjZhW8P5GL0AoUZRSm0aDQA+/c
	/rCJuy5rGHwf3e7j9UP3WqAlC4WExm0TmeTSyjD38KrD6mdjtkeFomXTNVBxRorO9YkM8jHym83
	dPg7aL0hxUSrw7uj2YYDptU46RwXfmzvDX1+a7xIPWmDOdEr4e8oqkpAFqNzaksVs/LqifFeos8
	QGaf/JgMFuxPHsFKthqfA1e8QgY3C2h6cKbWxOsibyLlZ+1k4zrrqlE5NksUNIq5YXjPJnVMdEn
	0LWlV+nHJPzEqJiGpWc3s8tvpSfWN4dUiZg7v3ewHlfD/diLrJ+cvtP+38rACJSjCZLqOSTEtHU
	tuP5jkLxGF+D7BHET6y+dK62w5TrAbqS3kFnG2J+dK7k7ZDG/q1gyUUYemuCy42wdGDixD/Gfvl
	7P3F3peWSfbSG/vQdRBAWU6oWNSfvjwvHi0kGulKXC04GCfwi6HWeCT6YEzVWTc70BOkkPYh6vy
	8l8MTOg1+FuQpQ7jaW0n8sHOFwJmW+bgbXB0x+x8hpWWwqWOwHMd5S9BbOBDWFxIU1xQ2mNYiy0
	lMpeV8aW8s8LkvBp6fbMcR6AalN50mrYdpCbC6gglcET5ZR1nSuur4opmM5wW+heKkVVD5GBpUx
	qut7UFRAJ
X-Received: by 2002:a05:651c:4207:b0:3ac:df51:9c2a with SMTP id 38308e7fff4ca-3b0045177cfmr18485301fa.25.1796650329927;
        Mon, 07 Dec 2026 05:32:09 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b02561aab5sm9734601fa.19.2026.12.07.05.32.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:32:09 -0800 (PST)
Message-ID: <3f531a2a-2a8d-401c-9bc2-a277bdac6da2@gmail.com>
Date: Mon, 7 Dec 2026 15:32:08 +0200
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
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
To: Robert IJtsma <robertijtsma@gmail.com>,
 Andy Shevchenko <andriy.shevchenko@intel.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
 <axafvRaD8vIEnxzP@ashevche-desk.local>
 <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 15:18, Robert IJtsma wrote:
> On Mon, Dec 07, 2026 at 01:59:57PM +0200, Andy Shevchenko wrote:
>>> +struct tcs3430_scale_spec {
>>> +	int max_scale_int;
>>> +	int max_scale_nano;
>>> +};
>>
>> Useless. Just use 2D int array directly.
> 
> Will do in v6.
> 
>>> +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
>>> +						     prev_time, val2,
>>> +						     &new_gain, &gain_in_range);
>>> +	if (ret)
>>> +		return ret;
>>> +	if (!gain_in_range)
>>> +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);
>>
>> Why is it not a problem? new_gain is still supplied below...
> 
> When the ideal gain needed to keep the scale constant at a longer
> integration time falls below 1x, iio_gts_find_new_gain_by_gain_time_min()
> sets gain_in_range = false and clamps new_gain to the minimum supported
> hardware gain (1x) so the integration-time change still succeeds without
> saturating. I'll add a brief comment and clarify the dev_dbg() message in
> v6 (and move 'i' into the for-loop header in probe).

I think you're using this API for the exact purpose it was written for. 
I see this exactly same usage pattern in all drivers using it. I don't 
think there is anything exceptional here. Hence, I am not sure it 
warrants a comment. (Not against one though, assuming people see it 
worthy. It's just a bit 'meh' to me, if we end up replicating the same 
comment in all drivers using this API. Especially so, because it seems 
to me this is the sole purpose it exists.)

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
