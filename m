Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251740;
	b=xssEOqnghBKLIEgDMJAiVgpbv/ucQtClAzqJNmwajUk7YhyIlM5DXZxR8d8vOmiAya9u
	 zc3vGjkXlLkoTCPVfupx85UeYrOgC1J+hU0325K6GfdQ5nKG4Oe5MCKQ8XoVaHC+2v+PP
	 lHsKrDlTW/J+Mt/x+bYEmTlH1VldZ2f4qc8RG+LTJdzmfdpYJu5v7XeA6jO17/P3jUhst
	 1f40dOPCFmi9Cm+xahz0xRI7ocNQw5UaxPNM1beVgr6QLOYGDfc9jraomDaAIxDA66t7A
	 mZgHeB2C8/SqrXEJoNQO6zD7+e4IlRyRC7aDZV0T2ftAYUraKftjblm7OTu1o9EpO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5EAgtGFVRR11Mmtp3lfAOFaU5Krdfldq4vd5dAPIFYQ=;
	b=pAQE8aY5YvcLEX3QBOOIdIWeSxwK+rei31BW5GAY8yDYh+PiS3RYR0OUPYdiSr+o8sBU
	 yCMgldvPIFhpFwYzWGy2wmoviZnfjNP/U6mQcIAVYwDgPzY1WP1qLfktwHtMvejUvQiIP
	 6IGOvsygq+OuqbynqCRy6C7CbN5cGvXgnWu6vWnigfETAkqprgpi3REQLDa8lj65EON/n
	 fEOi3TUDLlBQHZ+qU0NgP5hnjED6tA/FcFmmbXyW9B2d8BfdhZM79V/4omx/V26Jrt6pi
	 1ULwdKX7+WgGevsz1cf52PaERVI88oslOiN0YwfI+0EUfF/Ox/N/gi8zd/YYHnuSkKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WO3iqkRC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LyZtaOFp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11E6606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E11E6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WO3iqkRC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LyZtaOFp
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHPpP3927340
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:35:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5EAgtGFVRR11Mmtp3lfAOFaU
	5Krdfldq4vd5dAPIFYQ=; b=WO3iqkRCc6aK4hSRze9aGQCwZk/EaIBqwVg2x3d1
	tqpzcakFP8Da2ZLzSvTJ+AOaV4BCbMAz6xinX5WZDC317w6eZMx/XWLezVjqtbZr
	G2FGxOpkTlmbrfFbs8ac1lc7Pqas26RsdlKJpuowy5jm5JaeLCvn5texuTh2yp0s
	TFeRUgwn5EoBKnMXipbbhuG/xWVjgMb0NAB2mTehX4+fMCUkPSrlvMAGooXQJb2z
	fCGVfnnLh+Sa8ZN3QcsJnpcflFW4vncbPaXlDRBqKIASFIPOFmMO2c1ge6l8InsY
	BsD8V6teOl4mCLqsn1IB4vCOJq1HNxeW4tQJls/R0NhLRA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgfnr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:35:38 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923c1fae708so45288736d6.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251737; x=1797856537; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5EAgtGFVRR11Mmtp3lfAOFaU5Krdfldq4vd5dAPIFYQ=;
        b=LyZtaOFpyUmsIZRB1p/FPGnyT3T/FxvoV3TollGAOEHzev03pyn9fP6oy7xDroQKIZ
         lyk1sVHEQO/t+MLhFHpRnuiOV97at6Mfu03pByyFyxnIfPXvx5fBzwouFSlcSQQ1pCZE
         w2ZbRLuADXoAa8wnRezrwVBnCeAlTuqj2QUNK+BdgV9zc08bzTRtG4/MBapwdjoyJJQm
         eLqYydMZkZywm9+hjSZN1ZpmYFREj8HTyYAvRtZ9xVKwsTinZk2x6cKd5636eikSGKUg
         toy6kVVdxp/Kqq7Cnp03gtRs/b9UpEjEdi+ROLmU6UQC8BqRKxAZ+woGOew2zpqom7Gc
         qPMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251737; x=1797856537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5EAgtGFVRR11Mmtp3lfAOFaU5Krdfldq4vd5dAPIFYQ=;
        b=jqgdn+yq/ckIUzn/pyfn4BCHXzFUTElFNHpSqYTHttEjbNcbFfxwoBUu7BaKD7WgLt
         ZFsD9aprspOoUOR3UouQNMsugfaiFUmphHTnaMGcDB1T+esXWvTY1OlQBHGHMt50kMqp
         SbCD/NDhmUjuF8uY6o7v1IYs3PlzaaECLoqmC7Veg6hG8oOnV6oQS6QpRnoyDGbCuMoR
         OSbYuihSf1BJvDvmbmuA8Uo0w62UQ01hI8fufavvbj6XRWjKze0NoINgDQ9DvruOliOA
         3DfZgJIb/Rzop6o8RjsqnD8QbaMptEniB8LVDTGkGDOwb1VqtZ897iohEsc8COk/QFeh
         TehA==
