Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594000;
	b=WS3AkD+9EPoKu7ElSEjzv0IZsV62XPgNoeSvEpixgcxxp0Waz3PZvvSuVeHeYmIVQbDL
	 JScPKlWoSH+3jP3yUAYrkwfcwdRAYFbnMrpLrxfL7LulwwzUEL4753eSEfoJBAmt3p5io
	 wWrGt75LonXX9YaP1Ts42I7txWREo0e2qsPWXWHwt17tvv7rYSlStsHGYvy9VCxSFncTu
	 u/kelt3lOcfMFxLocc2B9YZ53a5ZcVHJuoXmn3jQMiANEmch5/xGHVLk/9sUGVJpO1NUY
	 XE6ig/3NvZZaA2xZQbr6YTPi+wYQPCWczoChEutN674e2Qw2E++Eil8swAwDaEgRphA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ImzNw6AhLu9Nhp1FqLZ14UQztEmiwebAxCtxYms3EB8=;
	b=KSVLfWlTYSO+xJipJES0m3IN8u0lJesF/01GwT/qnYANSitnuZxl1fSX7H1AHioGhBFE
	 gcslZIAmVG6oPNGFZaKVtUO2RP19VsXgoU9CSHjaMtEewgS2zyZMD/X81dRzIBibhPoC5
	 e8cnowplla9alNLZ3Xo1v7NrqjrpvnCbxNIBsBb84Jhzfv6dIfvMO4vQ4SG+9ewTeiDsa
	 sIJX2zx+ojZSe8yX4DMQS4Yb/B2sQfrMwj6YL33z6tMKoDEMcD/LX8DI3v7uGqPOpELb/
	 la40fiP21U1Wtwmfzw0xmcBVcOoDNiKZXqswqZTDJIQ6edu+FLOzPiquesKAUYFjw3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mbd9XQEP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UnQ6puvj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B45606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B45606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mbd9XQEP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UnQ6puvj
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBpb1837230
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:39:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ImzNw6AhLu9Nhp1FqLZ14UQztEmiwebAxCtxYms3EB8=; b=Mbd9XQEPDPjX4Xax
	bqcyx59I5RcITOrn+kBTA/Qa2yHrSmRztzPXDAjudb9IfGTu5U8kzNTl2roCIj+9
	FalS8yUyV/jGJIqkyoZ8WUibM7QrqMjCqdMYFJaBW15PhYDRP4r/w/EMGe5p+IEL
	9E7hlWrY60Kz+YEgZDuGfP1x4kiz086v7PrYFHyAsc7Ga06k7xaDV70i0vQGoIzx
	/MPHd75zfplFbd6imv7C+G8/0Xa+QSA1xRC1/AVVaDYz6q2NMw/6o/AQFAyICtDm
	c1MfN/qOQ9ffyEaHeBa/vE2u5FsIbPQdlWweu+/9kXzXDiyAyLtA+rLskR7dEhRr
	CucWfQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2cmc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:39:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b3ed724ecso55205285a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593998; x=1798198798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImzNw6AhLu9Nhp1FqLZ14UQztEmiwebAxCtxYms3EB8=;
        b=UnQ6puvjS6FQE2G1gAFTLP6FdsvuJ/RXY7C0Oq/TzynXVd4oOK29yhgw9cCZDSmFC/
         JS6xApgq38LoRnBI8AK9K9jrefHbhJQYqwupudAM8EHT9Pb4nU0Sc2bcZsqQ9p7Y1Pt1
         XsyCqjOG/AbUzcW3NP1pMM1ovfDPOAZnGhF5HeUDvdJcN/8qTIx9Tj/C0rsxU76gNgcn
         vWw4/Rbp6+1h1dWxaFCezINfPbcBHXXlrTg3+OlwCCMoi80agu+k8RHlSzCeC+NjGPbm
         XlOsVc5k6crrDeLyK0EakJKF2WYEiAz4CbrSsyHysplXuk8lwBajq1ewC4R4o7/FJNFF
         NDuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593998; x=1798198798;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImzNw6AhLu9Nhp1FqLZ14UQztEmiwebAxCtxYms3EB8=;
        b=1QHjI9T466VOJxaxDjh10LSrROtfqiGY+RKT7CKhkKYGGHv/+eYU7dJloMJeExcrUa
         0fIXtLna3sD+7UxrzYrdsp58DyH7DIh6bHUKmEace+FSVjkJURZtPgXYAQhnhFktMV9+
         /gzi10L9spNkV5ZQ7MLyh0dQr4AYO93IS8e1IN5f73/mvEtvUEUioA9sZlqJB13lHm1Z
         77/MA5nILH+UarnHk9RoV83vnBckGHX0fi6d9jCZu+yX/scnqfVF32KHCmLLqXIm8c7H
         dH5hC/hGJ7co+Z7kUtNbjVF6epE9hOXMrQwlhOR1pNnCGB1oierbmpR+AQJpNKaYbqnB
         FRhQ==
