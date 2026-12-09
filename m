Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802309;
	b=srI95f5Y+Eq4BjrLOpH7ACGEBEB1+O0dWsO3K8PQCd26uzuWDU0hvbsU8xkyxFh9bBtc
	 kJeMTxL07GpoohZjXYkSfJudtufsp80UNR4NAGwOZrRKFhZNl60wiGEMXncnd60U1NTQs
	 RJ+ITjXuNKDas6TA3CPhJ0Gh75g3Rvg3njwqXnELb3X+qE3aZyfkdzfiuNMVfcoKTJSCz
	 04APvEXFGxbFkG6tYr9sDuDkODxP1yEjd28tCZalVwQPHu72ZKfAQC3bHaGPbw6e9Htz5
	 BioiiG/pRmr7XKQQ7NcgP4P9uVd8rwUZCnf7kNQAsy6bVnSYHpSKler5vEkd83tsK8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rCZDTHdmppDuCEtNgvJlZA9fkt9TSvu4ZNJZZgmMUdc=;
	b=32Rq2r4EytBJfmNi58VGkZr5ySWWlas5xRsM2Uod9siEOabhfPqR1bsQwI6oyeYEidkp
	 eN5Vr+DTAjzqg0N4/uzJ5t0i9G1eQzQf7WIVvq0WYpa1Njh3E4yts3y1e4TeDIbaju8ZC
	 H7SRMjj4DGjxoqVKtAX+h6wHdjYHCd6DCJRJplbKdAR4egvHfEq0kyCUxX3qMw+XH4qNu
	 +d5VipMKd/6TWeKNBUZTPlhORT0SenhmIyzlfKcI0K5vLeEQtKPI34AKhyuA+xtDH3lcz
	 29gRJT7mmcwL9ZO+XpY4C0wbNfDRwp/adEPczrtLqww+leJFED8yveIko7ueWz5Uckg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhcLBjGQ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D913606A689
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D913606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhcLBjGQ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so82195666b.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 23:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802308; x=1797407108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCZDTHdmppDuCEtNgvJlZA9fkt9TSvu4ZNJZZgmMUdc=;
        b=uhcLBjGQOQOhECJ70LQnNA7FDX99X/Edqxvo7f0h2j9UuSfpWMqTgtuN+jvN8Z4kT6
         xLkocl17l7tp2ft5s44+NyF6mcAl2SDwWO/Xl6EnQRo2g5daIbOF//dE3Zo/S95JOlsR
         EyQMWfCSViS8aP6coSWLNSFDhOm3UdKu9eI08untRvyXt693SOj8G+KDfixeu2P2CthQ
         x1s4BqVFRSeeEg+kXZLyKJi3IioBgVe8ygkWBlaSiPptJdQvn1gPTRdoVFV0k0ZHtVYk
         afwV4+y8swiO41fBL7408b4IKlBYSdINwSh1AsEwncQgxY2Rq7nDXiQCcp+GZXTk8vy/
         KqWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802308; x=1797407108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCZDTHdmppDuCEtNgvJlZA9fkt9TSvu4ZNJZZgmMUdc=;
        b=bkkP50ZOzstEOXTyZqiZbK8N1n1pkFntDkR6mtjrhtO6wraTlGAJ7QpAdUyH7fHbPw
         pOLdmeJKHDuCLJFgs+dINSAnXzn1F/NsXW7/9+IEd0TW5I2dU+agXCrV2AU0+oRvyRLU
         Az0VRtnVbyQStI82ZCNu0LHlrj2zNecteLdxNSSm7fST2rL3E1Y8ZibkHBP63PzdMA8n
         8kMbBGoQQqw50XeBOLv6vRYlKriIdED/JGsatADcre/u+rJ4fJySlsLxQ1O4tjW5J3o2
         QTf3MzWa9rwseLbcfKcnKE9a/i/1Is3G7oAGt7Vq9D8GKIlhqeRiV1HTH7ZMZO6z2A9f
         vwEw==
X-Forwarded-Encrypted: i=1; AL+hErGGCw1+p59FcHH1uHKQUgqPHpklgBVm9ZUagIASPIdKECh67yWrCsIAxqA6d8xrLJCtuww+1c4o9h0P@vger.kernel.org
X-Gm-Message-State: APuU4Z8q0lFqMPXcBLxwmh7uGxL9zc53sizwGjBseqU/ZMAvysCBjaCj
	yJbqMReJXRjUpAwF1mOvk1bPHEQqdvZ+qRCI0yN4eENj8qmii8kTuSV6
X-Gm-Gg: AZFdTZevHQ9IsYaXkNvKBIf29p3MT4x75d/stQ/VxfZ+iEKwFv5JVH/vfak8iakgh2y
	t3A0IDyjZaJ+GIB8QgjUrUkad8W+Yzuv31b22RBd6rmgb6RaFwM+XxUn828HAHu0Vhfd7RwPtAe
	sJP+DjlLp7j7YhMcoqOS8/zoF8vMH7YyLzbcuk4M7wsfTRciLFvmICx2cOj46l12fIMdNuk0v6T
	AAhD4TsXOFypWaQG3p7q5XEL2s3z3uMvoRm3lfVJV92fvhMQHI8vnfYdeRIz0IIm9vuHahiZ5G3
	+S4OoGbJ7eynkkjTbZOQaFrcQcuRpP+wcRkqTgod2a0VKKcIXE5HRQG2A8WhHQtecHcZsuDEJCB
	qrKGtU0WrI7IyaUDWGJBHexXhQpKaXrzXVIB8NtekE+xEEu/+SZ4NjFKIDSjIOD32hDTk58f//B
	zK7T4d/lAtIcq2X114kb6ENSewcEC1NDirk8vkXiNZwYtTtbE9Ke0BUZ5mB8Ozzuj9PgJkp1A77
	bFD9QlgUb7ARRg3T3sbAsWgqpFUZXfB44+OWYkzdsEtJxcufm/FGnLBQ2aD3zwmtypwCIlPgOJ4
	RMSKvjWzNza+e1v83XkY4OgnAbI5L2VG0keVb+IWinR91To3crdaowpuuamaRNDZ0uM0QXME
X-Received: by 2002:a17:907:3118:b0:c34:1ed:54d9 with SMTP id a640c23a62f3a-c55960f5070mr103425166b.4.1796802307614;
        Tue, 08 Dec 2026 23:45:07 -0800 (PST)
Received: from [192.168.1.152] ([95.27.158.110])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7bfcsm56517866b.14.2026.12.08.23.45.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:45:07 -0800 (PST)
Message-ID: <9450dd2a-f4ac-40fe-a0f4-87d4da19cc36@gmail.com>
Date: Wed, 9 Dec 2026 10:44:58 +0300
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
To: devnull+fabricioakio.gmail.com@kernel.org
Cc: abelvesa@kernel.org, alexeymin@minlexx.ru, andersson@kernel.org,
 conor+dt@kernel.org, devicetree@vger.kernel.org, fabricioakio@gmail.com,
 konradybcio@kernel.org, krzk+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
 lumag@kernel.org, martin.botka1@gmail.com, mathieu.poirier@linaro.org,
 robh@kernel.org
References: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
Content-Language: ru-RU, en-US
From: Nickolay Goppen <goppennick2004@gmail.com>
In-Reply-To: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

I've already added this in my series

https://lore.kernel.org/linux-arm-msm/20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org/T/#m854e5af51a0bfede1a27aae53b9fcdbd1d982682

