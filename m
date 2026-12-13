Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148960;
	b=r6d70L2xns5VJfUlK2U9NJaR7ll3KlrWu5cHOA9zRXYswUFDsNiaj5GaBLnBraNRJQfK
	 i1G6H5f2c9numiu4gd+bgwOxP40EhVp6XbGgy4FHS/c716w3iHp/SIhTx/+8Sq2Ey75Q/
	 XxDh7P8CoZbPFq+f9MJE8JTz3ik4ZZNPWlhEIKismUgYbLCWJ7mGwPTgtejyQCkBxwCuN
	 x1bj1HlJDcHSAi1JQ9tJzvzSumvEvS2duxjLiSshj915lClY2YVG04KCN4IeouBWNQit1
	 qEcMNgZRFm6c50l/MNjmbCdGh5GeQzSXiNuN9/Zz2vUw2Hndxbocm/dvHCtFxUcj5Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Nh/ZsovaoWTR5RCJagjQe2lQHerCdUmMJp8UWbcqsA=;
	b=l3kx8dLA1UlwZpvxZVP7RaoaBHBwO3Y7npc03fw30uhW+5E9OHLJm0a8QU/ym9JGm+zi
	 3LJIyz2lsyMnQ0jiIOXeSiU3eqjB1CAW5Nki8GtlfeRwJ9oTXjvZqTFgUMVmQB1mLTd8z
	 agJf7Ifqb7WWRMFt6BVPHDtB3Y1Clzd8o9qtbTiUBfjDAN53N+tSBKNmwC+huDQKdJSb5
	 6jyodkdIWuTbfrBLpkSO7avq+mG1T/Wcf7fk8fdp1u5YLzBByyKo4KxU6BeblcpGKM2jt
	 kzsXzkIpBxzlqD/CgId6rFmIgVVCPpTbQY3m84rCe3boePtptp7FYfPhphKMcZ4N17A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HMfCN5k7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8P9A2Xn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DEE606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HMfCN5k7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8P9A2Xn
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaY6s2188448
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:02:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5Nh/ZsovaoWTR5RCJagjQe2l
	QHerCdUmMJp8UWbcqsA=; b=HMfCN5k7p8OVOAI1fCg4nNB7oO1Ysg+N7KEt8tH4
	Cfv9vf0ZwDAXSyIDWP6mYx0+st3u+pglQzZWka6sF6+bILSd/1mIElxDlrNHOLaP
	O+XtSot5XpTL2aS/WhYXWTWJBgyAnlZagBhXVtzIhcu7m4iLJ30wrAiSy76KoLgY
	4Ro6vcmQ6UO1xRaRKImyXsUZM9szTKruZGV1JG8QMfEsFqYqPRgmPseZo2Ys3icx
	fVbq4wOnA8c4Hajlafd9aoyW+MQT9LIKmScDReBM7Fijtpg8DntxazYxQjkCBhnS
	V1CuX6ZtRQnbS+nxhUZvOAlY8A2wbOidrRTnSGfcXGiWiQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq28qr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:02:38 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3192743eec.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 00:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148958; x=1797753758; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Nh/ZsovaoWTR5RCJagjQe2lQHerCdUmMJp8UWbcqsA=;
        b=Y8P9A2XntrBp/fWAQbDiWXLDsew7fKszhqwX/nMJ/9JZ6pGtb2w8jJKr6vWSU0avcV
         cAghYqtCxg0sQlRXK/+AQHG8/dGEwK1oYPn2PUQfx66YH1AffOJhj+bqhdpVe6P/octD
         STZbnt5T64Fjh7pwQXlBYaQE8liZpsR5TEgSFMDFlGTG50E/9zkB6CNKeIkecJMjwgtl
         2ul0bP101+/4mUWU3dBht0cKzQ442747Z23/gItG+n9a7s0cRRqVpaomSyS2SyuDwT7O
         Ed75iHuH0KoFvqLx9ipWdxCxzHnn9Ob9XGTI80zg4Bp/95GdaTVEtQDaFvTaEiCbSwE6
         eV2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148958; x=1797753758;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Nh/ZsovaoWTR5RCJagjQe2lQHerCdUmMJp8UWbcqsA=;
        b=oxbzNBLHEJrnA/RxtwItm/QqSBw1Fe1mYOfIuc9oCAJF2IYu6L5FyL9Ps8EILN/Itg
         mQPd2nrNg5Z1IhUFdzyL+qmtgRkGbpNdN+66OIFR+Vswzz/AS2/vIHtqAtu55FNY6Gs6
         rzJ3tRx5iV41dPCuYHpqpeCilwOHX51v1MaKXoKEKN6IhNgBQYP66UAoElmJ6rT8dvo/
         zzj+ePI0UDNkEAmGYGGbvhbukVGBBDnFFQfG9VB3vCgAAym5DH9G6OQMIJclzDgbsgGc
         bGNmnJAsKBpX3lKn+G5pphyQ7HktFsLcT87VeA46NLfLFpiphpenmy2Va3yd5lOMgZRY
         4k0g==
X-Forwarded-Encrypted: i=1; AL+hErFntgnE8mWWWnupreqXppiQPpS2fAd7qpNNqQevvU0Uz+mrXndkvoxdCbU+1JqAzorgCvDrEb+N/h9w@vger.kernel.org
X-Gm-Message-State: AB4q+uFE8TbAorveS0oC38M3KBhUm4UC4oPMiKkon4IO//zePUqEJwUp
	w303AVxJ5i1jD2BDF1qJSsF8V74IpDBOJiXFIv9sj3RLxSrajPIqAJ/ZBVk/t6BIgxm2SUYGWN7
	5ZIiUaCd91aSoJbwsfqVQVHjAserv0YmnRdv8e+y7AUYEzK7jHT5Z8LBThiD9NFSJ
