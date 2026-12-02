Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211101;
	b=3yIfuBMJJHwr13XgFHMREVBFq4lt5ssV6C5fX67GfhUhG6C7htWK94QwCobMM0jpXiPx
	 +AcU0XkHj+qMiUbwjRSLdH/C5suDjJbEhB0CSkvV5Q+ExQ1V+CrDoi4i1BVv5IjvguuJ0
	 rh6/r4173AeWBjuSFCgasVOwG8CUgwYD5sg3fkS+Fl01n/6FP7tq+hpo67q37/gRMtjld
	 IuDtNpLyrm6f2R5lfeFqfyXIdMV6XpLEMaW1fyNxzQMk7octh094qKpsn9L5/FlVnMWZ5
	 2nkRmYF1fQEA0ViwqySfz7XojaTxca9dIARa4zLzUB9zuQVyp7jMzufqKQxyv2CepaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aDp1+sexomWfpP1va2qpPL9wq8r3YmZsFzmh5tc8OYk=;
	b=SCGK0+vzouf0h9y83WdlqMxWXsKLe2eWkB2nSG6H3YEvrY+Oh0vsLrVTcG+BubJ7xf4Q
	 4QnN7E9AG2ZN5LthyvgYlbNPLH8QB6ke6Vst+Hf9RZMfz0/eQxk1YGBLF/waAM582l1W2
	 DJxSo7tp1qwCuuC0t94fkfpvhHnd0/5GFDg/Y+B+A5rAR6UISbQmXcnNdJw7vZLAgUFJW
	 NPMsclwsWioiYCzqRkEAatpo/k59RqIfb7QoBovQXxNtJe/UlsAgXy6E69KT8xZKTLBkZ
	 KT7jgA2ToJtfrHYq/lxTPKWfMJOl06fkWQEq6bTXGcH0UkszFItyg4B6Q/pPxJ/+dtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQQXzTds;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8y6ehml;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C1A606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C1A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQQXzTds;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8y6ehml
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pMiY672594
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:31:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aDp1+sexomWfpP1va2qpPL9wq8r3YmZsFzmh5tc8OYk=; b=DQQXzTdsCjTit/RG
	ysiOLOYm3wQmus/vhuhW8gqKNuykKnO8uLE2vQUFWh1cZhjLin/fpshNuOZHVTuM
	ekXrMFUXQQogYIS5MwRIHEsRrXqCY1B5VLtB4vSpZhrlCz1Iiw6eL1HMHMdtxPYQ
	VoMD345crOK6kgeMo3NJ8H2Yd5vCzBQX014mpOM4oSsFMU78f8bP6ANUxJ5/TKM8
	PGFJjV++w4XUemAhuYz3gCfjDEt9WqdZ6jxZY6iN4KuDDQwgM55tfe9xYP8TeK/V
	BVBvumxNrlqPBTsVLTl8awXczJWT+LxzrPbvKD/mnBq+ukRjPsHzjq5M4AonDPE4
	XQHs5A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm3b6e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:31:39 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2cabc2086so491345137.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211099; x=1796815899; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDp1+sexomWfpP1va2qpPL9wq8r3YmZsFzmh5tc8OYk=;
        b=A8y6ehmlM+yjBqKVZu7rWFYKQc6+f6onanr9WgPkueEH9HBtv4sJ/vHkfwTIqqgJiI
         9VYb+RfJMwCZIiygy3XZ5SJehW/nUp2heX6tTeVDZT5FMmMeJN2OidbfHQWsG4u3kdsE
         9rUsTX8lCCziWY5v1szbp1IaAtwvoIXODwJtiB78Y9bB15N89Nn0pnIPwsaEKDltBxbt
         HoGRhKq6pogpuowhg5H1pufZF6goPuP0ajJb4qpq5Uo3QpFodVkbvR7YZl4HDF1ga2yC
         kTZSn98yc9lhNuuWvgFu0KmIyoGRlf25wGuJ3Htrvr22NwDGpJBOlzdv4kjzGG0jAACl
         v3tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211099; x=1796815899;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aDp1+sexomWfpP1va2qpPL9wq8r3YmZsFzmh5tc8OYk=;
        b=cDmi/0KAZ1JhJ4fqjwoHCGN7YOYVCV70hPWUPio1Qa2bEzsALIm8/hJ7hFBfru1mgE
         Z94HXYpOgl5ZMjhFo0SiuzBfKSfPyTQhKkWDL/zzGI+s5RaNpRCFWLymIdPF2tUTsNv4
         28BjTCYHQXER3hkYl4uAuyEgY5CauR7zPANxJXpMIOk5v/P0uUa8P4tJy/gJzOb4861s
         bX9bAOllS9YFkda2Ugx/ym+k8dVxrtj2IiItd2HVyWWlxT8b8GQrpOOBOEyFZQmIPG23
         UNbLY5grXgMoNxyNqzqS2cNOIHZ4DUoj94iCGST4lejnkFajyBOq4fZMrHeuUeEM7XsP
         8ESA==
