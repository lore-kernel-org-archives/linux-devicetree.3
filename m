Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769651;
	b=Iyt+w+Tma55qfKzV1G2B115cSNhJ7hLO405+qvru2xAsplseHmkzw8HGQXPbRNCmG/Rg
	 ycgC3f94IYLb6HSq8Tsdl8D/E4DKusIKuyArskO/GaHN/kAOxZnWFj6nfqgJao249wm8x
	 U/9UHOcmA2XzxdTL8sxI4ynHev6xCNzPmrvNzdVlVVaX7wtv9gD1Du0laQ00ND8LlhWqu
	 R4LphZ1Q8eqW7q/EKxLOHFsQmZEIQ6W3Lpp4XWLr0br2em7GKUul7KdX3Li0G9Z2LGc5o
	 Lh+FD29PNKt1NsYqergawXwRqcIJK5yJpynH6u/nXjXXazRcu7b3I3Brmy0MT9HwvKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OPJSixGv+FEPaGKN7Brj8afI10/jFHONOKkvT51omFk=;
	b=3RnEyhbJHjZoqgui9m0+jfMOVfe8qLorcHuxxUNPz2HN2inRSxoByMjalSrDPwECtKgi
	 WUpL7wpYVxvbZve5nRs9dR3y7J+xvCywp0RfwwJdFVpLDcfT4vbGq0zp3aDDkGLdGCxFl
	 KfDAuh0eTipNi3t+EDvzByU1poPX0wUZlApeP1mRtgZrjGv3kX00ss3Hcf4h8EQom3KLw
	 thUIDvIEz9PgQskP/Gp3ZlJRnGS30OMJHvNgGGrjLkXdfp2bhxrN91pJD2tXMSEj7WLsA
	 Cn1Qxcm3THys7G3SWVx1BkpB2rgwjrOIOkbR7e7ZrTkFrfgIExkVv4m0OluzoBfsFAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dsGc3n4i;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3E1606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 22:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dsGc3n4i
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3aff61583c8so262971fa.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 14:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796769649; x=1797374449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OPJSixGv+FEPaGKN7Brj8afI10/jFHONOKkvT51omFk=;
        b=dsGc3n4itGPZgCaQAvvTT2TC0ar23TFW5JmeL2m/QXdYLz6jNktvgGWAmsuo3UDkI+
         lcUzTyn60AzoxiS6CuQP/uX09Bb8a6DgM0cJKd8ufNBfobRUwpWTTEkfjUSZdQyMavVg
         tQMUcBWLMxb4vnKMBXqIsCVEA5OVgXQH5/EIxMBn0f7MrPgCXahIzito4wsdQVgDE8cH
         egrWBeHINjfGTjtAskUhlqcic2758mQvs+sZ3ilhmWWGa6u0/jHvs5tYJHQRdUfgNoYq
         +nWz7mrfUPupoTWiBIruY2IRTly8fxanIReTd1bdRRIpH26vKnoG/OkzYX4TJvqcQiEI
         wc9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796769649; x=1797374449;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OPJSixGv+FEPaGKN7Brj8afI10/jFHONOKkvT51omFk=;
        b=xAbu7kiDdKTzZUtP008Zj6WXcxbjE51ukL1zeN6X1qoBvNb1C2D6JtUXS+FMwNAKAi
         aKqykJIKvjYPoZYySSYdwuIZo9jrf+RGGPKL/jbbGxVYHDjHbrS12sUgy/TL9kDm8AHh
         Ktyg4Z6hwMGLPNdk7N6mqXLvzg9TPyeDMGMe8CVPhlwo7i0bMRlteIXhCdA3NwS5OFYs
         RLFgk6q6/3nZbosV9qUksw8Zs88kn52iqbBHSXyxW1cPa3ag4st1t98m+koFELmd7koG
         Z5bcuEYEohgWdBo+fvxefT9ItnZS/JY8pttETy94hfPW1RFL3pEftJSRYiDKeP5ISdIb
         eMjA==
X-Forwarded-Encrypted: i=1; AL+hErEANRHNm6NvJSW2CWPXF/9ppuedUWUi4yVdsKHbImW00DqR83+Ce5hgKmFw4QsYfRbZXfEsMxaPTfDc@vger.kernel.org
X-Gm-Message-State: AB4q+uHmc8m3u/BILVgHtrSlQi9g3lOXeo8RP9+nUmHeRQPs2K7BRGPb
	KFJ6wuKhMw40gJwTJwcSB2HPtPIHjHMdRRjzXKiZ2oyOQOojS7w1PI7r9x0O/AArfWE=
X-Gm-Gg: AZFdTZcBk7tjmNRX4oBKNKB+owG3XIW794RmFxtdqzWj0hjH7U84FyUCw9eXDe5lEpf
	h3hnv+B33dqm5VUFCj5kXWFeL2Bz/3ltksTj0JGWLVtG0JcvmR9s48ZQUXJGBHLLsJvUmgWUgxB
	gJC+mWcfbGmBUrj6P3HDbBSPhVdn2LvNYvdl4RsoOlVdPavXb3pRAKXjs5BCZ0lD45sjGjgUZzJ
	leAN7bULgCYub+aKU1/6EPGhIA0w0T1T7d8Cf76rDjOJ6T4rvzrmc4MIJ5DB2buxBlsX7+VGGMt
	TeusrwYM2aWfMJlA46iue7l0yCymiIgqOhmxtcBAp3daXYoE755+VLJxlI0TBF29xtyxNfXzhA5
	eMUGWhTCaXyj25ukP72W10cy8GgRm7A42HCsYkYLpW0iDr0fgL62vy+b88GIIi6Od7tFfmR0QZJ
	ybAQi20orNux3TDgshBRoK7BYcwngHCTHRU7NQxf+vBjhS4r4B6GSboNA4gW7cevTCCvA1lZqa4
	uF0uv+9JaUJog8GEdEWTKrkH3bCofQe57C6a6M5ktR08XCcKTn5ywEfH+qNRnvZSOFfZs2u/iGf
	O9oBn9aOQhcoKJUX8zlzo6vUTYYX5XxNzftPJHGVhIKM4kgUzsOSHW4w5vMnCOmNNv+jUY7n74C
	TJh4m/w==
X-Received: by 2002:a05:6512:4505:b0:5c3:9e05:140 with SMTP id 2adb3069b0e04-5c3b4b7ac23mr181087e87.3.1796769648920;
        Tue, 08 Dec 2026 14:40:48 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583c9d1sm858541fa.13.2026.12.08.14.40.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:40:48 -0800 (PST)
Message-ID: <6a06d5f8-1f70-4c20-b4f2-f48ef7d5ca99@linaro.org>
Date: Wed, 9 Dec 2026 00:40:41 +0200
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: robertijtsma@gmail.com, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 15:18, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the first two Camera Control Interface (CCI0 and CCI1) I2C
> controllers and their TLMM pin states to sc8180x.dtsi, left disabled by
> default for boards to enable. CCI2 and CCI3 are omitted until their
> register and interrupt assignments can be verified on hardware.
> 
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
