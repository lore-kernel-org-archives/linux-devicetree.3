Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986692;
	b=1NB5KrlmLTBbijmfYm9ppaSJD5P1mnTTu/zjTZu3jdyRC2boYAihJOktx1Ai1xFr8AYU
	 gXdFuo7oCbfEkj9PE8poJ6MDwVap21NIh3IIIzJ92p6tKFGciilDSbLNwqyyQQkbXYDc1
	 c3/pFf7qkS2HUx41hhfLzDxK8/edFaZagFkEWzg05ignJ2nVQL3a+eJFYZryvunqJbk+r
	 H3MtErlYVJ0TRTH0BH74PXD7z8ppqw5CNIZsrLqFEgGTwmKRywlP0z8sWm8HZqKTfNujS
	 bc/wW0KxcknSAEnEN3v0LWTnJ2k22RRUC6KCcy8dMrjNcg5DFCy4qZCCv6x1pIXpBYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=;
	b=xY3GiqF5zssniVcE0qu7FB5SHcDk1lyYyeNXg9fBp2A7OoNfIN8E3dWnJnQhD8U0aLhF
	 JjE/6RKJ2GbbSYrL8TrZyC0ydtLPT4vrA6GeYBWHj+7bcvmcWe4O6+4+I0xoKjXSrBrC3
	 XlzTLp9wHuMRkH2XTVdBXJqNWIURZAXQZd9FTWLkfl1PFwh+4Wms3GYySeOzrfGfcdvN1
	 018O7hOk9i0JsLVF3ADg4srThr1x8VVxICbj8f0FSlLx7ps6ksQ8boSL7SE53lnB5Oz7M
	 ACRVzmGAvhAtZ6zjL2ZjYjsnT3XWT1jBNqLzHCRVLnj6caXNyRftbzZh0ik+i8CUIOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kUnXkfqp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kEr6F2k/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F370606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F370606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kUnXkfqp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEr6F2k/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pV5N3513050
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:58:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=; b=kUnXkfqpdh29MfcT
	POrPfTkyjId9ZuI/B+esKtYgDqG/i6QxnQZ2RRaOOrGVUNdF9EhqQCg2xzJuds8w
	7U82eWZIxlvkZOLuezHrPQxTcx5vEiFfGQy93vivFiGeJ/Cb6i98YZ3AGasUUKoB
	NEKoRjgX5IUEK+69evArwxUTdJy5ElKsy7KDmN4jTJZAk3P8IxPJK8z5TnSl6nDc
	GKT/Jv2KxSRoJPMXxxbET1GcnsOG3XqMkQh7Y5MdltFu3vOtZvl1JFYwKgtbv4pk
	9B77najUZtaMElFp+KVjQ5tXJvUkm/HZXXUjeQ9cNnbHSpB8jYHs+w6g4dEPhMTY
	7EGVqQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdayap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:58:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94964828890so19383985a.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986690; x=1797591490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=;
        b=kEr6F2k/OyhE5D5654S/frhHNDkprasd0o+lPkfP3PCJTlBb7M0cIcuU3ME5wu6v55
         AowFGal/HOnU35JbhDD77KNRkk8B29MqD0qbroniR30QjOeznz0hpEVPwj4AzsvHSf5k
         2ScjY1F6v5Z8FxcWc4IeGss4DG4xrL/v+sWB9tKpNkQJONetOvGGF5ymTcN6DrCiY77Y
         soewszW+hhcSJXx8aCAGeRCDLB6DVzSpGLmelZ9cQhlpyCX0rKrLrm+wJzBdoUWlFu/p
         cpNdzDYE36HKlN83GVPnuE9Me1pXQ4yv98EpHriYzC2UxXS4w6vP10AaIc+4KSAgfRmz
         0WSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986690; x=1797591490;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=;
        b=uYP+NEZ/MWNPXbpXK0hPTeYB5+PAJyvZ6JX5zRGUZ9ZAktc5g4imw56tazgY8gRmZL
         HuwF6Q5RBWHmIW7W8Z2gQ5Xa4m+TfbcAWu/OdCbmXirB6EVdnKfZyoPCgfyIsM1gjXB7
         ZWffHVImpWCcISeg+jUUWmi7dQqMOUpYOMNnfcmQb6tk4B0v5YnvhVI4olJGxV1KfcjD
         8Atug19cNPabkBIaseXpSb1exD0jcRqZOD8misxeCmI1Red1pIv+lwjyjEVCOBh7Yd33
         ppAiD3wAe1eucjQrjKCBoN3b5nQzmu3mo8jR6NOOzycJun3o3UC6I0sl4EfiQCAacVI0
         vuUQ==
