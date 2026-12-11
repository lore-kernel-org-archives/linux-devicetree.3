Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994436;
	b=B1Ol35KEvgBZF/FM9DuhfNahDAIbXnlrdqJEcx52p5aQjbcoEnR6CDYdCsSP/7l1/bar
	 6UPOEwIGuW0DFwaVDcXzc0YGShFOIQyKrsdUmxPzoYrBAFrQNS4k4fHonqvT/ymc9uqc/
	 HAjG73ktearF8IXJ1ujkEDxY9ysF/GNUWut6mEhweuXgR124Y5ipGHJyZygFpP24s0Cwo
	 517AvCRXbFcGXJ8axs2CNrAuOHtdqPoPhn0D1vUy0+B4S9m6VcHuSRGvrhQVWHNRw5sfq
	 pkGRW81iZH6X26js2iSXhZMU7G7GBK+r0wZU9BBwkveJLZBlEsPmNR2yhk3gvMcA7zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F6hDFg8zkKA8jaqCtsDpBjrss7eOUFCyATj7mFvwTD0=;
	b=qF7r8zwHswDuGZjxtHEQeQQaasOnetaxiTa6eQg2GdhGF1nTFbRgo5oy/owl1l1lwt9G
	 8mi7ReEE58QqyFBSQsKF2cG/JN7sGFd+QCTs3PZ45sPn5XhS9VncbLpyxNIyCcw7/2IGh
	 tvr+H8z9jEFah4qJZ49EOEhoKfLBd59CCjo0LQ1M8kP449bnkTskqCM2kSQM/IKpCbp3q
	 lOC3qI26glERbz2mSBw43pIQsEK1jxBonbh2fCW792jELtM5tCWSQnfpnRbjuTmg2Kib+
	 vnaPWQAJDgzBa5WOLjv0vX19wiQGeAaKcvAr7joCNl4VogSeFCBesjI89DY2hEMPR7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LW9LXcmS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4mPD4rn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADCA606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AADCA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LW9LXcmS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4mPD4rn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8ppXK904673
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:07:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=F6hDFg8zkKA8jaqCtsDpBjrs
	s7eOUFCyATj7mFvwTD0=; b=LW9LXcmSnf7x+R9nHzh1/L6Fp5oNiSAPj9t01Yb9
	A78wcnziVgGBIy0uDGIKEXsUhMk7+xgwzqunImBRyb7gl3HYEbNwRg7VhPXPckYz
	b7AxExkBGstb3Lt6rwimRU5q+cY3pCHuBhnHsyAZ6Oqu0m6gjG/OsKz9KtT0LIFR
	+5WecSos4mqowqyQM1pLddXATLZrryyWFEyokwv1KOMLik8BrMpQlryM2VD98BDi
	a2lftLseIbT5244+q/rOWNHF1OIRA6MYzMe+/wYRuLvV21nhC48TxxweRT3Rt41Z
	5bTHbOxhGCDFoKIH40dw8Z2uwIzoJdp2LBfrGjJf/snZog==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpag5w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:07:14 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so74877241.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994434; x=1797599234; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F6hDFg8zkKA8jaqCtsDpBjrss7eOUFCyATj7mFvwTD0=;
        b=D4mPD4rnf0zNgWc4H8cpTbRcKtidLrfibVhgiJKYdU9fLXPAKjzwNCu97KL8uV9q8A
         ClYhgb2qagLSR5cJesOtGLTsL+Aa3cy4CYh6i689f0UAQ8ufPMNPTPN6VTELg6QBJpGS
         C8jjBiNXcVpxigbNlr9msJOk6zbwLgOK+spYYSygHLbYb4/+kNLMniyUbkYVosP8xnSq
         eD+oQVQ7boKRtcfsb6wh+pUTBFdo9o8+4aPwkFmQnbLduXDwwlyYgcn/NKCayeFvtBbw
         FKTDSOhhrXpmuuEWIzmAJ9W1t4YSni+ufwvM+zgHvtVkDGNxiJtF9mhMc2IsFp1hTOIj
         tyKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994434; x=1797599234;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F6hDFg8zkKA8jaqCtsDpBjrss7eOUFCyATj7mFvwTD0=;
        b=NDeX8iOPsmC9ocDxH40LMdkXB8jNLHJtbYgoQhFN3mxiqzL5l4y0PFipiqS9ulzfYZ
         b+dfHpYa/jspWXv6Dt862lilwxCgQHu1qQU8oKv9ABfjaZGSwt6BbJr94wwFlXidCMb5
         VXFIy4Xyc0toBXhGyFBTh0sxD9GE8oL1dIQE4NoxcSA7Bm+AUX85M3oVSEuMGd68PR+b
         ipcdo67Cvp03mY6YlSB7yX1hcJb2K1InQi9jGzKqHn5H1Julyzm0zCQbQ0SQPtWX8WoP
         idyC53I35cWgvTq++mY/gDh7GCpGtPcAftQSsqN86/9Ule+FZGXhZerUpjQ7vjyaQkV8
         4bqA==
