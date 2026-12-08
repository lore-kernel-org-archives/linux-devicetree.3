Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771884;
	b=M2vhZEsf2BdADB2irPEHVAjuqHFjXTbtkrTEYCIcIZsKgr6cF7bQipeMlUgUP03ESFpm
	 mbCEEIMfJWQVOrD31zz+lERUFdG1tcf2MpLzs1njK13F2n0ID55jwUAPcKHWj/vbJbeHd
	 gHb52t6b66RiJDsb155Euvmzy1Ihz6BkVXOVDNRrM1OH2R4UNX4sySwA8ekujFm4I+JYF
	 T1KY9wcuPW1XAaZEphXlW/eZ/rSPM8W8reyUh+FPPZiUPMajU3KkyzuMnmgGr/fW6CZAz
	 dVDrcm3CfRo/9z1Na0ALdAUrvsUgHOkh1dXc2Tc75RzvTAYBB8tyN2f2r4us1LLms9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=44t6MmKmzHh871bZqVn5KQgtXDcevzJ4BQ5YLxt8aW8=;
	b=5eEMJ7jQI00u3/nQbpMTTtdP2R9dTC33ySrycAoRRPdaXsgqWcqCREAcPTCMLj0nbeO+
	 HljF3oMxtvl8iVYazgB8JICq8jmd+q+6vE5khZvH5cqUS+CaQtUt6yDWUFn2TWHbqObfO
	 WL8H6u9sz6nqZ5di9Lx/vXt6YSofzb1Mytc0D49DrXzt1qqCXkzAauLXKr1rmHEMZyaYV
	 xNwTovZkXS0NKqVE85ksk4nqu3MPo33cG9A3/t2x+Rpkp4bLm8TrgeewegtX2pDoUjxMv
	 e4dxABLbZ1vLkzMUkTy9l57iJdWgbQx7WJXzIq7vYpHNJH1DHh5lixHV4z+U0rwQxxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XAFy1Oxp;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9632606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9632606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XAFy1Oxp
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b033c5a4bbso356381fa.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 15:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796771882; x=1797376682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=44t6MmKmzHh871bZqVn5KQgtXDcevzJ4BQ5YLxt8aW8=;
        b=XAFy1OxpDJIPEsqPjsmOX017eaF/X6Sxomdp/B0r70XLYqBBoZ3EAchG4ZY5TYk88h
         5FX0xRWqWxW6XAboDWEEoDqf7dG6arLVjipVFMvkmxTqRkcPfXaOaD324CkDGSUOyS/S
         grTUf5Vr8uoqXMTwk/FcwgVQlubHU4OgyClS4q5An8afQ2fsXXwzxIFBaiKjmEV/vJmF
         Vd/shaOj8WjBFZk8vNLV1REsh3rmCdcB2AUps94mz4To1KYpZEU9p+oEb7ntMXZxEqOw
         Wo6KEAmRFKXqUDG8m1o6q9fXndRUbK/aK03SxZvdrVZ6B0ArFn7ajJBfU3Aodt+D10X9
         aFEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771882; x=1797376682;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44t6MmKmzHh871bZqVn5KQgtXDcevzJ4BQ5YLxt8aW8=;
        b=QlF8GAuVCHyEtUZDne0lhT3mPHJLnTRoPjeLyhd8R7AaaTaQbn8MZcAVk8litTtN5E
         MKjXivxZED7JNlm5QAz+/Lcn1UGyEpHrAQLwnBx04ZL8YqoPE8QF28H9EMywzA3eXRFB
         PJi+pkoZ8w29ooO2SoW2bd0fBaaGDPc/ps3freLcLWl9EIqJ4jLtPDu0nrcBr4lKmuS6
         FA6JZJRaOxc+2ThPrJHw+KZP5m/J5JHE3Q752JklsO8OKiWfuasu+HMzQEZTo0GdK8xs
         9IQBjhaxPXuhpLPs294AVbs9vI9MqV3wo10qWHRmdlojYoTSjvMAG/xpFomoXQLnPOZT
         DfnQ==
X-Forwarded-Encrypted: i=1; AL+hErFqGFmFGh1VAjsVD65yn9kpZg+lsui5Ot/xkg19T8wuzw2qAWkewPBz97CIUeJEjtcBz0VTOWeOeCkn@vger.kernel.org
X-Gm-Message-State: AB4q+uG418OuIpo/psMCo+drJUKkd63Bhh9nzSijaZEX2eoqo/T6rEyJ
	Z26gcsNCz8/Q+JPLRGkL3WzDIxkW830jzjhLACfwdKu2j10TgcVz1MPPNqnMdATCxoI=
X-Gm-Gg: AZFdTZdJ5/V01q2ZKR+4gIi4XazBOtcmrHsMeRWHzVTQqiXtAPyC9PryFD9LLbZQtJF
	Sq7hucAacFALyELfyr+/EY03jvzChTU01F08mqxJqUXPwahUls2VqoBv8Aqh8NAgFtFcQEufDUM
	t/rAS5vvGQo4azj7q3PdZdNCZU3ARPL/Q+2XFEYQ7iIVyYHi65D3Fy4cE6BPUI9+Roe+ka5SiJX
	4+r1uM37lQvy7vU9/o7ocij/qsPSjYjR+oJyT/L0d2MPCBcQQirEsyBCU/crI+X4/q/wcA/3Oiu
	K02aIy3qyXNKVwoSbOdquYIG6e17R+ek6CtIPImGQS3JcAx2uxB8Dh0wFsAsFq08y0chnSp+jjg
	M+nvYmnde1MSXkx8WVAYIIBqzHeBGRWdGq/iTJpvqQ1SHKhV8Xg0ljNmL8V5NyucAz7GDgV+g6X
	qzb+DMYud6xnktFU+W5aQW2UvW/cu8Y2mbJPcVvz35J8eXDjpjASNdf3LPo4I0oy4K6yE6cFgL4
	Da9Cuw8n5hEGoXsihnXl4/6IqRUQ1pnLzcBaiUJ6aS8c0CifknTDFPMfLTew9kiWIg8RklEJi0Y
	A7liOQTktEsqu6r0Bi59ZbnmpVnTM3X12fVjjhK3UMLsfZ8xthnWMmtSlWAKdgxWqsxz9n2mgjl
	ff9ugQtY9+nMWoN12Pg60qBaVBrs=
X-Received: by 2002:a05:651c:e0cd:10b0:3ac:ddd5:55ee with SMTP id 38308e7fff4ca-3b0446b3a3dmr1414071fa.2.1796771882150;
        Tue, 08 Dec 2026 15:18:02 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045850edcsm977541fa.15.2026.12.08.15.18.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:18:01 -0800 (PST)
Message-ID: <6d351d63-f2f5-4b11-9c11-d995bdaf93a8@linaro.org>
Date: Wed, 9 Dec 2026 01:18:00 +0200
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
Subject: Re: [PATCH v4 09/10] arm64: dts: qcom: purwa-iot-evk-camera-og0va1b:
 Add DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:23, Wenmeng Liu wrote:
> Enable the OmniVision OG0VA1B monochrome sensor via CCI on the
> Purwa IoT EVK.
> 
> The sensor is connected to CCI0 bus 0 at I2C address 0x60, and
> streams over a single D-PHY data lane on CSIPHY0. MCLK0 (GPIO96)
> provides the 19.2MHz clock and GPIO109 drives the reset line.
> AVDD and DOVDD are supplied from PM8010 L7M and L4M.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
