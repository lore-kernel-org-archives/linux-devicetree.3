Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326798;
	b=jAfQ957CYmJuu54ZxhjDBBqx10SJWl+xVtCKPj5rtG1mg/OVcPE30AHTE8Y61MK8kEui
	 n2z2mYV3rGlQrGUA6XabgwXxPP+BJzSxHA4NQLl2jhM3o8ivm1sKJrbVJxS2KCxk78nCv
	 +oUudhtCthFn/NAj6UC1nMqCOtC8zHHMfgEoIJWKxFjZpe+Qx5WHfEJ2njRbFpQ9LaQlW
	 piMxYEHFqTuZJV5IVn/naFSr8I+lMI8HOw3qZyP9guBE551IKO2o3ch2oaxL84QiKbMoO
	 w6Vs8R4p1ntZzhzcaVfmjhwYRK/lcEyA8+sUf07vZZVmjygCB/DTZAC7cAfOz3niNXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
	b=rU4Cbl3OF2cjaTrecUSQHEMSekZ5I1gxZqfUUniyRjCQXI6ILeglnjTBJcfdmqbcMydr
	 vQZsMjZw/DUdbUpDB5e9Tkh+vmQzJv9sDdDXXHZ5OzNlgyqcTVAogUXEKfTcAHLo1lw27
	 mvgj/QpyeCoo6D/lJp7pk5N2DjnHIKq/Acw0qLmK4jpn44Rhk5MNoR3p0yNrB64lwFAie
	 JW5qPkb9kWdfJ496ewxO6lphsZ0dAdIC6EYxx1jtwlE2kyJTtozUffeeAWcd3LK6RQ0Cf
	 L8Em0cLCIHxCd8rK2XJQlhvDGFvFi1HW7TAe9kZK2IIRNA+cTMt1yZ8X2eFlZ79R1Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bDMRH/VY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmagzuPy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D10606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D10606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDMRH/VY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmagzuPy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9F4Tw726357
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:26:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=; b=bDMRH/VYfbggJcn7
	3DDLKBI49C8NJ/FLRrnn4NW5hlXoW+gddi+SzoiaD/XhYUWt9QMx7iT49LxLMz5v
	fslAy48cmhI+8+M8TvwxrbxvUI3WmLzOhDFsOO5ePOgvbXbiqOsAbEeS338FqF+R
	bKmummVcOxVBnDWt+fADX0uafgMMlz1xsmBN4T1tZK/OhwCE1ppVRNVuiJlnK92h
	b2TypTcYSwRjrYiCHo6pZxzvoHfHWvJ9Yv9iN1NZfAgCyaYhx0VPTN/Ulq4Ydm5n
	kq1WDartbvtR7WbuKZTYIsCtF+yorkIeluwtGYHi72AMtZ5VH2BvUoYqHzzfVMx3
	KsLUag==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhsvgd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:26:36 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so691121cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326796; x=1797931596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
        b=EmagzuPyrEni8KExBZvq0NY8HGSqmoNiqqeCO/0sJbXVwjwjKzh6lAnSnhS38XX7o7
         JuBra3uMwRk0Di+iLiIc6UbwcO45QKe0umMVyUHD/yOWqYXehCLG7IeQv7/tN8k5FtIZ
         t9//IghbwO1LdOvbLDZ9yY2fybI5C2zFCRXISlRP4oSmWCGoqNfsyQ/sY5LrelgSY9sh
         FXYe6e+wMXMJSs8nwmNtA5g26wEYK8rjnczxbQQ1WXluhzATAg2PGQqAfCb3V4XTpfet
         b6tCvskO+016g+NbLQ0A90O/Te0uKFZfJc1CWpNdDo16368z5Vh0sBcxndFUTGnxhtA5
         kXog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326796; x=1797931596;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
        b=PVKG63uIE1jVz/MOppjTzX8LkH03Ujn2Ewl1hkdXRHZFJ4JPvi46Mt5oBCpOu8yW/k
         3tTnbJnhNGvXlRCBcXfkec6g6SQ4AKtaWfqKMzspQcJZVP7p5TVHPIyH2r8im7ku9/IQ
         zTflzxqB7kzqawHBSJ7/ERiq6ajPjA0ZYxY89QM2kJt7iOChAc8WE/83RxMURorUaNOr
         ebuM0NoR55x3nUws7h/fBpi97Bqzum51NO/4mZ6suUwsaBr6lhDAcAtyAtnzyAC+1pGA
         JNl2ItAGIUZYBY/fHpB61AlTeQoYdr5mg9Y2jgGERvh7bLlws49t4iYLnoC3UdHQTBOz
         chCQ==
