Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252312;
	b=m1guPS/Z95rBLAoUmyG7T9mrCVWB/H6TRzwy0Uma0+03TJL6+SrXp+qFxtifp/eLdWZ8
	 l35XHsXxzyPsN7+8UBKLuSBCOLjkcuZSC5bZX0kFIBVGPXN71z5YEyoKDPSLA4Yg2Ba0L
	 jK13InPiOgd2uaT+SYtHMMswcsXhRmLhIkrbMtzUf0yjBvuDnz3X5cw/9bKYJXEE5wW+C
	 nMVPHSgvKtdVuzWPGrU0tgCPNsdjR8OTZM5pTmu/J7oS1GOdxZ0e030THlNY9lc5bjMw6
	 Seo+ckzlXs9+pHZHeK6Sxf1JuCTAYPGE3KCRJu0TD0xrie7GhMgMlxfVkAbzBMCs4rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pqzT8NqYDhSciSsrVZpGTQ4zsmaA1TEDNOmlp+Nds8I=;
	b=O1lVjk4XzXB6G3JRENyfuaZHqfK4JPGbkCJ45jDDArvezlYxMgKZqj5n5O+lnaHBcMlR
	 a4Z3JeIvCwKOgoi4KvHQNRz6gSUS+K9YcFXYfL725Bq8AMe+ga+pgpMLMEW6V1AF98OLH
	 a3xC4/P6vsmDe0P/xGpgaF8HKpsx2uFNPfw4R/TnPvn28SNuizdyUJeTnbSHiZ42jXFTS
	 /VYiVuKPHExy/bj/3Q3o0hGApnh7aKXWzdNMhhBgj5TRY+RRvPgQRpJwpu5ADcgcxjkT8
	 2KGai2LN4czXToFTCy8br25oGauaxk5Uuh+WyFwi1TGZG/KWPxnbdAlAPR40mLfikhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m3pgrtnF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ac8RkMWT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5525606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5525606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m3pgrtnF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ac8RkMWT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHXKt1966677
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:45:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pqzT8NqYDhSciSsrVZpGTQ4z
	smaA1TEDNOmlp+Nds8I=; b=m3pgrtnF7tAkTqUKB9HbqrWw1rS4SKk+idllg4BA
	+sDQN6K2yeCIbrIdfoLa7jnemTLVUQx20DLLzlc+Y1fi43Ow8RXV5ASmIVGXJSrA
	9MxOT0Bvs490HyalVFN+Mezo1SAN3iiInUpjvB2ZBXPZl1uttYC5kTxNJBtZmK+r
	2KfvnYVSOZrmvpalUZvo++9gyJ4SO4DhvGCdWRltSNYvPQZNQAN6K7VZC077APSx
	sQTorgvlOvNDVCeB16cR6tklIPMoZ9kQ5FXz1ucfyhidURnjpQCjgvUYG3voidpK
	nTg9ZC8Zxv48gDfsWXWdnKIUE/28pAyQI0GzrypH/mYVZw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8re8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:45:10 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5383d650f2dso67400741cf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252310; x=1797857110; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pqzT8NqYDhSciSsrVZpGTQ4zsmaA1TEDNOmlp+Nds8I=;
        b=ac8RkMWTnqhlZ9Dp4QW/wonqlD6rng76rm/IkiTGNAnMfqHYYpI45dT/Wlpb3tupLP
         IYCryE+WoKBg/MxFMlqptbRmL0w38cAOWcSa7a6USGqn0R5W5cyLRcnjlZ1t7wE12mCj
         lm6b7aVne0KJiS7RyD1Zpm9P4kKzWZPcibgTR/Rq8T7NAABXdUtcywUDb8u/5RuA/iye
         jCJHWYri8OKw6GZuwOW0QcpCA8qIBkz3y5kQr2M3gm4Df05OfKJKjJM8EM2TjweN8Uh3
         e/VAOWUdz0zJOs/tqq7hGC36Q54cx6Wf4bBFcM8zAFRYBU2tphLuSCV951dbwHk6cViO
         8vIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252310; x=1797857110;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqzT8NqYDhSciSsrVZpGTQ4zsmaA1TEDNOmlp+Nds8I=;
        b=lIFq/BIGPykCXsqZrkZimVwPyIAsH7U4gYWm1ij5qh5ibw6sabf5YNa+EH72MR2oxg
         xQH3XhbTXmA/D91aNEa9+nPAGyy6mL/CUkm4AB6D3OiF+DWmocWr52tvoOwdCpLequ27
         BYqh88WQUWcTr1ejnuzYSL9Q8BZqHM8YhD+I6N+XXyt69GYxWPJVQe4G4f6e62Q4n1Dd
         /zxDGwVkHpiMYw2e7WBKteWX/2cqhz5yibc4/tfraHoT37PmH21pBvdSiiirOW6ADola
         7acl1poOGDOuyOcJ/y9J9o7Hc9VEgJ5IcHzsHk+gCJaOj9N0wUu7Eyw8Av9CAfBGTtf8
         k+mQ==
