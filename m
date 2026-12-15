Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320721;
	b=0H6B/th7d9dVcb+00HNLAVktJrJB0VB16AVNrqoRE82KjPZ0dVcbsWNM/m2oDY7l7Aw7
	 Gs3xpY6w5qX1VqYyPiKJKi6ZV8eWvF5DyuEQNw6TMLPhWgABISBCPNdtrl55qenQjJHyY
	 o6z4NqfuAAXRAK4IF7hJqJNj7kjfTT6lVw5o0vsFf/wL6id1GpULMWZK3V2BI2gaIEcIl
	 eKh30eP3ln0I6l0we6dhsDr9RIpzeqEpjITRwKPrePfsrHypQ53SaAgE4UJo1NHLOw8sL
	 zWuvq+CHsAXRhMgWrvNjjOG3jyuFzVvjMwmuYGg46Die4DCkrKHeE7Moz/Kj9x60FPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PooSCbw3z76MXRKks3ckiCw62+LQXm8oXijqkkiFl0I=;
	b=kZm/C6VIlvU4f2Xjw/YU5WTm3ge5NP/TvnicsPAuUXCB4sPstc7Nps/EuPTRbr8zKqCs
	 B49IQWjEw3kMoPJw5G6Drptun/hkKVkB0oT2HmP4R97+YjwXdv537/2CsBeZSgyIxcf3M
	 Nem0FgMAf8/vEQopAU897HjEvbA5yCCvB90VbPqoelaonhjTakQCuY/FKiE/jV/fHr/0X
	 ghTydh8aeGuV3NTG0lCngApc2AQiv/UZccuzhQEdDBZbg6oi+fyed/kPLbRDhl+Cl+Kjm
	 CdlLjTeL3OtBURFJETLNwJ9qBUf8Mr+pxKPqIB7qE+PJwHDpQaqAwIc2XsDHM9BIjTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kyq3c9Bd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VOa+9SiO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EF7606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EF7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kyq3c9Bd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VOa+9SiO
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GKwr4125905
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:45:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PooSCbw3z76MXRKks3ckiCw62+LQXm8oXijqkkiFl0I=; b=Kyq3c9BdMdXBKA2P
	0yu1FzY3beQD2cPBaUczNoIILRZmQ21nkE4ALGB1H2DD01D/8ZU+I3ABxSr6wF1U
	9lBC0LcmCA7BoEAyGggsM+PkHO9/0N+aNV6EE8xDAAHntR0bj6il0uiun31pXt9s
	hw0gLEmYFOCeRMggk4KaBbdnnTTp3e6apTf9R4A6yy3ntgKKbgj3hATRHm/XfR9u
	YfrI6pwc75jF1JulpO5ih4cvnPKHcOAr2GnTmsEWClM9NAAPCHmnGGbWYE6dMwsA
	e7wUJfearTXt6HKTlc9G5IKOd/6xa4xxjDEtvcNWkFupjx/GMJ+WYKhdjhZwgbqX
	6Zi4OA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1ed5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:45:20 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so606703b3a.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320720; x=1797925520; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PooSCbw3z76MXRKks3ckiCw62+LQXm8oXijqkkiFl0I=;
        b=VOa+9SiOMpjhpnC68nki6xpyC/lUDytCOKcJbBS2YMZr1NYOyNJzxBX963GTFEG68v
         2ADKhjmiHPwKJr7Mx6XRFjdCnKA1tcbd3fY92KnEy7bAnSVO87LJ9ZYTuNb/WcLKmBI+
         3HU4TTTnC9SHe+8y/ghuLCAR2znTe8yb0KJVA1Ywnse0dN2ghk3krT7G8QHy7TeeGV01
         M00cjBjyAYojDC6NGqDEaWyzsg1FwdqHI4F75BpFDP0xAIqibnR3q0Ls/f4/5VPfMKSk
         /tA3pANpJ1eTEklLG0KvA1yYbfoL04hltJ3Ojd9ldtcUYyuE9PoHfGsZfgALMOYJNwaF
         1BFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320720; x=1797925520;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PooSCbw3z76MXRKks3ckiCw62+LQXm8oXijqkkiFl0I=;
        b=JLrqL4PWmMWetlkqb66wiQZLQE/MmKhM5SC9gFfbRF9W/JPaV35ZDztSned0ATwxv1
         Nsuus/gwSCALWJ1DRvY584+1/WP2ofNNImMY0HPBrV/SvWET2Yv2FrqE3TVHnwuTXKb5
         +JVTgGX3PYiY7Jgx0jlwQIhtC+VIMSlnYOUBnp8kFZHoeDohsHRHxcp/rvsYGtD9bUlR
         iik2PO/lZxkezE1XCuuvx7CUFAN86x+a4+IlPNznsBFkhIm7FS6I1ERDp6570PPmDvPX
         TnCcLKJB9JztpEMmOg+GqK3GUsfshumkV8FR0bsm+1KrKD7kqlHGBZlJlYRlhL3Cx5XN
         QA9Q==
