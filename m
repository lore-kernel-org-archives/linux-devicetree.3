Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032285;
	b=Fh8MoFzZAu3ABYLFhNwc28tbIATv1b3BVnaidE9Tz/My1GMqT3c5qaZURP7UXiWSmdMD
	 ryUC3qpgFoN1kchHdQFgKXL+Wmhjw070akiKqj3+AoANL6fLQedAAaaRuoJU/BqkYzJvX
	 EjEF3DwvKS/ToY9k8EXHGxQnHCwVSxniZKmcXo26/SXrkcw61Lbcc4JMS2iVtc0DhW927
	 y3W3q3bopTymZt5PksBdnrWguszU+fFa7NgiVcgjIdSgvV9Eg1/U8QGCHOJR2dH/mez3d
	 nmjk3BJSR77q9XYZhpKMbNtRB5Sk6j9lFlFvT/jjjf02xOWOzAwNWYAf8hDihrWt/qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
	b=wtCNTdcQHxDwkXY7ukVIyv5IG+ukSUX9+OSnF5POK0MuRT5ibbb+1yKjFAiL/jnxtQjP
	 7dpGgff9A1+JficIUOJvFwko14F9bga71O8al1P5bSed6/KIc/4jQWAc6pPm9b0VS+g6j
	 e+E8BusWHfrl5xuCLB4wL3nSmvY07gZxBevIE269CPlP/rbRcK/9aiRc+H6hmJOQE2qdl
	 MVJsH2G79zFaRghblP4QLoLy5T2ErH2LV/raHlX5tDRugBPbU8LYwL/plGpmkuXSFOf+O
	 jiJm0J6/yZBaTQr5HGMX010HytiYbyv89wX89baxz6e/b6TAzOs2OgzZn8DhPHRfCEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aQE4kYiz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S7aj/qw9";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF10606A6A8
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF10606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aQE4kYiz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S7aj/qw9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V6El1866236
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=; b=aQE4kYizhQ/qPdf8
	vDBUYQHdKJu8D/ciuAACBQkyA/L5vf1DxX15RgKb3yyGC7fp694pvxabuZMXAO9J
	DuBUZiReeVl0zuDYLhy0UbjxI29qkRYMd3sq91dKGdll9wEvvnJwxQz+/kTSbKPy
	n1WzNnF8ZF15ePiLp4CrDacGr+hKq5NrKKiEIq5kgGrA6QtdefeK8ZtDKF/MhAdx
	+SO73VhMFpdm+/pmBzz6rIloTipm3edCUEbhtuT6RsAr9AW8UM8F/ZjSS/w0/5tX
	qQbMuBJ/PZPf9mIMB1gd6DNh//EZ7riLs2eCGEelp4/xgbg9OpqKbnnqcwk5012X
	Ycok5g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dqmw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so23952311cf.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032283; x=1796637083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
        b=S7aj/qw9g0ScJW3qNBan4IJJWY/9yof6w2X4RKsdKaXl95Lfxnfvw1aCVM7LADSCGu
         ItBs6f2METZiiuYjfWhK1sk1Whjzc4XmzjMu7WGVanjI3y11DrvQ8NpOJ81uBXSu6fU2
         GMwPNuKjmjL+r4y/9I+3m/bn6+Q1WGP/xZATaGdjI3v9W+uj6hzviPRLmjx06JhXBF5W
         DWpeftqkgFXWC06iouno/4MyohK/OehZoSvCrTQZBlR+2AoNlK1r3J4bRDfoeiMP39m6
         Kvy2iqMZIuubze7KFxi+3J8K1svBXpMT61holPYxRRlpDhkTyt0gQFiwqOXEmJDlmrGz
         s2Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032283; x=1796637083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
        b=cs1CAdKoCoAU/WoK2Q3DTnZYnQiVzLq2+gPCWUDBH2AIWOrM7lmT6TPavFW9Ig8QmT
         BmwYlBlJefHTSyhTqdVQKEaJyYmaqCJLNWh/pnD2T7Yg5S6VtDy99gxpXgoGFicAnUUb
         xPD8frOSY7TS/zAfZDYXc2x2xVUA/GvDPLU1Jo3o5inPZOEaZdntYtm5y9/khRsgFVhy
         hoFvlmv0AVDtOn2555/McpQ4+JIFz6t6K3ypEsKJCE5tduEYG10qfW+pm67chd8OycXE
         frroBIBYnnXZj30WN5ad/chSmYczr2Mumwdkm2R7BEZ4ABaJD5f4oSdlmr75CWbhBe6M
         1nOQ==
