Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236279;
	b=wyBJrg4s+mnbovjmK6GL1VljwBIPauITfSHdeBJeJEJdfoQ6watys6y3orvkyfQSNHga
	 womEwMMZdyNXz/LQ/FcWIKOVKV/HrZvea5yyA1ZosYzSQXM1cg78Xuel5wB8eDRlV83Xq
	 hGTuuppRirxgwCdwESHz8I9MB8RdREnKtaafV3LNxDYavgudvAXRIRFNHH41au/A6PL70
	 VNajv+C641J051sr7jqt2/w2/kY2hDknK9AIFtH+TsuhId+PEcYDHxG6ehltJuJ31L4df
	 dSKLJsYTA0/QS/aICHgDBCM8Hff68tcqsmT2fJUWiOFmH54NYYMR6AJ3ldSyJenG0ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ONe9RrSYzNoou4FFPHYU1auip9Z33iRNmw3HAoUE/XY=;
	b=ooVnvgCmy15oyluwZsGCdhnhm0+gfiRgn9YnhTLKSu+aTNTvOFTk5ReB9XwzIXb4CNxL
	 H20z4/Efu0dCOHDstS/QHIHhpgOaSw5wkQgSylVd8wEUnfQVO0MDdlADZYRwkijjKk1QE
	 pmlz28BDCRVtwLZhjuVGDRyJTYdQR6ue5IGFefL/96pGx0xJR8btfgaTVq+RQptBvWNxe
	 BV1ilH/Cw/lHuuJW5TUKaV8dtVA6XwSzqKhZos/UkXzTp2F/v041HrSPD8JeDmzRqxCBs
	 nTV8mZnciSY7S7KcjRN05991QBpSdHHL7fib0AZYYAc0HC7oZOcyDMhqGDLkpP3Kshg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coKFohqx;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD26606A687
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 18:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD26606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coKFohqx
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c511c0e2826so1568454366b.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796236278; x=1796841078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONe9RrSYzNoou4FFPHYU1auip9Z33iRNmw3HAoUE/XY=;
        b=coKFohqxdCuqMyrzq80iMNz8jNlaSBG9owIvRZh284Ja/m/MJ0HhB7MqBZnbofrg/E
         H03eyZ34MlRC1pY0vZ3Q96WQQa2xdRrxL9hiMe3SgOX5Ki4jt1ZVuqDFFL7D4EOenCWx
         bsVwfDtyI+5HDMy13bkVsqP9rUJtqc8QuLAhu/fWomhbYvsvK5hqodgf4jDLfMQ/1Mby
         dcfhqdjdU2UlnDJtaZl33mUcYV2VLEdCWQiAnBmlV3mfByUjL9Eq0VAdj6TfBjw2Esq2
         00hWcynnzjHSSjL2TMZrFHjnhZ75LDb1qNqFM63JdyuCSPKXVVy94UHtFheivpElkbnH
         Fodw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236278; x=1796841078;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ONe9RrSYzNoou4FFPHYU1auip9Z33iRNmw3HAoUE/XY=;
        b=eVNtw2apyaTDyhJOwAAs7aZRMV+XCMwwe5u94642vx9g14qps30t4utDqPAyKFOgNz
         domM+ix8nI/fXTsY+KgjKx9mLpQsKr0J5iDIBh4uqSs8eR9Bm+yyz4c03pgX55Dejsh5
         WHjIbd84OGqJpqpuXQSJC9WXTHBHEsM2IUu78foXwbEL2pu48+EUK/QZlHob21++Qisb
         WdPQX/6bZOqLwwhhmjJaJyXkjgQFPeOB7iJv7pDh7k2DHHjW4KE1nTH0pSszixr7DtGu
         4TCjWuthxkggt3gXcQSLSHSgi/TblyhmZhvMejrXN0GlI+om1nXE8grwfb5RzgmuSRno
         SLFg==
