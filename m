Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062837;
	b=Ira7DS0JJUcTKIJmKKP6R2nnftezWAcqvPowdPYhZ6s1uVRMT17CIlk19wwkxcCjJk7+
	 MJwNfYGH5v+gw5veu8YKlhLKJKMWRyAGOhWwsi5o+PFrN0CT1P+5QAEctULbzogvIfLi1
	 KkXAjA0wkfj9TMk2FBW4XbZhyLb7Jhh3rhGkPM9WHZnuLuImdj8WniKh5NRi+tQM17PcK
	 rgB0nJDwR6U6i4VmEydTytqmm7Ive3eahhEUwtDP6X5ToPvKMlbINza0DNTfR/5vDdkr2
	 ZGhLmsPE7ZuMbSRXDucUPW2a8n0Dlzn27u0eBR92kCGPCRA/CcI44WIkupRPRORV63w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G6k+DZQKCvTEWiztQ2FW1i7BTnzeGi0vS2w7r85CXXY=;
	b=U4BqrFRiuF22kBHBwqm7rpxBl6pHBpotAomX3GMdZFuadtrlF/n5t4/gOQi6KI+hbKpC
	 rYExpiAYraqDLw2ChZrE18rcZ5rkQjjw0T3gFavdrqVYCpZ1WCsvkqJJVczr1LvViiS47
	 /7226Um+swohR9niQ2ClhyAjmm5cU4tGCSnVwYAWLZOzTSy3OFrzrmkIeuGpTPwyYxkNm
	 uHBfNnurdCOsKMjtcXe5yFn5rC810xxq8rFG7V62K1/YpiO3b1ARPxwEqMYmVROttQ1qJ
	 xIwrZxMMwf3IQwEMC6JlM7dVPEdXYnEhUmgakVKoY/AdcitrX4R533+wmvpQVCkSqdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATpt663j;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3382606A327
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 08:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3382606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATpt663j
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55ae474103so267478466b.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 00:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797062835; x=1797667635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6k+DZQKCvTEWiztQ2FW1i7BTnzeGi0vS2w7r85CXXY=;
        b=ATpt663j52bxds6v5nXbp/Pm6bX1PG9e6nwpT8qNU1Hhl/mbftMRJ6LMAb+KquqhMG
         19W14PdEHmFgXz8oe7kpBMMk/fiQWWFSnCMPJ4xbiIzIXsd4gZXGEdTGhqr4SxLC7JEQ
         dNxwsuoimLo8euYJzDx1/LCbUm1UdfEF7EJgtYNp63g0QG35u3AuvA3peLRaX0VfLPji
         NWftdLHCQmEFqHw9ck2D+gc2d/KSATD8cRu7UreZNLvxVoMD4nmW1LEXHR1TujciJqZU
         O323YXzkF716qU/kaLgdDfN0Sh90SnUrJRDvmaiDTLKlqhrHNxVbKzEG6jjKE8yoAOzz
         X2bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797062835; x=1797667635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6k+DZQKCvTEWiztQ2FW1i7BTnzeGi0vS2w7r85CXXY=;
        b=O3ZhLzhaw3xwT/+QoqfSNakD82oIiEO5sweWb8SrzkuI7W6bJ9hAQ36lGw/tw4r9T6
         Mi8TNR5/QBrFG2QRwEHWZBp5u9dbK99RisEMSzuAG2XVNrNRkvJWYilLMy6ZrfOAjyjd
         aD7AAdgy2+3pcqiS0/3nBdljLEL5+1dPDIo+C0J8deyckeLWL0N+JFcW/T4gF+cz0YZ3
         DKUG71s2R6G8IVoeimtCFis8LzOJwVBKZxz5UED6d9c2GSm2XJ823/DGzjo0hnjEioF8
         a5GKTQE0inF20ev9IZXGl52qlZ+JkhqRB/P/sdriYTQwtSJ82BSreP8ffVjc44kHasQk
         ctEA==
X-Forwarded-Encrypted: i=1; AL+hErGkXNClbkO+eCkKIGOsmrPkjnd8C0VWXKxci7p7Um3Q+XpodFTqvgvLWBphuWoX/deaf4e9+vWIyqWS@vger.kernel.org
X-Gm-Message-State: APuU4Z+0id/OBU3eKx1FUCHfnqqqGCICxrGptJBYNzB0K3cuFRtVlsqP
	laryrQ/52rHSOJET54+tw6EO5TLmNBG7gKtuw0kdIyGbYCspaaFBETY=
X-Gm-Gg: AZFdTZd8WY4vzNyMkTwbHq5bkfq5VvPwAzySBefJ6u+BOqSVUU73YGgRLMCi9HTOckG
	3DSi8yS2jL70qVqF8u5DvT2WHHOLUXad294W3+ETp5ITK6ZN1swA2iPOsPsQAEDbbZOdfSZ2xbC
	aG7R+VV3W0tHqRrJJzP8Ng7uSDNw14uKiC2PALhzvzh/Vsp2bIMPd5OsjbjMVZOTYYU9mlr/3y5
	PPqZKLS1z9h7jOIuoetDTBrfCwLFTbU022f2TLPfZZ5d4xvlXwB9Qef2A+vftZjNxmGWcTStGD1
	NsMtGnY5I4nadxvrSJrrE8p7vuJUYHY8AGlqeyFgq0RoO8CPElTyebfvGTDyIU2gpVoNF0g6t/5
	cBA2sCscljt4TEs24GOgbIfW+zsZx0OYQ5Vp0xiX7HDhSL7X7Sz0fKHAKaIR27PKZlYl7L32Y26
	ri0pjS8Z3Du5X0PVd0Rxxw0mlRU6i2yuUqZQUw1vHpiq8egPkL6skWZU+CA1GQ+nb97PciJKlP8
	20Mxee2nfcI54CpceDO1VZgqC+unkr8qatArdAf1ul3igyAzAtsHemueO+7MXq3XLeUmPIQWv/x
	wiC3ph8l9CZgJrNMUQLWc0ifjFBh5mqcRVfwJwias1PJc7t6RhBb40KUjyEllBh2kBk066wlrzU
	9qThIX1OWYSn+GRq/WCEgA7TjTjbkbVHBtyiFIWwwYfReMol67RGBSFja
X-Received: by 2002:a17:907:961e:b0:c29:3c97:c994 with SMTP id a640c23a62f3a-c55f3982dd0mr24169366b.35.1797062835107;
        Sat, 12 Dec 2026 00:07:15 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d096f0c7sm177191366b.34.2026.12.12.00.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:07:14 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	Roman Linev <admin@mswin.me>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sm6125: Add CPU idle states
Date: Sat, 12 Dec 2026 09:07:13 +0100
Message-ID: <20261212080713.27366-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <4c592ccf-1842-48e8-8f3f-e5c65402377d@oss.qualcomm.com>
References: <20261125215550.1834075-1-majidhhdri@gmail.com> <20261125215550.1834075-3-majidhhdri@gmail.com> <4c592ccf-1842-48e8-8f3f-e5c65402377d@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Konrad,

On 2026-12-11 17:00, Konrad Dybcio wrote:
> You might want to add the remaining ones (you can ask an LLM to
> translate trinket-pm.dtsi into arm states) in a follow-up
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Thanks for reviewing both patches! I'll follow up with the remaining
idle states from trinket-pm.dtsi once I test them on the Mi A3.

Thanks,
Majid
