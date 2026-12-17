Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503357;
	b=FwK72p6CMlUUGhc8d7Hy4krFS5/TIktC0TJDipsvvQZOYOtfsOb3ldgjxyMQjXBIo8Xc
	 krKhOJw6DEMAEBbeyfnN5Rg0YhnPo0srDP6U9uEx14qKhmnf/2DwRtq64mHIUjxkGm+VQ
	 xh5DlfVt3YUCje1PDgjjtk8J7X13YaQln0+78JRVqvxbxYTMtCsh6FgmNxuXF/IIOyoO/
	 9YJ0JKaT8xaJbEDkr6Em709bUQ5Mcdh6k6c62H4xVh2BvrJNpKqM+aeC2KuntWQheJsyT
	 vOYVZWb1BRvTZp7t3aXzyEuV7nEtJfQDHvcAS0B8qwVsvznUQeQqI3DXgMKfzxmIU3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503357;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gyh+AR2Tm/F4UGPTzgvKiGYbItIJgKBq2mqiuL+zOgo=;
	b=ZKheVNFpP83xKc2c7/Qv6QkicmQQvEyQEk2alxUxo8BKUNUjkUAKW4IahYYLqppni0Js
	 WgKsclICYnCes49oWKt1z+9LM5+des1mNoGXlE7QhQHB+ZFoGvtL/sn9CIB0+Eag/LpFK
	 fhIalv4UtXSO+vTQJeDzDcwvgn+HENPhj16hgGSiW5DrSqK7W8Qj6Rnvt8otHxevhPnQ8
	 43crgb5lFk5tJgdTj36XPWjLCT371H8JPawQ+28kx8+tYMEitSyko1UUeJJvkU459qlTQ
	 cyHgQiDMtmFPw0QZ8GOtSoARHJU0HrdNBXyeT1c2CKBvsy+raqHekVkVV8UHG26T3Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WCfQFsBY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZuzxVCiQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA139606A331
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA139606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WCfQFsBY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZuzxVCiQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3DB2772783
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:29:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gyh+AR2Tm/F4UGPTzgvKiGYbItIJgKBq2mqiuL+zOgo=; b=WCfQFsBY4bpTyx5X
	UpJCDNuYe1z3W8Yu/z3jHUUgpH1nUjSrBsAzSzLTjrNM5l00xmYqCG5+ORcgLY2W
	QZszTytBnKuYsLd0NaK8H2YSJxLTQAZGXC5+Q5CF7cvZoEtK6EkCjYwAg3ivokF7
	g8qQG+CmSf7HU3Lu9A/xtFg0gBhHe9uSeGKJoICE3ADKeHigLUoCTG7yGKOzQDMK
	gtbEIsUCNWIMwOtbNdELDdx63yh4CLHrHM1uvaJIy5TIbBq8EwhpKvaHKfIPP5Lg
	EvnK2wmPqRHkA/yf4PwoCBBLL36VJHg5Nwn6ah62gskGdPBeOTVc1GGHKFycpUFh
	3XbCOA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3ffh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:29:15 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94f7c41163fso2385385a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503354; x=1798108154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gyh+AR2Tm/F4UGPTzgvKiGYbItIJgKBq2mqiuL+zOgo=;
        b=ZuzxVCiQdUbwRyiHAJbWXpO5RrkaA8x0J1rGFVIR44ofaPtBvDXqBIC+YwxvA/je2x
         8C86g9HEfHiMHo6PkqqB4AX4Z4QadV9nK8L6jhESiJHvVzmSe7b3fzoJiEoAklcAytCA
         AqpIxnoNLa2NdAZ9CuxIHXtlRCtIcJl5AD3P6WhgF8Livw9NC5qGy3ctZYq7Wn+P3c98
         CCQOKaMAofa9CJYC9u8BGPWJxXXuyEI+Rf4hBVjBeAsfWyw8U+TsO+cv4t89N4zKbiJr
         IiesnTD63vwgoMSn4NAY2jar+dTQJXf4LyXyLyzUVkUY8V59rWGYaD4GY4O46GJCM8rH
         B0zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503354; x=1798108154;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gyh+AR2Tm/F4UGPTzgvKiGYbItIJgKBq2mqiuL+zOgo=;
        b=uXpiTaxs/irEv4UkIzwHYozFI7iamSywKJOdjpxyNDu45wk/xjDZ0cF+84dS7da4mc
         oR7ZlyF2vWTtWz3MW2nfzRCMn7irhsZqGQX4TYwa/mZV2FluDLTaGHFaImH55llviurH
         YF5R65lKakClNHGwGn+z5MrePsET+NSW883axNk0e77OjKGbAW+XM979fhQxnsmVVI0T
         CO1eYyOO/omb65zv9is3N1yJg/lB+YN3BiW7ykY76uDwrHNPkbnR868pT/DWj7zRfruU
         Q3DsRjDxXMzFbCOp9cbwlbfve9s9DKq3R5cUFTI4ekoJAvhH8MCouGsy4o0MAgtSt1rA
         DUiw==
