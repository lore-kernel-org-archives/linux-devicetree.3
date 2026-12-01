Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133254;
	b=4ahrHjprr2p6BvJc+PklmSIjv0h58h2YmAKruGudcAnMGVmV21kBAlDCyuyt1HSPYWpi
	 tGFHmS0soi/yb/FxCCtK7+zbfWiP3vNqgb+3Ti5oMs9iE0LlYYEzUOzA1jfm7O/Njqpuw
	 hm+j1FBxR2r2ajrQxC9XSXnskaRVksXO1V/MaAIFHKoWrgpasOfsdSSYGMhVtMrrujYHy
	 No+FLXTsto2Pd8cc0Nn4PS7pryZBFpY/vlA/a4luWEUsASKRK1wzlsffkohfa8YuYiZ9h
	 IZMUcIdjYicmjg2wBloS5w8XQ23Hvq9Gakvdges2Gx4HA4bhWH7Ymu66wIHTXPnaipw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
	b=0eRhIsqC19Hw03Lw54DiRY1zFBOLCiCyBFd0o9B4u/AAiPbWr8epOBmGT01ECq8QzWSg
	 njd2c8ebbhq8QAL62ZEQz4xFRMaOfus31bzYRv6gsYlOuhoda1MpAH2/ZdFcdxZb0cdu1
	 k8OrNxeVwk1EQGE7sn49OOuTFM4ZcaT0S25AkdGJob52o5fIWxViiopFm1byzUvPqmBuV
	 DtrN6SiiRZFk2X5GnDFb+wT55f8W30q9SQS744nTMH4v0La0n8NslOiKNFovLgAv/eScB
	 sjPl7m2A6xy+FFmCQSV4Gw5MILMguyYV9j6T/AFIZJWTE8/awg07Jqq5QBdPzDrQonA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o71rAHSc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cY7LzScs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9B8606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9B8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o71rAHSc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cY7LzScs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1iYO1301719
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 13:54:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=; b=o71rAHSckF2WRuki
	WgH/o+c8a1JavC9TQPzeW/DkGMt3t9LW6uo1iekUrK9C4XwNKz8LMk3sFG3uRhmu
	0r1kCdf7Y3uCuUXqbRLIXvEJ5fDdg6fwKVv9JG27tTV2EoFYE3IxfM83C1HMZNmH
	frn9DViAM4IZKokELcVET0Vuf68fXw1ZtjThyovUZlaAl4CEfTL7j6xqwUKfAjcz
	8yC30k8mDom9KdwjnEMNM5BrvGn+bjmuzD25MahcNvFTwxN9Yrpx60o2JtrZOrO+
	QZCAPL759gCZu4k+bQHy2K36qRrXkMQucBQs2aA3eqEp+0pqAx8aQmp6TkkIBeDr
	AMWBTQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21q39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:54:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495f7e03b9so112721785a.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796133252; x=1796738052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
        b=cY7LzScsIDpNtNXF9B2f8TH7DZ3dFwOHC1V1lqM8E6u0O4ix6TkNjpgz8UnORYuHqz
         LjtB+KBtwc4dcwmNA4khKVF5B9WluAFfnnhU6Z/oOaw6zoCrZXTTtWyVBP7GkhD7xjG9
         CNz8sWZbFqNPCg6l5U/wUZ6XKMqzBLmkOgw2qWsYMkSN1Zy6juRGeial+9VSB45B/27j
         JvWU/d42iktg5cKJ9JfkWR5IsDPClAZYiFuftjsJHcmDCurNIiPTMTQtv7D3yzmwx0S8
         rTWo/Nh8Y3jBT6NJVqKCDuYyntJoYMVng0wPZl2wCN93Zj4MI6eiEFms/Gu4oZvS/6as
         6Qdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133252; x=1796738052;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
        b=rU0+HZ+2RW/xcM0KylkTjwV6PvX5Ylj+Be8XOmahLOMsW4CiNj9mpioRa4iH/U6rDR
         +uS1HndFa3JAcAzJ5ObS9025kBRA0+LrE+rSY9qqzjgyg/HUIBkunaGztG9+VvNdo7Et
         GSmxy0ECXYImmaI2ZhvyAIQpEsY4Pbhb4au9DHKofBX7/7j6+bdxYUza+kbdpvsHIoRB
         LIXejNn6FAgqIBG0Js1uxQRyRy0gG9plC5kT1S5y0/R8x7XfRYeidNSoU0yZzGWOdPj2
         D/W1iNMlEacVhvooMRvg9tgRPIm3D8FuEwoZY0yTNWqe4uuG3uRmQh05Ls+M74utT4Ll
         sjgQ==
