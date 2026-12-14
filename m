Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251756;
	b=HW78urA/alp38KO9O7zU02HVOVfg4Z2hFijpd0/IvUoGsx5q+TSESq3Gl99UV3u7NmLy
	 8aol7JxUrW0TgQ2Ttj4LGO1t2Rx6ed8485EohTuv4+0oJ4esUaW/98/DBbUyNMrd1paw5
	 6wQ+Uogd4oyXi5b1BB8Vib0VmHOs3kR8G/Xh3liuJX1OGiH96Ps9jb7Iem7yRRyglGxQr
	 SLUaNUTgRhq+vuE71WL0kepGaXEItfZyD6nCGXKzFN4q8PImkZ0zYxbMQLfA6/swRYRzy
	 7AzU/FthMKzgist92NCBwG99nadgayixD7/Kvbxi8+6d3KW/8Rkx7WS4OAcg3wceLeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gid/cR4oHElOW8PpN5OhwSXh5cZ5DxSyZ9QxCgdeL8s=;
	b=2ZjzLPWthj4N+asmgJ9g42Ql4uyVRlwwcyzPecaxoe7MhjjvmXze8746w2eR7P+GPvGd
	 ExpqzS9tXPm6mFLnMT0FGdNpQLDhA20+Iq72jt/ouziepuO2iinPOybWmGVACxsnokGrl
	 wSZwmIbUkypvw0PUJ2VS1jAEAlYA+8/kFLo2yCa0R+7EO/u6X9eBnZvGzBCT/I6VUFxPO
	 cCZi3QJ7HK5R34CCSoh6l5vpZ59FqexT4dctdRzw0hNHECCoZYIys1EiNN0Hxdq+wyexB
	 QprBqypu0DiBpz87u65dud8k+e05zAGc4ZWH5MMZ6qdnzTvtpB/ajUNoU8mj944aBPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bhq0Eb88;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUBkX4SL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59001606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59001606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bhq0Eb88;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUBkX4SL
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHFNu1079025
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=gid/cR4oHElOW8PpN5OhwSXh
	5cZ5DxSyZ9QxCgdeL8s=; b=Bhq0Eb887Vk5SDNykt/Oxp0shsLi3BBEEwjMt+aw
	YOpONdsHs+MtM2NZG4wQ1ASBqSokh3D0MjAVul8VJmSHsC2xU5or0L+tjm3oeIWI
	jKVdGh11DllOkXsu4MqVjKwOCpriFfeIyG68HNqYGNFBWylIdfPJXMXgDL2Vs0Hc
	3+MF1mXuiB4ZOhr16SDfhq7u7Q7uMDhrRBMAr6oVlufXhBwZccUpRk71pLPUEV0e
	B4z0G2/nXyobxD46zNY34VYPjLUqJbGJUzyJKgFSXMhuFSJKivjvMMz/r26TtQvr
	GQUiKcsKrdbCyHibPhQrSGyp96FxIY+D4QlhL7O45Qdp+Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gra0y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:35:55 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602505b32aso6528981cf.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251755; x=1797856555; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gid/cR4oHElOW8PpN5OhwSXh5cZ5DxSyZ9QxCgdeL8s=;
        b=cUBkX4SLUn0BLVMl4KodrSef3AJZhZ5y0NCkPxRf3pLeNDRM+Tqt6LHtgg0qvAmWIw
         ISqbi6gVpVYpcqX0wUfy1nZGj6JBFpz2W/nXlneaa31GQHWDZYcL7fk7Y9IekBfHsR6e
         8Bv2gIuhg7CbNwV4sEAmx9H9faBr9zkZO+xSsTTd0xQoaPBIGtSHlgAHfDwIqecCNfgg
         fwkJC1D/2HKx81NSkKfpCvd+2jpswowDk0eDcWn5yKrmqolkIs5OfxZF1p/E6j2Y6CbU
         kk+m6/3G0l6ROP/VYu//jYFk71s6dntBt0vTNN/F0bwIkRRcLaDqDKICLoUsQB2kJHp0
         Lflg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251755; x=1797856555;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gid/cR4oHElOW8PpN5OhwSXh5cZ5DxSyZ9QxCgdeL8s=;
        b=Z/SnrQtMWWhQ/OLrk1w1uwPQXUeL+S6VD/UFsJWXu1/niRmFXLqxySavQ2K1utBzmi
         XMTJkTqIiQ2J5cUpFTUHeksTQCkxGYDFYjlwCm3NrhdESaSX6uYtcFX09VgMkoihq4YA
         A0oUDsLfIFkceDaWDQqQIGPigNfxZp6QfC9A7/a1SKAVCDxYSj30cnT9bP8l5R8fbuN2
         cZ7dWZokZLN1I/V/0E3N/X4twJkLFoPF659jSesaSdJ4IM2+vmoTjSS6uhEQ/hz9o4vp
         Yxrg1IOmdy4ExH8AXqT0yQkxg4QHi8RBfbdtthVHlNlapdPY+mqlaDX+3BtpLvXcqTy5
         J3tw==