X-Forwarded-Encrypted: i=1; AL+hErH3NPIjCTc2V03HCwQMxrC/s2fUx+PamwzXkc1hVAWoIuwLveEBxGVlgGQMSevuDnhyhaitQN8DhSMa@vger.kernel.org
X-Gm-Message-State: AB4q+uE3i3oHZ/Vyx7guyTxIMjCTwVkvsg3RK+WH/eFjqZqa0oPOhsx9
	08TQP5q26E8qNjq3/AxtIkT5xyyy1okTydJ7io9xPlxEaDCWnU+Zo+QZ3ZgAhUiZEdPBs0es3NU
	fWOPjA1BS6zrYKLk24PrPh6EJHrhSL4hH14mRnon7MbTH3ugf4HaLK9yJj5VXvgQu
X-Gm-Gg: AZFdTZf7mbm+blYahSrG1W086FgMkOKiDEHXQ+Lx7JhtuWYJVrUxYkkDOSkBG4SO+14
	99F6QwZd9i/TCX7/0qdFtimlaxGZc9BwfutjBJ9F8iChXvAXdSVzfFXu4hHmw+beaRkHbMtQJcz
	dqGKBLXVdk4fYgoeWO3bnvOOlARE8SdjYzemBIcJSkH9bBzRNGMzVRr8tfMFuK3u5cNx/vzxUvE
	wqVcJzuLW/plIs0L1DC0ftKQz8YwQsB+mNdLhM4+C2B8S0GyfTAnsflcOpAG+iP6aQNwvIPFbtM
	13FdaK1erU/oM0zXQZB2D4+CKLtTjuKo469lLJwKlrxr6Xe1IHpGSqXLKX7j9l98BCgj91lt8Vv
	SaAyaZ2m2ujGh33993b5GW7NmpTHBl5dTMMJ6mq3467NPVUDviRnEY6upKzVoTddwZhnsylY4rf
	2DZRgqEg==
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr231393485a.0.1797503354089;
        Thu, 17 Dec 2026 02:29:14 -0800 (PST)
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr231390385a.0.1797503353504;
        Thu, 17 Dec 2026 02:29:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f17920sm157833566b.84.2026.12.17.02.29.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:29:12 -0800 (PST)
Message-ID: <fec59e63-46bd-4849-bccb-5482f0712f7b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:29:10 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Robert IJtsma <robertijtsma@gmail.com>, Alex Elder <elder@ieee.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Alex Elder <elder@kernel.org>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
 <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
 <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
 <89cbc3c0-d507-4f95-b83e-907c734e8640@ieee.org>
 <CAPcTEm_3ZMrJidpT1BdZepZTcwA5Pn7XNu9nnqUd2jJr_cpMjw@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPcTEm_3ZMrJidpT1BdZepZTcwA5Pn7XNu9nnqUd2jJr_cpMjw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23b97b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=9oEiekKaXYlpaCkM1FwA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: XCouWYQ7EvHqwcHJ22z8ee5V8KrmigCq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfXwz5Z7F31B9wD
 JyidU7jLYX58xgiRSr1vZUel305enm9/A20O6dxYd/kaOAYEam7/WXk+NROc0kVA9VC2kYJCrFG
 OEuovxBf2vnk34OM4/57Vl70djZUOrM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfXxiQgKz0x8/vq
 AD2xCsBtDRm1JqBxk9sn/nb4+oy/YQG5OZZ8699J/ZGZSb2W6cKrVCZSY/NdjBwPEQFCFruY9hp
 CAMBNfyVJEhWoC4yrteNMaHwW3Phc/86kXttEET6JHQL1RYimKMB8AedFLFSN9svByY1AJyPt0V
 W+9H8hsAni8RxkTTp95CoyBXyW/LmBr0hmsZHd6ms1bQytkqq9dQr4AWFXRBPwLbYvJEIiTTPat
 ORgw1ToNbHI9opKEndubBbzy+pVoO/NqVMe+c8/PP1R1Vq4nprZJsmxfHlh9hDYSVjFpgCpWHGV
 xaJ78L+N9z+jHBKOZImv/AjjD1EFthTISyGzFYBHZJrEV0XSfEdaJ2J+7iu5C/lHe+zZpzIhMSW
 ktuHzrhzEhm0CwvKl09BbWZ4tcPkEyqvx0di254w5vlOLl5408WMcqFaJlQ1nL9xJzbSqrl/6K/
 Dg7GUc7Dnz1k7PBOMQg==
X-Proofpoint-ORIG-GUID: XCouWYQ7EvHqwcHJ22z8ee5V8KrmigCq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170041

On 12/14/26 11:00 PM, Robert IJtsma wrote:
> On 12/7/26 8:51 AM, Alex Elder wrote:
>> Shouldn't both of those regions be carved out of the adsp_mem region somehow?
> 
> Hi Alex,
> 
> I don't have a Primus board, so I can't tell how its ADSP firmware
> uses that range. Given Konrad's note that gpu_mem shouldn't be deleted
> there either, it looks more like Primus' adsp_mem is simply too large
> than that the ADSP really uses those regions.
> 
> On the policy question, I don't know of a written rule; keeping the
> regions defined so nothing else ends up there is the usual reasoning,
> as you say. So unless Konrad prefers otherwise, I'll leave
> sc8180x-primus.dts out of v5 and keep ipa_fw_mem defined in
> sc8180x.dtsi.

ADSP should be at 0x8be0_0000, 26 MiB long

Konrad
