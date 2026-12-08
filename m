Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725452;
	b=DNEoREBaqY8/LPYwuqvDguXVNAUAUDkTMJibpCdj4E6+F+vHBZtdEEO1zmNZi/ufmpz5
	 SGg/xKr9Wz4LsJTPG+ia/cMjPCkmBmFxPR31PBmEJC/ORtodlWjIG9leAk/JBuoSgbF0g
	 byC5uHZEoyWI0ZfIN9xC5/q3ztPU8UxtLmsBjiUrwc/+ZC9A/0DWO0UaZKvDhL7AafNGM
	 TxKzv8zKnUHoGlzZr/6UAUJlFgnN3zxPUpv0W/ZdRDVzH15/u/w3+d7SlJTgz7wgWoibP
	 l2wN9F8/TreYBx3hHVG7LL2kTg2f8IxGYylSJuXz71gwsgMrBhzKj58PyD3zy3YHx6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AolSKR9mCLVyJ7mT6pd0MHWT05rPqhFXIU7ZBHmhtq4=;
	b=fr9jFCV+cRU+Pdn6PUPh/kM4Co50UELvRP9JMV2xPNwTG2lN/TTAIQhfcFxelj/XVrgC
	 RJfB9jHnWqxeS5CkA3USgxp9exGCTr+mfkTXcLaq+TlJ+BixL8KZQpmWHlbLYalLE4CKB
	 f37Sv7lnPf1/O6gPMSFkTFQDcImNzYPQMoYMFFCrlYl+dcaFSH2Gm6HooqoYI41n7r3ve
	 PCMYA4Zj77HH0qAnPOCRb1H9zXHoJFGNMQgAu03/o7HrmQZe3GdxNE4fdhxNpo0bpMtIG
	 6km/tPd29v+bQRixDHkcHPDp57vDBLB2MpDTslxGgDPf+GXHQiU3FdXgvbmda0vWjHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jfZKx5H/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSmK2lSm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EDE606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0EDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jfZKx5H/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSmK2lSm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G0OR226106
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:24:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AolSKR9mCLVyJ7mT6pd0MHWT
	05rPqhFXIU7ZBHmhtq4=; b=jfZKx5H/3RkGI8fzf0bUA+EaIfXKL8bcGK9LDcvK
	SrId5DSS3vFHnIDjdwPOet28aBsj9y19Rk+hzaM2W/eU8VqhXXol4gMSBfXeiGWh
	1a4M0hCZZbdW+g7ODvz2l7oS9Mq6IyBmi1lSV+pQ1UzpWbe63+KJ8Or9LANsYaRa
	vrY3kmgSlKYYLuCTOgl0jD9Kp1Lu3bZ4rpr9rTOhL0VuHx3mSb4JJAhBhx62TNPr
	gG9dB+89Bu6bF3pAO0OgwY9zFg0GcxdYm/UztDpNmO7vb9EyMuw6oc993UWufRTL
	kaE87fd2DqiWnkfn34fnB1CEeL8UOhrvzAmfDl/x1CjG+A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygeve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:24:11 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ca2a4489so493415137.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725450; x=1797330250; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AolSKR9mCLVyJ7mT6pd0MHWT05rPqhFXIU7ZBHmhtq4=;
        b=MSmK2lSmFHnzF94CTwx5V0pRALXW75LTVSi4K/37E9jH4PRfdjOxyV2QsIXfsKJTYK
         ZOBC12UuqydRUVAL+ZKvN7bI1+XS62dxqVEOJjr4D1zGUGoP38Lm0VQrzxZTKsXRG1fY
         GlvjIC3eUizp/+mkjyU2ZJQMyA4xhHh6SSFLMnU90pCEY9qnPQLBFxhNBvAR0qkGhKKO
         Q2Zt4t/hTXwQhQi+Nrr71PgrtQVUZIrhDbvAnxYMtuzJ0efOYvbUBqbUvlR/sp9/U/Cc
         FtpI6wJQfo2gY6huAo2eN25eotRBB3Mwl4V9ZAp9Zngk2qBEbHH0j3kzszbHPW1LqVIt
         igzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725450; x=1797330250;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AolSKR9mCLVyJ7mT6pd0MHWT05rPqhFXIU7ZBHmhtq4=;
        b=wHsADZoUNF6CKXdFsoyrvpH/jp5pHEeCnttGnAnq4FHSyFH+cljBA6xHd9oki2fErL
         6sEZ2gs24iYUo77dY+5DuFdjjpHlv+FpuVI2fO/U2Zppiv4XMKFgUL0/3/z7WU+Oey22
         lwkhyqnMDGX1zvnziqjMoipC7dmZjq8NzPIu9PFQDIjPeA83056LxszbXMhJL8RYq42d
         QI+s/mMrrJuPJwEtC8HNVQioUm2oibSo2xjxbqwS6Eq7nDAyPPN3uUwUHSxiqtY7sAE9
         DOi2krV1adjM4fFLVBYvDN2AlcVGI0zgtpCzxVbxjTrazn7xIN+i4rtkLiJw6xXQ6NGy
         cbqg==
