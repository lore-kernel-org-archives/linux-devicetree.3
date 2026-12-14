Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253098;
	b=g3LR6uwoI52teQD5ejRnatsjQbR0ka1oDQs/eD9yQ82ivaFlx5yVLJJcbpkC9+7JeWOy
	 KIy8BLRIud/s9ILbt/J1YkJI39cGmLbjI9TSjjAGCAchDy/rM0sP3WJzlcTWyIqH44MUz
	 JoaRbrZynP6H6OwmF2obrd14YkyAcr97CqW5w5KLrGY4bnP44NTs93kA5rJfvIfFVN/gP
	 eszO4/GQwqar1gqGM+ff4wUh+RidEgK9p9ia0PJwGuzmGJh1MyAJpHBEe2B46tKgFWrPn
	 LSh5HR1NUJvYc0AqpJy+T9uaVczQlzc9Mel7zk7cdtgwOu86NXyzivWHkBXgxr0/MkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IVO5nypTdPNGNv/ZdII7r4Vgbi37SO8G4t8qQh4mW5U=;
	b=HjiSgIQeX8Xbx2Ug/O6zesVX1PYxJkGFiCvwS3Cj3onp2So6gXAZnck27CPgvajL/3pG
	 /BkqjU4mJiwD2ZgtLIwrUfrV60zh6h0EubFzT0MviBo0G79TjwAC5HhVMKTJcxPD15pvw
	 UUaBs//vN6k4Rw0oREVceYc/kz78hxOGQ0Tdjc4RcH9uLr8021B/qFcgrlZ81PNhyllb1
	 mG0TrwyJnBAhW+mZLPVsb1q4/YGSfEFaHrcwi6GN2PiHA0jR//EsZynuYTJvP+q+L/XGu
	 eKjkNFqK3qII0qSFh8dOuFy8Knx5vgp7RgUYr1bKDm0WN7DorLvFYJIeObR93o2B/VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PJxRJvC1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPXTb4z4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22582606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22582606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PJxRJvC1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPXTb4z4
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHK8V1587455
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:58:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IVO5nypTdPNGNv/ZdII7r4Vg
	bi37SO8G4t8qQh4mW5U=; b=PJxRJvC1u1Y9n6tMPZbCKcKB1uWTBrCr3MsFAE79
	r6Ir7YdQobTaWDawE5BPoLPWJRJX0thXjwH7+/3d8M9rJbvSL/QXPilNG4lxZvcJ
	nvijWNVWKAoMOf1hBG2nTdySGl9x88ctiNm/z0AZkP/KCXo3fpcNuLI/UgPkRKFr
	goN7Yrtn9If+HSORC3o0exm3ZBcXxLsIQyOvtknw4TEb6SB0QG8H4vlAXpErGJlS
	dD7/vgE37axc/r5JQ26I2b0XCOX7RMo3SdNCcOEjJYyywv5ks2j8iFPOgcfAQo9c
	dyyCsyP3Aen4yOgULmjEBmJaQn2FU97crrOYhGG52w47jA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988m2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:58:17 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc10da5ad4so627101137.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253096; x=1797857896; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IVO5nypTdPNGNv/ZdII7r4Vgbi37SO8G4t8qQh4mW5U=;
        b=fPXTb4z4bxmngtlV2rETwQqE4AioQPu6gbpua6gHomQ7QSeZmVEN1cMgNqc9RogZBU
         0zzuoK9/ziilg5OpXScdlgGESGkvelUvTl8b4qSBmgAC4gZtefA2m+Webji+fDi1jFOA
         8yvWvJfnNuOwUlVZ1LXwh0yPHWNSUKYRL05L2WqKsbkPxkjsVlrE3DrVS92RynfdjKAC
         5s8kVUMndmAkXNFnMwbqOznOL6XW206SDggktg/ZlCZVdxUTK0QaC5hrs+nhb3Lsvp5u
         870rPnwWjfqoeZIuh1njzcQeom438TJRkNnsUis0sLhVCkeqvC9FmXZ+ulO4ck3uzrWn
         3c2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253096; x=1797857896;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVO5nypTdPNGNv/ZdII7r4Vgbi37SO8G4t8qQh4mW5U=;
        b=nufUVqBPNFKJooPb0Do3TewMDd7a9xXudYvKEElARsdoaV0pI3+SVSiaMOZjPTGIFA
         HYsC6fvfTp3dVtSUdivnlelZ8h39pVPBInZppa9eHi3sLMZrZoGCKe87Ho6m08QDI6dN
         pZLP/KU29Dzs7YTkINVvQEQ8yCqYUrZWbvk9vQ04tjAr38vejNOwwZjBvDsHvk3d2/f8
         AoDSusRHwT3+BhETGyrnlwY8z82v+YeLM7VTF9ry0FQXMrFmzdCQEuxpp3Y0mH88P8fm
         NtPY85yt3ekz3U8mK3uSpwkTOp8oxB7TXbTnvfoNvqbpPFWiixb5UDWR9n2ZXL3tu5r6
         EAeQ==
