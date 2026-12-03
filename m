Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289835;
	b=egkUA0fupKsF+h2WBOmRb4pHdxTVRAqzdvVOU1Dp5GAPOVq4NonCsDAZPsaqOoAMFcA6
	 advsVHEZxs5/9CNQ0bABRuzECU2/ufdcmdovwNSzu1Fq7MWt9jSROtGgT5ofVlPOmc1X0
	 naBh7Salpas8wD0YhVIbZba16417kRfguTcBN13vVBynjln4q2Jb3hlVfvV90wH5ZNQSH
	 TWqvBwi+XnROOaqgg8QYLfTnfaBVeAxylwD4OAxChBN9ztBlN9WZZNxsfAaCcpei34hTe
	 Kr8w1K8m/BM2spmeQ3aDTzg8T0S2UN7ExnpaC7/FhZdU2k2Pkv317AMgRncyaSEkMhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qp7KrShtxiN+IuqaMIqAX0lwYJArqIRhQolGDluYQoY=;
	b=COPYUug69byS6tMQMyu6kUNPAVL1vSjsLDcr7YqcrSz2lagIn6AZmG17oQAGdNgMgw4s
	 iz05HZPCV0YKrHFFwgpnJGRZ1o1steKVTDvKzaTUZt1LQj3o4HFgoeHNwYWA01jFSu2mk
	 +KbEwWpheeMXj8mPgAcNd79Q2cWo7l15l/3Ubhh7PwF+vWLXj5O4jZpK2i1/2fA9kD7VT
	 Dz4S4TF6VbMALuvNq5CeQIWGnGtG+DWBqDOqwkEvQBSXwb1ZG5Ionq6YCBT49xMxUfzRm
	 PDeqWBjVykPCACkKDzNPQrGNdEC6dYkmg+Au+KdHHpkNdrA4naofrLtYBdWcoGFqy3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rE2TAerr;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCBC606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCBC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rE2TAerr
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c0ace36e8eso1230081e87.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 01:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796289833; x=1796894633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qp7KrShtxiN+IuqaMIqAX0lwYJArqIRhQolGDluYQoY=;
        b=rE2TAerrnCu3Qwiqs5UDSRYRBfgPNo5cJVTLWl9me5ZvSARpBUQUFn1evYi38ogkWQ
         vXCvgYJNFpimCB86PIASN2YHmzgXer0EiBrkTyYky6rfu5owMHyG46C6+pvjbr2pqmME
         Q/W7WIYHS599Q5A6zvpj8nrq8i0pH5xm2RLzFkRDuoHe+t/wdYr6+w/VdKwvay/c5DZK
         yIdIRFj1/2fj9Be+Mjs+GS5bKXbx1kVgcgvjyFqnFRTiSYIcMGjdBDJD9iF3aQ+O78B7
         HYpNFY01xmOGlNxGViTdUtQ/uPoXYfBLWOVq8hW54nLNco+0OYTrmH8KdHuvdoo+xl49
         4tVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289833; x=1796894633;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qp7KrShtxiN+IuqaMIqAX0lwYJArqIRhQolGDluYQoY=;
        b=iu//LpfmMYBdNFjSJJlmvTGNx8XfEfIzjvHA6k9R687f4JRIzagWB/QlucKbRGv9C/
         mYOZaOItl4LPF7t9WBT08jgh/cfJhPAjzTl0W4fOpa/GKv4lrZatZHb1ywK81vvL/K2c
         anqnTs9U12LMLz/ktuBDBBeUTsvwz+3itvLL4/gE3Z0vyqD0WZeEUKhp6umKoRp2QF3H
         VqXNpdG5KLb5jRk4klCm+KHL1/OM4WKqGP7hG4JITVbsh+Dxeqi+R6yg4dWzv++pfxaB
         xxhnE9SeLRo+VF6XGs3J5e2abw8U5XD3Jdl/ThXqYS0aUgx78W8WbOkC16ToHeYO8gpz
         K4BQ==
X-Forwarded-Encrypted: i=1; AL+hErELyxmFbzsP29xCkZ9Qa5+DANes+28YtCv6+pkCQVDQtg5FbL52/GKooj/EP++1PbsRZoMvKfX68vCg@vger.kernel.org
X-Gm-Message-State: APuU4Z957pUjki2mn9IgMi4XXdTsBlkoRC0Zus/WwTIE6WxArpiXCSMV
	tJ7XA3XF2ZXPtIbhfy+l3ti8EE3s20ACNhJ1900xcX6Z3/TkAA0nqg+QS52XZgiV1YE=
