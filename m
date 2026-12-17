Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506906;
	b=C74tBBdt8ZmPl8Cj3wNpD8JvAFkMHiUBD6pIXc0X5oP9xf94OtW63qdspXid4qbgFSJd
	 f2cy6NxqchAFDb6zUI+L0CwAewzxMFrEv2olr5CXamQ2gFCzeAjuym9gMAY6RhL2EMqqm
	 9qWYYsQfUpX+GnQ5oYTbYJbl+PyVxvvT0kFbrohZgd3w8aSzCBvcWWu3F2YhYvdLp/LCu
	 kmj46Vb/ijh99FzRgfvwMejUi37NNOwTpT3+x0adHRL/rHGQioPxPxpoYVDJ4eERC5jSM
	 xWZrFn84RXygN1YyWa74fcXcioVXHYnLdSfhfUcTY3o6reel9TzYWoqhk3t8m5I8M0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=;
	b=CsIF6R05OaxWwNxFiBhnmThitXhIgns5i/+p0dv94S6TrwGbN80SS8otVnWhS8fAfPbp
	 wIhT8HN6u3Q3EqeEVpz62iGxHhhYrspG0yUFqR8JfZPg7rDuiQESmoFQIkvYBI40gAsEp
	 y0n6crb+kn9EeQxAV2J4S9YXpD2SPhpRaFjQK0u2RfrDsJC9qFeLJTDUAfpF2V4uyjFUG
	 Ya4/U9Usw07VJTEkLO990/wCFatMbmLsS6IHHOTjhFRjm3V8tN69uHUNEL6DJvwMibJcE
	 TC7wy5FfM23zBF2dX7I3oCG8fbHcLDQBHa4wJew0VS4WvOoi6i28MisKMzoyXFUjElA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNkNcczF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGmrprPS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0796E606A32D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0796E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNkNcczF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGmrprPS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQsnD1023219
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:28:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=; b=nNkNcczFpKTFoXUr
	iRcu8kz/rvHY4dJ+ODUaoC7rNd7JDQ+TJH+zZTuko4aX7WsQFFcC/Sdp/xEj7kGz
	mQPBoBRIC/Q11jsX8PV/VL2BRVnL/5O1Y4bwmQyi0bKmQgRkbKFnLao0InT1lxVi
	qvdtcZIutoAsg6siYF9UVGgKe3qIh+kD6AlytK+ZTktoqnzj4oyaS0nKJjzpRgL5
	tMKUWW/mT3zvFPY1Hr9QbE4RDSAjB8KS4XQG4IN9DW2hAQCZXl1wOf/QW1T6oXXB
	Gu+fUEe7HiZuOMoTaePAvepYHCEYG0GH3VJZXuGaguN6tog4LQnjN2o03sKxU0PS
	QNe6cw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3bbx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:28:25 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b3ed724ecso20283885a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506904; x=1798111704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=;
        b=PGmrprPS2wc0lIXSyniU1fOOdBCRKaMmh32SKAANBgt0GqUZXJ8QR/B1M64sC0Ld8V
         iDBi3AQUTKCy95VElK1s/LknZ/0Yb5ZvdWBgDzLuB0FvM6yP2gPXLcSTi52hJ8MSfSTA
         35cGQk1kF6rcLF3kwjniOWxbUYmJU/MOjqb2CrqdYm/mTGEZGGbAajTToOZcFWer8O8f
         ts6tesn9H2/16jr9FQYiBRVUb7RtZKSuttHp2dlP77OFBv54eOaHsnjhm7292NbdYitT
         Z84Ccn5E56gafVggbExLsZRs4bmCBvTZIftQ4nIhjJH7HUQpdqxgrGInQLzQZQSZ7igl
         ZCvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506904; x=1798111704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=;
        b=gBPJVWniWUF9Aows+JjXmTJ0aC7l6Z3qcf8qVsG3IYaWJb3rMaCnqPRsUQC93WlvN+
         JXywXmu+kk6GmSzHvhDbcXKQGYzk1w/yf19ve4PoTPY/+YvF366Jyro08bCA4M2G8cEb
         pGz6JCAdbVZJSfJuK3Rxnjj1eFyyY89IXhnmbd/LVOwKzUfVearxTShpadQiUYELMPeT
         53LoCbJx8/Is2fsLYirCjTvVYse62JZzTDqjSPn/MdzgXhVks7Lh7PpgyMgIWCn/sj6Y
         J1tawzi3nJVVRR7dbgCW5LL+Icv9edyC9mco8B9LKDa6u4IC2iY+eCYd9u6w6qkVA+4X
         VIFg==
X-Forwarded-Encrypted: i=1; AL+hErH7gR37+C93Ot6Z4vZmQBZpBH8xadmwvEvwmw9QjypTxp2LI5MKLZ1yMtbdPuYtfUxFjkY0T3ciHqNZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHU9o5ITCde0CnVBG62ymVeFKtkhvghoiTBIhaj3C+jnoeZ22Ki
	PaWvKR+vpoO2RJQwihev1+Evze8nbsUbwPFS/qd1lrS3wiQ2QdSzm3ocahtaf4BshuIiq4+Ef6d
	fSn5O5auPKPDuIC/1O0aBHcVbWxQWS/c2KTgN+qKZ88A+0uHv+btQIiCtnZZRVmkf
