Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857364;
	b=ciH6AcWUMTpgcdPXf131iWoo0tPxjDDQKO4jC9iSd5TeaJ2RwOJ57XBqZxZKVuO9Q28z
	 O+i/U92ZyN78Uc/eScBFoPPqPVdxLUGq7kdW0HjwtsiYL1WkI2gghlWsv6OiZzJJFdGGf
	 uoCjJukJ2JHk1GGsGNhAcEcfBuuz8xoFX2c3ipqvE9zVFX4UdqK355gD/INkkPwkMEOc5
	 YMraMRuQx7rjIoJoQMEnc1250Kndal32zYDsg7rgMKe7sASWYKgzIko6LemGc807GY2cz
	 yTJwU9G4iLco2xjJalKfSYTS9zBiQ+4g4edYL4Cj6VhrM0ArDmP7Yitq1N2i6Q5lriA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=By/cHrnnXMms2kVe/3uaA1YfVXiE17asJFZMLuIa4zs=;
	b=njL3WBjvYAdA19kbtQlyb9Xx1bhNvLB7UOaFRw6WgnB88T2c9TvxVnBuQtrLzXq4buX8
	 bX73TzvSh/8yiF5U7/rHMjQP44Bp+UQ79ccA39utfdSdk62Semd7YkrCjWkJrd07iNqgG
	 aoxfkbWL1b0zNmLnC5C0QKYMf3PrYjsNP99HE+yGfTN+FPZ/dm8+PPbTsEvda7evT9/wQ
	 aYG6v9x5QI8us9j3vRFgwYULnKjbGEGz8FjAGVndvVaZwSwB5a/SW9TPMjUlInxFf7nLR
	 xknJsw/YCveiOO4gaRaXofDz6JonD+vlDZ7DZSvIMwdq+UXNkVehoiPKJPYRXWHZXng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRgXXcf+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eRYwvNfY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD0B606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRgXXcf+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eRYwvNfY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVN3Z096402
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:49:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	By/cHrnnXMms2kVe/3uaA1YfVXiE17asJFZMLuIa4zs=; b=nRgXXcf+1tKiKsmx
	QmEZWJr95PIRhOIsaMih65/hphbpJge0jcmy8xOYV+6UN/Wa5/IOW8otf9n2wXyW
	nahG+EOZMS92necHlXoeMmjo/G1mbRwntUsB8X0bAISDUV59gJ7M5zLBvrY+dgnW
	5DDWob5vpmxgKjO6KQeq+icx6I7d/flzx8fojRDamEG6nfSKXVUoIrTm6Ocic29j
	jOeboItKl/ViXhEvN6gyzB2M6KCRQAUpEEJ+cuh7lQU5Cpagp+8qMvQG9eOdYFyR
	K2hz6tv1iIF+ZAz9uERWRlPOVySsvNC7lnPmO9d60Tc8uKqq6QGLFBZNq1BT2vSs
	RStzNA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ah87p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:49:22 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9533f80dad2so13168185a.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797857362; x=1798462162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=By/cHrnnXMms2kVe/3uaA1YfVXiE17asJFZMLuIa4zs=;
        b=eRYwvNfYskQCOKTA7h0vJmDVyU7glMLXu2v+3kdEWZQ+QBIMB3J41lmYGBmwlKKun5
         Hvc1by18xnntU9RQZtbgLgzxxJMMGADlGP3H8yeEf6+foqp+XBeo1YBNfVDVm+lPqNBT
         8PQH7PDO9Fk2r/MdS+2PHLLNf9CldYj9Kex2kA2o5AMOqkBlzoGneiDqwfJ2Zx8IPp/J
         Zfcii82sKtHFg8ddOvk4rvRaiqOlNpOYojXeBNiDMc5QX+27DrTAeR6ui2LQY87AcjIK
         Lxyp+pkm5bfERKZvnV/vZ8f+MQQ1PVyL5nPmFAixayOGhM4bUAJETCuct56pI0ATDV9P
         PriA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857362; x=1798462162;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=By/cHrnnXMms2kVe/3uaA1YfVXiE17asJFZMLuIa4zs=;
        b=XxNWq5+9StocNUC8wP9eisknoauw8Z31tORFoHknsgtCAze+vNkBGAZ+6PGH7oZLUY
         LZZibbV3hUWBY5qTLZ2MZvnewdkYgNbgM9PCfroEVleuaC3hgdoDy9UTd2I9dzPo+6gt
         ZqxIlv8ySDUNWRbQTvTqASiDTSWqaESQ2pr8xNE0aqRrklEklGHcMAtKAUoe9zFfRaMw
         avIAp7n5eOEMeDKx/HdfRUhTnCZFf6NJmp0ewDfdlLGj4d0QdolPvMMgubOfW2XwMR7P
         NMQ9UumZUo1wjYakMeKxkm/fmK1TtiCpAowiin/qRCQBZNJGVzd5AR1e32+IMwpEf9ZH
         6VvQ==
