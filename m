Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717482;
	b=qrrLUgUZxjktzQQCmxeLAoYiIz3o3qD37P4LHpRMkdR4mWWc+0u+dB/tJSAISfmGl5hh
	 U9nJ0GLeY1K46VBaXh6i2oKJucOnnQWcL4F8us+1pwhjnmhq897hI9lbKw5jVujgExeQg
	 ogO1fR02IppmxcO72YLK6hDCjb7FfnWicXUDwfql4rRXnp9DAC4qOz9FColKZgpZskieW
	 UKb37UUPuIL+MvQs2WZVNPsZjzIHQweplD/WrTgvwyjvAH5/+YTxZ3NFComa70VGF6WOh
	 V7Mxcmbw1r8gAU+/nR+EzohoCPn8CIEDFQYdJ4zqGvG4qMyQn3Yc4d3+q4NGjLdMjfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
	b=hf/UdZOk/gp728UDv2Zq5TAit9Dqo5i6Hdw/ziqH7rJXfvimD1uezhh8O1a7YrP50CoU
	 sWFn5zY6Ip60ZrOMw8g6hp4X17Mi3doIB6cJufm7/BKnan7EzkXSQruedlXkW+fkcHVRV
	 0G2M3z3GpFMYx9NiXH+y5FhcHKMmQoe9iomvCfbU4gz3svCfh34Sxgg2TglT2nNB/5oFc
	 1wzvyZ2VzfKit7t2GpMZgm2uQ3H4yU17Q+Nsb+8+j5bHCx+DDNQba694lB8qIQzPq2EN4
	 KNEKAEBSwsAu/OSTSIYQsLC5ZJWGIWZEIe+pr5m6Xu6zVDeeSDXQt+Sp+ks79DSU1WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L8pIZMDw;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34629606A686
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 11:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34629606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L8pIZMDw
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso28235685e9.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717480; x=1799322280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
        b=L8pIZMDwW5qwEtBGk5kK83DFRO3Wc63TFLN2ctz7Ktg4/htdLOs/Rz+M8ADcbFtHrD
         jCkDGbgbrnuD70meVAXhK39WV7ethLpzv7X1unGpdqtIZBJ1D9teYCgXvh9X5agXl94G
         /YpHA9Nn/wGaWbwGS+jjUKBxwY9svNxZLvw6NgIN8Bft+gRjOh5Zy9f1ghBaxrN12bME
         StW7iG+hmRYNpeABLPq6/7CxDuGbNNes8NI1FOt1KDGrViBpRQYikbvP7Qq2T22Wnv5f
         GyT3yI5e5VmgWmFUFFUrqKuYULubWnjBo2aR5L5JIqxBNBbGnTUyp1Iori6A5uS02QJm
         U/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717480; x=1799322280;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
        b=dLE9gKa4D581XF9t+5D1IW97EXRPuP+rARGh+X3c60M9rJvySEoLrFwB8jGb1GW4pr
         so96tqRsZSl3sFL1A03Dg3jTgp5QGepyBPW+prUPhtmUnG1wMeD83qr/Pt+o0BXI8Ykl
         88hnZt5GZSscYpN35H76EOWbxh7FpLvCcjwhiUQpbHWL2DcJDpt8nw95HCIxaHA9Zoei
         uIdZ/gotoMRYCrBtJSJI8IE/RBNagHEZP6vHlDccRYVffcUXthSW4Ig44aTDEU0cpvVJ
         oxHw4AGwQFJZy7tY5QB5tga3xmLkTbkCrcxjoF8j1nn+bHZJt8qBBbbqly4LdXSt+7wQ
         BuDg==
X-Forwarded-Encrypted: i=1; AL+hErGChZH3lFhZKeS6uMe4xTFjsLKmzGiN+eF9P81SkALFFxjr/B/81i5Cd6CJRgwsFyWX9NAY83i4BnoF@vger.kernel.org
X-Gm-Message-State: AB4q+uEpH+Svm3kMf7t7BiYbauOmXFX3Aznj5Wq1fLshTQ73ORpteaFW
	lG2OdwQ8/CGxsbExE4br+0SLsNZo8rbo1oGyUjdR7ZTRwIH7CcD4iu6qaV3/ikLdzIs=
X-Gm-Gg: AZFdTZdhjNFEVKngDGrNsUvfkTzGXah7i7GzgONn6EnRsAgV6C63r+HWVRh7Ke1IGfp
	3VRjwDT+74Zibe4TrDGWAfkDQQjEMz7KRPSPvlIf/fQLWROtnfiT3QKnM5zUvWz8wfeEV570S/a
	P0ssEfHl8vw7ORFLEp9S4s7ImwWL8MjyUG0feevd8dfqeT5wXevUQ4waYdX3KPkumwuhU81iVsL
	lgzX0amUR48lDBCz0Pesj/s9CH+ntESYCh2eRiNMQd3ZWuCV6y02+Wfqwp7HI2V892Nh7bi56aX
	X8NCKacVih0TTDaCEo680LIQ/Jl1fuOYMgvDBBapB/LO44nB6hih1PgT9/oNdLl3zeSCE+t+8Hu
	5Ea4hUPVwK/eY4QZl0tUTWhUUGdFxTiEelCrUmTWglbk8yjukR1fWGHDdQyekZk1BzFeOo03k4G
	NlGE7gWcdvu8Ny4LnImwd3XL5lyeYzOxflvQI0bL1zR1lHjR21o5tJFMm5437bxibCPA2n7ex9i
	knapOYjFGK6KZcluBmLY0j1IwG8lFsRe+PWb6F55sC1ZW3uH83XO7j1ixpss/zS/zdR8Bm+2EAs
	LhmfHlOkhnN0u+uIiWTABQSq6tUKKovw5VVgqSQJ1dlmAeeNuekyLrw/wQ5k
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id 5b1f17b1804b1-4bdcf8c6e6bmr469381875e9.14.1798717480586;
        Thu, 31 Dec 2026 03:44:40 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1194797265e9.8.2026.12.31.03.44.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:44:40 -0800 (PST)
Message-ID: <5d9f4c22-0cd9-4799-a1d3-e11bd7d93651@linaro.org>
Date: Thu, 31 Dec 2026 11:44:38 +0000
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
Subject: Re: [PATCH 2/9] dt-bindings: media: camss: Add MSM8952 Camss
To: muzafferkadir@mainlining.org, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <h8PbtSc1ZwqtXFtfi0Urwtwkp-9dOnJlofH-DF7_ePMV9aactMVO1c21MpQYFyUs1cSSP1XN8zOlXMMwAgOLFg==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add bindings for qcom,msm8952-camss in order to support the camera
> subsystem for MSM8952.
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
