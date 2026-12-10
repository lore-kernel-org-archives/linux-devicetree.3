Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920492;
	b=4SnvVdUrrhaJZxOojZF1W/S4Cky58u5EwQMX4OJG4vcVYlC7BmFNkDiMZL32D0QO4qw5
	 G5FRFQmmWmgPZX9SxH7qcbAbp72hP+BuM4ZKGWF+rFcZVMkVtpxQS8PVCRjCg8NmVENwm
	 /Dc22GQpHgArEWdaJMq0QOD1287yFcoW9YVELcbfveDu4gP3qsYBgoaXcgYvlNrUZWXSU
	 MvxaTbYTsBA9kcZfrK9xjPUCA28ZUPFGgHGGUt3ZzmIba5KaRGAvrb7njfk490B4OThx0
	 lrsK/hWk+EdqFNBZkn+fKYZZN/+WC/EoQOqGDzbnkN8Rljz3Q8XPPB9m/nei50sVepQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
	b=07GyQJxG7ZJYUSZMgA8b7rPXE7ZVJXMUIb9WeSZj6Va3DKHgLj+jGpt1WAn2hCCPyfIn
	 fGOdxXB5xJOXVtfzwTsCa0RRlXHWMGKuWvhCiRyLHxw/zTEH+7YVtuR3Bahx95NV/4eY2
	 HTscodynIs+wkbGVFWrvPSMAbM75/+ntuhxiQjSILJMSa4kbOnWtY+DIGwkTSQa2RpHk0
	 qNDSxqyteymeP8/lbyNFzxPxBsErBgXzH8yDgez6o4I+PeloR0HFQDKhf14E5i9OJ5fJv
	 l5U2nvFkRUejCTnEXwQKwKzVNBa7cQWgkXWfvWSSYGIFdIFwZSl2qu1lhYRIKGle0Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd7qruH3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VuolMJWh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4546B606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4546B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd7qruH3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VuolMJWh
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD2bYI3749405
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=; b=Cd7qruH32Rgyh7Vk
	FYpJhWNtqQazHi3XsLvmacteu8kqnE4TK4ra+X/eeKTwF31yaK9J6rZgz+nTHcIy
	TdvL+SSp+gqvE8fY3eSVA2BnI2SAwBy8IfIceM8txXHH9lHFqP2eK7KfWOfOFoq4
	zsS45eBcJOpTNXi/O3rm4daXhVEnhUFA+ej/97L3JZPyW105Hl0dVp9hgCr+yOZ8
	iYbKBnP36DE0V+NBT2Lawkjt+rE4fpj5xzJu6HMP78fYuyeyD88LiyNVXTvJLf2L
	1Khb7hEmd63EbJFh55rhS1DkA3qswAkPsGgzRXddco59ISFuw6d/21yTWjtq5qTB
	yw8o3Q==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpjb4y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:34:51 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f046eaec83so139059e0c.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796920490; x=1797525290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
        b=VuolMJWhmFxPECGuHNx2Ylo+BTfdv36lhHIb2DQWWNP7VOFzTA6dEQ6S55Nha1eH3v
         1LitTi/INQIpiXaloN3iMlgbiJB1uIM9nMjQtNtlY6nBamS0fdWmEP628CDM5N5RqwUj
         ygUOQ3Pplg63QfQ+guD5Xen7F1UpIgsD7SFJgaTb1Xp+ZG21Whb464/v3Rdu8CEddf5t
         llySihJ9MnlxLRj3AI+TKffkX7QtaixwsA8j80tiRjKDaeTID+l5hjxK3/E2bxNJmgwi
         Pp+hAPrW1cxQtPGS7cSgaT03WoIA8CP7+3F0kicF0GKBt7gtknr2JYmQE4iVX5aV2sah
         qReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920490; x=1797525290;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
        b=v9zm5qkY1H0B2A26yrOvelfCZ+ThFo9keo0hzSm01cRFpizIWHV//KVW8cIBEanq1V
         iAZDIXGRGhqh4YnieVXK7r0niwIzrcPFtr1nv/kDSrpW1IOwRStuUQfGxvJv4OlrfsND
         0q+V5rQBVTaDohI69yY2meRll/9mE2RVs1X0u49U8kk4YlrwixedC18xO0TZQ0h1+1ok
         9hiyak/oUTqAqo47BNqxUdqt4FRqzdaBBYuf3l8IJ4zzalaq3OOYNrlFUy+WKyzjHQtM
         NGNWl6aafPnrcgNt2jKdEIumyxLpaWnPtlB59LmuV1rBC9G58XwvaHstd0BL1r7K6D/W
         NnTA==
