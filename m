Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320825;
	b=XW8Dic8yVZy3QqwKu4mS+o1Ua3vMwKKg6+jy5WczFc3mVygIcRMi/9iNjGTjjLtDabvt
	 mrdMyXt2/p/DEACd//LvsNYx14fBCvMYTtDYMfDif0ERWnQS6Gh78so6AC1kMoiLiKnVu
	 P5nBqF5ZDm1RJPCwMOwZjQk4Dw9Ql1QvGXlzjK4JNZtvZ9oRjNxxtrBRtMvRieKmDZ/u3
	 /6ASNK3T9hsckHjjgvjLg49tAxTB7cntI8Ho73HzEE2M/kwXPxUwfWCDcmIsNmRFbV6AP
	 PX+UAcPcS2AFefxEHjmLIEW1vrALOa1otqHRrRx81CbaMvj0K/9kuYWsZfVxI442Wjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320825;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nsd2b2NpETyS0Mb6kC6yPmxecw6Z5ygoaZ9ZJXAPm18=;
	b=bWeaffQZie1fYdleggGjDs7SD8Lx8LCtajc3H6SovjArNchizR8qQDAPLMGXzIpCMmls
	 3/uYX1s3d9+alRV+SjSoXy1RDjACdjXLgfBsuoJ3bYwSZ3DWyVn3DIlmLol0q0veVnNHs
	 mrkdTx8CNGtW/yoiUHpsCU142vGxLKy7/clcn6A6Fyr7Jv9odNEI4d4jAsMgIcfjBLq0Q
	 fYJtThUlBQEY5gwUqzXGCPCDRG69/2S3yc+09guk10G0m6B/5Xag+7RB0msCROCMXE6bW
	 BFncKDXy5lTisR/vAFxyDPXG+Gw7INzO/L0vdxfYApHeb6CgB1c3/sPYY5HezR4SH4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OQh1pXfZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VG/h1pld";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5223A606A32C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5223A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OQh1pXfZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VG/h1pld
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y0gW4029536
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:47:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Nsd2b2NpETyS0Mb6kC6yPmxecw6Z5ygoaZ9ZJXAPm18=; b=OQh1pXfZewBQXI0d
	fPR9YcyDUvxR4y4w316e4em6BJFDy63pKNVSX0ICn8l9i4OarJ+jyHx+Z181OdFm
	sWGrQiX++J/jdaefl9xbQSd/hiJkYh+9GqqCqDj2teWo7vCcX9v1jkU9pZ3b3Viw
	deYvq4QdS+BHsF3nkljg12bacLd0U/zz5bM1hZRtkcDmPZYIbx72G4RVKNdWm7jV
	UjbFyMGF+2BOYguFEKpXmiglniQ7P6XCUwCaUsw17rq1PyNJ/G94BVnTSwfziozq
	cCHO7tGR0NTVbOxEnQgZKue/ysIcp5Qyu3IE8aBKzam71lcd8lwoDb5Ziq4Qvb+j
	DYoOXQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08f7w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:47:04 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b930598cf0so857199b3a.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320824; x=1797925624; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsd2b2NpETyS0Mb6kC6yPmxecw6Z5ygoaZ9ZJXAPm18=;
        b=VG/h1pldB9QVWZNHbE88d/U1HcieAjsqtoA5xXo1XJZxn2FU9c0HhRMsE/L9j0RWqU
         Bd5xNF7cTMNBGNBntY7oMmj4U4S/HH+XfmMvGjeQPF4k+BGEGwQsGQoCNYQrDShp/9ng
         ZOUEbY4VmWM5+ETijIQaoQjw1fSzqOlBG0fWBKDIFEvixwo0Ign6iBzogecq9+/vr75/
         l/gGJ47G5qakYeQHAJcl+b3jD6uJIuP8+rk4tpChb6EMhQCbIAwLBWBF5wxA2ThZnlZE
         +9Xsyr+MmxESGe3ILAz2LjKQRj8hj4WdroeskwZcS/AIGi/+9SkQeVtapEZsJVdKXRNY
         An2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320824; x=1797925624;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsd2b2NpETyS0Mb6kC6yPmxecw6Z5ygoaZ9ZJXAPm18=;
        b=AXD3vLyVtdIAvTWxgsOF/mq6cR0JpUan6FlL9dfwzejPDcbHPz2J9XFNqpJgXX0M2J
         JvnSD1EB1kTLhLAYPX9X3phGnFO53TgnbEin+lKrLJ0laCqVbKDTy7gu98l/jOgtIRJT
         jrLQDUicccvnfa33sAQu7vZ0IEYFEDObnOPAN69rmOPdnjsk9I3nyZA+nyEcKCOT37DL
         G3EBl/GN+UPu7QbdiBkE1KjYUfAFEITqdTGbvdDpGwiN3Mo5SavoKvbzueY1Tp0Gt0Cw
         G8w+RHOiDTx7vEW6LCf+HfcYPSmJ74aiPSzuN0X9CQ/hriSSIAZxxyo624J6o+58Y2Go
         qFLQ==
