Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727955;
	b=uEG9OW4E5WWgwWedibH+Cz1EPY9T6mXlkx0hkxzc+YHrG8ER9Q6muQ9Rprwri9ly+uAj
	 fRwEHlZepY0IZ4rkA4fS/S44g0LrbaJKfmKFVHBUTm/fgs0BkEZTOfVuYtPLjetplKI7/
	 tqEToAbHgKu4I4DRK4w297fJVaSsYJoRSbf3bvKwCN6OqsBcq/awdLaYTac3kxJXv7oC3
	 3Bv6xzWMdElMlOAi1Fz0BEI4JOSlLigUV3QC/n2NlQYExPWWL9EKJtsM167/v2DmeeyLj
	 kBoQZxJ3yED2/d8Y1PrwW/xa/nd5cUIi7tbZISEDUUgpkYzV1UYL3z/Y3AkRxeNuLrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qJhq2c5LgPw6aVm5xdB9sZLeaZV28bLGJtilVHposxw=;
	b=A7Al3EPnk9UC13ZfzPEXxOVCSFDfeq7OFtySUPLdldKRQkeppLaK0l8TJsGBbsuu8OxK
	 NulosCf7XX39pQsGHxuWPZE1Gh13wxNoJPfbctExnKHVfl8Z3O3VELji8vm9o2YO2huEh
	 q2b0jzD+FCxjnnaGWlrsIODljBgG58CNAmRP4pTXdz2t+UVzck3zrWIxvjLS052Ay+aqz
	 ddXerLZocRKAae1a2/ToxAHldt4kJAmL1V/SES13fsyJ5xdSpf1hgNJfxU9Lejgrgt6nc
	 4c+oJ1ubCdOn65Uvq5W9s6N00Im5yqGSjHXr+IvyVVRwMt7toBcJ48ZEmc8IrVyeghw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VVQvSSvs;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EBF606A33B
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EBF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VVQvSSvs
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39b3be1feso190300e87.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796727953; x=1797332753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qJhq2c5LgPw6aVm5xdB9sZLeaZV28bLGJtilVHposxw=;
        b=VVQvSSvsf8PENNGewUh5YSeUC3mJajnSIRBe+EvPX/wF2ROouAD3sPMZqFWr83aaNs
         FjSAejWS+u1xIEsoO6/fU5UP90519wWv1nzNMJmoLU9qKo6jgNSQp05Pd/dJFILCx0lR
         Iprq6whuBm14Bwo26BTG908pIg92YaFksPBZl/3pNzvvX7W8GMBXGKbKsof1ePXh8JFY
         rArNRS8pkL0iAdbEcDs+11ED7SYylkU+nkxWL3X57QMC7h+nhfJ/jPjfjgNIMgN8cReV
         XKmluxuybv1a3mpRAjqLVeyge/CNL+8KXVJKgqh4iCTUk9itEjiLRFU521gxzk5TOxdt
         xJDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727953; x=1797332753;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJhq2c5LgPw6aVm5xdB9sZLeaZV28bLGJtilVHposxw=;
        b=bJ8QZ80nAiUKuubORBihmYEZ97PrGnXS6F/E77gh3NbZKYTuOVg/uSNNfaeWn3DSZR
         Y36xCzO+G2wo3ZaUeD3BQ+TC/ZwkDfHRJ0Cx8dU9laKIpAcF2SSCcXmr3dHD2XPIlRJI
         KtDQWLc0mCgXeDixlbD3A/zZFL2CvpP6lpbP/VCsRadrDKk3I52UDdBW6O6bmA1foIVQ
         0UKyjjT3fsJdCMPx+PtPtNrIL2mg++ES1x9O46S7OVpM9dr2uHvxKkUzWpy60SZKTidc
         sNKa3dCt6HDVfLTZQd+8GZ94fZRHjll6AY8hpL9tcOmbBiwO+ae033C7JMpJpcmVgZKO
         GsEA==
X-Forwarded-Encrypted: i=1; AL+hErHyyxjnVBMttvWJ1dhILF/wjrkIoj0NicrW6Zjdr2v8iAUTRARSWjnvaw9Xn76XGd8x3hCdQ19V5FH2@vger.kernel.org
X-Gm-Message-State: AB4q+uFoVq9//+chLf3h8KpOR3ViH3+Zi3beBJXe9Okz0kTtiolQXqLp
	UJY/Lu6kfvgX9JrxlvK80DVgbvjN+QsKPPPv93013JgA5dec+qzhrkk+RAkEEtbt4HHIM1b3u0V
	4GeAP3I8=
X-Gm-Gg: AZFdTZe9xWWb/Cm4uQv6ShPmKO2lKFdBpCd9gF2O8gJoUQZYFLLdbmNS0jWj2JC91b3
	my9dBxAVDbAzQiIPBFhjP7RKX3QGMoQE6Z4PoTmQHgjDrZnnfGHFY+VACLD/UU7AUSK9Cb1FUYC
	TYGI+drnuS9r/v5QtSL/j3nh7EtD70knbPtwn+PsWxrBav9Hi0rUvy8dQZ1EUbxGodY+tvGbsm7
	SWJHA8GJgNFKONj80k5W/UgjnRDGOPHdPAz5sYEXimtcROLHAsW03yYkPo7sdPBkOtUY2ENUgzL
	EMhGWSgz3wV7CZ7tsZxemw1izwAhkMreB8MYcbKMnd3A4tIqC5TyImwbumNSm5Goh0X3Ff0EZnH
	ma7X9fxYF0XcFRhSVyuKKZ4xf/zK/c4WBj7Xm6tr3yHf5qEIq2RShwLzZdwIt3oUgCh3KFBhu7t
	JvpGUeH+9c9pNz9Z7HrYmrIMjnAnpWdaI+hxjpuqGC8vXSSRQcrrd0fk5r92vEQpAZrQQfhCbOy
	A+XtCG2NvIiXJhE5KIfDQaPo0YL7xGRNRo4T3MgiLn6HwJrStPxTZsdiHOnBqvpWNxEhdRYujL1
	OFBu86zF+BNQ7T7LeoqfF8JxCjibve0MHB139VcaYhOlehx8udh9oLcpwlKTI85PvveM2uTHNz6
	aXCSjqWIno4cfWHLbVffG+rMXsNE=
X-Received: by 2002:a05:6512:61a4:b0:5bf:a48b:7827 with SMTP id 2adb3069b0e04-5c38ba42bd6mr3265234e87.2.1796727953026;
        Tue, 08 Dec 2026 03:05:53 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a721f4sm3562163e87.37.2026.12.08.03.05.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:05:52 -0800 (PST)
Message-ID: <b2e324ed-60ee-4376-9391-1538edf5eb26@linaro.org>
Date: Tue, 8 Dec 2026 13:05:52 +0200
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
Subject: Re: [PATCH v4 03/10] arm64: dts: qcom: x1e80100: Add camera MCLK
 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:23, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clock GPIOs so camera
> sensor nodes can select the proper MCLK pin functions.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