X-Forwarded-Encrypted: i=1; AL+hErEbbD0pQa8gSVHuo9I5M/QqcIg4u+kQYUMgFLMO9lCxBjW1+YOVeyymLVt3KzUtRWdPvc1aDE0Auabf@vger.kernel.org
X-Gm-Message-State: APuU4Z/FVUgF3bvEiKwETHzdEFFL4QTboXF1j6zA/TyV3heNUd2A2p2D
	fJBs4EjDEIvLXuU2gxTjSvdWK6D0M4pSY8QkQv4X6Eg8mRyc0hyp612QEy8rt5qOZ1NdkB+pOQt
	UdqnK4p6EUd7n6zPSy3FTjZ18Yn4pBxEXpBrOR7kcm1+kScqq/SZlxtDsxEfKURQx
X-Gm-Gg: AZFdTZfnyK0cATuzKEVMHPMnd68MYLC6FB9tbFjG1gCIjpBNXK4DRAx/zyHdNEch/Q+
	75w3Nbv3V7Xju8uVIyPZ9TkB+jERry/Z4I4Nrza77tJUnZwaF+ke1txF0TbjjPgb5N1BB4eKuNP
	6mTv5z+7GSqz4dy1F5hn+3717afrjLsUUS40n5a0TcMkq0Csog+IYor7lrsuY0La00hb+lPCsdE
	Y4CXLyJlYeqUD1HeX3QlaAoHEkJaXDC8Sw/iLAJ1Ot2SdCIk4SDjC/HOrXuaraohiILoCzzWf9Y
	LUoknQBlCB8OJkI97lEivOC5UzIqLhmyajimyg96L2QZczgqdHE7X3s2HQfuniX6czU6d7bcQSI
	6uEuBga/xk2WHal7McWPv6cyDY355gZKKnJb7dFk/5L2YfoXnYuznzAvvf4oEiGrnxcqMs0Lb
X-Received: by 2002:a05:622a:1210:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55eab5e0de2mr118024611cf.69.1797251754616;
        Mon, 14 Dec 2026 04:35:54 -0800 (PST)
X-Received: by 2002:a05:622a:1210:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55eab5e0de2mr118024021cf.69.1797251753942;
        Mon, 14 Dec 2026 04:35:53 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm10074571f8f.27.2026.12.14.04.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:35:53 -0800 (PST)
Date: Mon, 14 Dec 2026 14:35:51 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 03/14] arm64: dts: qcom: eliza: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <dpwmixz6s6idkbi43xerwq3wgnzgt5fi3225gp3c6y4riwghs6@5tax3x74i2kw>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX7F/HlsWcTl36
 ovuZltyUQ3h8IJIWtDP+kpjsSxweEUKaW8xzIUhxp4oqkERRZ81ZG2PvkLUIqGGoPlL5S/RLWyt
 1J3pt5J5MGihljW5zVlgUw6XDu8qAkqxBBJN0DlveMEmYGHfyc9T7ccTc4r6Fpso2cHb5q2Qh08
 jB/3Wzc+VpzOIN0aH07Pi0aTFkQEa4gt/Q4dugZkNDTlCJmLKljot5MwUMvdRWigFdFFG8CSTa2
 PcQfyrrKKVP3b9zmgMvWi0tjgzy5EvZjcSg4AtrRhp0RJ5ivu0KOLGnCjdxx4kGx4UpFLan2pPT
 ro1AqmFmgjFejoHzxSH0dofvq4Buc16Gy5xkNiCykunFUVV22ow67fhPrp48hztECtFDjurBHdn
 69yS71gz2Jg2c3ZgmW7bUeejOOzhizc+4ZZMu7tLdBczccfuUHsLXQ7zo1Ln6OtzQJlGnOI/4Je
 SSyrjSIM/74k7eW6pmA==
X-Proofpoint-GUID: kmJX9OE971W7Al3ACZZgEUr73Eh8c4d-
X-Proofpoint-ORIG-GUID: kmJX9OE971W7Al3ACZZgEUr73Eh8c4d-
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fe2ab cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXywGs03yDp2JK
 Sq58jJcyFZoH9YOreKSeDd1S7yLxYPJ/SMwSKkwqDn1WxCyN/5FBXPQU7zXXhPUhuUgiQgUyEFP
 te2EUcEwrHXZPAxwTcG4xzrFt9Dunrs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:30, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 12d7f2067e9b ("arm64: dts: qcom: eliza: Add FastRPC support")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
