Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251822;
	b=xxSPvuI+mqKv0TaN3J7q7F2/8BBmzsXp34az9pr93f40X+a0M3U4Wkq8MlgyJK89x57H
	 AFBPNNIPxlhYhE1Lx+mt0+4B0d7XKSFeDwnBF0FDig1847DXZu/86nm4ZftH0hdNkGDhU
	 +NpwbBKCYtAk8D8B/5P4JHu18Bi6pL4ZnQppYmMK4M/qK6TUFvGMw8LAw2kG1sDuv3Sms
	 SgvV6WYt8zTQ2FhOfjvnvg3lPuxDh0dYMY5vdY6/KS4g0gEyxAazreI9RtbBDmMCvnVMN
	 N5GHj2DbDUeEfNmsvaz0pINJ6P28tW+LzfiZW01nEhkwpVzaXARe5obifht6LrVOjUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2xuCsuF7vltBm0do+qUPWEcBSWKddgIoYz/nsR129jI=;
	b=JD1Frve/cyXN2D8h9R3JkswsI96DCnJscI21z+oMAPSfg1aDpHzoLLh8ka75DUxqDSCd
	 0IckG3X5iHT5Dil82LND/lga71f6Ee6/nIG0zDqu7SYwyUyjOAEb87IX0uuX9uyPnRTNI
	 zsGtrMcKGSn1g6VEBYxUM/XWMlF1dDvPwI/hqV1wXzJcgtSfvvJiHrFC48WUG+X//8AHN
	 akqN8sTFQ+EpyiXQ6VOt/8nugtu7VCHIhmJCwiWpuAYGPNnG4uxSI0xM4clNl0an47yzS
	 fRSY8CFGQpmTI3vECtefO5ePsB7Y6E+y6AXuMmg+TLtFJt/+vBe5RhUF32KgAQFK1ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dp82Xf76;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVLlG+2i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A10606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dp82Xf76;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVLlG+2i
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHfxT2785270
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2xuCsuF7vltBm0do+qUPWEcB
	SWKddgIoYz/nsR129jI=; b=dp82Xf76LTaEWMDd71akcWC9tPckGU9IWi/NSW+d
	ddxmQ8gocsLpb4HKjju/TSPetoAYg/LAGDRX+eHM6MwvH1cnw2yKRNPdFOCAwGUe
	s/ZJVyuH0LO5lWw9+WBoTAP1AR6E5a9levIji2NWcRRhNNz5+jVPG1WWjWYrYl9J
	uIwujkLB4e651K/0VwwfmZ6GuwHd649ZkPPWc4/lIttsIQX5hJwTolwjDga+YoIq
	qxv2usd0HdYKteHYAmXhlFqAMGfoQ3MToC/i027xvmFesJrTZH1ymjvb2BOLSIla
	Cb4aUD38ZZLValT4GXqI1I3A1/njWJNzoFm/932vulR0Rg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gsh2c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:00 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-544019b1831so64923351cf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251820; x=1797856620; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2xuCsuF7vltBm0do+qUPWEcBSWKddgIoYz/nsR129jI=;
        b=AVLlG+2iQf6kTHoSJEYVXw42dObXluD6Rk082DMu4goLWsvqn4fx+k2FgDjvJO76k3
         c56txWH2fCv86Zq/6iTuMqSu2DA+78Cx7qqkS+/FZeoVr0ZRLqKnztG1Sxrp2NNDEQB3
         QFl1B2u+trmyyeZXQSzkqSxviqTgI49CAHOEzyVqjLVASdribGd+XF3YstG1LonsehTw
         pebnzIiqXFP9RCl9tVSIdZ/QgGOL+XEQYZO4jbIqgP+NHbpv+Buj5Ch53/h6k9WdA401
         FtGHHoVMnTyBdUpnqm27Ixw2Px6WrJYvml1DZrpdzWNpYwtLvDvtjK8erziCABIv6kPP
         lLzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251820; x=1797856620;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2xuCsuF7vltBm0do+qUPWEcBSWKddgIoYz/nsR129jI=;
        b=sc0njAd9GcJQMkBdHSpe2cveeaDdC/Iu17SjxeldpzT4ygBtKgO7aZyClSlFQ5DyjZ
         /B5gNH9AVUN2EO1h9MmAsqnklgkE0MDVn09P8pYP7RDsWZT0ttsTPRXN/ddDQw+tUlmZ
         TIPbeVMRBglvWp3Ll3lpBplWW9/l9AaIJyUH6d1FwD08kJhKbvbW/WWhfRt8JhEDygZd
         yerk0gjuB4Cxi69PVQGqIx9Bda4eZjXDWJl/rSOcvBEe4aAD2NM7yPAgOKqrpnGh01yG
         YL6juJ2fAlA2AmaElGvXrbRCyTxZMhWbfDs45VVlTr/3DqMccaICa7UR9JbQd2+7DaeA
         ykXA==