X-Forwarded-Encrypted: i=1; AL+hErFx2sLwisEN0ll1KAz51aT+PU08wuQnMrtba63mbD337KbHIvqHjAwtVK0HyPBZQW65cx3hRDtdDCdl@vger.kernel.org
X-Gm-Message-State: APuU4Z/cP0oM81/4oi55iWR2Gw6IcaCW9S2sN6rbf8wVoYt4siEqOPGT
	SnviDRulHZqrYW8IrT2A2t5e6J62yrxdHeejmw5R2me6y/AIEKuBruY0L5aK2FCMpZS3hH46GyZ
	CCdTnG5FzQ2YN5V2+esnVL55WFphCwrhDb1lnGhkSAQmnxLN+kG6a1Oba9Ks/hfxS
X-Gm-Gg: AZFdTZdX6BovTHAF3wn5ly/Yj/158FDlba7i+2oDsAXL28t/lXrO9He+MYBs4+iYc7l
	oVkWfY6nneZGJcTImCxD0UTZC6WPIcwk7URQCoK1M76rSVyaO9RkCIUdPoZhe6j3UiEOTzMw8Vq
	ElT43y19uYpswlKmDoSICcy/iDaaPJZoa9rmk6lshr8FrHMQVzkydFuTxZkPWV01tt7OqutdDvr
	I4mnP4FVq4lPCA7METUXwV47sGmsesFsAxayYRUApKsDmA+DDFZ1NQ6A4X80wWeCqyjC7e90MCo
	/Z2gLo3L2Y8z6Rb31mQz6yDtIfaChY8iNvLJK94dcMTDxplfIFrHurDGP9zSuub0IpKZLVmIQrp
	W5S8CZrB/X1lkcXYkp5sO9pueAx34A2AIi6DSWS+/TMmtN9Lxg1y8TgEKVSoRfCDeyzOEhNJc
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61543861cf.32.1797251736872;
        Mon, 14 Dec 2026 04:35:36 -0800 (PST)
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61543301cf.32.1797251736242;
        Mon, 14 Dec 2026 04:35:36 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm9833311f8f.37.2026.12.14.04.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:35:35 -0800 (PST)
Date: Mon, 14 Dec 2026 14:35:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 02/14] arm64: dts: qcom: hamoa: Fix fastrpc compute-cb
 reg values for cdsp
Message-ID: <q3zxjxsgys2hfhtjg6dwjioobko76gmphkfk5mzw4eg7li3l2i@2qnso42aqod7>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: MllD80kTVBAa-oeaYsMPtgfBwgUdn7Ga
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfX4PlUotQa5bRG
 1E3POxLV/u7lw/5okqBwtrhw3MMKeYG2SCUlVKO3pSsT0lKie1WZY6B5fypsUNev8sALFCettKs
 /31OKaS8bOfdpIPLirY53Pp1gPoymr3Zinp0M3wpHIO6aX3/wSUhw0HEg8OJ1npE0xBo9GfUvIx
 ZJz/CUgqvV3/0OvwA5CK7RlSyVpDuWAIDB3H1LGzxYq55cbJ3N8eQiRl8i27/glchAwAkR7f5jQ
 UaVkSBi+9Ov9XGTyXL5Qp3x8qUDUN71GTG076wK/lcZIP1VqcVmoLRqeDpEFdVrIE/PQfXIjYbF
 h/gh7DM0sQGXDmn7MrVDLqDJ2mz9Nsmt6CuDMRZV/g7LsrKx0Jd2iV4VaXRjqiSQgh2E1hQ62aO
 9CxH5xxLRg3PM/ahNvYvw5wF/+1yK+Ib6jesbEktKnHCaGYXzlVyvbAdRjsO1ZA4+GlIhBvA58V
 7z5YAeIuHrKQsaWr+Ag==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fe29a cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r8lwFQxRa0kJsQyWaBYA:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: MllD80kTVBAa-oeaYsMPtgfBwgUdn7Ga
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfX5GoEpQ1fHXBh
 ZXA/R0xPR3JF1rVE5J1VQXuouH64Et0bNUdkv2dU4mIKYtCWyoHfuE7NRjV33CtIZ0VmyFABNAM
 rNjs/r2gFU3BUrQq4107L4ax5sF+cEQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140049

On 26-12-13 15:54:29, Shawn Guo wrote:
> The reg value of a compute-cb node is used by the fastrpc driver as the
> session SID and must match the context bank (the lower nibble of the
> IOMMU stream ID) it is associated with. In the cdsp fastrpc node,
> compute-cb@10 to compute-cb@13 were given reg values of 10 to 13, while
> their stream IDs 0x0c0c to 0x0c0f belong to context banks 0xc to 0xf.
> 
> Fix the reg values to match the context banks and rename the nodes
> accordingly.
> 
> Fixes: 653f0a1e7d61 ("arm64: dts: qcom: x1e80100: Add fastrpc nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