X-Forwarded-Encrypted: i=1; AL+hErFlXlW3PXciTD+uPjd2XynDnq8GZZYgE5xClRbtO2AjvA0IgMVRGuTQ1jP1yHhhRT7+Nsq9FCTT5bAR@vger.kernel.org
X-Gm-Message-State: AB4q+uGp1fKXxhJSGLS2zvKpj8bGp3cAa5cgFPpVGa76eyWbIVahIWmC
	WC9C3B8JuT5zyVlJGpnCl8UEIYtJD/KHfeobXXXsTluK1gScvSE92h7RJwttwWEeVdD1VbyhTcW
	YIpl10JITh+pVlSapsrALah6wj5rQ05TXhvsbl9WBRBbv/t07n6KLdlEVxp67Zu4m
X-Gm-Gg: AZFdTZdq13yB/eaWyb1PJOcDNwigrfyZBGpLscvyniFYhvIWNIeVWPBwT1tRSYW5ZkQ
	X8uA1v+fgvjXj9JjFFgxSvLjRJFVHhayxtZ50SH+s0dxdKYHCp1RQORQfxHu9duJUv/TtuNB48v
	yjhtlyEtBd6ot09kINctbSb7UNIc4tBq7kwZOrq51iqipKOUoT1q1i6r5UUO3YItJpCpst6m8cy
	6RLmgEySfYA3i4INowbJALoyvSEOaY+ObWHRahSJu7XLrT7jMfLCw1jTDqkG5+clmuLRH2KVwg7
	PZW88lz25pzGRa3biecrbajK7/yTEO/g+gYukVbuLN3Qf2gTKxklDe5bCnFlPcpQyOoYcaVL7Q0
	4ILaut2Hxz0ZmEgRWCNKobfkfYatAdANUZqtVsab1p7CeNew6rQgE8XIJiJz4m8gCAR3v11FK9Q
	C1zLU6vw==
X-Received: by 2002:a05:620a:230f:10b0:94c:6d67:ecb3 with SMTP id af79cd13be357-94f0ed5dd18mr783863285a.1.1797593997634;
        Fri, 18 Dec 2026 03:39:57 -0800 (PST)
X-Received: by 2002:a05:620a:230f:10b0:94c:6d67:ecb3 with SMTP id af79cd13be357-94f0ed5dd18mr783861185a.1.1797593997106;
        Fri, 18 Dec 2026 03:39:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c88b3bd4sm35682466b.39.2026.12.18.03.39.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:39:56 -0800 (PST)
Message-ID: <35b953f5-18b2-4119-9da2-28120455a2b5@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:39:54 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: move PCIe
 GPIOs to root ports
To: azkali.limited@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-pocketds-fixes-v1-0-3768eb15af77@gmail.com>
 <20261217-pocketds-fixes-v1-2-3768eb15af77@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-pocketds-fixes-v1-2-3768eb15af77@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251b8e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ZCXqsfDxwJt8iCuV04cA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX3iMXS2L7jotK
 y28F8QHHOakDV/WB38SGn2rlaRdOAlas9OMn2T9unzmCuQNJheK0iEIyKD9z/7N8rYIvvxY6bX9
 M+Nm+iE/Xl9K6FptBUEPQEsjV6g4jkuFaNfj/UmHM4Gmz0qnTCP7aSJKyobvahQWXcxlh1nkB+3
 JSBHnzu/gHlQGTOye8Mse7oSNvnozY6OYONGqbki99BWPWWErqzC7g083WjyxrVAPFPGlg0TGDF
 K/rhMHtYJiJhtD90NaByN47wt+NJ3T+QLwGyPxPQvRMGnLudQBtwrFEg7BPoaVr1ZtYyCgWiZBM
 UbVnZws1cN7lx2+Ll9eRXpa76ZNGzBYC3pZF9sCk2FMZx/mr9fl1DXxQyu5yAM8emo01MFyVoM3
 XJ1/4q4d2DeH/Ub4y5AfKaJ9LEV+0fGRxeSWPUJKDMhJ7BOI6yO3QZS4zzLO1/elFHhK1aVmLjc
 rBuPIZZ1aEkfxvBTEDg==
X-Proofpoint-ORIG-GUID: Y-6ewMtjt-flN2w1CZW11l2Bt4aIzp-X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX+4/YN/NzSA8r
 QBYw1Qfha2EJ0cwbb6V8YgZUlRVTPYQmtTXaIOIJalJ6Yi+2Xp2UDCfgV/qo+rGK304YfQXLjf6
 HEg3rDu86sIvbjTa02wCF9W2DIoEaW4=
X-Proofpoint-GUID: Y-6ewMtjt-flN2w1CZW11l2Bt4aIzp-X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

On 12/17/26 5:13 PM, Alexandre Hamamdjian via B4 Relay wrote:
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> 
> PERST# and WAKE# are still on the RC nodes, which pcie-qcom only
> tolerates:
> 
>   qcom-pcie 1c00000.pcie: Reusing PERST# from Root Complex node. DT needs to be fixed!
> 
> Move them to the root ports like the other SM8550 boards, with WAKE#
> active-low.
> 
> Fixes: b1d387319cdf ("arm64: dts: qcom: qcs8550: add basic devicetree for Ayaneo Pocket DS gaming console")
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

