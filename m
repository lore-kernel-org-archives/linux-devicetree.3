Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251879;
	b=TY2reWbAIjdQS1vifD6GzvXQLFt7XjQYgcT29SC4xe9JVazb6fyIRqMnU7w1IqbZIrKw
	 6aNoqtL0NbtCtXPvL41+iDthgWXb/TWZrJRjnL0LGp/YB2pUENnL8UD1zTJ5L2sYzcpHX
	 uCLKRMPb2L16NIfQ1azTF3AN1vdiOF8rWkKXz1f9iZbQsz888ecitojzZ5Z3Rw7e3hUrA
	 Q6J1oEVvBAHErsMsmLdSWUSuHttzEN+sxy1JtDHa7jhezAzcQG0ddNXzFEfYlPfJ+SlXo
	 KYPm/EIFmZkwNZ8W0aubySQvpDHBOWFc2eBbzcpKx401b0gvhFUGXZMV052dLOZS7Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l2/MMA0jX3pNl4IV7fYIAT/aLNrwQUzFqFCxRjEvSbg=;
	b=SNmGjiy9+IuX0gddY3G93BKf1WONG0nMvZQGHPMSFfRwmLVRNWrzQEuVE0eMSQu8r60C
	 xWJYDFbendWPxBuI/vFBjUSaxwYHLEnIwOdXfDw80n1ZqSR8ZvqUF5a0pWEdVwZEfDI3k
	 ++7msWKEP/33IAfsLWGhPrOG/3r8iOJygiK2uNlvW7knhL0i9fbi4HgzYRefQuEmB9+Ck
	 S5TzZKeaWKzW+4pCZRqLm8/8f8AP66wVCeIUqzECnt7oOJVV0HbMfCG2deU/FKT0Jcq/P
	 L/HPutRwgJb/2vxT2nOB8ynIosWXEQ5CZK7kymyQNBPr1yMrMA+b6Ys4d8RYvL+5/KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAfGDSeH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQqbh33B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30ED606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAfGDSeH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQqbh33B
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHRKF802771
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=l2/MMA0jX3pNl4IV7fYIAT/a
	LNrwQUzFqFCxRjEvSbg=; b=oAfGDSeHKBcMJBtTQWYSPXkd/ozMj0hektwR6+hW
	B1HNqUM3dL7n50ZTrw1pwAnCHBt8aqLHpo+DUzkFRLPArvUl5CD/j4vbXACAIqHy
	3kCGuEofFLFxB7e7Bn+3vQAOCQYZWk8RSLHC8XxledVCsRBsf5VpuFxVwfGuC+bZ
	AnzzfV3vbnDeLKoCjAu6v1pSooRZ8OGtFvGvg43mLPZXGjIp0Yft+lgw7rXLmpP5
	1MNyK63YfuLCnmZVgf62CgzRdCGbGy/Uywi5bmjLW71aPeL/zfyQuNPc4KXpnR7H
	sjk6TmT4BwNHftjZwiJjlcN1eiFlJG4jTvOhI4so01WN3w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpgvn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:57 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dbf67a45dso40293991cf.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251877; x=1797856677; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l2/MMA0jX3pNl4IV7fYIAT/aLNrwQUzFqFCxRjEvSbg=;
        b=jQqbh33B84VD7dkP1BOFcCke8w5+jyqbolws3Sxgbe0DLxXynGGBnEqzEHrNIo66DY
         rgtvrCi9UmOCJQiI645qqDxH0yYZQGXGSGc7jZsN7T3Q5/be0ncp2YTtQnOR9TnB5hKi
         +TZnPy+ivdoyEieYBMKc6TLao7bXH+zNb8LqRU0Jale8xmTJvTr21h3BBVI3qWKX8Vu3
         eNHphiLYoOxB0Vs4XHlU0Isw059RRCbkm9LFS55lBEVe02FaGc4Zq3253TRGEZi+uybB
         XAEfqjiF6F4/MNiXpKGxVkqyjKG2z7UV0Tnmqu4genEjZczo3gArQR598rE4hrFPZYEh
         VorA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251877; x=1797856677;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2/MMA0jX3pNl4IV7fYIAT/aLNrwQUzFqFCxRjEvSbg=;
        b=AZuLuve6mSbGU0gzfdDZ3HDPnalLJ6vOG8P9gL/royK2Xfqz397Vqbq3YNKniYw9uT
         j0YVLKx3YBYwOq9kVbBm5VYfENWnA0lsNjaE0BUhluULT+aptLcnvh6GlLc1Jv4GRxOI
         DBhljzpNpS3ktQT3Pq34BKqGlvBUX6J4VollfCNTHRVUWkbQeaikYj8B2nXc/h9ZX4Kp
         cDr6Djpem7VEzqOqaWIAIKOf35eppn+X2tFm7+aMKEOoZc7MFILzS6lQbhE6MKxkHf2/
         xx6KOv19Z4Mj/KK1j6s0PjceQghrc9IqNkk3jee+ibER4i6P6ujv9bnDTo8azaWraR8z
         4hOg==
