Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900070;
	b=z5kAFuErOzj/0m8QC1LHDKolKqTSXYpXQqQh09d2G8LVQB5qxlldwqjEgk3TZKm/0V3r
	 6ZpnVL5mrIYPR5gblllHi+W9dp/EMnojyT/qCUxDjI8SCA9+9zuyOGSNY+ZOJ8GN2Z2Gv
	 ES4XZtlnkT3Q3slHosh2cm9eZqd7HlTRh949OCuPS9/imsPrt05opetcd5mKb5ItenMWR
	 yCz83KBygjTZJ1WrOsBsNuLERi+TNm6ncnhO93Him50NWgihk5enYRDyyqgX+znLCiRi6
	 M9tOohvX/Cq4IeWrWAl3pnuD3wWF5wkSYzLxjdwfDVJGVS8sp0fbWeWY2lkEhkjVppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+lDCc4zpcJOWYFiK0E4tG5GISNW+W5yY8TgVPx9M0Sc=;
	b=sSsbOcyRF8BAdQwbPsebr6JHGSPwY3nCfhmdTaTTnFoyKwQW7qTQauwPMFH+HDBJArAt
	 6i2k4/dkpcvrBw7Vrwz7LlBrmuVtDd57jfO/cUO3VUwgg9JEXA2wxeaks4wfFGwbEGoLS
	 ILtz9k34VNcBfemU8nzCvS5hgUMUXcv2XqHXdRkRvg7J+riQA+nBHUr+Yo0D4ZcIGVT5g
	 RQT6JIhFiAEfuq5dh8ekGmAJ9Iqq+ekBeUOA4pxfahQIFMjkJkhpSI2oiBn+pW+xiSpH6
	 REF6zG6YLR7KbTDle+/kqJVg4UzrSKXz/LiOWjYUYMK0ooUzo7XJdbY4u1WLUpa+x9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R4mUxsSe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7txW47M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08857606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08857606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R4mUxsSe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7txW47M
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NsCW098037
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+lDCc4zpcJOWYFiK0E4tG5GI
	SNW+W5yY8TgVPx9M0Sc=; b=R4mUxsSeGHu5y+ca2dIUyjBYVK5OaEMP42QpOArB
	qriq2r2wblngpzAAoU9cW/cQT1+XbGpY9+KN+9uL+2wdPYMZCJh5erQAqlf9lGMo
	AkFgSRHxYWwA+Mzp4oNI8ZZ1/3j+3JH8aNI3TX8L6jgz6FJeMnEr7X9JQNJ8Xt6i
	qOpR3TwOxhj6FXgFXLyKmLegK4YVWse7lG2z3omm4o8Hthg+W/4fklwoqvEWxeR2
	xfgxlTziVqDWuj6c6K7J60Uxk12uV82z9wrABlS97rppDS/xPU+T/VMF81wcjg5S
	Qq2O1ZvOQu+E5ruwnXMRO3fpjMNJdduHa5853vH5bPMA5A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggtsx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:27 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db3623d63cso434795137.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900067; x=1797504867; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+lDCc4zpcJOWYFiK0E4tG5GISNW+W5yY8TgVPx9M0Sc=;
        b=T7txW47MzPrhlEtDYGvQ17uc3iYRTHlyAdCJ6rJfQwU25Gv/ddjLyRRnpHpNdyexNB
         KUPhRDL3ToGradRPAB4dqw9PL5xUlWd4yK3wN8sQ/herTtYjGa8ni7UMUaUBtM4UyD6x
         KGZWOCmFRyF0vDUkQ9ZpyDIle3wTKlCEg9cUQ0IKxBG6L6OlprwtqfRl9e+C6AY4TRoh
         oYphFTeeQJIK16Nk1nklSnBo1Lb5ca34CEPGaQzg1VwT/mFk/BY+1pRlbcYpuZLEP/hC
         SGf32FKWWQnehE2s881vYuC8dSd512w26FnvbEw124EWibIQI8BFhONq+J7yvJ9E+Dxx
         574A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900067; x=1797504867;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+lDCc4zpcJOWYFiK0E4tG5GISNW+W5yY8TgVPx9M0Sc=;
        b=FSlcplGdsf2yIdyKZ+xJyeWjKT0jVgyg9vbWAUWIyBF45Va5T7OKNOJqCiH8zBoGmf
         3jT5cTwNJ7f4RZySM+3nd9iXHa7sNZNQwjsBNvWoax2DRBduhMrdq0wU8Q9deafan54C
         SUX3VcZ8o1V7knAvgMUSFIfR94qQRGh4r1CTtqU64RQ7BpkVOkV9d1hZ4ohrKVzRJGo9
         NdUhNG7OFzI+f6GqKyjuk5UZRmEWxze/m6lCq3D3jKrbHv7PwHgUkl4EUeKXCosKBXAO
         UBT36wLszZpq1wA7+ZOALZ10IAXEOe8fa9OnsUUOYzZSx1rQ0w3/zoygKgvKnRRa/8TM
         uV5g==