X-Forwarded-Encrypted: i=1; AL+hErEpr4va/ObrGDEdYBQY/YJlR+7VivkmFkMjp2ozQCsYuEqheja+zkdyuf3kTissY3NqZKMubRSulT3g@vger.kernel.org
X-Gm-Message-State: APuU4Z/H4vxNgO4bi1YKiuAw8XkdI+cThpZUnidcbcP6l6rZL/w+piBQ
	EeUs0DQVFdYpfz3WH3S6o0mA4Bjnpu+M1c0bFX2eKBNAvuK9yRGK0wYjg1qE3nlpb+cg4FNz3No
	EqCtbv9hvCxmeA9b/ONWa+zO1lxJffpklT0BGvF7/Ty/QGAIQLv0W6eo2hK50Jl3L
X-Gm-Gg: AZFdTZfabzGBGXTLQd3fC25gCfg9h2dQamhg6BhohmnD8gVb9/ehc7IFAnMXIxn6XnK
	11gfq1pW1kNudDW+cbH1DvjwSQVfIvdVz50RpognKVnH4wc86BAQE2FyjNgtwwHXAT/kRsu6PfA
	iwDBx06XbWaS0CmVpwOgqfr1c1txwNg4AujJTM7lg5vgb+/YouPreI2PS6y2vwnNICo2H6fhbH2
	V6FbVtAZDqOKX4sZYq6Jcnhh23XQq/ZE3zafKVssv6ggzDOA/zq0wMQNR6t4mo+cKCgxYwgkQb6
	pLUfWosgXPxBnNjmu6QJmjrJ3EDAYYColRKtm1taJPXYYVRR34QBj49pT3mOMxd+fEYG7iNvj6a
	lwn9wvfkC3iMWWBBozZZ7QLNDZ1kg0nbvlePFSKitRG7Pe9xTC6MPMileqbOlBLdqj1+XjQ==
X-Received: by 2002:a05:6122:1250:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5effaf96dc1mr3424256e0c.4.1796211099038;
        Wed, 02 Dec 2026 03:31:39 -0800 (PST)
X-Received: by 2002:a05:6122:1250:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5effaf96dc1mr3424211e0c.4.1796211098479;
        Wed, 02 Dec 2026 03:31:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51f086ac2dsm418986566b.52.2026.12.02.03.31.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:31:37 -0800 (PST)
Message-ID: <d7d22aae-8bf7-4f52-9485-935a23f83c7a@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:31:35 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: add ASUS Vivobook S16 S3607QA
 (X1P42100)
To: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261120201127.90969-1-ingo.kubbilun@gmail.com>
 <20261120201127.90969-3-ingo.kubbilun@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120201127.90969-3-ingo.kubbilun@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX4+HhcGFE5pMW
 4VoReH7BqU9EPjyk4zcXvN+YKs7Yf9VvLg6+bsHs2oIoao9QwTWUlWWb7s8tY9a7j8X/OPdvQvR
 BWflBtaEDOfuISU2H4Y3hdTkq32bUDc=