X-Forwarded-Encrypted: i=1; AL+hErEfqrhPbfJPb4U+LHX2uDeXvSaGMtdBM+Zkj7u+bZDGXIlHR0u4YGxRD8Moi3moX97X90yF/wE6U7Or@vger.kernel.org
X-Gm-Message-State: AB4q+uHtaYmRkBzVdObxBfHoUIESKW3I1yZLsNY11XYq8AdoZ9AXorZV
	uqA7Rw5lbZ5LF1CK+aa/yL+T6E459Uijb27sjvy/4HGWFyq5NG7wAKtPwi7h2yrKEpNAu7s42WZ
	5PVZe4Rm82H3HLhwqW5KcURpsTvfoPUo5TKuOclJTgUeXacpevTXj637WPvITjdCg
X-Gm-Gg: AZFdTZcTa1YjILnCoQOnCdsbRwbopDaT/fu6uO87+mqVgS2JPolRIp25mAAy4jANKzI
	nOk9JhCzmrWcrlYKNS89s7wrUIquMPQuHZehAA74X7d6sW84Y9QDMccwe/T/ueuDZwlhtYGdnJ1
	bGjclp48AQLmMD9Tv1PtHouGcU7OzbI94HwkQeuFwwHaoy+p3iu05m48kiLLjNjZ2fn3s50sX58
	16NeO8NfipLuJjs8isJS4wt1ChdAjHh9Jwdl2tdMqk41tl48vFNmScCFFEZCnSutONUlfH66Mq+
	qMXrThf0VHxWqKW5jZtGUpNGaibA+3KAo3ytsX66pRFk3w+DRI3YWtTSkERP6evBEiAxhrYr1tL
	mn++Sc/WQPhplIY6iOnYB3JSmxWj3gl+2VNFOLgXlCysIJw65xF31uCYtgE00zPJBCN7MmdM=
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3778848137.0.1796920490386;
        Thu, 10 Dec 2026 08:34:50 -0800 (PST)
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3778783137.0.1796920489664;
        Thu, 10 Dec 2026 08:34:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a453c0sm2214e87.61.2026.12.10.08.34.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:34:48 -0800 (PST)
Message-ID: <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:34:44 +0100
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
Subject: Re: [PATCH v2 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of
 a CS47L35
To: fabricioakio@gmail.com, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Charles Keepax
 <ckeepax@opensource.cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Rob Herring
 <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com,
        Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
        linux-arm-msm@vger.kernel.org
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX5r93yKn5i+e6
 XwXxpgfAy/D0jn62Inysy5ldjr7L1jQEIZJwyzndoYcND0mhjXD8auADlpe1YlrS/8FSLs65p4f
 nwt260NlXpaTNGudBU5JAbPuYlP8TPrtHldBCU71/Q7IwzzFr7su1S7JcZTuomqXBJK2MBnWnFK
 +yhHE0Pzk6DAlX/+8/h78jwAQQkK11VtlKpz/dtvplAfvjoN48pd9zpppOAuKMLjCzEUL41sCHG
 9XCZCIXS1cey+6q18o7xw7k45IHS4Ks/kCt3UCJGmMugvUDLRBI7Qrp13bXDfdrOJ59tV1xikkk
 sutEI4Glb5UoJarGVcIj3AFHAVIEjl5HyH/H5bB2qTvHANFnVVncaXxnzzcBOJgmC9WYYzAjagP
 ydSV3DI45tfFt4Q6YjGXGB7CvH0/dZlLIvCCSM2ZdS3SeqU5Xm9Wveoc1FWzYVGcj/ykpnYc4sz
 obZh5sdoG8SPQeP6DoQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXzs/uBlBMNFpl
 RmJSN9dE/EFGwxKZP4xVen3s1T4yzGnffb54b+mfCj4sDCPehnIiekeE7/Q/Nf5K1zNHIjhup2x
 swaodJOgaV/uYFFQw/aB5H2jogwlA60=
X-Proofpoint-ORIG-GUID: e-pSA314ad34l6RYLJPsHO1f--d63kYL
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ad4ab cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=FOIhp0Z3fCaOPVzacNEA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: e-pSA314ad34l6RYLJPsHO1f--d63kYL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

On 12/10/26 5:32 PM, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> The CS47L35's two SLIMbus DAIs carry no channel numbers of their own.
> Give them the numbers the DSP's SLIMbus ports are then given, the vendor
> kernel's: receive 144 and 145 and transmit 128 to 131 for the first DAI,
> receive 146 and 147 and transmit 132 and 133 for the second.

Are there any defines for that?

Konrad