X-Forwarded-Encrypted: i=1; AL+hErEEZr7+HJdaRlgA9tc2K+67n6hCPB4nQHwtJfSyq8XCXT/+ZO29a9rNctZUJmK/Y/2e2IM+8hN1X6Wq@vger.kernel.org
X-Gm-Message-State: AB4q+uGvJtxmPWeaDvJ5OKRa/LcovUeMQGfEsI3UUTsOaCPcrKJHZg2L
	lSAIWgn9Qs5Xop5cRGdNajtv4+oVDH00Eott11n2daVfLvGRWg8uoYPxYB/n4cunmCAkpkfllkc
	Thzak0MHWbgXXR6TqnGSod4s+49gF9HKW2OUa6AaaBV/lSItjhgR8kyW+hUE7d7wq
X-Gm-Gg: AZFdTZfb3E20d7bj+51BNFuY34w0O9ow+G9nTzjobrbvjPyilox79ljbOHuC7EEJx82
	7mEzysIGrlYU/LWf2iNxYOSMpGK9Kec/qzVPCIZce+pcNjwlwc61mTMyOHrZV1cd/UIhE+fJLKJ
	UUW0/Et0SwUUp0adBem/PWIo1qzbkj/Vtkftx2vqd3yyLOGqpH4N/HUB3jfaP/FPx5F+FVoz2tj
	ya9lDoAnbepuDcEhSb47/CD4toZSCbi7WYIqDgJ+yuAYp3+TwcoDhFaw1Cu88ME5P5yKOfdlNLd
	Lr+6MWwSqiwaE9+EB3nmF1wEAKTM6yIpJ2w3usIPXhfxN+Xul2bVWH1b5BPpP0ItkKZbrlruTba
	XpgqUKAIWUrW0r/BsA/E+QZ5sj/plwzwBVz7k1iqFpJf0w1MlEAlDmC/Q1XBNrDaJNP5K/Do84c
	zw1j6m2g==
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id af79cd13be357-951dd4bdad9mr1157622785a.1.1797857361969;
        Mon, 21 Dec 2026 04:49:21 -0800 (PST)
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id af79cd13be357-951dd4bdad9mr1157619085a.1.1797857361506;
        Mon, 21 Dec 2026 04:49:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44443570sm1915430a12.17.2026.12.21.04.49.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:49:20 -0800 (PST)
Message-ID: <2a1a78b8-f19a-44ac-a177-cb6cdfed72d3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:49:18 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234:
 Enable the GPU
To: takanashi-tetsuya <isenasakujp@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
 <20261219223238.1640076-3-isenasakujp@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219223238.1640076-3-isenasakujp@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX9FJ7q4f7trTL
 vIALJPdQV+E2xMCRgAMPLokNbVKios4fSzKZpjJfj3Hqt1wYKpFVw94mERIe8Rx6hj5wS48uKvP
 X7B8jVZHaUT8x1jTOBLevonDBZYLlp0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX/9yQnJvBRtx6
 WF3/v1a5T7jMrWTgUopdK9tNr86BojZBfjHq5bWQSDMf23TZVf7hBxnk+4RaQPyD5qDyAq8+G51
 hqqkE03mFvgoOgH8lNZtoJi2gf8zv4G6FOky8Wi/eDubyLs0W1Menng+Jo+/miuYX6Sd0AjTVEF
 4qbpASOTL+zOHMuhMk1JDENwqCNIRsJMubXM5HM3KsDT+M4rJX51i/0zGlGoHnk2JYp20wIzbi0
 FVZb9csAllGkviTpnelegd8NckwR8PUeqH01Z02D52JixMRqi6xsy9xTpAD+nAq/yWynwO6UFla
 Xi27x/9zjJUlWWNKqvdNPjvKhbfINykwhtuY/oyqvS1sRLoIC+1acx3ktKjwfj0meJjF/lKhU4R
 TMPb2h4+ySLOEjgl1XUF1o6bvFQzHknnVKGEB2x6TUqtQlnvs+WorX1QAoWUZWdI0BjX1LX8o8a
 KIBPcKYLOPUAfw0ralQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b292052 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=NuW2bZFbFqrI3P6hfQUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: wnCmlDfP3OmM9HOlq3gJNteVxMIAtjkt
X-Proofpoint-ORIG-GUID: wnCmlDfP3OmM9HOlq3gJNteVxMIAtjkt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/19/26 11:32 PM, takanashi-tetsuya wrote:
> Enable the Adreno 740 and point its zap shader at the image shipped
> with the Xperia 1 V. Use the Sony/yodo firmware directory already used
> by the DSPs on this board.
> 
> OpenAI Codex helped port the DTS changes and draft this message.
> 
> Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