X-Forwarded-Encrypted: i=1; AL+hErGAa/dgz+r16qjSp8um8O0zol4YBLarvHCeJaO8qIXeRrYHrkwUXcXTaDoqUOlzUwzP8H/Mq4dJCLw1@vger.kernel.org
X-Gm-Message-State: AB4q+uHq6uaxoJwq9bw42DXBvQyXE3olI5FzBTunnWN3cuGQiALjIpTN
	RXLt+Qalg4lOPUsIaJQQREIWBdBill18X2fJ94Rt7c1CUGVI0r+GCUr/9lHInnLpf+gVLJ9DD90
	AYrEBqqQVwWEBh8vub1wN0lxkJGk6oqrzr8BVxM9nrXY+Akn4zT5IIeCQWSlNU2t3
X-Gm-Gg: AZFdTZf0ytgb8U2AQ9eeh5Ghq0PZ/ZC5RgOvvHz747C1Dk/lZuVCsQUQpCZjsOl8js7
	64mGqb5J4wlzapKVNpB/ZhhWW3jfGv+yhc8GJBuUoCrPIKJT3CQ75qZCXPCSMpt1+4/TNDp9zYb
	AlHyNaKgGIv1/2J/cI9Nus4X+Yl/GEgzEhqpqQuz4KBeZhtzd04g89TgQb9GXHc/er+sLZHQT6o
	XHQ2xe7K/DuogoRSXEyWP7qT0ysx7nm/ZSPNTUvLkkvWeScbgkpySiQ69k2tCtscxxJHnPBW59D
	rwLNKRGJ1y2gtY0iH1hQ8DWxKqsd5+RjuFavZsLKS4SlI99+j89McW5zXznBlWlYGf8Ju4gKB93
	zaiJ/7lHl55zSacn15NqKQtlc6OCyRBWza1nqEZZYY17wcNC0xDH9W4BiOKKieS8x7bHFxD5R
X-Received: by 2002:a05:6102:148f:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7db8e17f96dmr2873905137.33.1797253096163;
        Mon, 14 Dec 2026 04:58:16 -0800 (PST)
X-Received: by 2002:a05:6102:148f:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7db8e17f96dmr2873895137.33.1797253095525;
        Mon, 14 Dec 2026 04:58:15 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73add5sm10439682f8f.57.2026.12.14.04.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:58:14 -0800 (PST)
Date: Mon, 14 Dec 2026 14:58:12 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wangao Wang <wangao.wang@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/5] arm64: dts: qcom: maili: add iris video codec node
Message-ID: <6skysjznevmbextzvjcastjy5sl666lgtmujsr7uoi7mv7jxwl@qoog2rvdwtt5>
References: <20261119-add_iris_for_maili-v3-0-d47d047a3f7c@oss.qualcomm.com>
 <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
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
In-Reply-To: <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fe7e9 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=PZS3lQ95PdVc4097KfsA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: uJMpHBGPTW1MIE9Z9_dN5K9muEfubvnh
X-Proofpoint-ORIG-GUID: uJMpHBGPTW1MIE9Z9_dN5K9muEfubvnh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXzMTuklifLN+y
 SAMNDlhJCAbZBK78OPHJOzUtMXa5gL3bs8hwYNTlmEb1LirrWbRF7yjEBRVpC7RutH1SHNsm9VJ
 IsbwQkkcnmv8iD6KxZKcirExGIUNWCV0+S6tX0/cLplequjCNZoDSjy1VggwvjqHVdFVcwUfR5P
 SGaR83kN3DBoQ1urmX4rDZmkwNbj2d8bbWu1QGfPe0EeJWr4k3MzQeZsoJWWp6OaG1gXXvcSc2E
 azTx6YUT/fbdG19P4QdA/KpJrC68XfhZ7uZWjcP250IjA8kPZW2l+XLg4Ussy9AocrgOENHg5uu
 Y6QWLJ2OVzgTyG82n5lAgzjjWg16E9lS14gWa7+rF9q8ml3bIM7uY+kgWKdwKtUgEKJtboB1lJP
 EnpF/7hy6u1HJJ3vQH18U736NtyAso0Z3olHJw6bCLI1IqnZIO2ArCbL1WtUmX0wKevzJq+KREn
 Zm1HU2TKxWdYLgbBxSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX7zCwpJt4i1Qq
 YdoGYz8wekWXtc4b0WqKZBDynIzDPpXu59PAFkVzDXh4c/KlTl0MDEKThMUk/rkJ3D/FgE5Xs/4
 Nq+Fuh3fkpUdGiIJYk+UsdabsaBMR/8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140051

On 26-11-19 13:13:27, Wangao Wang wrote:
> Add the iris video codec device node for the maili SoC, describing the
> register space, interrupt, five power domains, eight clocks, two
> interconnect paths for CPU config and video memory bandwidth, IOMMU
> Mappings, and the operating point table covering 240 MHz to 1000 MHz.
> 
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