X-Forwarded-Encrypted: i=1; AL+hErEtB2ldoKezfH5SHMFTpGBfI3BW0ixc0+py2R5Ct/Zj7DgOMvCwMxY2akW9dH5MbV4VBpXvXH7/Wuab@vger.kernel.org
X-Gm-Message-State: APuU4Z8j7su2r2YZ3E63Ohm8oYCuaDbd16POTpF3uOGdC2Zh//ONbFIe
	acT/SuhLnz8o1IRBuJSwck8UVrp8nM1oBONHbtvUgvBUYTKHGwg1902TTUUtrT3uV9BTrfUgY2I
	ohA/JfDABZicsLDR+FLQfpZq9IyNctIPN2rpZ+aNu8xxcoLuC16xZ0buui39SkFhY
X-Gm-Gg: AZFdTZcx4NG+jpYyQ61CVYajaZCH/NH7c3i01GmOCAmyf1vglauHG5GjAEZDiEwPO7V
	KP7BukZ2XfSSvoygGN0Ot5D2/tFt96b7JD+y0gaxvd95l/JNAj1KT0DI6vWjlIAv0yB9HwUk0Jn
	QW635tM2fBZqoSvmfT94Nsvepv3ayKCfxrbQPjdYDfMBU1aBxx6eRy3p2Kjg4hzjOQ7BJRnMGpj
	VoWDZmgQ7k6bLAx7Cg5opsOXeFkHe4/nCdTFFv/1iIyX8EhWq6I122/sn8eAB/VeJYDVyYKeAFD
	US3/0/Juh8VQJaF6/N9pJ8q+wXWfWZe6Ui01LOXkmtwDVAxUdpesLKcJCNhSWKFBIRwAR5azaLC
	Lh8+u+uyEcgi+x0BCl2/Hz7Ak9v4GqU1CesqQNVONd5WazmMEQD2A5ZcPoYFT0t5fp3lkag==
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr6451534885a.0.1796133252178;
        Tue, 01 Dec 2026 05:54:12 -0800 (PST)
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr6451529385a.0.1796133251674;
        Tue, 01 Dec 2026 05:54:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8dc60sm1246436366b.34.2026.12.01.05.54.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:54:10 -0800 (PST)
Message-ID: <20d3cba5-74b2-44d1-8465-eacac6096394@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:54:07 +0100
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
Subject: Re: [PATCH v17 0/8] Add initial support for Qualcomm SM7250 SoC
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Petr Vorel <pvorel@suse.cz>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ed185 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Qef4VJCfpaz8FoOcX3kA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: vekwSMZKjB7tQCTi1_gCINBRdXbMHcws
X-Proofpoint-ORIG-GUID: vekwSMZKjB7tQCTi1_gCINBRdXbMHcws
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX20OYCJsju9K0
 oHZTeKwBLjVdBjdWfYZniFXEubT3iPFiSoi4kRLc7y1APKy4UkUb9W6LoX03OvcDCFy5MyjpYRX
 05gILj98Hl2t8Jk/fSeTPizcAIY5oj0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfXyvyeOhz32bDK
 MyVJRJET1LQDpQ119X+ACVvLARkRpOm+4TysncxjR9K0zbJZpm3Af3zfJ7vOJGR8fqCST7v1pXj
 TdTeifGgniz6Fp166iD3gtX4AUUuzBI2MflspMbLU3tX178B+LuebVN2LNj5lOZ8bi/KEvxelJa
 taR0VnXd9JsV3s9BkIEvrzXzB/uG4Ob1jgtdtBuXLzV20RHJFyXy3gs48SvWWl3eYT5wqIrf4kX
 69d6zvVq0oODBNOPd90WJV/MBQXES5jIZ4NBj3pd8swsy05myHmrJ31CK9uYIxXDMqHcexFYg3v
 mCL4gXMdk4IKoa6VgBCIkXgKalo2iC+jn5fgFtwpjVlEFZt/wejTRhvOP/KFuWQVaqe/KqZq3iT
 zjSUOT6SqME/vwvDah2PLR8i/8YO0BCU0Bo6CMe1W4jJMerGcHIW19K53Zsd0VGQTpb+p9jK3TK
 m4+M3aEVTL40lQd+3TQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010055

On 12/1/26 2:51 PM, Sreeshankar K wrote:
> This patchset introduces foundational upstream support for the Qualcomm SM7250
> SoC (internally codenamed Lito).
> 
> SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> and 6x Silver Cortex-A55) and Adreno 620 GPU.
> 
> This patchset is organized as follows:
>> Document relevant device tree bindings (SoC ID, Kryo 475 CPUs, SCM, PDC,
> RPMh clocks/power domains, GCC and cpufreq hardware).
>> Add driver support for SM7250 in socinfo, rpmh-clk, rpmhpd, and GCC.
>> Add the base SoC DTSI (sm7250.dtsi) defining the cpus, PSCI,
> interrupt controllers, clock providers, power domains, and reserved memory.

Please slow down with the new revisions

Konrad