X-Forwarded-Encrypted: i=1; AL+hErEtsGsKwnZViVkNEq+3GAXHxWRBZXyp7comBFQFP6XrJ9cUSP4jwHzZYc7QXbLRIvlo0+uA890/UXtk@vger.kernel.org
X-Gm-Message-State: APuU4Z+MshFuV69KORBRhhiRh7kuhKKZiaJ7lmf8QPCU8/323dSPWHcl
	Tq0ab24DoSObGnx/2dF1VacE91NgyVwxXjYQ55X1FrHs0xtjoL5/HEuF95DhXNUcCSf2tUfpRQK
	/A3uOur073CQEEFCbEKAku+2k5kqomVrM2Jux4LiW+JrPlg9nAHeJOgl85WZWcpDT
X-Gm-Gg: AZFdTZf+ITq5DrLOnAf1BaXEa3i9rXJurQMt3XO9/PjlHt0vj9kt2V16dgG27gZEEEJ
	f0zsvkBGH759VtDvB6/5VCZowTO+m3bkXjOREAbeua1vzOjs8lPWN5lHYYTIijfOcdcBUBdO/tr
	4xFJ/EDFMe+JL6Dy0MluPCfwvJYaJCGoagUqCTQmnNCOTURls6W4/XQyN8EaQDVh4217Fc9Hmym
	Ci8OoxXd+PURA62NOwsQqTPNUhM3YrytJ7IVe2jgBYdrHWmEbzK0yJo+K8EsRxgi9dnFPxObfGw
	1he0KkLOsyaxQvKezlkavWz/yevyZXMcRRIlQSb0mVymzQBOYZqTVeT3WjLgs5un88Vn/KF+bqv
	oE0QNWxz6TkHRGa2LANk2hoiw2jwka4m7UF3JFT23F69K5oz+5bLXCD1HnpOQ13ysX4zhAc3l
X-Received: by 2002:a05:622a:448:b0:55e:323d:7828 with SMTP id d75a77b69052e-55eab5dccddmr111907611cf.65.1797251877097;
        Mon, 14 Dec 2026 04:37:57 -0800 (PST)
X-Received: by 2002:a05:622a:448:b0:55e:323d:7828 with SMTP id d75a77b69052e-55eab5dccddmr111907151cf.65.1797251876477;
        Mon, 14 Dec 2026 04:37:56 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af8a097sm1298295e87.25.2026.12.14.04.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:37:55 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:53 +0200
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
Subject: Re: [PATCH 10/14] arm64: dts: qcom: nord: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <4msvdyfa5te3zrbprqmtazzky33zlhbng7myqnirbboxje4akv@4vj6s4sw6znv>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX4oLWW/c7sQrM
 ByqLcgywuf2FianUZKJR8OJ7g+bHy5l896wCi0vBmtztYHHlEQSGSJPyn2NZ0phb8zWbwTSxfHC
 M5qlZaXbnfYBFxGScXHszvagw+4tW5KA6TQsBJCL0EAdOVfHt5UEiQZRKpWdXBfB5VqZeZ8WqCI
 RlvE/8WKzYRsK455hU3LNphAoLs72XHAl+pC0mIxevg7f+xUVjZpnBZLLoyxgaYZS4YYyuYKyr9
 bliIG1AVhYZNtdYtrWSI3XL2EcZoNcJ6+5HmMbGS7eeUHHT4+iSx8DHZPNTarHStwimpmoD8nLL
 drGXyhhgI7lvgVQqdbpBHlXM/Pdf9cNGgF+dsYsTVFeik5IJMcsXrwD/VnLepQbmE6TkhWXLhNK
 C4D1K0BM+2FGJ/SoNEy3Eu/9mRJ9ZMFHmvpVph1a1J4zHwxlNUmqPnN3VE1XspHobCt3jfnk3e+
 RU9U5gDs2ehhjMOdo7A==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fe326 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: gCmGb0k_xJtU0qkd5SJlf1xiWuQAkeBv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX3sCUcMrPs69R
 LqzWokbXzQdHoC6DzrN5zjnTyqTAq9EBfDLc5Jo4+ah1iIp0MoteJvl1vWfzQ7mMRdN04/D3XWV
 PsC7uJRp95Xx9q+F7iaxsSj8uF9FsYI=
X-Proofpoint-GUID: gCmGb0k_xJtU0qkd5SJlf1xiWuQAkeBv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:37, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: dca3e74978c4 ("arm64: dts: qcom: nord: Add support for ADSP and CDSPs")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
