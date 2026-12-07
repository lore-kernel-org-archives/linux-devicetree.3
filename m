Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646664;
	b=kRs2CE37E48gTZk01CNRfY//RH3GsUPf49wMGPcT4T0nQ62i92cbJBbceY+fWHdjmAp6
	 39D3/n7kwG32ReQmDLlM0Q9lj4Ld701Rv1KwZuH6y4PM6K5KHVoAm9Wxqhli9xDF3t/Iy
	 FneVlrIMhpGgxWtLup2/USf+x/RqaHFqLl62rJVfPP3E2IRWul6hxQ+eix62FscZ3e8Ae
	 me2hwq4LOweoaOJfd7yA0OdE8nvV1qFIb0t3M27C1j4egZYBNks+NaTbZ+ZS3qoUwQAmU
	 5VEhDl9VKrcwrAZU3wAi9z6Xo+Z0S/jNhiq0lmeFUCDVeYU0WpULBf4CEt9oZfiYaJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cZgWzkKfzYTS/VE6TSNrQcO+Ai5N/w9w7gbZfOmEFlM=;
	b=dgAhjb/X1+N780tiD/hzoBXB8uMcROif2qlBV5ZUVOArUT2zFA5BBwNqDlxJwzgPc2fK
	 5qJS4QJwM9kRMYYgJlgOLUQzfNIr1CX/WAbkR0bza9BiAui6grvnZotSvmi6xxzmqk4LM
	 JQt47XLZAUVnKZmLgcSvnShDjfls1CiuCCJWYEL//C7+dBzOga8g2f6TGDpo7EzTxL9wV
	 pMHlklaP0LVMXtcRA/U5C/hlfA1QxXGm7tTJIgeaj7RaKFm1DJuL1qUNqO26PHbeERPaB
	 q6orwuVSfiGBtwPvp6nag/E7KdRgO6NWf0smjlB7OU7gwycW/xdomZpOILgq9egfUKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fKdCpEKz;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEF1606A68D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEF1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fKdCpEKz
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39f4c0791so68373e87.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796646662; x=1797251462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cZgWzkKfzYTS/VE6TSNrQcO+Ai5N/w9w7gbZfOmEFlM=;
        b=fKdCpEKz5cgzWATDX5trlZeAAly7opdN83XXHwOEoMpZ5W00F5jwWnzx1nBv6elblI
         qpnyTqW+H/SBl3jRo7meAz9hnzFyJe8sCtUJNTinAHC2+3TuAxcrwPhszmxRD9MHZffP
         wloMEDu6zS7Qi5AoqGWeQG8pBhXfK31KM+WHbPJqQ30Y1JeiAQaF6LkD2d7hHCX6O2YS
         RIbr8Afy3Kg67gHI56VobIw1SOsUoxQNG/iQfUk5NXY/sRU2AlwV83znI/by8Qm98BCV
         le/Aw5LSXknScbUR8I+p1GqKhL3TjUe93ulYYI//i6MKuZoDpwyw3QJTO33xfbQHvL6+
         XJ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646662; x=1797251462;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZgWzkKfzYTS/VE6TSNrQcO+Ai5N/w9w7gbZfOmEFlM=;
        b=QdXUPyIKMGdlSq/YXX5gGLmv+NVQ5U4CVTGdp3/Ns/D+JaYF8ub3DShks7iRdjlrE2
         yVgo4P/Sbk8h62kKW86Dq8wE12A2gJj6a789S70TmZqEps86k7i30u8K3gRX/PIvCOp6
         qgoHySi+m2zqkSPy+3ESQvXGPvnvuC1HfvAsx3X9xvZKFYFiytCjZXh/98hjl/KiL8bu
         gq5IVmo5q22xnayA+H/tHWKRzjQwfJ3LonQBNDux7ax9Ect6bNHizURmwL1wVxexi9se
         t4jDbJAe2OfseKAsL9GB5ryoU3vLROYJUmjAtGUFjlE+x698YcuezqzpP5hrCSAupBu0
         fxeQ==
X-Forwarded-Encrypted: i=1; AL+hErGqcvzlLUeVDeucRmA4mU3mFVC5kzD0Q9ZZr2n/PdjV2mOgnZPJnVAdiApJ7azDzj1hR0eQNyWMqIMN@vger.kernel.org
X-Gm-Message-State: AB4q+uHBtXwkk064AWEUZJi0Cueu+uOYbkHhMb5kxgHgEkSP3ownFZaT
	JREPDnnJ60poVFL0ny56j5Wm3rZjTxcHQux51QdUIJCVJV8BhgzlR4z25T8o7M5HLi0=
X-Gm-Gg: AZFdTZcB3M1jO0HmJ/08JDvMQsPmExElJbpyHYTkufTg36Bo2my9pLzjzNs8kGOUJT6
	2rFKMqIXIlanPkOnD0T7pgFTP3i9if3BH0UDdlLHmQhKtfuTaEyr/BQdZyJU/tnefy1w9SpS7Uc
	37L4QPGlu4AZgQcl9QPVDTehF9MAGhyTtMhv+Hgq2PO8BjxHzet7EM4CIoGEcvU6JJjOeMpoftV
	6DZYDemNZ89jKJ9lKZoAaH/Fnx5fzlaVwrRBFHhL0VvkujrXeoBOkVomsfRtS45XmzmDSisOS4i
	GDGQeBFmSc5tUdUdJM1uB+PXejWRBIuPMk/EHkhjVsQymjsmny57+wjKg3DSmaeAtzHAQ4hnvFm
	TJoO/48yKcR+tDa9pmy3MQHr/+U83QHlLs657xi5hR1Qo7QIiD74VljsxMYWUUPDtCGUFLO5ha3
	NrQksn1Dcmozd4o1XS+KSDWnqTtuz3BxKMCavHWZDjq7U3Ps6ZOniID+RNx3f25g3iThrxNTbLT
	ZLoMRxDm8uI223VkdkEz1vHw21+5xDPMzmYSlyjQ0HRApUReTFCdURe0Zd+LHj+y/SPBbUGH1lr
	mcPpCKzxJd+7Fl+LXSUSCvUj8RWPjP0TsF2MMYUI402kDYiBGenhvACo8tQ9/vBZ+AecUwJRVRS
	3gTKmww==
X-Received: by 2002:a05:6512:440b:b0:5c3:99ad:64cf with SMTP id 2adb3069b0e04-5c399ad678amr1032905e87.6.1796646662023;
        Mon, 07 Dec 2026 04:31:02 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a58fa29fsm214792e87.29.2026.12.07.04.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:31:00 -0800 (PST)
Message-ID: <76185278-a5f4-4914-9717-1f0a2f6fc61a@linaro.org>
Date: Mon, 7 Dec 2026 14:31:00 +0200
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
Subject: Re: [PATCH 1/2] dt-bindings: i2c: qcom-cci: document qcom,sc8180x-cci
To: robertijtsma@gmail.com, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
 <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 09:50, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Document the Qualcomm SC8180X Camera Control Interface (CCI) v2
> compatible with qcom,msm8996-cci as fallback.
> 
> Like SM6150 and SM8550, camcc-sc8180x wires the internal RCG parents of
> the CPAS AHB and CCI branch clocks in the clock controller driver, so
> the node consumes the three leaf clocks (camnoc_axi, cpas_ahb, and cci).
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
