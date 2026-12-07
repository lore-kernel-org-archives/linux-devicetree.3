Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606065;
	b=K1H7RYYIdrxVHqHzD6yl73v3uKeyBBfJHJQRFcYtBgsXBH7Yu1KXEGdw3Dcmj2jD7hgH
	 ecRzW7Uz34OfD3Xlor+oEhIpFVmT0aVU2h/Md3pvXtQR/+q2/DaEVaIrdG5PeSAwFywdn
	 yzrjzPXCXwiyIfHubr1/7F2Rqqs9+WP7H28vDhCj7GB3hQUNcrYG6pOtWVoPvSkncR2Yq
	 vTsxPtCgK4lmRg1fGYIQf4xkgsoKO+XhzBNdDgnSsFpj8j7Zh24+Oc6QfXZZ06O8nxGUH
	 D/p+xvnlvAlqaLNPgJrVrFj54x2DLUFWmFZcnh8YtwwSKu3PS5kBSQn9At8pSShr/Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/EwtwSryxWiygjgcIouNuCHJHEEmGOE2NuftAVhBgko=;
	b=z5apDk+bvnMvOFS6MHoZNen1r9uIjlXHVkiJ5wWobCBCEQn9or1PBdxg48a1H4Q8oZRO
	 vLyAbtc6wALBYRfVv7MD2VLzamP7noZS+m8KZkXD2mE2LMfc+mRi3RhWhBWCPTplW6cnY
	 q0DGa0WdGuQ+fQjuB+I7scj7ZYK8M6C8BSmkXwAuCiWhD4xJ5vbsI0060b5jxSkL6z59o
	 czqYKIL1o3mQfs2gHV9x/DBuJxmMd3KnbwD8Ra/ZjXAheGxtvxY3Zcn+AbDhPgw9CTpdN
	 ch/222mLkyK9sajBl2HvTryP2F6isGXxTEI9cagpgJAfbpeZ+ylfi9gCZip+C9Ffbzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dMcdei+h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hs4R4Bi3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A41D606A330
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 01:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A41D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dMcdei+h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hs4R4Bi3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B707B1q026875
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 01:14:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/EwtwSryxWiygjgcIouNuCHJHEEmGOE2NuftAVhBgko=; b=dMcdei+huOGIx7jF
	dZZhb+z+RLOn976g0QHDj7oH9l1RbwT5U9s0TbTU/A+PMFQNPaasFdMwrkvXx6tl
	/ER46vj018AZoehyDXuMB54diU39z9i0eUq2d4fP0I2yqPUChQljBHWP9PdNrUzG
	4e5ICAZi+2loZ7680URsN8QiKXhgff0HxytlguY/bA2k7CsSOT+cCVH0+kQsomfu
	/m+V/aoVzvpPcXz2Yxb8k3GWVLB392LLQRmU7EnFSgcrc6Yg1kgabX4/3v4yNqH3
	Dn9NKcDSg5NyEnuxB0dLzwgG96s++sK0F6ohh+BVkgDL25HLdvvRn7xR46l5O6kE
	wVfZig==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvvxrv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:14:24 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so4070527a91.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 17:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796606063; x=1797210863; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/EwtwSryxWiygjgcIouNuCHJHEEmGOE2NuftAVhBgko=;
        b=hs4R4Bi3YzgjPKLTnmT0PGsdkzl9rhFjugoEomEeY3hB40y3K8TSdc/8hoLZTV+5qY
         PYTbMm0dsrsa6WkOPVQgKXTtP83+JnFL6TIkDBE1f4YW7qiW3UPTDESxdesZQJDz3H7Q
         yC/EC8i0fBolYejVbJYIq8FwhKDce8FsSTAizKPisKkK0zSrLPYW7GPTL4+Br16j0AOv
         fs+ezN5LKwNPzVUc71qcuwZNpv0VO/tfYfyliqqoFb7khv7yJ1hlojYIyE64P4xjpFMB
         Q12wGdjudovbjVcYfS87yW6zy/ZLGBtDl6YPDKZp1IvqaSH94pk1eRa22dfWrOoMIB0s
         ranQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606063; x=1797210863;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EwtwSryxWiygjgcIouNuCHJHEEmGOE2NuftAVhBgko=;
        b=qpQYvDR0pm21isuCX7EmtUMg3rVV3kSxbgrndSVJ4TQVEfIjHCBBcJK8YIVzLPSnJR
         akUdm1CrczghbMsQJlhnlcS4DIaWpV68Ei0/iQDMP9qD4eC+EasipAVarScaeflqX2Fu
         0Adk2KxDxaz80Xx6fT4zgDH2nyCfseHMLHPn05yn9Cv+1XZNe6ewOHzRiKqssA1XTAFv
         X+CnJxwb3qG7h4IZiCk8aDatUCqjKCvjtsWkxYGTTKUgyWY8m+Yo6zN+Bygr8HFfzr8L
         WEj+y6+004dBmwgLlUGu9wxtfEGdBuePLTBfE2jDfvIUmNloxVcMtWJBSv+iZgX8+593
         2uYw==
X-Forwarded-Encrypted: i=1; AL+hErEz47azVQITQJn8yd/vDUcCujwn2lCr8A2/td+c9hwVc34P1E52qcEA3/ps/O40/iQJANXl5HO0xhS2@vger.kernel.org
X-Gm-Message-State: AB4q+uFgqThNkIqpzX8pvQXA9K7cf1NzeFslzTjQfjE0RTCtZoUqZI80
	TUzdW3++ewo/wH39jptOVcwPTPbZvPJj0Peu5tGmuLop0JAqGx6apx+YgOkZ48fahlBItzx1FDj
	PiiQqrnAVYj1bzC0c3H0WUimhXrivZqFxdCqmUB377Gslfq3Fx0hXSuu6yGciuWvi