X-Forwarded-Encrypted: i=1; AL+hErGGqdt+BbhmtXX2un4F+CpAwoXG8yxapV+Ao1GTHhuGmOVnr1yQbINaQM2FIDdJKgvCxk+nkjXFRH0v@vger.kernel.org
X-Gm-Message-State: AB4q+uE7svcFmyAa+JK7ymONeCsmHi4SBiRIvwgXtMZnPjbCgjFbnOk7
	FDk035+AFeki9HMzatgHb+ROk2NVHaAxjR0bWZfn2U40xeyqPeRIWIXxurbbS83fMLqqGDf1Mz5
	RKAUtt6f49A33PNsgU0PDQW8G1nlsDAfvLZdgGQQZvvr7CuV6tE0yuvLF623ru05l
X-Gm-Gg: AZFdTZcP0yz3JufmEPWeNI8S/FKjdjbmtrmiFjp5VlmknOFBovxQz/5cy4CBZvYOfe4
	tFDRgcJkLcgH7YLXhykQxLmLJFSrH3sB8KppOrk9aHfDFvSwfkidTZYbU+in8Ps9eMNffqchKyi
	f3PimGuOgL0KcLxWceN0B+fNb0XWblcBBYN+2Nd5xUEReWnH9uiH16CRg3XhF242bx1hUrVSGJ0
	sVLpkdqpzQb892YKCgbyAXgg8snjJhP1nQ3kTPWruFMHnbvB/zo3hi4irMXEafis9KF7cPav1oG
	ku3fhpNR3CsPxwNDZta8WA2aI2aXcCZ+pEMb36lL0/C54k7IiuDO/VjoEXwveduBM3ubdqhJzCX
	S1A3Tg0jgmOj1gV/YBgazkbVMKoIpy9ZGfDHxsQhySTBzqs7VpP7YbyG+qRU0EA==
X-Received: by 2002:a67:f597:0:b0:7db:f18:732f with SMTP id ada2fe7eead31-7db0f187659mr4811062137.35.1796725449855;
        Tue, 08 Dec 2026 02:24:09 -0800 (PST)
X-Received: by 2002:a67:f597:0:b0:7db:f18:732f with SMTP id ada2fe7eead31-7db0f187659mr4811039137.35.1796725449214;
        Tue, 08 Dec 2026 02:24:09 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm31406369f8f.59.2026.12.08.02.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:08 -0800 (PST)
Date: Tue, 8 Dec 2026 12:24:07 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: eliza: Add interconnects to
 camcc
Message-ID: <tz6imw3vtkb2bghqfjk4kd5jtemc4gxzkzz4amemhdkbddxzcp@osx2l32o2npp>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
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
In-Reply-To: <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX5eMWLjr3ZWgo
 Ki9mYFT1uiw2w3/lI6XTIdHH9DTM0UrEKUF2Fw4SmrTBesCKwRlZwcpy84pNk5wfIx+x3MYDSe+
 YsAFZTwwJt9mAzNtOhIwqwSDvLK8fbH15JTDf5AfA46Oc3CmD18qTJvwGbdDkcCOFVexiTHmjQ8
 RFtL7/oddAGjKPUXVl6TqqvtPn+cJDMrC5SWqEPL5uhvNy2oy0o8m9EOR1q8WQcB5l16jx+W2JQ
 bhoKI7EgA59LtI3AcQnONUVVbhIO6eAL62U1fqsU8gpDqPVVOdBu6cpD0TbnBhVdSRFPdIJr+i4
 iORhy0VOPL6ON9O2uuJ31MHkJV9V7sXcw228Bx6vHP0pSNZ1W8wUr9wJY/RZWMwSFQSZwm9PWiS
 D76DQ2t8iIUM1YtVTPsm5tR50f0OOl00Qun0zLEwgJWrsQx+aorzJpQ/gS5adoH4lni9tX7adau
 YbWuYPPdFRDIeudKaAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX1u9LPHaRgXbx
 0vL6L5ubcRtLjtyBK1+By7uAi1LmQKwf7xH2l5xNKAcJfLiczXdlZ3qSM/tfvJWryjCp0/PHGR+
 u1q1M7DslLGL8QFgsWhviF3EmRhelFk=
X-Proofpoint-GUID: xFncre5dfXOnu_XbHA_bNBkywQIc8NWs
X-Proofpoint-ORIG-GUID: xFncre5dfXOnu_XbHA_bNBkywQIc8NWs
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17dacb cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=e_6ESMNieJVN7PYDpIEA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

On 26-12-03 17:03:38, Wenmeng Liu wrote:
> Add the interconnect path for the camera clock controller, which is
> needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