X-Forwarded-Encrypted: i=1; AL+hErGXhyKPKqCbb8MmwOSQQppt/vip2N4gp4bFoLBtmK6ne4ByY+qOv0hVtyvvVbkmGmlmxFyioIWfxoso@vger.kernel.org
X-Gm-Message-State: APuU4Z/K116+9YH6CVRO+/G2Xo46gnHid9TxaVaiSBd2QT03O+z7RdMr
	QZu3Oz2QHI7KNty7hFj0DcPXE5vtXw0nnASkY+gtIuHsDQg0rDLs8wJpzV61t6jkFntgtkPTC27
	xcMW65E64JvmvXAW8J688teu8RLuAwb+D9PFEuEPRSbR52wt8XL97y0meFuU+xFwt
X-Gm-Gg: AZFdTZdT3Mms1Lwn9orx+dO11uqAFMzGB1W63it5bfAIlDonwD5gF1NPkxD3O4wdjX+
	1bd01+soJrGkAw2dIqanMbhYJ4jWjcLwry97EtbSlkGYzxWtweL/GXxqQ1/3iHFnlJTDvryN6gM
	c2P7QgTF66Z7q03X1xrK0xFRiMA5lRvLWu3hoUiiMQHjj/0nAEBW8KWtIi5Zm3PFP7Ur12WOUVR
	dFYA5jhQBZBpk+n+pTrnVlg+phhfvUIyXzeWKhxCRM+m94mBuhUdaH+6NMBBp9mHEL7jpLt0f+m
	IUTm295B/qQ+F8mtG0HKnEZNjL2taMseq9hzO2OQVYtArEMrkptMN4XaZIjCLXppqbVtRV0GJu7
	SCq0wfAcBv//kEC/Cw/noOyxht+ty6Tm0f19L2EREwEbNe+ZnRs+lbQk/aUvIAbgd01nlAtBI
X-Received: by 2002:a05:622a:178a:b0:55e:af7e:8ea1 with SMTP id d75a77b69052e-55eaf7e9187mr110516721cf.69.1797251820038;
        Mon, 14 Dec 2026 04:37:00 -0800 (PST)
X-Received: by 2002:a05:622a:178a:b0:55e:af7e:8ea1 with SMTP id d75a77b69052e-55eaf7e9187mr110516341cf.69.1797251819416;
        Mon, 14 Dec 2026 04:36:59 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm361660485e9.8.2026.12.14.04.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:36:58 -0800 (PST)
Date: Mon, 14 Dec 2026 14:36:57 +0200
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
Subject: Re: [PATCH 07/14] arm64: dts: qcom: lemans: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <tyq2ws263okbo3i2y6sigufvdgiatvppel4gy2rmmzu237wcaa@fjjitd6sylwm>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX6Z9232kHwIHC
 fS3UPXH2dOByCyT+xwjW9/WhRFLsFwMds9lEA3kS5VqbGf11hLVo4hCtOJsC5aaK+2Wq6Mr2b/9
 9VHrA94MD6ibTmj5whyIXt4BONRDjUoJnOSjvBZnAPdU5zn8qcdfQylxry+xLctqAzUpNl28aM+
 DJixuyNfyibZoG/J3VQcKXZsiJC8BkqAhLnMd9i0nylggqpSP6YLf9AuHHkKUGZ+ji5ePoj3Daj
 tJQpO7H/U74wvaE/VhVdXrTXzvWWOx/4i0cbshCmDzv83VHoAxh9w1MUYrUtyS/EQuw2KagjvfG
 uWY42GhQIjkzcl4kFi6JgJfiNqcFGnAduRjO0Uee1aJIo5dZYBf0gZ2VZPdv0CEoC+5dWbbSwf+
 n6WaCHsVatGFC1lsfspv4DBnS1i3zlaGd92B3mF5d9ZTqCGQq7cxX2rYpSwOTAeIongW+3LcBpJ
 9SSxEtHNrtacYLTDlSw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX+WBbC7C8FYj2
 JRz53DXhh1iH9aANeialWDBgiHKyrW9S35JPQycsVaXLjEVkxPgHjovHqv91TRMn8WmWiLJbadO
 nxiyvURpSBHNvXJgVv0C2mk++UCcAkM=
X-Proofpoint-ORIG-GUID: ApKw6QGZ30-ouBWwjZBv3bgt0-_qCq_6
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fe2ec cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: ApKw6QGZ30-ouBWwjZBv3bgt0-_qCq_6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:34, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: f7b01bfb4b47 ("arm64: qcom: sa8775p: Add ADSP and CDSP0 fastrpc nodes")
> Fixes: df54dcb34ff2 ("arm64: dts: qcom: sa8775p: add ADSP, CDSP and GPDSP nodes")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
