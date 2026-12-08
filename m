Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727739;
	b=Qme9JemiVsAfP9++lXDQodicO8BwsKAbVHD4DPaGhW5gD+IIBSXlY2iTGQZmdpJw/CZX
	 rAHUqUDfbAv/QKkrlO7ffM5jACnT4IeqcJTF3TsMQl1bhw+834l6d3X3BMKjeNKNs/wNc
	 HL67WjrjutFcyje19d1GJGvYO/5OjpJCGoaYoaswpRZpN3q3h6HhddmfjDD43L2BEM3/q
	 JYrWy+TTYd7R/YqpLnTDq2uUJbACEeQv9KuJ98+WTdGK/i8wHwhQ6URzgqHGs7p9rpfdu
	 D0n1hWwPuR331yVi82Jj3SAViLe1NhnQ5UP0CAI82w07+e2lF4wHaruPgwIeOUkZJcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=H02U1v6PmodZPScGqjbPS44NuNkRnX8Mxm1gAXcmywc=;
	b=Lga/jBFbAtvIud2uAhnjPtggTlzOuBOLu3IOYkNc+ishaqrZaazLscCm/ZmpSqUgHBUf
	 5KmZLQnBvbHLu9tIkEKkLKgVjG4GX0V2sKm3/NPPhHfAoRPhjFqUxTFBIZCHGTcfI5tJO
	 UlNdSg0D/pvXnqRRSm8UQnNk+N5L/xG/FdFDRJ0s4amivC2Lb5sz6leNJJ4ZLNZ2pHXWS
	 lkkC+byPfpLz5RKr8kRgJHnZWrNpZ9w8S30XOcGSlYOjz+nVjBJPaTYq42jpyCKsbi7cr
	 NHvJ/4x97VzQonaq5nmyJIXCl4DvucjBzzrifFPoGMprwwSJBiLVE+CzKIGTCBxWXMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=txAmc7Kp;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC2C606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC2C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=txAmc7Kp
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b028238edfso1834051fa.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796727737; x=1797332537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H02U1v6PmodZPScGqjbPS44NuNkRnX8Mxm1gAXcmywc=;
        b=txAmc7Kp+vNENPT729V8BL2OpmiCPRbboAwz5eRSS9IT44THqZdyUgrci1PxX+9KAh
         vjeSwolUWW+cEvsn0APb0PKyPOyjI7hJtgj1emTIW/2w+Z6SITZAycpA6wUrV7jV8Q0O
         mfDsTA/a4nXRIRuNWVzvy55g+f3JlX4wUOvqbX/09Lui5TmE6l13Vp2zuWHCPBF4CVCh
         OooveIRGQy+PJEkCMkBG5J+IYDZL9n2iImqCqEbZoHy1y/yyECtYBA+WUNCaFICS1ezM
         c0E5lGO8JArj4l/IXx5iSRFpdWSLpnUCKNDC7RqtNEvz6B6TRKh0TPeOgAA2LU+JD+1B
         Xolw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727737; x=1797332537;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H02U1v6PmodZPScGqjbPS44NuNkRnX8Mxm1gAXcmywc=;
        b=Z48dXpdPSpU7B86gy7wWxDRgf49v34/d6D4cl+qV6lfS0kga8LHkUOwJlZpcEgfeT6
         zkLHvMk0K73Y+uDZeiXyXr/KI00f5f3pzPb5ID8He3MzDrARIX1//jy7WDw37ATDN/5n
         hkzNfTNWeNyMIz8EzDtfiSNqVyKpFcqU+/MeQKQZ61+DUBjFrRVAGCyMgslWH/fCrWDf
         EMCaoXaD4fAdWKUuZ98qP7jG/t5v+BV47VOUVXBm85CYSl0BMyVbsEe6UY3E/ZihEw7l
         xpr/+wMujECO72BMVIuka3rfCnxxJALHkgn2qrOO0Rj5JCXU5jhpfc62rGHLxpbZx6bH
         iJBg==
X-Forwarded-Encrypted: i=1; AL+hErE5E5n37ThczeFeC8eCGKYnpvvhTzh6tTwo2BmKgDWWcS5w0NYxuxI40PU7HPyjbsupCJTGU4PKR3KK@vger.kernel.org
X-Gm-Message-State: AB4q+uGg0JRuclXCdtZXLICl31WHLcJD1YWHyu+5B932SApvNoATaPMC
	TosYMCTY8v66UEQ5WCWUiEwCT8T0+ycjVWDWgTVh3RQi6GPPUBfp+K94N9uBiENzfD4=
X-Gm-Gg: AZFdTZdIgNFqaI+1KIfh6Ar5wmNUmRvXiqwc+mCsG8ObnQ0hzlqP4dMdjxfktKVOtOZ
	bk5U4kF+WZsOCqL8oJOxwWfPDTfJokauZpIh2vxSADbBEKWxJwgnL0x5otAY/5o78aAXbU3Cq3c
	f3f3nmKyL6LN+ngco9EOgeIKCYXh5b8yRJtW2aDoLMNCwA4rjGpmWALz6darEE2Rf4wDqgmVQEO
	H2GKGcOx58+Owq7axvTNlTvD6KTmlU46zRCYhxQh7NiAD/u3eZzQwi+81hxA09ZoIVopwlJR8Q4
	znH5dCbwSrABQXP8fVHJXsIQnOD76SpsiSzF9cgwXmQ4gSQ6ShQzLt03HCnN1C71AiGmKy9pnbw
	qZUcX1oIBzZE2F//IZPW23Qi17DrLzAnkQsrQ10tsuA/ySnf/fvc4nzJWV/vk3S1KKbPD7tAU8B
	afou/mkqtikGA5yWWG6/0mRY7rtbxDQnIfcdNrK58+HaWR9cgrpfSoUiTGFBBksdgpHXr4lDT3R
	caR6m6byvEsYR7m9L4LYJDaWMQACbfy8rEXEorqqeYynJ0+g2+UTTiQ9YCkWi4zwBviQzXMrsvF
	Rn+DcdB+B99/X2nPLUZer6LhlX7Rq3bQ/Tby/1hIIwJGfWn5SLXLhZ87cSy2oY97IDJ8C7h1dEb
	2wFxuaw==
X-Received: by 2002:a05:6512:440b:b0:5c3:99ad:64cf with SMTP id 2adb3069b0e04-5c399ad678amr1876167e87.6.1796727736889;
        Tue, 08 Dec 2026 03:02:16 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39c81a77dsm1580161e87.53.2026.12.08.03.02.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:02:16 -0800 (PST)
Message-ID: <9fdb3caa-7b8d-4c37-b45e-4f09dfb9e570@linaro.org>
Date: Tue, 8 Dec 2026 13:02:15 +0200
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
Subject: Re: [PATCH v3 3/6] arm64: dts: qcom: glymur: Add camera MCLK pinctrl
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Suresh Vankadara <svankada@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 11:03, Nihal Kumar Gupta wrote:
> Add pinctrl definitions for camera master clock pins on Glymur.
> 
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