X-Forwarded-Encrypted: i=1; AL+hErGW5iQTn5xwbB3XnFcdL1u4sxX3iTx59vkveZwK3UZMpIB8W7cgpY+PvH5cQtZ0350IS+Ziohgar8KR@vger.kernel.org
X-Gm-Message-State: AB4q+uETCgGTwIxf437+kPdnQDrIyZbPe81qkAuOTrKomdr4+7faiX8g
	lSV23zvKZJv1mrcbS5Ef7ryMxEAdJKVhYjs0fzpFTHCgZWV7fG+cQBsj5V6iuRlAqUsqHpUvCL0
	hroJ6tEAdI/ol5+4S2TlbVPrPdq+CwUXzWqLEsQfLpNyZrc6xzQJhn7nxB3cCYk/v
X-Gm-Gg: AZFdTZdMEDc07EZm5Eyv9XzA3xxzLRNI97oU4cx77e09T99G8+kGEYmDMtLRn1a8WuW
	24X8hRjZf0Z5vLcD5sKZI3jEKmZziB0O3EO/MBbLBpVZBDl24ax6tZIxQ1I7DFOlLiV6D4dDfsU
	HdPB+cohq7DdtpfK+XsM3u47Tg6GgjsqHhyU16BFNQB26vWISNkth8tP/aFEm96Tlav/hwshKPT
	uL9iql4x0KjEkC0M//UdDErRXnwCS287Xa0SpQ8zE5Xn40wv9PeN9+jEJy0HIfzoaeRde43IBlF
	4JxPLJmwNDFEsyMElus5+4fk+0SuJ7CU7dtxkyHmXoCK6+9yMxd7tdJN3AUadTchhbVFvLsZ4QB
	wn+ciaNsFuelqalJnu77Vgn3/upwKGOggyf/BZAQpYo1TZPdi7WfQW+CrV117HYGHuJS+KM7J3r
	EHzqLj/PQPfy4a
X-Received: by 2002:a17:90b:398f:b0:3b4:f260:72d8 with SMTP id 98e67ed59e1d1-3b8ea028d45mr7600137a91.58.1797320822788;
        Mon, 14 Dec 2026 23:47:02 -0800 (PST)
X-Received: by 2002:a17:90b:398f:b0:3b4:f260:72d8 with SMTP id 98e67ed59e1d1-3b8ea028d45mr7600115a91.58.1797320822304;
        Mon, 14 Dec 2026 23:47:02 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm1103317b3a.39.2026.12.14.23.46.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:47:01 -0800 (PST)
Message-ID: <66c513df-afa3-439a-9d99-531f363cf660@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:16:57 +0530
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
Subject: Re: [PATCH 09/14] arm64: dts: qcom: milos: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX/VYLuoQaicPi
 4IZLs8V6h2Pv3Xc9VFchwZklOHihtrQPxVJ33GhBuawpWkp4EjkLOBDGjwJPMNmwx6kfN5Dpwz5
 PH/xnl7f3KYF0uUJxgmexP46RrRcdC+nso1nyRmr1gF7nLA3a0GpsRVPr9iUh03Y9K/nhxC/nAo
 EaH/ikx59ASk4ZUFddWuryxmxZU7tgCeAZIW/u4RzdGy6Hd7zHnqu4DOukJcw5UDCX1mmlRBrU+
 ehWzttq89ScG9ziTfY55oNygT4n3UXIf5Q/FmvHyf8Z/W9gAY6ZcP23feLQ322t9J+/R8Wdijv7
 JL/jdjOHTqWQeTuRRklDWCe52WT2IEg2I7DMa4w9SbslVQJUaxQ6t9T5gsubdlbjrCPGbF1QBCG
 j0NLHKroWLDXP/mbxiTWv+a57YDC8viWYLjX1MMO34ygNDlVnbfSdfi6CHKdMDhJe/Pn9eKc4w/
 f+Ri10/hx2V86/gLzgg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20f078 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX/vMrYc0o0FTe
 bw/KVkK7mByaKUO6hexA9Iqt+xwECyrWBbc5nsg7+G4cSCu6LQZE6DJjanitk1sF4e5jfQ7mLLZ
 Ue1i1F1lW1MWkY/g3LYyT7ehGDaY6XE=
X-Proofpoint-ORIG-GUID: cXTFOD1p-n1LpyeH79sO5d297M5bhKGq
X-Proofpoint-GUID: cXTFOD1p-n1LpyeH79sO5d297M5bhKGq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: a6a2c01db720 ("arm64: dts: qcom: milos: Add fastrpc nodes")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
