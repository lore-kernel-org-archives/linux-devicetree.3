Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856988;
	b=PoYoB2XCWkbJEkYWG7W2R3Xg+hAtf+nO1suj9IS0fmboOJQ3PNm2YGeNX2v4GadinfIu
	 alRf4vJHbnZmB+RC2HtcIvvLR7S1F6IbDsR2bkAHBHUugHXmtnEMqtQtXZ9/RRzn06QTF
	 oLN8mGez2EWM7l4AWcLz1csZXT/xYPiW+oU83vDevFHYPFdiDyqhlNEHrTpo6WxaYa+dg
	 WF/J6qrspNGFBcm0dNfc41WYi+deAHrVBhYy1luKL5LM4LlmI2JcPZYZ4BksoQTpHYeXc
	 W9z86HdlqkYTLvxl0hGk4Wg/idC1D77OTN60mRkKp7gu9IQvtvWKbemtwBgFUwglTMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=C1QBU3OTx8Q9drcn1i7nhWJJJ19YQuaewMQadOU7F6o=;
	b=RtWE01GBpigjBKd1eV/AvB5LM4NXNsBfxXoGWNFj6Nl3cxJKHNBc2m5LViN4G1qp+8OJ
	 VlHwGbE+VIxlJ1VQywEQmLedTzO4mt2bDB1JURsWNosLzu86z00te33+28cgaL3rpqjDO
	 jlmVbrwlHjBCTP8jLfiZOoKPEG+TaTYe5m29uaC5PVMuNbPkFi2RMO8Jz5iMRTOaBOR/c
	 HzccwkxaTXCU31FATCQp+21qXfSx3MCcoW44Xwmv5RHDGhEzvEzqAazlxWzccnRHz8q2I
	 +gD081Ewi4I69mEBTEdJ3Dg4YNOFRcC3z5tN7bVA+wQEImUrPzo5iFvhYals+bhcPrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ImTd1dq3;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36C6606A33B
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E36C6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ImTd1dq3
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso2011710f8f.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797856986; x=1798461786; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C1QBU3OTx8Q9drcn1i7nhWJJJ19YQuaewMQadOU7F6o=;
        b=ImTd1dq3I5wTj1SI0DauhCDFPnXsg+QjvYVl1zMLabFKWRyRLN+p9WMXjiZ7tvxbf3
         01je7fppynhR3Pq63Jh/qir/t7QGg0zjxhXspWmkbaam/euJstpeNRQ3KwSI88uPMhAF
         tAPAp8A/HQcgEpqGKkBqOruAOEwPQXfvhRr2Bq3bDKIPEa4xiT42HWjgN8xXgFdO2kz+
         +YthR2x8+uJRZy+Ov/BkipOvK7BS6gYU9+5Usc5O6veasE+tadtWpYTdNiz/EuwZOloq
         WtEctWBwiyVBe1ZJDN5C1FR4LeijMsDKaEB9JdGsBusyv90KyWVbXBIirhYcx0MpwE7K
         y97A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856986; x=1798461786;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1QBU3OTx8Q9drcn1i7nhWJJJ19YQuaewMQadOU7F6o=;
        b=Gl22xKYCvqSM0ud6eLOkqQCxLQyoUSLqPy3V5zzdEYDo72JvdTMCbMuGa/Ogi5uiy+
         Dk3I+jMkhIWsQDgt7rdGoVivVQJkTsC5CF8BFrU8/1MSbXtOOjbQ8ZfeIY4IHfes//gD
         KylopcnYK5aCjG8w6MHF3+nih56R50yuc/ONskVBr9rYxzs/VCQrkb+Fj3xiwnMOFsGK
         92gxtolW9lYmhn8/gI7jIt5X9Kn403EJIOXdJMeFkRlppLDuEts+VxUsADNCiLT6y+ft
         8g2CPwssOhSETenSDygvGWObw2CjrnqidLKi8vKV+CXhgdpO7QHJM/sj88WmgFbKiunq
         r/BA==
X-Forwarded-Encrypted: i=1; AL+hErF6DSLTBvJrw7XWCN5/Gv/kJkjOsOZtSrZeEzTav5eDBS+V9+qSQ5cVA3JOorFFBKV1Z2qhq0DrOZnl@vger.kernel.org
X-Gm-Message-State: AB4q+uFr3u0DAoey7wGJ+fZcWaHyp2LopO02ipbVaihYdgdOH73oJqML
	Kzq99kT07KguxybJ+31X7rKJWTvHWl1onaLKq8LbVKHnZ+N+VN/j/3xZyFCCdbHYOLw=
X-Gm-Gg: AZFdTZdvNXbkK5+CkcGXoAeRblMsdjsJ7s2rzk1Fdz7PLaaBlR6Xg3MjpheJpQ/xVQ2
	Ey4XCM/J/IEwrIy/rS83Wrgn00u3Uhd/cNOKy2MXsvBomaqiTqPQvdjCwpDUYAlIXXPM/r3ln5P
	Y5QNT9YyWU0hNxsDdyfkaSpBrGAYvBfo3ZYSzCHoAxPJvQfgAJBsKe0pfZ2q1lCOlaiU5307p7w
	3i9v6ys1yOCOFF28N6NNZXQgncXgZxgAe3HiOGU/K2Ajw26/t0xVI8yteBFkZsg+UpBHTJorRnY
	tIKrTAhx2Wn4Day1Ftc4rbb3C2qLfPrLq03+eZgTuUjOCRbZ+vm6vm2l6gsAE/NT2587w301SnC
	mt5xQQw9VQ+i6SKQR0BuSLfzRfzj/LDTHhomerL4l49LJnM4er9pco3j86aaq8f9XlmEfNhWFl3
	kuvUix77SOuMVquFh20MyXJiiewJdRzo+UEBZvVG6Rpvt7+FvZfXdZOO6UyXUzaKR2I0cEa7REF
	QSGDE4ImJsGnPIYcTiIXZjAZSNblV3Q0OxxoceCq7/7wYfPOHdry5jidGxJ2GCxsqubZi/HSPqj
	p/ctp1AN9qXWHx3p6e+v5pamYfbIyKu1QsLJHjXuezlRJzFWJy3CSzDxYXyC1g==
X-Received: by 2002:a5d:5849:0:b0:4ef:7165:3d52 with SMTP id ffacd0b85a97d-4ef71653de8mr9983414f8f.2.1797856986243;
        Mon, 21 Dec 2026 04:43:06 -0800 (PST)
Received: from [192.168.0.167] ([64.43.146.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm15995571f8f.44.2026.12.21.04.43.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:43:05 -0800 (PST)
Message-ID: <707e595b-ce25-4751-a591-4833a87d84bc@linaro.org>
Date: Mon, 21 Dec 2026 12:43:04 +0000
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
Subject: Re: [PATCH 2/9] arm64: dts: qcom: hawi: Add CCI definitions for Hawi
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
 <Mdtv3yGVJjY3p3pXn48x6R7G7SEPsWpmbzHxZoO8oL4HYqvqZQ-4P_5taIopYcEw3xFza08R8xwhhtuwZQDn0g==@protonmail.internalid>
 <20261215-hawi-maili-camss-dts-v1-2-7ab989575adb@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-2-7ab989575adb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 12:08, Nihal Kumar Gupta wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Qualcomm Hawi SoC has three Camera Control Interface (CCI). Each
> controller contains two I2C hosts.
> 
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
