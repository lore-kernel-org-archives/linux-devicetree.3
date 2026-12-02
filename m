Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170825;
	b=m6N0zbdDc8kBVZV2TjF869RqWRGrxQRwHs+JtgDVoYZtsX29A0D9+i7I231dNDhyCzeE
	 hjEx4U74MunJPl886mkXy2eq+SVkYL3wuAy+Auw5yPSePCZbG2Y6nOi2sRKEqU0s8jJ4Y
	 kMvo4M4rI/MhcaPfx+dFOP6swL2r2oKX5NPHZ7Xy6luFOHjXVcX/5omC2abcKEEOaZlhL
	 N7LnnZwXGobT/6zbhx4O6gSSnNXd9PHfQmbrc7BoBgVTY6iDcXyJBU3M8Idda/uuj0Ajm
	 YHBhTgmF/l8jRzeFcIVnYP8Z/6dHwbwphVFcutXFHEVZg8LLrpeYRcznaSy7oNLSAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p6gaQOCB+dVUOE0hDYc3eBY3LPX7Mc3Yl3dDEgDpBng=;
	b=AIDj0sl4R19mJ6fVKBUb4KVQKkkjkeU+ryarvMthczyVc+7Yd3a8bfPKmmUWu2o31CCy
	 /YOIJoa7YaeUoDx3lpEAXvAZqyXs86QVmercwumLnid1NYN36n7INattI36GF0fFMjJoB
	 B/Xh0sE2ClRF4CBMHKUYrTaDOpQ9meQ5YIAElBk3lYOK/vNpN1hvE4lGHfzbx3BCKTap4
	 7C5/hPcuWM1u++JslhpDrcQjo/vfTI6k7qXamYE4qXlQg7E2YBKPUzHfEH8D2a0oFRtA9
	 CVV9PwjXoKw4uF7SWZEXsz+ULGRFcNVZ5ibzFGrOh0Kyx055u1CBsBfJ1+tCUyGsUCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u26daS3L;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EC8606A688
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 00:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3EC8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u26daS3L
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so7900008f8f.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 16:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170823; x=1796775623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p6gaQOCB+dVUOE0hDYc3eBY3LPX7Mc3Yl3dDEgDpBng=;
        b=u26daS3LMa9sdyQzCMRhVyAGpc2Kvk/zHoYtznfGVIoSYNtHbp11RqIWYveQ91o7sD
         SQ7Kp5Tp3ZMR44qeNU+ufNaTvtxHQ5qo3Vwy0ZCIz9NeEcX1rtgwnSGNbOMO4J8p5rCN
         xjf6I2geiiHQiu/cL7mMPz6aqaMAL5gp3tujd3lurLWMdQBXycAT8i9Eul5IJPhrvDWF
         jpn01rc46LFiqoiRbqY9KKcm29Dcyr3NSr6nGEBtwdA2C81bdiSJgRhxC82nXI1pXm7Z
         p/zoBo2AiIG4PRVAf8Xf5ENpaWH0AIsUefe2Gb0KEK7ojVta94ujJUx8b8FRcA7ozlEA
         MUgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170823; x=1796775623;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p6gaQOCB+dVUOE0hDYc3eBY3LPX7Mc3Yl3dDEgDpBng=;
        b=PIY+ARqQsK45SEv4zMQI1K3CQ1V03PctJu6NO50Wj0zdre7NgQAs/VT4zbgHcz9hYj
         lTjCbYLMaJefJTIeve0PprMbuxC3X1urqwjp5zfeTk8kt2j6SaqjEgFZLlC0NdMaz7kv
         r2H4H0RfaDa+C6e8rqQkHThLXC4LZEjQMhoe/DWr7insJhZFtIAvDhtV4hR7NLnhiI1A
         XiVH8xsJBDqTgMyQeBflbw+VZ2YR9PD2i+4nr9bUXdp6nNa6vd+OQoPuIubcID4dJaOa
         yYiEdTJBuldZpy/RUHCjuIVk8JnBspFuNe6RwAD94pEoG3/8OvkDKUb0eNG3l7JYgMqT
         zDdQ==
X-Forwarded-Encrypted: i=1; AL+hErFACGnMZKrnJCDZ0iAvryREOyPb3OfnX1iUlh16U8I69+4PRlhCpDa6Rbze4HrPqPeDr1BoSKzovbBO@vger.kernel.org
X-Gm-Message-State: APuU4Z/KEcYq57+fc93IMFWbGPJpazUJm14rCIWwRpxHvO9otOs0zmqu
	d58XtKqfFhNG1ne5amflBnvLDe+Ayf7J4dANBrDohYlJVYoMSuGMPRL+8jzwfuU1JEg=
X-Gm-Gg: AZFdTZfCjUJF2FW7/LllxAHPlPJorvn73boNYCXRIsbjcn/SLOpJ+Q+pilARUHfe4rh
	OB5Ma6rQ5mYJ1hRcjX0zWT7RjXGbnFmwrM17JH3riiBzVlW2OtOakguoNG7enojKAF04RlKp4Eb
	jd71JKjJK0IYeUDwGpOGU07Z4ixD3TsKhmrBaBMxgJpJc8/nEzII94pDr96XibrEEvUUYW9VcGF
	ZutFrA5BIjj7dTUKHoXPoo5do6VxeLMEZEMqWiFPdC6YWw2O12b6AgHSvGsEjy78BoT7u0h2iWr
	Tk4b4F4ie9VOkN5x86MeTU6TykVjfn3fwBxCz9GFIpq/zhtCYFnp+Oq7RZGccWbU9ZXM6N2BmUm
	uM6S817joQv9Eny6OvtM26quVDNDKoFZ2NIy7VeK4HHUheBXLCEbEvRVNeJUGXioI6f/D1MiafV
	XnGstNzgTIXH/X3bVLFR61Gf2pPumuq/TKryKQTlr4T+aCfQUMYfihe+GCIIRYUGRjscubs23Co
	UYtLdumPy5eMuRX/QFygu02vSoYnZwElaFvntFetfedYlayJyAVRdf57ZR6mn/LNKyTTYem6ToQ
	Nua4/TAdUzgbYVnWYhMkAy0W6vltK7GGpttiATXAwjXuSClZEDMfX/UE+YEFlapi/Uqcea5/iXk
	=
X-Received: by 2002:a05:6000:4028:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4abb3956374mr76154664f8f.42.1796170823193;
        Tue, 01 Dec 2026 16:20:23 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm84526840f8f.24.2026.12.01.16.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:20:22 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Nikita Travkin <nikita@trvn.ru>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: Add Samsung Galaxy A3 (SM-A300F)
Date: Wed,  2 Dec 2026 03:20:19 +0300
Message-ID: <20261202002019.441326-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f000471c29351b76da4ae9b68714c1e4@trvn.ru>
References: <20261129001334.988276-1-vlwwwwww@gmail.com> <20261129001334.988276-4-vlwwwwww@gmail.com> <f000471c29351b76da4ae9b68714c1e4@trvn.ru>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Nikita,

On Tue, Dec 01, 2026 at 06:41:54PM +0500, Nikita Travkin wrote:
> Is adding a new dtb actually warranted here?

Fair point, not really. I checked the downstream DTS again and there is
no real hardware difference beyond RAM size, so shrinking mpss_mem by
3 MiB isn't worth a separate DTB or risking issues with other modem
blobs.

I'll drop patches 2 and 3 and just resend the MICBIAS1 fix on its own.

Thanks,
Vladimir