X-Forwarded-Encrypted: i=1; AL+hErHtC3nYL820OnqgYfXAzeApi+saXtgqQcHWXyNCpa1mQtu0t7Vjds5Ker9DauQe+D7weXAN4SoT18wx@vger.kernel.org
X-Gm-Message-State: APuU4Z+ij+8oIAWqeN1SxeJa4vxSgb9sElXWS25sLsHzxnAqS5Pt/k1I
	1DUrjfTaWVzgiHs7RXBO1sxESOH+gNETeIQQobnMCEwJEzljzak+gcs1tDULBYXDEoL2FH46DPw
	ZmtX35ZN8aQTg2ehjngSYzmZ70C2okhqcwQCQPHn4CwJ0Tq6buGKgXZSzI3ZRebvI
X-Gm-Gg: AZFdTZdWCKEC11/JU+u+CaVAyCWH4zDPRwQcsmlIR50JUBw78EWl7o4YsE5Axz4/r8E
	4r49s9UWCWidiLGQABUTuxFKr72gDajDoiQYVEAoq3cNSFC+6cuWWAzuE+sfPG9UCLUjN7DTTHU
	XNQ93w7QfFKT81RAcpm/dr2p3wMUGfYXFkA49Hte6O4b6nhX82hYO8/PhYtnIp5p4mH7m55DNlG
	aoIW9xmcCwDjStrODeoGhETP3UzFu+vgKGwsQLuZt91wd6HhhvsRgzmR+bgqMKwLaim1KDNgpd+
	1gs2TsVs0Qb5t6LYJCTpPwblJk3hsQvxKjNhlxQmszkCmGyYgQ0OGqLt2wn4e1Ru5HFqpnoHXOs
	PmQxdD+A+Y1tuLUrZtbrGhjQkbOrm6jwiRRyXFd4Tc9kzhmYVCtI+mZ1SG9M=
X-Received: by 2002:ac8:5988:0:b0:560:2aa9:f7c6 with SMTP id d75a77b69052e-5602aa9fbafmr8050221cf.32.1797252309829;
        Mon, 14 Dec 2026 04:45:09 -0800 (PST)
X-Received: by 2002:ac8:5988:0:b0:560:2aa9:f7c6 with SMTP id d75a77b69052e-5602aa9fbafmr8049161cf.32.1797252309105;
        Mon, 14 Dec 2026 04:45:09 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd867866a0sm19526245e9.1.2026.12.14.04.45.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:45:08 -0800 (PST)
Date: Mon, 14 Dec 2026 14:45:05 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: glymur: Add SPEL node
Message-ID: <cj4hteqkoce44iq53zvphpesenf2vurud2ogbfdhjor4l4lsnn@zir3nhn5jfjb>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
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
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXxPmL/nD397yh
 m0I6lwXqb9F57LOLlWTRVJsejzZ1dBdk0K9dFdJSsd8mRCYM59uS6YC/pZRzTKMEtXzBA3kC21r
 O4XhEo4tuW7m/GXXUe9kTI/Y3fn5eRLfnAAMs+bLbyRH5pwWBgNH3buM8/FrH4hKmKRtnBhUgFR
 7EXYVBk3sAZnRFhSCbByAtcpkmBaa0ZEeh9hCVMrtTgqxM6uI4UHCIX16aAZm8jfXjfeBwUOKsQ
 pmbc4mf4JD/Uq4vUTc4fIop5WvBw/alFnu9okF2rqHVDkP27IU+n5PnLS35Jm7QxAjTzwYnUcd5
 4Hnlxy91MB/L60YXswTF4RiDXOhvwN5PL83GQCZif45fCs+TPHJq3mOY3FVMW2OLPqoy2jDK1iZ
 o91J/K2F3nixLAu1N1m8IvmkHLpywvxLm5sbRf8DoDWFJ66gj+cyf6Mc2CYeiCIf7cFq7usvhbn
 EuyzD6mF2x9DBNT4vow==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fe4d6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=FE4CwWZ96w3AaQtX72EA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: i1SaRZF57Is28oCeHFMlx28ZwyheRwjc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX1QRLGuM0sfcr
 GqZJUnOg92WRIl/qDb8Yg6To1DyJjcl7Zjyb2o2LF3Y8ZsZ5Ci+8r0LzvYCAn97TvbvSQxAD3dU
 MQHqxQ96+Ujl8YjeZEh4pXGKiQJYabg=
X-Proofpoint-GUID: i1SaRZF57Is28oCeHFMlx28ZwyheRwjc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-11 19:48:49, Manaf Meethalavalappu Pallikunhi wrote:
> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
> based power monitoring and limiting capabilities for various power
> domains including System, SoC, CPU clusters, GPU, and various other
> subsystems for glymur.
> 
> Add the power-limits node so the qcom_spel driver can bind to it via
> the qcom,glymur-spel compatible.
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
