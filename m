Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424372;
	b=JlIk5WAKqFTNhtxmtxLyctpZhW+dvFvNW/n/IsaIfV89CByiJZRAx5DxKLq726kVtKiW
	 E0GuUu65xMbdSoGF1owredb3pU7BOdPX5BU9hHA/rYs81P1kLCsDfhIKDH0bZRZWdMqNh
	 VFfmSCHgYyefvA5YD8f3yUGo8+Qo7KkLYZa24fFW6thFXstSwyjnV3e943l0fyTyXFRAx
	 4dE5F7NXYhZLUTTZa2hBJswoHk3/k9ezYOiKk4sHs5oCqR8a5dGtFZ5nVOLQ0g20RFzQQ
	 4ZOyAM2vnLhUmqwnvPCWVefMU0RKuo3QaH39BkDJue5le+z2qzjSlOBaYSXpGcWaeww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tW+fAa7bUAX+iwxOmm1FCUWtiyXmPXTwpBRDE9YEVtI=;
	b=ma/tepoO/eVSq7zcZl5TebWX6hX1fLDOCfcbpQgmktJhwen2tygrl/s2uRWg1JhGja5J
	 jZzcczBf+DvwP4BS8JZM6Y0oIem2EzgRnKTRSmic0/y0HkDrtO3qAWYfNe7RbOq/dEBZq
	 PKXU8lkukMkIkvu0uS7rr1sKPQAszQ+GlX+corlSecVadk3KAvzwQrfV0ryZAb338S9xA
	 pzbdLC63eVUn2OA/fl2cu/YsMG1s6TP7yrpTzFDGTLUm6sJuABG3Ld+xcjAKDUV69w406
	 mgJLBKBEgdQYW/dOlpV3P0Uz2K0DwqdDy0RE6g5iKmv2qwdg5YU9Li+HlFiMgoCz7eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DENxD33o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GuuUezIw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B19606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B19606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DENxD33o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GuuUezIw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFqC3506341
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:32:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tW+fAa7bUAX+iwxOmm1FCUWt
	iyXmPXTwpBRDE9YEVtI=; b=DENxD33oWTBF55zbWS8/ZacqRYtyIHsisgt4qWyn
	RY+RO8zNKwgrM0xQjzO4fphp03ZBQn0PhWHE6qoBTSenkkGthPZXmOxWpkE5CevF
	vXTlPgjCu1xE/Gt1QsJlGdtTk6L2i5AzgxVLBZ0J5B/ReeqT7QNhsc8ltDCSVDsn
	ZnxhjOcDpa+LUKqpT6lzKWhE2bWFcIB5U3IzzIR2xjK78LZqND5CeAtOLeFBKba7
	ROTv5AsZghzt7V7U5O4qQt3r5YCHWd2Zmk8WT84Yt1GJAAdt4O3n1RSo6QyPTXlO
	3II276CTmpB14t1PCH2ytftsDoLgpYQxvgKI/ZZIE0M2Ag==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7txn9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:32:50 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ca2a4489so259031137.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424369; x=1798029169; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tW+fAa7bUAX+iwxOmm1FCUWtiyXmPXTwpBRDE9YEVtI=;
        b=GuuUezIwNI7X8j7rC4jp6DmbG4KmAuWkCCMTxNVX2ng1BY0k2kyBCVfX0vIWEKXUiu
         AJbd+YLGowl/54Uem9nxqJli/5JJpmPsBSzkGNc+SI3U8JuZiV8cq0g1iRCgiLOgcKOq
         xlcq7NrkDiQRB3BkeUhlD4XIYLXJnzHRK54aoXhxLTyKOw9XkqWXHDYhsSOsX2e3Wgl9
         OEO7TwpeBYOTic18oR5S/2w0NqnWg6n0hoAa7G1M0GB13eGZZ+aaJW499FOvm8UJOg5l
         vbUXBo/+7Ouyg6Vq6DcfQKiraZc6Pq4i2dNHnu8Dvk0uwlSVAZ/i77RmLJn01fYT/dt+
         CRlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424369; x=1798029169;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tW+fAa7bUAX+iwxOmm1FCUWtiyXmPXTwpBRDE9YEVtI=;
        b=ccMpNIKj6KEdfPk9r4LvlMLnopkuDBteznV4nRTEzFNnpJdHGjumaqeCk+1p6qubmB
         tOqRd5ll5cg57mCX8QeIHWjLJ3S/qi4X24RZFQETPN57Vq0YtyMj5PSpZ9U+J05kuss+
         kAQe6o/PmnOSusujBWCcm6n29D4kPL7S4y7aARRb9IB8G9+xcx42bhnJPdumThdTA97w
         Wlk2I3LScEtf9YdFIsE9TSUYtwPrADyq7jHVVmhMsPoxX/fRB2FHZVgKK6Ny05/ehgkn
         ceZsPedROmwQFEyPZkIee7roFBUsQWUcHZCyAis+xXXKaMe0+CDzarevAF/heHlxz8ya
         0QNg==