X-Forwarded-Encrypted: i=1; AL+hErGaNwuvsiSPQaeAe1bqO8wRjmcxptB65ti9tIZLHLHzjlSU/zbGPASawEz1dExc3p6diOth2xnfegg6@vger.kernel.org
X-Gm-Message-State: AB4q+uGSonCyZUaVyEaLErMn1Dx5Nu066NJnGREbgUyUhxJtdsAA4FOb
	VZ+AA5uob9aWbqKhN//QZrvqzcx3kbjxsZgncR98NFFUSrXfjGgM6RtpQZsS2CesayQ9TYyHtW9
	Qna+wF2tNbSKMkKqks8W5rzqNWNUitApSGN6ApCUbkKY4spdXC5FbYLbE3A5wv9om
X-Gm-Gg: AZFdTZfJ6bQfvUEpD+D8Kmfe6aPDTTrffFVE/3mOxYIDkteyi86atzpZ3HzvsYXjA5I
	NC1d9mp5RH4Kj0NW+MAX4b5fc/+ji9pWjqUNiY1UHQhluSWSh5v0Ds9AOgLC6rlxYVo/2lQX56t
	O5TVwMleDzGN4rSrjAxTSlxpsEU6K8ROqbl1Lmw1cAFE30k2DvX8uzxJi5O9ByaI7PrlrazEuWY
	y+9jb3EK8N+v9K1cGohfVEy6ZHazT0Jo8I6XfIJLFdiFo5WuYZgM17lAEaHU4c+d4V/dNnU811V
	9mV2CTYt4hX9LrS3k95URmwuKQ/uCZa2EVYdeijR+zU96kW2RpBuZF3d+lxpZz1U58awVkqG2d7
	a4AWGHNwLSmQHkZ6z9bcZ4JwBGJl9vTl2wRUCgpvTjP+Dw3qB73CB2iqX7qgn/QM=
X-Received: by 2002:a05:6102:8091:b0:7db:1b35:5dee with SMTP id ada2fe7eead31-7db48f49ad3mr2993797137.20.1796900067000;
        Thu, 10 Dec 2026 02:54:27 -0800 (PST)
X-Received: by 2002:a05:6102:8091:b0:7db:1b35:5dee with SMTP id ada2fe7eead31-7db48f49ad3mr2993776137.20.1796900066305;
        Thu, 10 Dec 2026 02:54:26 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm12317009f8f.56.2026.12.10.02.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:25 -0800 (PST)
Date: Thu, 10 Dec 2026 12:54:24 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] arm64: dts: qcom: Split HP EliteBook X G2q into a
 common dtsi
Message-ID: <wglvzse2jqe2g7ihfnn4injbo3ieh32c4e63mkcb2v5pqe5bza@wwt5d5ab4ick>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-1-6b44d2dde1a8@canonical.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-hp-elitebook-split-v1-1-6b44d2dde1a8@canonical.com>
X-Proofpoint-ORIG-GUID: pp4Qu4QsI82SzZdw-wB2-n5VGgb9Pgdu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXyEdnqyP3I/wH
 wvMNRVoY9YYLjge8tBFKCdvomPi/72IaVamNVvSHh8vimU3YtcalG8IwjCY4TXhp0gRhPkE8v3G
 QThjr6Vigk/1uOwetydauoMBSPqTEBGatLDi8fQIeH+tTdxY8l2pnqpSuvi2pLFSObikIarsyg0
 pJSzxyqY5XOCSMgppUI2PYy7UjentjTpzDdKw5mNr4Q+rez3ZckEkOdJYZkYfP0yfTO3+kBKp+4
 VxGqxKqa3YunnlHJ0KiW7dk3p+EakWDGGpvt8l+MXQfNp1Kha4AYIRU2KUptWOArOUzMw+9eqYo
 yLP30tf8B+4tXCL3PZWYcwyBGstYZcAYB4zmibjS6psUcjYBLy1A1M/6G5THDZO7SM7JNfvl8gc
 GWcozLmxA6NLJMGT5UkL+fSIeVJgeNdZb2mY3FJ2+iiogKBP22TTF4xhGf+PNvD9tWsG/6/AoUv
 n61UOk8pBKIqH9fIZOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX9E3ahzg16rx0
 ecDi28oIPFD1QmY7JD+kCsUYjJAFrXOxJDRmtTRo4ipbv84Jmts1msjRJmC7l8aJNEZfLV0gPB1
 jrIabPxTReiEu6VznHU4hXCPV3kfx8g=
X-Proofpoint-GUID: pp4Qu4QsI82SzZdw-wB2-n5VGgb9Pgdu
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a84e3 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=UZVSjtFwbi6gqcbjNN8A:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 26-11-30 19:19:10, Tobias Heider wrote:
> The HP EliteBook X G2q 14 AI will also be available with the Kalambo
> (X2P42100) SoC, which shares the same board design.  Move all
> SoC-independent description into a new x2-hp-elitebook-x-g2q.dtsi,
> leaving only the SoC include, model and compatible string in the board
> file.  Label the panel node so the per-variant files can override it.
> 
> No functional change.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