X-Gm-Gg: AZFdTZfYChOV+OMy9bnZIyd/gOzLgJJTU3Goek6FzpvP1GtMaWY0Cx85C/S6qQ1zeJx
	H76pmBADP1ZDVJ3wW/WZsCmN8EveozUyxbczCQ44lOLdhJ2U3EX6ddoRu2SLo/SSHpK87Yu08Yf
	2SDrnoJowPOTBa9K4cu4GYzsfbPtdQ/fcQ5eIXASw6BJLpmQWlnduRHaDOPWUfdP76aM0xajjw3
	G6F5l+iwungUvrErNsq1+VUmbhP3CbNobkHDxVQ208o0KI7gzqdLMyzgpvv9Xxn/iHeiMVaF6W/
	5Wp6des1xdebAawmlOHlWkZCaI+VcYL/ERHnOlcfaBB8ePuGt1oQfY4/LejMzpsr2yzYFXObmFo
	12CyAgpNCqtg5ze6Y/EIxAwN1MiVD5d3KEUSShdFtGm5RXt2L3hXf5yVq0k362yYEMOhmXnpsnA
	dTFk2NexqfenbjQ9wgNb1J9FUHhQ==
X-Received: by 2002:a05:7301:fa08:b0:387:7179:2219 with SMTP id 5a478bee46e88-389f645e2e7mr4552980eec.33.1797148958093;
        Sun, 13 Dec 2026 00:02:38 -0800 (PST)
X-Received: by 2002:a05:7301:fa08:b0:387:7179:2219 with SMTP id 5a478bee46e88-389f645e2e7mr4552943eec.33.1797148957522;
        Sun, 13 Dec 2026 00:02:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm15093665eec.12.2026.12.13.00.02.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:02:37 -0800 (PST)
Date: Sun, 13 Dec 2026 16:02:31 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 1/3] arm64: dts: qcom: nord: Add remoteproc for
 ADSP1/2
Message-ID: <ax5RFxPRl2zOBMwU@QCOM-aGQu4IUr3Y>
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
 <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
 <e6bf5680-24cf-450c-98e4-cc37f891e41d@oss.qualcomm.com>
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
In-Reply-To: <e6bf5680-24cf-450c-98e4-cc37f891e41d@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX2/NmiapW56mQ
 Om+SuNloX6xGwXF8EG1KXAAvPYlEuEdXJv2QNpPG9IjRIhdLMOPHjUY3VojTxhWnQZ4vRhQKIAz
 kDDkJTYMaokRuMbaK41weMrCET/CWWQO78kCUVuOYkpA9ctE6LClBDJ0p6gmZ7R4W6RsUSeWiym
 cGUjkGD27qenp5HTY/9iw+O62ADwVxZyvxhvP762ZLXQWUKaI+/RAa8Tz1WJH6Kj38oMjhbm/QH
 lOpK1ZeKR9zZIHG5OpJqbgT2TwYSq/sKXHeNB/Ck7s2isyBWuys1P0KYoMalLpl60nhZeS22zbY
 zq5bo6CpcyyCyfnB6JDdlUl1ezPyjtOeev1+UhHy7HadYX4+k9NbE+5psP4UJFAOSortvXWEyqd
 FkNTyivM/8zJI4mfPl8tztuZAxd8afkcyDmFBvJG9id416+cPragW3sz0vil+iBbFFnWYYZwxzK
 jmrGLz6m2Y6Wpb1p3Zw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXwI44k5kr+Lt7
 5inW0hYTwdJhf6XZru+nxRqLOqmAVinrUtP+3TCl4xhikVx1BQiZxriiJyhoVBzn8C5xzcaWc22
 tJcJclqc6VUhKF+qeKyE5Tz5AbzTcCg=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1e511e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=20iNWRH9a0QWq2ZyCyQA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: ilHM7pP5kAOPq_XuqcQscywLpUBjXSR2
X-Proofpoint-GUID: ilHM7pP5kAOPq_XuqcQscywLpUBjXSR2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

On Tue, Dec 01, 2026 at 03:34:01PM +0530, Ekansh Gupta wrote:
> On 01-12-2026 14:47, Shawn Guo wrote:
> > +			glink-edge {
> > +				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
> > +							      IPCC_MPROC_SIGNAL_GLINK_QMP
> > +							      IRQ_TYPE_EDGE_RISING>;
> > +				mboxes = <&ipcc0 IPCC_MPROC_ADSP1
> > +						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
> > +				qcom,remote-pid = <66>;
> > +				label = "adsp1";
> > +
> > +				fastrpc {
> > +					compatible = "qcom,nord-fastrpc",
> > +						     "qcom,kaanapali-fastrpc";
> > +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> > +					label = "adsp1";
> > +					#address-cells = <1>;
> > +					#size-cells = <0>;
> > +
> > +					compute-cb@11 {
> compute-cb@b also keep reg as hex

Thanks for pointing it out, Ekansh!

It was copied over from existing code. I just sent a series [1]
to clean/fix them.

Shawn

[1] https://lore.kernel.org/all/20261213075441.37369-1-shengchao.guo@oss.qualcomm.com/

> > +						compatible = "qcom,fastrpc-compute-cb";
> > +						reg = <11>;
> > +						iommus = <&apps_smmu_0 0x0a0b 0x0040>,
> > +							 <&apps_smmu_0 0x0a4b 0x0040>,
> > +							 <&apps_smmu_0 0x0a6b 0x0000>,
> > +							 <&apps_smmu_0 0x0a8b 0x0000>;
> > +						dma-coherent;
> > +					};