X-Forwarded-Encrypted: i=1; AL+hErEIwk2Zvqj0cOGHrAp1ifVSj8AqnNrhkfAku84leTIQRr3+o1KTIjDc8XvF8vcy7dbRbHZP89Ms5KcX@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ/m4nkEwLRvd5mzf5O5bZGCWuDVJP3qfQug28cujB984Ej3/F
	D/UUAUKeBRGI7OaOL6iwkgcj8u0r7vJ8Ww5MOf2ZbonjgjNo5Y7DeDZFnNEbwLZDavnmxcMPEoI
	7bblplqA5mROStDTzm/Co2+3rHIr/LDDn4FE2ao3d1FzdkDYuLKiCGzYWk57F8m6K
X-Gm-Gg: AZFdTZfh/CC1+Zrdq9CPQm6n7V0AmcDPLJu9JgvwfmGFp9N1Ie9BHE/LPD47fcCLgf1
	Eq9/bomQzB+JWrB/4jxc5Sc1Pm0V6xaoOAbejreR64Keqm90CUoeLNVMS/XVgyE4n/hztJDNVcM
	Vvkt638fhHnw/8GANh+t54MYVIWGe3IXTg6ifdQzstoRP/nbNHHlFPyWlN35uYjVXj+aqYwpf9u
	cNzQpTCujO4XOskiTzdOa//rTxNAqne/BmCOdB+BxjlF60gyx85b0GNXXivbyO/TPRCBj4WG4zV
	iqsJGkESoCf5TcdH5dV5ST320xJ6unzBZIHYDIRODp9zMkLai3GcA+nHlrKYPmXzlRcFPV1xq9n
	u1vG6Yha52ZEKel0LTQ452STMktsIGpJefBqqx6MY5LCOBT04hXDTpK4EbIJq9BklAENhHk8N2Q
	JOPF9Uo9Wu+tmZMsVCSEY/nVMUrm5cT7DQ32g/vM45exeIQAuvFsd2XkpoACh4INJS1Y4u8RAL
X-Received: by 2002:a05:6102:578d:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7dbd257feb8mr695126137.18.1797424369259;
        Wed, 16 Dec 2026 04:32:49 -0800 (PST)
X-Received: by 2002:a05:6102:578d:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7dbd257feb8mr695114137.18.1797424368759;
        Wed, 16 Dec 2026 04:32:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54fdc92d2sm326081e87.66.2026.12.16.04.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:32:47 -0800 (PST)
Date: Wed, 16 Dec 2026 14:32:45 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bharath Kumar <quic_bkumar@quicinc.com>, linux-arm-msm@vger.kernel.org,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
        Chenna Kesava <quic_chennak@quicinc.com>
Subject: Re: [PATCH v2] arm64: dts: qcom: nord: add CDSP FastRPC extended
 context bank
Message-ID: <zxuo2zfn2adq7tpjbbxl2okc2mtltpn7xdy5coz4cpj7sps33u@g6xb6y6nd7zp>
References: <20261216-nord-extended-mapping-v2-1-68aac1cb194a@oss.qualcomm.com>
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
In-Reply-To: <20261216-nord-extended-mapping-v2-1-68aac1cb194a@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX8TGS5/M66ZIl
 KmL4cjEZZK+ZoHAIwYKgnjGfLAzqpKOr5PKx7tCc0iQ546PG2oSz1Qbdc+9L1xe3hiZy3lKZgbp
 iAZGBG52S7VEuzRsvol7vGUCFhldmVHO+HDM+kZG56Ya/u7SWxNS7WbOtyRHLsIsZjddkghOKwA
 0U+mtaENNAmVTjyX6FRRLxUoxeglNzH55gCuwFX2cuKQDk7+c1LIqXgrN+PxqVUlDfKetnVKQa2
 gAgZwN7T45iPNaXIGUSTmktOdoIb98EWrCTkVAXltblUMwXjS8KHahauDLF0+Z67NTspAbSXdk1
 euh7qNFp4CU5evipUMRGe7f2OXaUN3j94uI/WSEoV7bB+pkgIYvqP22QkZSKi87YPmHb5f1oHvK
 2D/rswbo56cuUdrdRgqR9+6XcLbv/6ps1ap3JpKkRqg//BCwBRyJFRZOb6TPbhZg6EYGKwGZLsf
 Ej85dEAF7tFCioLySAg==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2284f2 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Lld7LozobZg1X3eDhaEA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX4d2zWYocPqqC
 UTFGNynMNZubO6nHl0xuqFFHUzLAQGPimZ6R6HZb//0/uJdmw1jSKYTkOtDi0k+nthIg+gVN0Fk
 3eeFFTtCyKdo+pIFaiIn6SsZBNncPUw=