X-Proofpoint-ORIG-GUID: c2rod_uOxwzbArreXdiG_y1vVQJlwUxt
X-Proofpoint-GUID: c2rod_uOxwzbArreXdiG_y1vVQJlwUxt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX2w3Bn759Ef5i
 23HaOLcq6/il5Db9yEI+peNKMK6bdcAf1TddwLjGeknsUB7BiCcpVimkCsKfR4mlpU8f0pw9pyH
 0o9DmPm1DQog/VkJf/qV1vHHFyXS21jjhl/edsRH3Loxed+aCK9V66Db6nIS24/GwAOdR6wjgXt
 W9rETSw5Mp4NM1q+lVTiWKBhIWzOcTz7NVL7gTtGgmc7sjxIGZRg/f/2NUxNA75WYdJiABZ1i56
 GoZFFTYA7ZVjemyyu8Hz1qW//0Aq14/lup5L73n/c+MxrLY4YQ01zOdJChtVp0GIPUe71UOil90
 R6Kz1xX7h3SmnEoNciUC1KO+bgEpC/kQnSnp8ula3jdvmEALMVqiSFnBMPtq3BeL1qoPQXkfhlx
 Cwtt5JfPWJtInMCFOvv9Ad+LKpF3eLquR+2WoKDYR4KdtxN4QdK2t3MY2jaCWb2cEf0SUoDBbeE
 aHVR+CLsR1j4IdlEefA==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b10019b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=xjA7lJlrT2f6JzBKt_8A:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

On 11/20/26 9:10 PM, Ingo A. Kubbilun wrote:
> Add the device tree for the ASUS Vivobook S 16 S3607QA, a 16" laptop
> based on the Snapdragon X X1-26-100 (X1P42100, Purwa): BOE eDP panel
> with PMIC PWM backlight, Adreno X1-45, WCN6855 NFA765 Wi-Fi/BT,
> 2x WSA8845 speakers and a WCD9385 headset codec, NVMe, USB-A, USB-C
> and HDMI.

[...]

> +		/* ACPI ADSP.ADCM.AUCD: TLMM 191 */

Let's remove all the ACPI reference comments


> +	/*
> +	 * TODO: These two regulators are actually part of the removable M.2
> +	 * card and not the CRD mainboard. Need to describe this differently.
> +	 * Functionally it works correctly, because all we need to do is to
> +	 * turn on the actual 3.3V supply above.
> +	 */

There's a binding for that nowadays, see e.g. the Glymur DTs

[...]

> +	/*
> +	 * Topology: qcom/x1e80100/X1P42100-ASUS-Vivobook-S16-tplg.bin
> +	 * (link it to ASUSTeK/zenbook-a14/X1E80100-ASUS-Zenbook-A14-tplg.bin)

Please file a PR to the topology repo for that to be done
automatically and remove this comment

[...]

> +	/* EC @ 0x76 (ACPI UMPC), EC aux @ 0x5b (ACPI SL5B) */

This potentially sounds like drivers/platform/arm64/asus-glymur-ec.c?

[...]

> +&mdss_dp3 {
> +	/delete-property/ #sound-dai-cells;
> +
> +	pinctrl-0 = <&edp0_hpd_default>;
> +	pinctrl-names = "default";
> +
> +	status = "okay";
> +
> +	aux-bus {
> +		/*
> +		 * 16" 2560x1600 IPS LCD. ACPI only carries a generic panel
> +		 * profile (timings from EDID), so use the generic eDP panel.
> +		 */

This is fine, edp-panel will pick up all the data necessary through EDID


> +&tlmm {
> +	gpio-reserved-ranges = <34 2>, /* Unused */
> +			       <44 4>, /* SPI (TPM) */
> +			       <65 1>, /* EC reset */
> +			       <238 1>; /* UFS Reset */
> +
> +	edp_reg_en: edp-reg-en-state {
> +		pins = "gpio70";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +	};
> +
> +	us_euro_hs_sel: us-euro-hs-sel-state {
> +		pins = "gpio68";

Let's keep these sorted by the pin index

> +		function = "gpio";
> +		bias-pull-down;
> +		drive-strength = <2>;
> +	};
> +
> +	wcd_default: wcd-reset-n-active-state {
> +		pins = "gpio191";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +		output-low;

Drop output-foo on TLMM pins, the driver will set the correct state

[...]

> +/*
> + * CPU thermal throttling. hamoa.dtsi only has 115 C critical trips for the
> + * CPU zones, so under sustained load (e.g. make -j8) the SoC ran into the
> + * hardware/EC protection and powered off abruptly. Add a passive trip at
> + * 90 C that lets the thermal core reduce the cluster frequency (scmi-cpufreq
> + * cooling devices), like the GPU zones already do at 95 C.
> + */
> +&{/thermal-zones/cpu0-0-top-thermal} {

This is the worst way to reference nodes. Add a label and refer to
it directly.

Konrad