X-Gm-Gg: AZFdTZdTP3swmhTEpyjrhbDtnWJOe9x9kKcJpYqwO+RcKc8dgRXTbHDHCGg1TiRJ47Z
	v0u+xkPc66RtqEip5moLQlo4BHdUXJn83CXSp+f5aq2P33mcWXg3cqKFJ5x12YPAMVhCbDEWYGQ
	yuATdraRKAibHAi3qmM1LxM6KYT0k6WYK5I+oCVe7sGX7iEjbPehWfasFWMpJG6ITzK/LnndfAf
	5bRZ8tMUAjK4G5SJMM88/9enw80RegwUmB/R9VW/A4rykZu4a/bE5ddLhSx0l6FkWSTMjg6k0hA
	6wRDfmPaoJs9iC/wuHW/5iWciVPsLvQw2SkLv4fWIEH/OMF0Em915HHdmIlqpZfE2pbRA2hHjzt
	roibMOHa0ZWD3Sl7Ld3WSvsweVT58CoWblJrpwcEz1CjbqFcYKWQjRaTP9QuB2t4A6kCNemHtDf
	/XfCtpDluF2ZOGhnhB5N6kKO38bro8jcsupcrIMkjlrwfvizUAC5m2ug/xNHU/GIJSwFgyyTj3I
	3WELlk4EOVuethTcpwuaqpKOUAdOZ45dMx9GR06ILb8Ap9N4JU7IRCbCpdkkZv198K8GAeL3PXK
	EgtqYbgGw3D+iehr7g+ugoi0RdGt0lm96tO2GKrcmOkCt2Rzg3/eXJnk+pduVVWpagIIYzjMsxi
	G5h9x7MdSA0JF0PnovCX5V5RAVBu8
X-Received: by 2002:ac2:51cf:0:b0:5c1:57ce:d4b4 with SMTP id 2adb3069b0e04-5c37afa9cd9mr456462e87.2.1796289832969;
        Thu, 03 Dec 2026 01:23:52 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd079047sm10302679e87.76.2026.12.03.01.23.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:23:52 -0800 (PST)
Message-ID: <a17130c5-4ee8-4b0b-9d21-ac1bb6ee220e@linaro.org>
Date: Thu, 3 Dec 2026 11:23:51 +0200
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
Subject: Re: [PATCH 1/8] dt-bindings: media: Add qcom,sm8150-camss
To: gauravsuman007@gmail.com, Andrew Gigena <mail@andrewgigena.dev>
Cc: Bryan O'Donoghue <bod@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261109-sm8150-camera-v1-0-3d2e7b407516@gmail.com>
 <20261109-sm8150-camera-v1-1-3d2e7b407516@gmail.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261109-sm8150-camera-v1-1-3d2e7b407516@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Gaurav.

On 11/10/26 00:38, Gaurav Suman via B4 Relay wrote:
> From: Gaurav Suman <gauravsuman007@gmail.com>
> 
> Add bindings for the camera subsystem on the Qualcomm SM8150
> (Titan 175): four CSIPHYs, two CSIDs and two VFEs, plus two lite
> CSID/VFE pairs. Like the SDM670 binding, only the CAMSS core blocks
> are described.
> 
> SM8150's camera clock controller has no SOC_AHB branch clock; the
> slow AHB clock source is listed instead, as the downstream driver
> does.
> 
> This was written and tested with the help of an AI coding assistant
> (Claude Opus 5.5, Anthropic); I reviewed the change and the results.
> 
> Signed-off-by: Gaurav Suman <gauravsuman007@gmail.com>

Thank you for your time and efforts, apparently this series competes
with the SM8150 CAMSS support done by Andrew:

https://lore.kernel.org/linux-media/20261106-sm8150-v7.4-rc1-camss-v3-0-0103e8a0bbcd@andrewgigena.dev/

In many aspects the latter works seems to be cleaner than this one,
perphaps you would like to combine your efforts to bring the CAMSS up
on the SM8150 platform and boards, participate in patch reviews and
so on.

-- 
Best wishes,
Vladimir