X-Proofpoint-ORIG-GUID: LVIXbBMT8so1xcbu8q6GBOVouGR7udkA
X-Proofpoint-GUID: LVIXbBMT8so1xcbu8q6GBOVouGR7udkA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

On Wed, Dec 16, 2026 at 05:38:26PM +0530, Anandu Krishnan E wrote:
> Wire up the last compute-cb on each of nord's four CDSP instances
> (compute-cb@d on cdsp0, cdsp1, cdsp2 and cdsp3) as a dedicated
> extended IOVA context bank by adding iommu-ranges = <0x4 0x0 0xfc 0x0>,
> restricting allocations on that bank to the extended 40-bit range
> (16GiB base, ~1TiB size).
> 
> Bump #address-cells/#size-cells to <2> on the remoteproc, glink-edge
> and fastrpc nodes of each CDSP instance to accommodate 64-bit
> iommu-ranges values, and update every compute-cb reg property
> accordingly.
> 
> Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
> ---
> Changes in v2:
> - Removed Link: tags from the commit message
> - Rebased onto Shengchao Guo's compute-cb hex-naming patch and
>   declared it as a prerequisite instead of folding it in silently
> - Restored #address-cells/#size-cells on remoteproc and glink-edge
>   nodes per review
> - Link to v1: https://lore.kernel.org/all/20261215-nord-extended-mapping-v1-1-48ce24037036@oss.qualcomm.com/
> ---
> 
> ---
>  arch/arm64/boot/dts/qcom/nord.dtsi | 140 +++++++++++++++++++++----------------
>  1 file changed, 80 insertions(+), 60 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
> index 3bae5438ba0c..79e676dc86c0 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -3054,6 +3054,8 @@ remoteproc_cdsp0: remoteproc@1f300000 {
>  
>  			qcom,smem-states = <&smp2p_cdsp0_out 0>;
>  			qcom,smem-state-names = "stop";
> +			#address-cells = <2>;
> +			#size-cells = <2>;
>  
>  			status = "disabled";
>  
> @@ -3065,18 +3067,20 @@ IPCC_MPROC_SIGNAL_GLINK_QMP
>  						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
>  				qcom,remote-pid = <5>;
>  				label = "cdsp";
> +				#address-cells = <2>;
> +				#size-cells = <2>;
>  
>  				fastrpc {
>  					compatible = "qcom,nord-fastrpc",
>  						     "qcom,kaanapali-fastrpc";
>  					qcom,glink-channels = "fastrpcglink-apps-dsp";
>  					label = "cdsp";
> -					#address-cells = <1>;
> -					#size-cells = <0>;
> +					#address-cells = <2>;
> +					#size-cells = <2>;
>  
>  					compute-cb@1 {
>  						compatible = "qcom,fastrpc-compute-cb";
> -						reg = <1>;
> +						reg = <0x0 0x1 0x0 0x0>;

What is the meaning of the addres <0x0 0x1>? What does it mean if the
size is <0x0 0x0>?

>  						iommus = <&apps_smmu_2 0x0301 0x0040>,
>  							 <&apps_smmu_2 0x0341 0x0040>,
>  							 <&apps_smmu_2 0x0361 0x0000>;
> @@ -3184,10 +3188,11 @@ compute-cb@c {
>  
>  					compute-cb@d {
>  						compatible = "qcom,fastrpc-compute-cb";
> -						reg = <0xd>;
> +						reg = <0x0 0xd 0x0 0x0>;
>  						iommus = <&apps_smmu_2 0x030d 0x0000>,
>  							 <&apps_smmu_2 0x034d 0x0020>,
>  							 <&apps_smmu_2 0x036d 0x0020>;
> +						iommu-ranges = <0x4 0x0 0xfc 0x0>;

It would have made any sense if <0x4 0xd 0xdc 0x0> meant anything. It
doesn't. The regs should be 1-cell. If that doesn't work with the IOVA
ranges, fix the core instead of declaring dummy values.

>  						dma-coherent;
>  					};
>  				};

-- 
With best wishes
Dmitry
