Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251892;
	b=1Fs3OoOOpois7NEcFTiYmtl52S9PvdpgXYf6/49UXJi2yXPIxC4P4648fiQfFhzJ86//
	 K/MZVX0m8WI1Cr6ZKYwIM6NF8eGto8lAdZFLrUILaXF6UqOhShoKYhToUQDUBtdVZumLy
	 4iwPrV30i8cNhdG621FRmIJe+JjRNySsa93NgSW03XQ4eQAeJ8YHHlX5WXkp/uaGBYLrx
	 7XeauIontxlQlHyjesfxZlzAyVrKkOqUEJHk7BIaLFpqG+URV4qS0MB0a7EnmcvskuVE4
	 9/6x9AfScFRAeuHrr0EowtBc7AND6SNf3rrnmPbnmbT2MujJdC9KkFN4878mimGB72g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UVDyiaPxuFI1bE76SPFvRHEBmQVYRutIsOI1ltgLb0U=;
	b=TuqcffYHAkRAkWRISsalDDeKO9o+EenkslWKSxGhGNZS73vSj70SJUbZVkAzeMOwk8Rr
	 9midtJAN3nrH0NkmwO6qx25gjOveYTne3LERe2Jg6hbpGq0eMPcVIOA7x0LvDbWN5IOYh
	 xfTnmTFK4FwQogG1wS/S6GLOIYCDng6iGlOpdq9/D2wMP3XRoxckyaG4xUjWPIuOJvrUG
	 0lXGzFLbXygzubrl06AuyoeT3oIE+O6Z+LXktuYzCdn0EEPxgNNTUp+tmBCWSgtDf67gu
	 wKm0ZmdYFpfJ74yVkliuuaQFbKR8foTAvYtKwrvt2T4PWftmZH4l+T3uxaugxv0bxKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HeupX7GE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HdbV8OLr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1FD606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1FD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HeupX7GE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HdbV8OLr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHlpl2785407
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:38:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=UVDyiaPxuFI1bE76SPFvRHEB
	mQVYRutIsOI1ltgLb0U=; b=HeupX7GE081BpmubJRvM0lIEjEU4yxkTIdSsTK0O
	VewMt35ubBOvxXQueR41dNwSrVGKcKmpkH19W5GLjo3SgbVkdvyFrboi6nrA6Yug
	YLLQoYxP9KUB4AkzgmLiEOskSWW3UcV2rn6UfmhhcbAbs/h2nU9dugHnUYxPN73M
	NpfjR4yyDag9UuE5XdnCRKKiceMjvZ5GD6tLdleHQpuScXYvMB33mX+bSJG+S2iR
	4bZESPzMZX/EO6kG8+x5+Dso3D5JLpLqCpKyIRRzDOw+kutdGphIU3QXwzm4FeIQ
	Xd+mdqpjm6TThRl5JCX5aGqfbYLSI1dBHSQLVzfr0IkOeA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gsh8e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:38:11 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363b06bcb2so65712241cf.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251890; x=1797856690; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UVDyiaPxuFI1bE76SPFvRHEBmQVYRutIsOI1ltgLb0U=;
        b=HdbV8OLr9+bW4CQmkzCLFTesj9mkSWe6zMqhYHG4I1Byfq6zABLhKKy19nSfEq0YWI
         YOT3dLmgwslwIJaQYGaoaU+eiuLRYleU8Dpv4CghBC7y44AYbnO6bloQTZ3e+iHS5ve4
         sBLJnS/h7fjXc+aWsJgSS0lPNhZacN9iLL7u8jMlLSD3ddiC/cZI7rZWIbvL567ce3RF
         EJLjHpxsPJ788qynrurHW7Kka1Dz5dDwYUBbplYIC+JODkmDkIpxIpRUEDQNtw0Y1Uq7
         jJ70FGNmQ//X7ek4TZI89G7nliI59BZfC0rfp4kOiyO7kC+CMJN9MoVENlC7tiYG3u3q
         nwRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251890; x=1797856690;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVDyiaPxuFI1bE76SPFvRHEBmQVYRutIsOI1ltgLb0U=;
        b=yMLIPUlRAVMV1WxJD0TYsNXQYi4PIh1cPOnQPWqI628tppr14PcMOBos+lSXBYNEK7
         cESPxwsefej75mNYVhSLcPzt8kO/35VEvbGXZJiRD9c1lyLvIRPILH+vHwVtmT84407v
         NUdE5STnx4iIKiCt5C1f5HdcV3LIjxXCRMb0eUwBma7/B70fFRwqPPL+jjVvV0roqaxk
         zeDc8CmICGZXr8bN+Sl7U83PC8WFpPYj4vznI3rqO3bc7ZKSIUQ0B3iua9O9j2WNV3k7
         xATdG2+4RBOJA5nNZj5PRZeIYe7ws4/QokDhNWMdXs0w17yd+vDSsHFdrhI9PuJwSchH
         nJwA==