X-Forwarded-Encrypted: i=1; AL+hErEuUakZS4SVOmnoALALTWm91UWhqeU2AmCJK0RCTIbjoP9rr9AfhGy4CFDmBMFMypZOodysiEDceL8W@vger.kernel.org
X-Gm-Message-State: AB4q+uFCy228YIFJ7XyfSoib6Fae4Fyw2hD2JbVzqi3H8qcGCvGIEBBC
	/mNx/lW5F6eKm1tjpwV60k1+pAqg2uvCvdeaHcvf/NxDlABjKm6XhOYORWRFEXfJUiutX6mKRo7
	c6R3NCprAnAnzlSxO1jvHJ2GWSvFPbtuzxKS+4QdQps4YW5XmwCVQwr2kYjCYDl2g
X-Gm-Gg: AZFdTZfCC90llSEzI9sTMw94ccqFL5HUP1Wj+UpvyPThfx7DG7QGvYGsxuYJLyUKiGQ
	P0Outg0lzzRZFuZcRvA4lDh54wz0m5OBTrPWGsD5YCP7xCjlEPyg5EysAFHtyYdOOyyMTPEZ/EK
	xy4QrlfRrx3w9FGL74bJKnCvh7Vf2WlG6odN5IAEVi4nF5FHrv1A71N7k9fV28FgB7L8oP4/VmD
	DNRcdg0CddItW8aHSnJJu+BQ2OXA2/ngZVmLA3Sl8VdV2T6PNJNmpF3XGf9giYlRllvsL7P5/f2
	UWpJ+LJTb9mDiuZkLKChKJCILZGbLDOJQxqMG1krtghG17ZFCVcJFhzXw7VlY/1lxuUc9+DfqSd
	ylLyDa4xvZWtST1O3pp6GHCzmFpYgyakQPMBy93myAJbqLg1S8NaOlckP1GEcacr3xTbbLNkviA
	2Prqq2OPMEYnI9
X-Received: by 2002:a05:6a00:4198:b0:8e0:6731:e683 with SMTP id d2e1a72fcca58-8ef4f7e467amr1220945b3a.45.1797320720079;
        Mon, 14 Dec 2026 23:45:20 -0800 (PST)
X-Received: by 2002:a05:6a00:4198:b0:8e0:6731:e683 with SMTP id d2e1a72fcca58-8ef4f7e467amr1220921b3a.45.1797320719453;
        Mon, 14 Dec 2026 23:45:19 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1aede0sm1102775b3a.35.2026.12.14.23.45.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:45:19 -0800 (PST)
Message-ID: <4685a501-ff54-412a-b37a-a2c75ae3a5a4@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:15:15 +0530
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
Subject: Re: [PATCH 06/14] arm64: dts: qcom: kodiak: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20f010 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: RBRxlCuHOKx1KdZlzJAhndgC81_gy2sz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX+ncEY+an7HjP
 a9Syjjg64njW5ZtoliU6Og74wmSoOliWMKvhq87EpFWSFiK6ZfLBE5cQuYao7SeVVCE45y/9zi1
 9LBBm1vNDZ8IixUEwOFf2irRQIZLePT7fUEDBvbZxDDpAr9yy5M35QHy1sQyYX0O2oqzNIpxFVH
 PCEoKiT1uZM8V6aELsHn79INzIVjAv7vIi243nED0JamP4ve1Yo3D7Dia5mM+pDNWYT1hdBfGti
 D2PTvq4UoY+HmFfF0TvJjylaybiKKq0Om8dtlcmLGT+krY1l+eMw/renBJFdV6JPs0huL3EhRYj
 Gk5pVoW4XSGHWYCQ8OGBejxRNmqrwpiSdvnSe3OPGm+V4USY6iRjaEBY29K9PQw5z8JGYI+yjXJ
 F/9WiN7uWpZvkrsb29v9SsKePxfQ8sS2iZ5vi/kKtTCI/y3+fgREZciuwrZWUr3yG+lIaEGkPoS
 OBSZI87svqgdOXCYCZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX3cVakz/zmLi3
 Mqn9kPTSKUjY2YtCmEVyZ/cvTwgySxgAkfnJfkQ0FLtaMEf+wgF/ThqRyRpJtlKELq+bPPqZETW
 nwkry4U2pjgauTKMIxgMeDnIo3yMlU0=
X-Proofpoint-ORIG-GUID: RBRxlCuHOKx1KdZlzJAhndgC81_gy2sz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: df62402e5ff9 ("arm64: dts: qcom: sc7280: Add CDSP node")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