X-Forwarded-Encrypted: i=1; AL+hErGrF9V8fd1H7aS7rBbvmb8FFjzheu5IIV1Mn15BX5HvZF/WvK1ULfSdoSj1iCTGoRpQN0iWWJ3UNOIv@vger.kernel.org
X-Gm-Message-State: AB4q+uH0Y5D8Ncdg/a26nJ0i5X2VlGn5//h4kAYxFDeqmofJVRjvsLfR
	4zKtCI/yXrrVWgSwY7dtIqDjWRtW1xpQVTBN9TUHhN5CrzyLSnYf9cUkLCNwqdID3Y6/uRnnga0
	oykePh2hsSlCvJ6RzcUmNdYnwKXdil8EERPeBKz/YufQQwcuoMXKouhHa3lAL99b/
X-Gm-Gg: AZFdTZd7btfErc3hnv6YcffYCl3GF8C6MG2NdKBU4MSZqynne7ofWrbuXwS7998BUa0
	i8KuttBpTF2cGd7WOnmBKvXhVnuzpbFfXh0g2a+nRnGHe8ar8WGj/9U+dgZliGgZNgTaboJBFAW
	0qjYxZlqcwqdb1JO+aQ9H0s4ImH6gVbGkJMElbSLN6Z6jsqUYDK0zrT34QAp24qiej+RqUW7Osb
	QJCHfFQ4wFbG7620IrWoaefmP+W3Ofa38/uYs8vwCCs8bRmEMKfSfpDTYQ7jdjVra6ZQ8sC6bIy
	7U28vRGE4IgZkUeozPDLP1qwLYWBiExl8oOJAJXFoasa5XTx+dX4mqtOob3Wdl7PGE8MTP70IEv
	jSeTWQD+Mius7FBghSu2LVkD8KYfiP7LnysckpJrkFl04vJrqOoLSVr1SQKWINzAq+M33TlA=
X-Received: by 2002:a05:6214:238a:b0:922:f0e7:5e5e with SMTP id 6a1803df08f44-923e56f22demr42302886d6.4.1796986689986;
        Fri, 11 Dec 2026 02:58:09 -0800 (PST)
X-Received: by 2002:a05:6214:238a:b0:922:f0e7:5e5e with SMTP id 6a1803df08f44-923e56f22demr42302546d6.4.1796986689343;
        Fri, 11 Dec 2026 02:58:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab10a8sm67506966b.63.2026.12.11.02.58.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:58:08 -0800 (PST)
Message-ID: <b592d187-4495-47d9-aa24-151ff12415de@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:58:06 +0100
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
Subject: Re: [PATCH 1/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the
 overlapping AOP image region
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-1-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-1-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: DT762yMrRNtC4Wjn87e4QvqyChht-MpN
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd742 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=xOfRrLWsdAW57gVit7sA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: DT762yMrRNtC4Wjn87e4QvqyChht-MpN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX0vuVfT7xTM8A
 ScYbyA4gkZDMCPwPHdn7d6/NLVIG9TdADjFTjul28zR8SBUsHwVNGJ4xLORN9lsuB748QG6n4Fl
 yjK4pej/qMKu3H5mADaVHY9v8mnzpfp7EuKsoQVhHS7idcuVcepaf2r3jfknnuLg2Kmgt8pjhT3
 JR6jBZRyVUDOchOqLI1meqax47QsjwwyYuLUhgXwUZOMa63nj5qoHcshezWTNbFMqv/iYOWjHbA
 43DpYbNQewV6kDd8sH9KGcxYYIXuD/X8BfSbG5o3krSBNimQ7vM0AeQ1AkroSJYwBwkxu8N5WqF
 D02UUILK/JmtAfV/hLl/8AMmtwOiBNPZrxEkZfX2/w62aP0DLVVlI9X5MeBoHUoH1+WDng6LPeG
 A+mSAS63dK0jmV0kTwm0w6C0BPSDIyVrVhoU5wYQmjFnZq+owrGL5uzn+DEG/upgRiTF4VyYECH
 VBhd258w6wwVX5GvC6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXxLMz0Qi7wJz/
 nzIj9bhdMad19VIXkom5C6otcd6RFfJNPNXXa2hVT50aNgLU4lr12eZ8T3JBYvt8N6j+WbskXuw
 g3l4U0N0t9ftv74PEHMPWih/ieEzj1s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> The AOP image carveout at 0x81c00000 lies inside the xbl-dt-log-merged
> region (0x81a00000-0x81c60000) that sm8550.dtsi already reserves, and
> the kernel reports "OF: reserved mem: OVERLAP DETECTED!" at every boot.
> Drop the duplicate; the memory stays reserved.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5

This tag is deprecated, checkpatch warns about it

> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