X-Gm-Gg: AZFdTZcg8eSvg+rLH544HilWvUbzrv+FPizEMkxPLTIRffB3gNexp7eUua8eWYj+u8l
	MkGTcJozADabgkon77b0spwuaGahcy+g+hoAEECmIGG8Vl+ZETXter8pAXe+mK1h3r/P2uK9n4Q
	b7jWUJN0qDLzQ/wEigS3eeLmq/pJ5Gd4BEshOXL5k3Odvng1o3Wk7DqBuldAwtzsX4IFM/Uja09
	URd9g6kHS0XMcRO2P7p7I7owiXvHBaRqlLx5p4IeJAdnBbD4JRTZ7HUeHPB41nUuUsFIKifq3Kv
	91jQghs4IkOPhFvX1yLFritaJNjsn/0OvydUekYDU7okwx7xS5RC7o0+Z9/oOi5eSYEuDhP9yVG
	iyM29j/y8/kUbyRVDHwgooRT8J0yQT78k0K0AdAjqJjI64KnXps6+fjjMX35XyPsrBjP6
X-Received: by 2002:a17:90b:570c:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b5e06a2a1fmr7851867a91.51.1796606062697;
        Sun, 06 Dec 2026 17:14:22 -0800 (PST)
X-Received: by 2002:a17:90b:570c:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b5e06a2a1fmr7851837a91.51.1796606062162;
        Sun, 06 Dec 2026 17:14:22 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5e2569e3esm12775892a91.7.2026.12.06.17.14.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 17:14:21 -0800 (PST)
Message-ID: <23b75541-4f1b-4445-86d2-5ef47305f13d@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:14:14 +0800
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
Subject: Re: [PATCH v2] arm64: dts: qcom: kaanapali: Mark the DCC TPDM as
 failed
To: Joonhoe Kim <26rote@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: suzuki.poulose@arm.com, mike.leach@arm.com, james.clark@linaro.org,
        leo.yan@arm.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, jinlong.mao@oss.qualcomm.com,
        tao.zhang@oss.qualcomm.com, jingyi.wang@oss.qualcomm.com,
        abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204202341.1456-1-26rote@gmail.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261204202341.1456-1-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: zbwr-Z9FyHQ2gbMQGvNgMY4KkN-8jdNk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX/95qnJVoSt5T
 vh29UyYcuc+HknBWmLR9F91/uGcQX12antagChQHKLs7RkdWV0JVzh6qCf7LTnWNrlCm9kvn2v9
 0Z9hDZuSPbVIS5QvlIWQvS2JU3oXY8lO62d1Eu4MAPj7gL0ZdMajLwu2nEy38XWcT0606CqqPoY
 +mAtx9h/a1SnQ30oZEYyrqPkkkAJeR+p0gI8WX3h/jqx3BbiwCttQXcJEMKw11VY2CXoqkH3p8w
 1P036rZweUEn2q03gjxcloEjgoIqi5eYqJPDMwJWZGUTPAyMNM7Up25zQ1ovjeENG1FVQdHDOaC
 doXcW2tXxrIl05ntJA7TxblnlkEOU5GGhUhZU+ZMNeN/bz/QJz6kazdPE2NlXqRCRkMbgKFrINI
 RHRX5/u26rVyyF0UCRFZV+AA0JSOLEjuS2jA6YMcIxRp+66jf6dtjFI1idS3DOqVvlFetg5YhO4
 IBACj/3SzbB/Dyy+JrA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b160870 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=LShDUBHrZ0l5q9Uuh2YA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: zbwr-Z9FyHQ2gbMQGvNgMY4KkN-8jdNk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX4CZWF+drLiCu
 BuBYllfca5yStOiC6w6vJfjfQ9Jok19eKvQHrVqF8hNHexjuo8l0A5W2iyONIN153lBC10Ol+Yf
 4pxlnep/K5zh1JHsTR2G+b4xHE8HoPg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070001



On 12/5/2026 4:23 AM, Joonhoe Kim wrote:
> On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
> CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
> AMBA bus reads them to match a driver, so the boot stops there and the
> watchdog resets the board. Older firmware on the same device allows the
> read and returns 0x001f0e04.
> 

The TPDM DCC device has an issue powering up on secure devices, which 
prevents the AMBA bus from reading the PID registers.

Mark it as fail is a correct fix.

Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>

> Set status = "fail", as shikra.dtsi does for its DCC TPDM, so no AMBA
> device is created for it. Boards whose firmware allows the access can
> set it to "okay".
> 
> Fixes: f73959d86c15 ("arm64: dts: qcom: kaanapali: add coresight nodes")
> Suggested-by: OnickerMeow <277483795+OnickerMeow@users.noreply.github.com>
> Link: https://github.com/joonhoekim/tb323fu-linux/issues/9
> Signed-off-by: Joonhoe Kim <26rote@gmail.com>
> ---
> Changes in v2:
> - Mark the node as failed instead of setting arm,primecell-periphid to
>    0x000f0e00, the ID that commit c8ea5f41b421 keeps out of the TPDM
>    match (Sashiko)
> - Drop the dt-bindings patch, no longer needed
> - Link to v1: https://lore.kernel.org/all/20261203145953.1889-1-26rote@gmail.com/
> 
>   arch/arm64/boot/dts/qcom/kaanapali.dtsi | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> index 132577d540bfb..aa42f236a6926 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> @@ -4768,6 +4768,8 @@ tpdm@10003000 {
>   
>   			qcom,cmb-element-bits = <32>;
>   
> +			status = "fail";
> +
>   			out-ports {
>   				port {
>   					tpdm_dcc_out: endpoint {
> 
> base-commit: 799dd936553182df5770dde7f38d94c8337df75a