X-Gm-Gg: AZFdTZdXUVsk6nhv1aluPcBOxEDWzqu6pbjlc+A3vQqjQn+yW/Et0b8M8018QaOXVfK
	EnkIx8fz6DgQS2sm9c3UVwvzmHen+SGLSinB59VS2lX7nNfeJfGJSPbqkySNwqoANG1O5aTMkqf
	a0Fl7+ANv2nCty9/VgWRXaM2Yp8Fa1OxST3VJMiEGGwCdWVH0T8SeDcdyQTkvv0gRGjXF97sdxT
	YjgUTdzpCxiqmZqmDDpJBvg6fIokhG4dVDTGvaxELAhBuB1yD/NH6GmjrM4mJR9uQyHPV+cQQp9
	dgCksRm1kAIRtfQGMhap5AKpxs1dslt+JtcXlwRmSLbzQBcYXTM/IEDYJBOEPBS0UW7EMzpqTLK
	ghrWvZbD4WLmqEz1EM6O+VbLEVg48y4KlmYLulooWl6kWj+RzC9FJXsrCB5Fn37nxYRX9RuYhAd
	RTF3IF4g==
X-Received: by 2002:a05:620a:a88d:10b0:949:6e6a:e85c with SMTP id af79cd13be357-94f123df56amr212523285a.4.1797506904059;
        Thu, 17 Dec 2026 03:28:24 -0800 (PST)
X-Received: by 2002:a05:620a:a88d:10b0:949:6e6a:e85c with SMTP id af79cd13be357-94f123df56amr212521385a.4.1797506903634;
        Thu, 17 Dec 2026 03:28:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650edbsm2748405a12.9.2026.12.17.03.28.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:28:22 -0800 (PST)
Message-ID: <1b37d1b1-58fa-4c76-907a-2bec4fd14c80@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:28:19 +0100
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
Subject: Re: [PATCH v2 6/6] arm64: dts: qcom: msm8998: wire up interconnect
 paths
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-6-b1179274bd6c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-6-b1179274bd6c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: KZDhO_QD-rxz6hT-ClPEQSLGPME8he4J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX9ZFeZSGAECLU
 aOI6wKTUbeS+rS4e+GyI6ppBo98lorqqcybvbNZBfBiAa1ihjHXMpp7TI3E2A7809TCDU122KH7
 3hjYf5063TvWFobBsZQVC2XxmnFkaE94b/uiZC/r1iZlUmYbo9KjEitwtOvGuIXUFlhXk0qAott
 pSv2SCKQvKx9XdE2PC2bpXbJKyyC4b9sg1hNL93HSi91EFTfbFNFK0hAfGwfWd2cv5NnXfaT8Fp
 waFB8IvqTliZYgdDhlTSLgyo0TcHCrYp4b+qCpOhe/6wOBIaG2BH4Q8kg3MvYjl2BXpgC25ueQb
 D1b/sKkh7bDZVlZ/v7zeU5mN4aFgj0ovvI8EKzULP2FuN6L76i5q2YvAZIhXFneIUZKJ2O2SQwS
 KfYGDZEdKyGHTx0iDHjgXdhs1zxfZ22GbQp51FsAARnUxh1ryV7MSeMdLVR8RDjXEz2u0L3CKDU
 qH87+0J8uamkr9TBcVg==
X-Proofpoint-GUID: KZDhO_QD-rxz6hT-ClPEQSLGPME8he4J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfXwLgq5jxsYiCE
 r9CCcwBXCMJIL0urcDXB7XFIxK3lRUs2siIZLCCVpUiSG/VSa5pjb3/Ox/MAYA3yyE8yUdiA52L
 YcstzNN8n7+ncdM5Qi5qSQXkI8g8ADQ=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23c759 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=3wio-q1cJ1YwesTtRIkA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045

On 12/17/26 4:13 AM, Dmitry Baryshkov wrote:
> With the NoC providers described but no consumer referencing them, the
> NoC bus clocks stay at their boot rates: nothing votes for DDR or
> config bandwidth, so masters such as MDSS or UFS run on whatever the
> bootloader left behind.
> 
> Add the interconnect paths for the GPU, MDSS, Venus, PCIe, UFS, USB and
> SDHC2.
> 
> The GPU and SDHC2 drivers get their paths through the OPP core, which
> ignores them unless the OPP table carries bandwidth. Add the peak
> bandwidth the vendor kernel votes for each GPU level, and give SDHC2 an
> OPP table with the vendor votes of its data path and the CX level the
> vendor GCC requires for each rate. Like the vendor kernel, SDHC2 votes
> no CPU to SDHC config path.
> 
> The data paths are voted in both RPM sets, as the masters keep running
> while the CPUs sleep; the CPU paths to the configuration slaves only
> while the CPUs are active.
> 
> Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

This should be squashed with p5

QUPs need a vote
Venus is missing a MASTER_VENUS_VMEM -> SLAVE_VMEM path (vs downstream)
(but we don't have ocimem hooked up?)

Konrad
