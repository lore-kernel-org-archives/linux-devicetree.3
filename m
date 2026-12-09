Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827773;
	b=RQuPUoZLfOpCCNHzlHMXtPWVGKLwEXk0KH/gOyclKmyWgswMJhYsbxfa3tEQzrVTtLxr
	 lG3Ri1xZCxn036Qte8jxwoLnLzf5+JookcRdZjGUWBW3sIAN//GKPPQQsHLMQ1NngENt6
	 He+CNR+SwZnjDqftRJhwkeK3iVT3vyes6qmZIdLmPkzcss6Ga1l14N0WjVaWEsWkkEfVP
	 fFfZwRM15GDSFOCdO5YwECs0ZBCd9avCq6oIsgSxwSRCx/HAJQaqhCQ3l93y49BrEK+rI
	 GOc3AlGLCsVn/NqKspiNZQhdT/7pM8jMzvfgBFJlLCSOyTh2AvI9RoRq4tbKUk+7PBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IwsN7Dp9UugQx6Q8Ycpbja2G40EcCv581OuV7175UJ4=;
	b=X3Nn2YNoQ09Z535tdOt/l8LP+FMKPJ8LAWnVvpTybwPjtH9/DnYGXUQlFH+EyhhdSXBZ
	 ejbphEGnvvdQgzZVxS485f0Ur/y44obvpx6zL9u6y6xejV7G6hGaZzgDPp2L7idTW3wbW
	 3dm1nYPqgWivG4UoXlfntXaDkaicOts+KOsMJv7YRWQ7T8HylF0P+kTuZ8NHHkm7oKze5
	 +CeM5rI1IvCjPSbzPGh2yrfJEqdaif9w1ZxUsNTDBHNBq54Z3sVydXftzyaJRyQ3WYWHE
	 4c9AeOyrYy7ykNmGS93B9WnBb61UdXvcUFTIUVoF6amlsEZSrj2EZkOoR31h+gwjFIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5AIyH+U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WUzPD6Ry;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F447606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F447606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5AIyH+U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WUzPD6Ry
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhJM1062959
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:49:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IwsN7Dp9UugQx6Q8Ycpbja2G40EcCv581OuV7175UJ4=; b=m5AIyH+U+2ENEp85
	QpJQgchlxhHvflzcfP51ncTdXNCVQ7fWYZdjJiFPLgiUB23SiMXcfdi9qAExkxut
	P0bWlv+wwnWgSFbTFyWRnsqtga/8r2HCVtr1fuBLLH6ifWrIM9UoR5gWQLjxuBsH
	tBjINHlL3xidhhFDJDmUhd7uy8V+fhc8H8cWLD8I3xSPKgw6KCDfUOjNUTfcrEoY
	veNwGDrqhDPHumvlyq9E70IuMtimm8Sg3VeQzwY/tP2LhBwZb+3ta7If8zGpXZf9
	Zdu2KX7OzCm0rI994NR0ApR7nIHqQK0qkEuYk/V6SZjuEk2HCdUrNL2jmbKp+Zbb
	rx/mMQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqrxt3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:49:31 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d659d9d106so19173137.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827771; x=1797432571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwsN7Dp9UugQx6Q8Ycpbja2G40EcCv581OuV7175UJ4=;
        b=WUzPD6RyNy7X/ihroFJX4ic3S3Tz2ddZkWshoOGgbG9+K7zP7HrSXUNO/2VNFeyCdc
         OCxuACrqHiq7YinAWj4YpdoNmT2R/9PRUJImJdzF+jT6OvlwwjTK2Y8v74wb96mdBZmT
         PR+YOKr4u6Lz8P/3oKWSVXFtvcZaLnimOR5yogTHcpfy3LlsGB3xthZjkoAVNjfU74+b
         1QYSmIj4Z2Qa7+SdlMGHV0SI/vtWVqxqiHjTgKMTLNHtWLN/v5Ye4R6mFrlsPTm3qY5A
         IIVgs4m0ipyrEduko9vTWli4pRg4wt7LhYAsG1wITLriQqA60063R38W1jb69JK/gIbn
         OilQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827771; x=1797432571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwsN7Dp9UugQx6Q8Ycpbja2G40EcCv581OuV7175UJ4=;
        b=b7op+AvjcoFM+aQLg7UTFBnR8jJg86UlG00CFXwy8fAvXZMp8r1qPs1f5PMQkpznDG
         mEfLZ++8x9PXmP/VfG8eCBf6p57hQipkS1fQtB/4qM4tg8qpDy4mXQWt8L6+wGDatxtC
         ivg4gzQNqoyQS37aS/J280/cMcnu3TkB/oXs2Wpp7c66wSZlcRXjyVBd/BPygNoPfDmI
         /6WcZqCCmlDJrDylEDDqV14EJ82C/e/57snF4NZMAYkkU/dX9YRELXKaKXOWNgxjTPYC
         oqTIDNHdV8r9AJ5EvojP9MMFJFqlXHDmAH3ozfndH6HOepyuhZvPFLTUieuD3igu4g+T
         h9tw==