X-Forwarded-Encrypted: i=1; AL+hErGsuZ0Tetxc8EPUCnClUn38F/hVSG5LwMQrWNqnBWC139CAfQkLL0JImmpq3up7ywj3PKVc2CH+yGBI@vger.kernel.org
X-Gm-Message-State: APuU4Z+uMuPzxB2ABX588+yB0ZQl6ia+68Ad08O78R2XkqYuZkBSheOa
	cuETSkMrAfcmuMBBymC3e9GUp33C169iNQpQIgf0VuZRLEKtJ7dEWQIkcenQKKNC3VEYltCmHR1
	d57qgBK9yMf919aAEUviNG1DabGqq4gWJeeDp0X4FWpD91UCxHOsFL5arJj7evv3H
X-Gm-Gg: AZFdTZd4Y0c7VUhWwI4SMK+Gtuagr0jnff96wSeLLJA623fNblyxlH22Vjd7g+YoGNz
	dIG4dYT9bB57kVvrpwpFDWYX01EwP4VO8npTEE6aArxD1Q3wg5XlwLZY0FAl8asEKiDnMyKFOmW
	NZXI0y6Zs29brpfKdK4e4vqAFFbV75Q5ae4Sxj5rBQ8JxogETg6izJeTcb2eCeQyybw8quQjq/K
	lIBx2huK8Z0XUvHGygGf7/POcELw9boCHLEqs4u3VFsyXoHf7FgZr6fq3bCWIZbYKQg5kQYEHcG
	rd09JvJsNAkpUc/BRUj+eIA/He/b4EwJV1NK3b+ARKmcCUQml2iyUDNUqspXf14T3eOkKCkkjp+
	P2tN+Wkg2XAWKN9fc+pQg5Kg3YmmcjXzelV0otI+FmInmigmpYV9P/x/3Jcg3nDlem0PfCP8=
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28695601cf.4.1797326795833;
        Tue, 15 Dec 2026 01:26:35 -0800 (PST)
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28695241cf.4.1797326795274;
        Tue, 15 Dec 2026 01:26:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee14sm35847666b.34.2026.12.15.01.26.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:34 -0800 (PST)
Message-ID: <d6fa30f8-8e0f-4385-a7cc-0b3891c991fb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:31 +0100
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
Subject: Re: [PATCH 09/10] arm64: dts: qcom: sdm845-google: Enable 2nd fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX8qTEoWXX4OIz
 oN5HC8atc4TnLS56fKvNfWf71Jitj7Eqb9OuZM2G86Nk+GcdS6KAHdIsjrGf3LJZPmD271BNIGl
 nh+XBMuR2DndTAkhrSlKFCGIhYI72XeYhjMeVEgzXIfhMenlXhyurTl5luC+EZuCRUmA6iFQg0U
 7Vx0dfY2DVFjFcXjv8FiSQVzqTyMn30HUXmTS9jhZR4VM+sZ/rH18L41toPejQVx9yhlAhe14Pe
 UkgLS4n/QKBQTR6/T8mx63xbAiIb2CZiR4v42NRFsHRMoij4wfY1bKrU0yyho80dQO5qWp00Zd2
 7+7aQyi19woSPrE7WVdEqDVWihdMzplTaVou76kgMurgHR9QOAiejTtwN4eMS/7V2nKzGEuelw/
 g1VWECvuTX3IQFvnf5+70NFaoFVUs6FbjqwVyYvRTkffBaer7C1zBNOP+zFHfJ/O2eUpDUG7IP7
 43rVSnTUbeOBxoSJ7TA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2107cc cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=TriXAu4JL0vduCoyu00A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: PPM1OQztW_cAio-pwelZWaV7PqDbuFPt
X-Proofpoint-GUID: PPM1OQztW_cAio-pwelZWaV7PqDbuFPt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXyFi8TT34fUhm
 mdwlZXhZExnxJNvUQtbCgNzBgYCVQBwWcCq8tnxU5s2KwleXH+E4lFzP/alzJOJhdfIr0HYc2lT
 82V6ijHwarOlJHBj75G82OA3I/GLZSM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on Pixel 3 and 3 XL. On Pixel 3 is used as
> a secondary fuel gauge, mostly for purposes of Qualcomm charger.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
