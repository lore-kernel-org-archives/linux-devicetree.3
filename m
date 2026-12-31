Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717406;
	b=skNgoCGGe3nHzanWUM4jZq45up0aT0Q4p5Yx2dhXexP6H4avposDZWXh4QGv+it9Cz59
	 v1pnYtOe/KbUOkAG8ZN8T9tWZEBEiWVtV6ztPfduRNcQX/GOOSfBAoXNNczNzrs8Mj0TB
	 8oHi3puqyBtlbA2R25W2b6p4Va8eYhuSH1wCqrPnu9ABHQ19eOZUS7Mj1Q5cA6Tz3PSk4
	 JxsE4WQxSYJyF758gFshtg/Vfp1Vcv84IfpVgjd1HwXOUL5bzrSVHQgtmW4mRTcf8ogKg
	 ziMoXoR1ylIzFziiwwAa0OMWM/XwA3JNP49ebkulLmjaMnX6g0wbqX0KjdV0cU8liBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
	b=lknHeVRs/ZIaH/r8vot+01JvNKPkEcrJUHF/Ypbb+WQfHumVPoUnQRGz0nPELpcAaXJ8
	 Cf1sxtYtQRY2aboNiEtXgeR8dr63yiBXwZrgPKDbkbQ5UWA4AISxeiR5WyQYy+kKbC+9v
	 iWk46dJeW95T4wS0WDxbbihMZ4b+81IOr/TB4oA6VlAKnize+8PZtrymu4LMmn8AqJFLA
	 oXmyD7m27MYievzB0jqDhDkkMcBVAMo+l2P3w//25leu7TSpgQotgdtiTggQbmXdYkEPn
	 GjQvzh/JMK9yXOO9dt3+l6q7mjuTEdXob9/cpED+mmjJqLy1maKdPZ2j2TfDIvXbQmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SXjkmUxb;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786F3606A68E
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 11:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786F3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SXjkmUxb
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f1540b4945so2939197f8f.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717405; x=1799322205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
        b=SXjkmUxbM4LpYO911mUd6I5qYl0C/Xy0sfixaiy39hdYXH7mXzn0za731z+Qy+50dw
         1p/6B7Ew3YRVs9ENz5nC1R03drEwOlTQB+/kJqCpjB+NpYIu8ayk52KILGazMIo6We6s
         l3VH9yeZq9cW/FGYp4HJYRi0bojOelQX1AFdQ2xRhU8NOYk1HJdvGP8yZZHAQnkxzG4b
         xZGeEr12HnzPJFHffz+82cY352Wgz41EaOWGPtND8ZNrR/TiSI1JUaa2MMxU1VMl7D8D
         KugZFzg8JdkUV/9pAXjRbAouB0bvylHHy4Hzx0aNSEQrTzZ1gm7XDmwTOVMlE5blOO7+
         WthQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717405; x=1799322205;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
        b=GMhJ5o1+3JEgp4G/lRJFOeenK8qHc6wNK66e0IlOvLHafhR1Kiiu/K8v1vvRlqlnYp
         qOrD1QJvPp8otZMDlbtcmR8qHiJ7loHSG9tQQrdiJY1xyhO/I82dHfWRVD2mUECGa/QW
         LwjUUIFgA7YUFMJ5hcPu34nyTwY8eG71CxpRjaeMcgUwSDEt2kv4Bi9dqHwrparRRKSx
         tvqXWyBeLjAcR/ed9HB1tcF6+2RtanR5mGifDkLHpMU5xqXyyJkDzYG0yRQk4GeQmlns
         KgTxZSU166N9PWUitKVZfLouwLPIsi+Bj07BjJlECp2rfpPOUSH0AJcIHvNfVwSvTZ2S
         G9aQ==
X-Forwarded-Encrypted: i=1; AL+hErELFvl2YkJnc87If1x0i3858ijJc5SKFzPZXZe1IyOIDTIV6zqFk2rAPprmngTcgS7TxKM/phREPFBU@vger.kernel.org
X-Gm-Message-State: AB4q+uES+DtNQI+GZKZn0THjAkQP4vhnGJhV13VOYP028ik3/OBqD6n3
	a5Ds34lQOMGkMaQAvqaCJeJIKuFW3/nTVt6AK6gSV7ovIRvTfDdwTg0cpc3WA2X0Cgc=
X-Gm-Gg: AZFdTZc+Br00rgAYOJR36ZeHNN7rLWjO4P2nG2hJf3FlXV8T/SYB76cbY2yjoJnyWHG
	jkJjjA8eQ1ogYUm2oWoRmwsCR5dULFTd12MXulQcWypmEKluZ3AQfLBTXTSBrs5HPMif95BMc8Z
	O5dzEpUHtQe2BRSrQ9E9AvL16oqy19kP7vnp4ZLp+zRmTbakEef1w5Hgc0fb+caEhgbxq+sYwUL
	s9wxu1EWWhr5NoSkVRfCje7L78NS1V91byCPfnthxjqIgE4qPtAlvsRGDVZMV3BuaoJno1Wm5lM
	AgWEBztneG2Pdxrl/r2QJGh4UHbPeM/mYyDWf91l4fuKrSY4lOGCq2uJH+K/9Cg3qdNFbP0/Et9
	NWvrfksY7iNYis1Wy2sJ53Rv5r9Cx2MGc4x3m2vEH6ESzQJmgPnzrSfg5+PG7pyVOrpnyS+x2Oy
	1+b0ArDc3pW08psIWE2gUZwVIB4+HRT7KPPPZ/WcH8MCkNzhMnUfH3r/SheP3uWved2lYDFCys8
	1/udjCMfzbAhoRFedTaHLML6kVQ0zHLIJA4fiCtgCG62NJ5Mq1Bk567BkSfyJkAVafxJfc91M6V
	M1IpU/shmsl7oCEET2sjy3YqZPNvMB/Bx2Z4xcRGPWW5/SrGcZCoPi/KNlDd
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr439975125e9.9.1798717404861;
        Thu, 31 Dec 2026 03:43:24 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm932738715e9.5.2026.12.31.03.43.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:43:24 -0800 (PST)
Message-ID: <038583b6-205c-422d-825f-ec0ab87c718d@linaro.org>
Date: Thu, 31 Dec 2026 11:43:23 +0000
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
Subject: Re: [PATCH 7/9] media: qcom: camss: Add MSM8952 resources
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
 <a1-mAltRnWVtRKze4vitepDv9MYP8mDmNYgj7GiirANMcxPAtq3XNU_SibMhsj0ctOvQdSR-UJGVt7KNXAkoIw==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> This commit describes the hardware layout for the MSM8952
> for the following hardware blocks:
> 
> - 2 x VFE, 3 RDI per VFE
> - 3 x CSID
> - 2 x CSI PHY
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