X-Forwarded-Encrypted: i=1; AL+hErERS6tDN/PVosmz7Joj8EDaaTH0Mjx7eOcKIpwec+C1iiDPgKQV3lgfcgCvAZvHB0Z6knWZrVMl5BG+@vger.kernel.org
X-Gm-Message-State: AB4q+uFhU4sL1wd1C1XHWYbCpQ3laG1mt/AdQogstXrNyd7Mjo9VRVTd
	LeL0hmU9BK3w0l/DQirRXgEFBxPEJH6lNyZWS0flIVZHUIv4Wspq1o51iRadoc0s/XwdMvy1Fk9
	ZLlru8d48njWeeAeRHcp5gGFGJ97CRO1E9LBomkPYnJyIva7zsVrQjVHaxEQOTyMh
X-Gm-Gg: AZFdTZfI55WPE8ngf3YRjb1DuEef7T420+Xxe5VkSkJ5DFPbkFKTbcb0SAhMpKJk8hj
	nujOZB9lxnSSRUlfe9qO3BQAUt4rCrmHxhtCck6br82e/e1xQs027e/TexkCYMlLSEhJjw6XtP+
	xJwCMkZ8+PvDJPceGaVObYi3GaWhb3wf/C890iMFOmQbPzanAKfEHa3S40NcGqMq2nFfgQHxBLy
	qh2igArHOTg6fgzZdZbh0P9o2CkPQ1kbyx0y3c6BJ09zfEIfgetexXi9uxx7a8Q97m+4GbYQe5a
	Syx64EsUC0THciku32p+nuJgrKvcVHGQlOHqoNtucBdr7ezLW0qgs2CuO1OkqlAT1bLErNxjtSa
	3dhqZd1P967l3tZ8ow85WmOkGMWlybq/BrQWMWDMRoyd5Px6rTHOB/9IleGlPyBmXiwZFGA==
X-Received: by 2002:a05:6102:a1c6:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db48858895mr1093217137.0.1796827771280;
        Wed, 09 Dec 2026 06:49:31 -0800 (PST)
X-Received: by 2002:a05:6102:a1c6:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db48858895mr1093207137.0.1796827770814;
        Wed, 09 Dec 2026 06:49:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662fa48sm768204a12.9.2026.12.09.06.49.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:49:29 -0800 (PST)
Message-ID: <d900c37c-b058-47d5-aacf-55a1872b5254@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:49:26 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm630: Add the SLIMbus controller
To: fabricioakio@gmail.com, Srinivas Kandagatla <srini@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-sound@vger.kernel.org, devicetree@vger.kernel.org
References: <20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com>
 <20261203-sdm630-slimbus-v1-2-deea19192b3e@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-sdm630-slimbus-v1-2-deea19192b3e@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b196a7b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=dOGttlP_3VR16QbyAQkA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX5/KIR7ZSyyd0
 qa969TAk+d/K/09y4jOv6KY5ZbBrnqS0XBBp9VWt83XoKU9GWbal8CbjG2AsPvzzo16FbOzpPId
 ivIqUSjKiViorKnhR/XsUoaPGLDaUBo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfXxEUKOOAq0jNA
 jlGzx8v/Tvrt0p2+lAK5JsBCWD59Fmij2O7gquguGa9w4P2qbDCjqbwy6ZaLu2VqKLI8A0TPUdD
 V8rfePPkta/rhteokVG7yOAZZcWko3IF51ly2WnNNaKEd/BMrxlTp2NXOgkfTtjbhQ39kp1XuBv
 pNtI338/qUkh8ApoyKjU6M4F8hB4B+Bz8jsRz0H0t5ExEgnyUTzZ2mga1Ofy8LGZRYnH9Jl4/jC
 li6Q3pBBXlgHTiU4gtNNk3FRPBAJDJmaPeb7ADP9i5h6Vfk2sfpkstlPQaUdMz9vBr+cuG7I8aY
 UEXwdFPlo9fgQ+4IUpP07TfcKNl10HrHgzT0ryP7wblRqtmCXWfIHF5niBpzwsn6fvzveJLglzk
 Rfmix357wxUTNB3x62uylVAGXE3R21dzMPgGKwc/mEYgoNKDY4hyAe7FLAfihcAZkiJaF6lrFwV
 HfSnsy5IMEuzpqmZkqw==
X-Proofpoint-ORIG-GUID: JdoccgUFG7RAzJ5NZzHUd3D4a2V3yxyU
X-Proofpoint-GUID: JdoccgUFG7RAzJ5NZzHUd3D4a2V3yxyU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090055

On 12/4/26 3:01 AM, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> Describe the SLIMbus controller of the audio subsystem, managed by the
> ADSP, and the BAM that carries its messages, both disabled.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
