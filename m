Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108501;
	b=i7i9tlRVndyQgRwL4b7VJcggcu/wHTzUqhTomZwfg6AYNKWK1k6hDFUk6ltYfNXVmRUo
	 SCAEt8QozcaKQ0hioG+AK9AoEf/BVzELJD/bfCDSjIxTrFKcPkhX7TM0AFYz9S4UvGcdf
	 NcMD7ZXy2gW+OpqyK+mbe5oDUWbziyQ6aR/YW/UEC2Akzy76P0uUkJYBC63ZywcGxGLVm
	 u0E7Tu6oLaPZ2qAuV/T0IBIa1AU6/bQN8yTFjH8TWodR08hKBgumKFRe8Okyl8mCbewET
	 mfH2IdjhiUkZG+sRuEuqFI+hRFdc5V7YS9z4u1SKf/OSmQjDGQM7+NfKMW8s+ssHLGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yW+DynLkA/4N0gj89LA7kSbOuSqg/Y9saATKx8chOrg=;
	b=OWgHxDup5XSqAtEwVyoE3rZfWKPTnTQa27YVs3k07Kw0nX4KNQ3gnRM8R22GgJZ04h/+
	 ej5FNk4K07E3OXvsJuwRUdmn5NfxRr5qHGs58MDrKk6dzOC3uBdy8vars5qX7cqWleQrG
	 xcGDzLZWS1INpkLTZmVsBuDpH1xej8eTV9IZHaBpdwh3DmBEryJ8gBPQtMxwRP0yKe5MI
	 xEVWV/axha7GhvP2OTfa2moupVvkSwQZUi6w+v/+1Jqn+0SsyK1SqFk+b4gCQw00LmFzH
	 MQ9lKYmFUHh7C0T7i5DCsoS945395ma0U5xj/havKlG5SkixPmAVQpnE9LqQC9xSS/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rWcokGwi;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64BD606A33D
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 10:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64BD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rWcokGwi
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efdb556955so1350817f8f.3
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 02:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108498; x=1798713298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yW+DynLkA/4N0gj89LA7kSbOuSqg/Y9saATKx8chOrg=;
        b=rWcokGwiozOPwWmIvZKyrQFDPxGUINiN5+oEV7mkw7f1mLVjz85dB3OttdVC1MKMPa
         sy0vvyQm9YYzKKvfhayGoH101mHtBG6K09HOc3CFLL8+mmHQruL3hGktRVeeH/sY/4DW
         kOGnJmbWijKzv8XA1dNgCifdccqG0+nU0ol6WC+EKUU1BTD/CVNFU1EyoMy3ps0HOr9k
         5DJLs+K9fHVXnR/nezq50JvURfqzo9UGJVRR/QhI9TcTkQ0FhnEbsOyER7VovoZyY6OW
         TGv1AqhnpOhVsmE8LWVtENvFpY78PwI0tjBNOoyR/B5poZtcU8hM2eyi4GEv7lswEuO2
         lYnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108498; x=1798713298;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yW+DynLkA/4N0gj89LA7kSbOuSqg/Y9saATKx8chOrg=;
        b=WmhLzT4XmyNBhCe1ka1u344yCEt2niXYIz4pvo35XQwLeYcTJhAQ2bfBrkNpsavCTM
         F7PDH5ML/kfCJA80I/DeRWd50Yf5F7LLPEuB7HHwR6A0t5Wsd1HVkVx5ccQPsa8Te4k3
         YfYba+mwXgBv0cTqcVpuaiDPxKEjUVWvQdk6IPPgjx5/QQt13zI0qaRMDg865UAMyCju
         0eT411yK2l+woF57YKuuF/LLdkW+6apIXATOvcgcCIXNRMPqhzwM5c9P1Oaj2ilkdJ98
         bHPfbH0gq0boo3Mbgr9UIa5Nu5GWc7wAeP/IyADOK9CiaqYFydYOFFBNVGSkvvIetDso
         Drrg==
X-Forwarded-Encrypted: i=1; AL+hErEh3t7LdcTOvP1ko8jQbW0gsBAPh0p0m44XiLuZttZ1QVc0Jl982T8UJOs3tc+LUL4QWBWn0vIrsi/v@vger.kernel.org
X-Gm-Message-State: AB4q+uEPjsuyRJpIOM/bTys+yEDujPhhA9ahNPoiUHgZv1ENjAfH93SE
	80Ppe/h8rRddUWMR60xQSnj9Ox8HHA02x4k3Wc/bPZlYtSkue95mkO8mHjS1WiYWgWs=
X-Gm-Gg: AZFdTZeSN39ir/D67g+dZtGgVEFpXI+92WwiONawREGq1EPtuOocDdZcj2jN2DIa6Iy
	5jbHdthobFUSptKFjaHl0gQo+F9ppqPmXwLExQF9y3+BXWWk/y52b+qJDMNAGEelFZACMMjZZWQ
	oF6aAd3s6LnYLO+w1dy4T5cHRF2iU+1fg31vuM2cai9Z2oppDQn7N/70e65vXVUYoZevi173l84
	csopaBKBEaH2PJbnl5ujeLbWxp7rSAAZ3S2daVqvKJt1VmtiPyvvYbaE9WQeygz4z3sPtbntMYE
	ntIQ9bUThzMMPCIpWRcHJnC5eBqjBP26ad9TbGtiBxxRC3DItzYoSHIJOR6UqhHCFESM0yINUOM
	mL/ZAc+rPUr2aTo2KxUJLSGHMCFSH1i9CT8WcTd9II4gOkS6Tf/cKS3n/pmvLjV+w+OhJsRqtDK
	NK3ra542vTZ1L8bNtsi5Jwhzd1iiJZq0iO/xpk8ZN8n1StcuH9iql0Uce8hLc2IgqjNVIYCkhfY
	nmLAVX5acbvDrae6aq48RVPKaiQdUTVvLIZgdCTkKjqmRyMmnEHebmiC21d6Hh4uNZgz7+rT2g7
	y6gs9s1JdAhoBLVZAp0NcaFIaW/By/T1llfImUwAWJgpbWVQC0ArpUtjIhUays25
X-Received: by 2002:a05:6000:43d7:b0:4ef:82e:c82a with SMTP id ffacd0b85a97d-4f00ba95d90mr12156382f8f.15.1798108498390;
        Thu, 24 Dec 2026 02:34:58 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm27116605f8f.46.2026.12.24.02.34.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:34:57 -0800 (PST)
Message-ID: <6a22119a-4b56-484b-867d-2383bd6b17e4@linaro.org>
Date: Thu, 24 Dec 2026 10:34:57 +0000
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sdm845: Add CAMSS interconnects
To: emcp@enser.io, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss
 <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
 <20261224-b4-camss-sdm845-icc-v2-3-eecdfc9d4822@enser.io>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-3-eecdfc9d4822@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 03:22, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The CAMSS node has no interconnects, so CAMSS cannot vote for the
> bandwidth it uses and capture stalls when the display is off. Add the
> config path, and the two camnoc HF ports and the SF port into DDR.
> 
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