X-Gm-Message-State: APuU4Z9RkgpyNouRdIFdPWNynPou5QcTj8BJFqXSBFLNebs0JcNM0Gmh
	WKOhdqBRztbpM1JWmlMbDj9mO63jy3js/JxkgzLsipZHYXyUfe1LVmcQ
X-Gm-Gg: AZFdTZdR3QGVGZ1tp1mokenbJRCxDmVZEY/8boEUwB9SYTeWMa35KGvBoBNN4PIpwSe
	KifJCCaM0dd7lykNIcZc8v1D5ngpD9E3TMZtUqsySxk15ydT7s4py83KAziySgR2DtMG3l098gG
	qcoZiNuMz4Zr5YNTNJ7gVs6FVy9kdnH1L3mQ3zwR3J19zXUeQPUSBmqjaoNGTdU8lS12gnrqfzv
	s5ruSuwytx264H5WFcIaqNRDImWWn05Zpnb7I7EjzYQBHfrYj/SzuOdoWIMWOpfTcIvd1jSj8/k
	j0wPAtcvHCr8TkJn6/oiRzRYO1kOAk7dAFJfWwQvyUHOqSShnuMfpzPKQwkUSqfvUB42yT7pnvW
	P+W85lekxi/HIyOq9ffhm1fonN7GDUdf+x7WF6j9eYco0fxQv7Bbn5suIzR34V2Pmoi1AKYxuUR
	JxhLdH72fgkN3+mVy8yLMfM5zCh7HyEiS2FQ8J5XZcR747ykyyMp6D5ZKPlupl6dvVUxrwVykCP
	a+wNtxW9IhS6CvAl6RiEjbRFQSbheBctA/d/YmJyuOGG986YNbrV9XLRlKLP6rk8m7naeJpsNU2
	pI7CZ3YJcxETrHvjFiyhfjNdpbCjNg==
X-Received: by 2002:a17:907:9306:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c513ac9944bmr3344735266b.45.1796236277810;
        Wed, 02 Dec 2026 10:31:17 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1357856966b.10.2026.12.02.10.31.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 10:31:17 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <99e44c79-d7d2-4800-a72d-567c61a492db@gmail.com>
Date: Wed, 2 Dec 2026 20:31:16 +0200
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
Subject: Re: [PATCH v2] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: sashiko-reviews@lists.linux.dev, Erikas Bitovtas <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261202-sm7125-samsung-fuelgauge-v2-1-4a8f2977d50f@gmail.com>
 <sashiko-outbox-246405@kernel.org>
Content-Language: en-US
From: Erikas Bitovtas <xerikasxx@gmail.com>
In-Reply-To: <sashiko-outbox-246405@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> [Severity: Medium]
> Do trickle-charge-current-microamp and voltage-max-design-microvolt match
> the vendor properties they were mapped from?
> 
> According to Documentation/devicetree/bindings/power/supply/battery.yaml,
> trickle-charge-current-microamp is the wake-up or pre-pre-charge current
> for very empty batteries, and explicitly notes that top-off charging is
> different and not controlled by this property (CV-phase charge
> termination current uses charge-term-current-microamp, and the vendor
> battery,low_temp_topoff property is a low-temperature top-off
> termination threshold).  Passing it as trickle-charge-current-microamp
> causes power_supply_get_battery_info() to populate
> info->tricklecharge_current_ua instead of info->charge_term_current_ua.
> 
I assumed Samsung uses the term "topoff" in the same sense as in
mainline. They don't. Will fix in v3.
> Similarly, the vendor battery,full_condition_vcell property (4.33 V) is
> the minimum voltage threshold required to declare the battery full at
> end-of-charge rather than the battery's maximum design voltage, so
> POWER_SUPPLY_PROP_VOLTAGE_MAX_DESIGN will report 4.33 V.
> Vendor code reports battery0,battery_type = <4430 0x21B3>; where 4430 is
batt_v_max, but this value is not used anywhere in
drivers/battery/fuelgauge/sm5714_fuelgauge.c, where it's read. Probably
for the best if I drop this property in v3.