X-Forwarded-Encrypted: i=1; AL+hErFp4zDpEL2KTH5XFVzPI7ETEReFvyMwJ8l8pdY0XgjsPFGf4IQ34r4W678fk7+YzSg4Pl47hxHhYmAl@vger.kernel.org
X-Gm-Message-State: AB4q+uGHo6Tn25Ba2pQ6g2eisrO6aEuD34T3Xs55XRSISN5ZNELEe3op
	GNzqqcv+wXD/7SXffvgZO2V4CflQAvFTrKxi+/WzWrfhiYgpA9Zj3bLZxYoYx3SYsBaZfI5gymV
	lGPaZ9NveEbMZA5jLCPeQBYRSKHsxrrSI4TNyTd+Kwk+qduEBWWcIQLx7NNjrb5ANa13ax5ly
X-Gm-Gg: AZFdTZe6A1FDlT7nexmHQ0ulRq5oggCqPaSi6bfMPIReg3DrsqwgH6pMb4JPCqANX0y
	6WOp0+M2yBmU3tDcIdqCZ0B9Sbt/hZsqJi2VwWzJpAx2lHQtwJBDdJWzyW4ZiMxaeuNWHbDHypo
	stxwVPaPiWvO+3wlAX5aA2NYgjiWOSQ2sRPtErpNCPs5q6fu66pgcJbtLO0ZqkfP7wSngm3d5v6
	PD+rHK5ooboAnAa2BCZKnlymPwKqEpCoJvleBm9ZTRbCLlUNCXrYBnA5yiwjDYPYhJ1YBdWNHTm
	3EPbopBQItx9m2kCPbiio0+kG5EgHFNbsY/rYAXHrgkyDLr72hMmN5qhggFsu/AbpTOgSlcMLE0
	78KUHDEFNKo2cECJTlXnBUroDDtH3qnzj1z+DR/BD21zBCtSF0l7k7fyI+mTHl/9XV7cxt26zDg
	==
X-Received: by 2002:a05:6102:510d:b0:7c1:8aa5:36d6 with SMTP id ada2fe7eead31-7db731d3d30mr2096095137.11.1796994433694;
        Fri, 11 Dec 2026 05:07:13 -0800 (PST)
X-Received: by 2002:a05:6102:510d:b0:7c1:8aa5:36d6 with SMTP id ada2fe7eead31-7db731d3d30mr2096065137.11.1796994433139;
        Fri, 11 Dec 2026 05:07:13 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm54708735e9.9.2026.12.11.05.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:12 -0800 (PST)
Date: Fri, 11 Dec 2026 15:07:11 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: milos-fairphone-fp6: Enable GPU
Message-ID: <mb2qmtjszkr6th2jbmpqxuvim3axrbgxnoyi5we2zo7qgawnl6@ass2qu4tlsxo>
References: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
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
In-Reply-To: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX/N/GvqnsPbqH
 sir71vBtdaTvWN9pP/IwC7TB2EnxkDVNMk7jH9tWRvA5MuaxCIP7jrSWYHVuYRlTnQHds+x+WAI
 KBAjJth2ejXlUU+R+KxtrmBEB2BHu9w=
X-Proofpoint-GUID: n6vJ907sEUP5qkDQ0RbIkglhfOVhZrg_
X-Proofpoint-ORIG-GUID: n6vJ907sEUP5qkDQ0RbIkglhfOVhZrg_
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bf582 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=HTkqJST8Z-aRQ7syjMoA:9 a=CjuIK1q_8ugA:10
 a=AYr37p2UDEkA:10 a=TD8TdBvy0hsOASGTdmB-:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX6ukZ00aNANVj
 z8m0jbX7eE8j86x0Pf3cYHC0lRnCHKUCOTk8WRZO/OfbGBnO/DHNcmSf2yt+jmhJfzSeXNkciVs
 Fk5cUH7+fippSt0C5nt1xxSCipyJkJrzjDWHf4U6yfSlQ7HsAfTZP8JCy7sASieegqPACb7SR7o
 +P94lNEhxALYS9rp/P7dkzbDob5iszro+WvGjRhs7ySLCsYeMuVszQUP//RYFD0S+G8Jde6r62y
 IuAFrJtqo5vtmwqVDRO+ylJFi2WhdQw34hNCh7pTMJs1ZkzlkSMHfing1V1CDeXW3+5+HJiAkk+
 q0PwHf5J7HWanWqqjR4QNZ7YnjdrsZZg32FaNdG6FcsG/j6UStl0sj9Gvmtbq2utW6k0VIhUCXo
 5dLIfa4fzDO3bhF8qeo3ihhR6tQvPhqGDcDyvNR2e4c8/1uv9pH+xHcoazkucNmWAVybkRUn9jU
 N8mpWm2s1TGV8r2hoMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 26-12-11 10:02:15, Luca Weiss wrote:
> Configure the path for the zap shader firmware and enable the GPU.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