X-Forwarded-Encrypted: i=1; AL+hErHeUPfeAcqlU4I5br4Cix/02qBd6j/rR2OOLAVrboQWVaQWTnzfsb3ORnwptcCEQ+W4sK3clwWifYNr@vger.kernel.org
X-Gm-Message-State: APuU4Z9+iu6IscTunPpm1pDI8z+5+SfANeGOyYqwyzD4zhtMHXVSXIc0
	F4RohkR7R4QZagTB8QGFgDU80br5nJlWFIrpe3DMLQ9lvmneZCAv96f7TfYRhus6imvxw3sGwBi
	2FcPRqzZtcOaNEM0FTnkQvUZ/T41yxKTuOytVa25dRkqHIu4eAhpFDziqOKD+47ch
X-Gm-Gg: AZFdTZeIKyMNCDE0Q/G0ap2q6Bs4w/LnOA/PP9GiCcJkps2XMswH8CaB99ypzdwRNZ8
	gboTQNph6KbpgLRYXaQnPn39+I2Cn4OTVZh3mXTR1np52ulbuDPMyPKyu7X3SKDqScbZrt5ZNY/
	nyIucluDUOTmkS+vbwSbr8CdXzjMgvLBntWffZueUWEkFC6IizJyM7r22l19X0snJd0KNsMlpwW
	gO/W36MHQDbhvr437x2y/R0rwul1X19u7NxwrlspTs6YG614qEFqWatf0i41N/1dy9YvCMUKfmN
	7O40oFXWsXgTa3uHwFMSHEkR4eLDEWtKxSQjzBJUvSBu1jbryKnYxYtbT3F3s89s4L+pLAI0zp0
	UCuONEhtBYFvelIHye9j8h6xdQyZAibgCCkrIuA4ojLTBpF/q43dxGTTmWlpWKXFSo/RTLfE=
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr554658421cf.3.1796032283045;
        Mon, 30 Nov 2026 01:51:23 -0800 (PST)
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr554658261cf.3.1796032282655;
        Mon, 30 Nov 2026 01:51:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:21 -0800 (PST)
Message-ID: <5f304030-1904-4618-92e3-72bcd00167d1@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:19 +0100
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
Subject: Re: [PATCH RESEND v4 16/20] arm64: dts: qcom: kaanapali: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-16-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-16-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: xHTZmOmbPOXryoyopMi1Lebd5j3rWhob
X-Proofpoint-GUID: xHTZmOmbPOXryoyopMi1Lebd5j3rWhob
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d471b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Ft5VuHfyEHqlg6qq-A0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXyZLESZf6e1Rm
 f6SVzUWB11sy1ySnACzPGn/V4nNyOlPz5VXOUtb7K28DKZLU7P6s9SHT/KHDRIkOzeDB8dgOBth
 /fJ0FXBKUg75nG+t5XhXXyMIh9XlW4c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX08P1vEjJDh28
 Rhohh7e/z/m8G3pDP7q/+/Is6X1tyNTUxPtA4UpDBfFZjGMn8tG4uPLBBWqnxBvicZS0XL/IXzv
 4Jj57tPfcIiU0tQU4NyZxXt5O2xI+u/4JrtjTDlAQAR094OotLTLp4B7M8y73ARJ2WwWPO72DJO
 fC1EyaCi3picRUL7TkLcFdvj17/40JsFNWuuUeA7do0XbBBbH5sc1PeG2YwxvEytqo9ESieY8k9
 pAQyrdS28A/q+USqNFKX3zA+WoxGnO5FA1dnGK/lJZW5nsZPiyIekMfsmdC5BqlXVXoLnjDMQC5
 ZOp8LyagYWkpnb6ka9OO7u/vB8MYSd8qGaRXEk/P8Ukvn2LVQ+JbekdT3GTqSC/ErhNjPdBgb6y
 GUeOzW1L/7t5emNv/npcgIhEN+QAO7VwiXXc7are4QuyzXiHBK3WEtlIzzLZ2hwz7ClWE9FzexI
 XUn8jDyOSieYaMwwyLw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Kaanapali the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