X-Forwarded-Encrypted: i=1; AL+hErEknTTw4Bv5lGKpjsMjwHGOEOYtrO6zUMoKltSyxmwiSfOFTxwiFvztSSKxGgf5j3TpjJKPWFmbvKgf@vger.kernel.org
X-Gm-Message-State: APuU4Z98ndaPXVxWRyTrhFRHr0Yqmi6tw0+2qbtf4G9XkIbVXkCX0T0+
	4mPK096BCQ2lMS3/hSNY92+G2BkHrv6xFPfErH3y/sFoanejn+01HpakwrO8OBA3G03A/OXDp1d
	bxzwBaI/fOAq4A37rAAVBK/X92eSrfxs1jKJhcMvTXqGLtDpWPX1IAb8WdBozmkUiDBUTv001
X-Gm-Gg: AZFdTZcEBU8xofS1DdztPsetutqyYDjWT9w7c+Uay/Ej7O66b+FSUr9rGR+vLRXn6RA
	a1u4P5G5+9lcEBU8o+0S1BCkrbJWGZJBiKJAu2bD9k4GRRNMzuMO2RFdd6kCJbjEEugja6mJENE
	yn9PFssclpM8bxLcW/z4uzh6l5Yd/baDD0Uu/91FLxbSLZAmEx7F8AWlNXXqSxq1XqmeenBsQVq
	tFlv2Crc2cayJwV5QyIMVyQE++/gYiapJa3VND023fBOeBwT0vfbzFYCiPbmE1X4mmwCAAB+6LL
	fsVUoy5NvRsFKngB0m0eIty0RXBsqzASj9zZXq0fN2pvpzzfb13Ok1cNd8CGFwgex3NRiykQz41
	CYJjz7Ppl+ceiLriGAwVRh8zl0B7sumOrAI558YBS4OQH9SdoU+x/Bb1aNHgUiPhnIharPFjx
X-Received: by 2002:ac8:5f54:0:b0:55e:c53e:6b60 with SMTP id d75a77b69052e-55ec53e7134mr99033801cf.18.1797251890148;
        Mon, 14 Dec 2026 04:38:10 -0800 (PST)
X-Received: by 2002:ac8:5f54:0:b0:55e:c53e:6b60 with SMTP id d75a77b69052e-55ec53e7134mr99033071cf.18.1797251889452;
        Mon, 14 Dec 2026 04:38:09 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8000526bsm102961975e9.5.2026.12.14.04.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:38:08 -0800 (PST)
Date: Mon, 14 Dec 2026 14:38:07 +0200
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
Subject: Re: [PATCH 11/14] arm64: dts: qcom: sdm660: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <3gvkzgzwanonh5yynrfrpzk5wpxgtgh53p3m6gbundh7sy2aqg@ttq5gismzkby>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX3GRK/tPxPXFe
 70OBtAt1OjgdZce8po7y4Z+FCvH8I+CLHFBFy5C02b9Q7frAf6MKucdmyzh694m3kXkyqGDUYgh
 Qf985z8MOCZ5/mx9RTJ9NMy9ljyMRyrcYpLVUzig4La8FXQjvFoKBQ/3BCIihGQElK1pPlZy8A/
 I+HUz4lQi8U6D613c7lOi2QfQ6X5w/7o+zc1+Sq9F66076gVb71jmI21rtX0cuq8pEhzTnwWsnf
 /0URJUK13sLRFoX1PAIMkqfl4NP9EkounJirDFApfcwCzNsGHUtNY+3L3In/LapmxzVIvvQAgEh
 /paO7UqI1P2wNhU9k5Wd+KfKNHzvzdsTZNF+y5PjN/9JhtiAldw2VVsIab4lTa7G83krzqJgrga
 5i0/tuA7w6ePYrKQHiNiQd7z+GzIvm8IUBJ6TX8IJ6rpuynGwEXfrJ/2nzbr2A6POR+h+KCHMDW
 ts7tWKZOXRAmg+sgksw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX7FlwfAv76VJG
 RPMsP7y3Ue/wV9f8y5FrvhxgVzDGvMOVgo0IdMJXpfpdwd3mtapdquxpsU+vAjhzRq2J4x9s9WG
 R34Yy1S8HT/UvimjRz9tufHO9IK3hqE=
X-Proofpoint-ORIG-GUID: 6vTbsbuZBlCPeSzok1AwCMp_6w4q-AK1
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fe333 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: 6vTbsbuZBlCPeSzok1AwCMp_6w4q-AK1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:38, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 708ab9d3bc5b ("arm64: dts: qcom: sdm660: set cdsp compute-cbs' regs properly")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
