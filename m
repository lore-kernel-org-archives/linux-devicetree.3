Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856949;
	b=Ps+hWMb6gvBFqEBDKOo8tmBxyE6bOR33Ssv+/Mh2EWlVCLk0gohypvqPdDFqcopTunlM
	 8EZQkETo5QAcyHZlvhLwNdyoWaJHUyD2j3mGhm3qCg6AGaeOpxoEemLSBbOXjThbK3g5v
	 TpDf9X2WYR2pYEK0GprCQvBehpC9CA3kpAfIvNizlmLAW2iknskWuOP3dVtpdxRaE3mGX
	 DNMqlTX86CD235t5cgGUuTs8jctgJBtIvG+PTjY/7fn4OX5poSwxWXGCxHbyQfWGwo0cH
	 TBUjOwgvHSWTrL35lTTCd5D+ZVgiwLFYEd1JSce1OHDSEQdWcgT8+msqY3xpH/Rionw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=L2TSrF2lukQxCFD2kXwCdfm/TKYlzU/tiuHz/8Cules=;
	b=beOW32V33KzkJI4u+EGfuU98r4tMGpt2Q62u56etMPfzkkRRruTqz6CzWV5j1bbgkKGJ
	 77Uu9fIQ6zrwjXZSfyF2o+qx34vJMsBrHlvjK9oRYkllXmLeRwUrJfSaoclJTQ+ZjXVgn
	 c4Cv7Sg7HA0DQFbjN9kUCRAGIYW4SYzmK7WP5hoGIgBYHxVu9ELonFs++HJdF8U64vW2I
	 BEK2YyMQx0jLf4cAqIRj5aQJ/n6/e2CyRuzGr/tRHZbZ9oIaS9vqaC91Sx4N4vVLQDw6G
	 FKVZ3lNX5gjPFJFZ3Ukp5Ow1DUzEe9VALULGk16SkULXh9unDJdm7qj2hqH7AhS8m9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J8Md3yH5;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9746A606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9746A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J8Md3yH5
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so91741f8f.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797856948; x=1798461748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L2TSrF2lukQxCFD2kXwCdfm/TKYlzU/tiuHz/8Cules=;
        b=J8Md3yH5OIs/q3k5bwD49jiAKBttk9N3bJ3nPErjqK5ipcvsKggz/AVxVxUo5EeJ6v
         hvMPsE/hdckK7Gt8csznswpGfXBzo34bL9Xeii0sylgnPqidYgGO4OPU8wv7ZCNpCE6J
         hTIGFznba1tseiGf66MLMBJ0xpUv1+Zff28K0yERtb4zmQaYlWZz9bHOJpgvD2F2xp11
         lGeaSGCnyyYC8sTa65s7jcd3xF/R5H21oqO3cIFtMrRkxPNWCKivuPxL/8JAJxuau1bg
         jgPysQR/fxirvyQKKNcxVbs6RHAbKIGdp+1XutCaiMyRaKkRH4WFvH+Wa/xJwHlpfqXc
         GM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856948; x=1798461748;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L2TSrF2lukQxCFD2kXwCdfm/TKYlzU/tiuHz/8Cules=;
        b=mR8z5SNfCcLR+8bwCULYBYBfDogN7nAn5jAbXxmz0RT3jhl7vTo6K5o0/pNKak8bQp
         Yfxu9KiD69hayZYwi6pQKui0Ir8f6FHSlZ2ElOGbY8mqaUXr93OlBI81pIhS8maOQ9D9
         mFv5Yc1ff9wBZqyqT2wqwaMgceqSFSBPyE/qKFg+TuqofafCiZZBlvVpc2S0wBsKLI1Z
         6qz61TE5Wbu3pRfkq/M+KB8kNfV/xVUabAGrsiaujHXe2jKFWWWOWEu0BEVaRgWiXDdf
         xxqsknB72PBL7tJ16H/CufSp4DIm0A/SuEQO2W3etNczg1MCod9CsSwsQAnC9xL9nzVL
         qiZA==
X-Forwarded-Encrypted: i=1; AL+hErF2V91zWFtSrajqxzs9PaYqVjAsHoRD255Diwd5fsIVGoDk879Q7M5x+8rcfJdl7Tq0OsUVisSKmh/r@vger.kernel.org
X-Gm-Message-State: AB4q+uG7fA0Vx6mQ9f8z4Ikity0sqNOG4BLMJFphRLhXDKoSSnBZFlxG
	4i8rrhk6Y+z0y0GJ0jZ/gkbM0Aq6rQZuxQo5ZXyCZCUoL0S1NSwmRWuQDCI9SweRkQE=
X-Gm-Gg: AZFdTZdl4/hZyszf/fUFZOT5koHkgRBiq+Cz4+BYGMI8fy7Eaf3d/bbHLQ67LsKqSDK
	Gp4mVrU21LPDaL9MbB/Tw8O+j+BQpJg7fHpfAANtB4zX3FtdEOoStKKqbTUJeLNbf80ncDkkarm
	2Y1nWLL/p6FDGixuYqV8o8VDNovCWkWEa7YAJ4ed0k40LH81KPbj/7FSZgXxLTaxftV462eSHgT
	O5uAmPrrF4R9I9Q+6tDobaNXc++1C97UIxDcsVL9i7//DBwQ2MVBixaw/pypHKoaD6s31u1Y2sP
	CIpPgyuV4pdFk7Jnhe3pqI7vPQqctYqyYMszVeXom2e319lZZvFU5sHUx2QjiCVa7B2tJMsIBIU
	GbiFrTHGlC9VmkcRDLJtu9mrW0hCmLg3Aid7UcjhogoEpoQoWqkz4jVYvKwBHoVqkrfjJy9s+e/
	0KPWLQJOpJK+17tKUirQY+LqkUihIm6Y7Urf8uMivG9KPEhrnPWEbsyC+sSkrypITJEcAPyzWMc
	eNjV4TYbEzM5DUYhla+5VOWb450gro3U3FzBaas8qcSVvmqYdbQbPSWr9LcBOyeBSCscBHwEtIU
	ABL1sFkJIZOP1CtEn8O0UJPtVHTToWvwsCji+d38dn9BTyX7TIHVaGv4hRJ+XA==
X-Received: by 2002:a05:6000:4912:b0:4e9:e0df:4262 with SMTP id ffacd0b85a97d-4ee52cae8e7mr14615355f8f.16.1797856947927;
        Mon, 21 Dec 2026 04:42:27 -0800 (PST)
Received: from [192.168.0.167] ([64.43.146.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09ecdsm16962090f8f.4.2026.12.21.04.42.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:42:27 -0800 (PST)
Message-ID: <e3936850-0db1-4cf0-a666-1a7cf013c4b5@linaro.org>
Date: Mon, 21 Dec 2026 12:42:25 +0000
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
Subject: Re: [PATCH 1/9] arm64: dts: qcom: hawi: Add CAMSS and CSIPHY nodes
 for Hawi
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <nmWoHaHcSiws9rGpmgg47PDtPFyefxEyARxTbI_mo4Mb03SqQ9VZOzsescnGKU1odAGSgb9YvBtm0YKhOD1ytw==@protonmail.internalid>
 <20261215-hawi-maili-camss-dts-v1-1-7ab989575adb@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-1-7ab989575adb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 12:08, Nihal Kumar Gupta wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Add dtsi to describe the Hawi CAMSS and CSIPHY block
> 
> 3 x TPG
> 3 x CSID
> 2 x CSID Lite
> 3 x IFE
> 2 x IFE Lite
> 6 x CSIPHY
> 
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Co-developed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
