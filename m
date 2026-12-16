Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424170;
	b=dUfT8418c/41JpC8YClj2cHAa31dPxQPfzKIoeRyyRbDA3A0K828TGrBckGi5+CuuDDx
	 JwdP1zO3hMI1TehCa+JSfM4+YA00YKWr2eyqZKxYzgx0Xe4dfZGzVe0nQZuybrLbreRur
	 cBgqoTO3vHvOKaMM44bVZJltEB6/3orAplz6PMuLq+w4y++51N/qHXEukSvR9fARINrlo
	 AOQfV0lzlxTNfOQVc7YS7rgI/0K1H7Pyt1pzxRjXbrhFQJcETeX0o3TE5nAUr7hOTqxGB
	 CuyBetPd/lrBfM/eezvUvS04TBT/pIJjjrLemNcmOmSOrCliXQxba+OnSoAbhIth7tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424170;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g+XhQCzl2opQq8PXqfHVqQE9VdZsv0b1qoCCYXdbhyE=;
	b=iyoRkha3/3/Y3R99fLd8MxA6z0RloQK4GesGjY2jz9mqMRXVfeHpOzZtvcj41DXtgpTc
	 gncMjD/zeP5tr2YGs+bAHCyF48a9bHGVh2MBz7+8GgXDFbahdJD6S6e+j2WLXAYJX1maD
	 C+N/U6pCd2R/tqe2cYf9sngxK8axZ+HC5xReClebxStWlvKdi6LXc2BgiupcHf5i8AbkR
	 2Ik+B2Zuzzilz6+LJT0UWH5E3Psd42uOnHoWZ4q3Hf5IcxX3/IIECajuZ3wB0gfikE6/v
	 /n+BT5O1LR9e3ex/S0kiVpErnbzw1kffVTaYFudwKG/nRz0t6agwD4riIgthXWtMVyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGUAPKXL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G33YV9uu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85097606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85097606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGUAPKXL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G33YV9uu
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb3Sb3380360
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:29:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=g+XhQCzl2opQq8PXqfHVqQE9
	VdZsv0b1qoCCYXdbhyE=; b=WGUAPKXLQY+sqUnGauVO+Wee1GCXcA7xGsYnb/jk
	HJMlJGKyjHaIFtcVISJv/rg2nnIP80vklMY0VNLpmuBqllkGnqxq7d/Dhpyc6RcA
	CSWuppWvaJD3uF2i7TXlQyEqQLTzQJz6b5DhdA7lGu4OFKa9K7Dv4LWmWUHCPiPU
	GXB94j91hcCtDRnpel3xSetljEFvq1ZEm+yaRYN7MZTlz//gzd64sdZCmlpa5AV8
	G30wTRwxW7taRYELv4vPwY5q43OK4m/erhEAVjaFZIx5Ic1covDMJ+hq4Vtn/prN
	unHWqM5Fr/vEUwc7H1103I6gvVFteeDb/fcny5J/Zmqu8g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a92pf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:29:28 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-560292e4c75so37473331cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424168; x=1798028968; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g+XhQCzl2opQq8PXqfHVqQE9VdZsv0b1qoCCYXdbhyE=;
        b=G33YV9uuYw8r4QK7VuN7uGKMz9fZsMkUQIb6AhegZf9iuwr0vvNB8kt3CE8ty/1QBn
         VC0Tw3mGpRr8t8Rsyg8TYMc+et4KfOS5rr67VRkFTUxWYHbyxs0FL/jgixVPgbHn087a
         L6j5MlUL7oqvbsCsVyJf4hdG0ugF5m217vOz16CSE2ak3r2dygmW2gQxseCzR6/V0P62
         dodmzdDlewcq5Y81uoyTg4ZFkSavOwLSgmaqdaf5xokMik5qdk+w53GNryQnIFhSWlOj
         WO0p/UyvXnp3nG9I6hLtZN/ddmXU+9ucTNgU/JLq0nw/309U2Uw/d9gwytQSQKnXQnqp
         iD+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424168; x=1798028968;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+XhQCzl2opQq8PXqfHVqQE9VdZsv0b1qoCCYXdbhyE=;
        b=ab2BRxaQnVXucGgP5sfjyGuhshz3/eNEYLbKN6AJfYQNa/U1iYez4c6hpVI3tl+Dwz
         G+qsMFMxdGdwy1q4lXx8LWcq671t7bmdJTBTspysDNy2pRDrM491cF7s1AXbztX+jnFS
         GnVbyHsi6yenF+JnTml+rqdqys8K94ks6FMBFAL7Vw5sboyd1k1YCdmC3LgFSI12NfGP
         L5D1bYYQNvN7R5BBDtMTy5F1hZGKcKBBkMp6wdstQ1z1DJq0tlTc5FzTA2ncdAlaPngJ
         b8oUP8pAXJ/WhMuHM8q9dZdx7o7YjkH2DqETsCZNKMXIkMssnkeQZqNfUwZyZi5EbMhE
         GA5w==
X-Forwarded-Encrypted: i=1; AL+hErEhVdsP4n2aTlN6Ml7m8EiOr/0pFUXm56MEjajWdhIHo1GvXS6dVbXXuhTKtCX3gVeyfRN4mkdna4Ma@vger.kernel.org
X-Gm-Message-State: AB4q+uEFsdMLZwzCDxjuwSeoIYMWKb5R2SqYRfDBIw+j3UKXaufYMQjR
	/dx8upa416IaTNJ7vkIjG0B09NgxtcVu0g2ixxl+CMy/6YB89AeEk2FPaFs0uUXMtewSINSkHdM
	PB+WHzJbgPYGuCdWEe83uAhGz1I8/NsvunAVYkrFWGyV8Z/aapprY7ennoGqo4GAI
X-Gm-Gg: AZFdTZdu9jYivc36P0WPOFrjxsi7NB7wX+ui2rpBSCtxmK6TZVoHMWtJTOsxveOy5rz
	EDpD+PUhWaMJhOARjwgO+lzjk0L0j4Er0myUV3nEm5JbcvfCFZMwiUm9UXpzayZ6bCut7iIfKSV
	gmVoch0KCgqf7KCwxEhF7a9HxKwp36h7grdehtFs+BGLpf1oBod4TqpR8yc0WJ0xzRX4hsO5+jY
	XgwSzf5bBFQ+T9jwn8eTg1ZWuj1LUfpMpCj4Fj8J6ZFQthcaVYMqI++EMMlxbYnZJ/eiurmM774
	PIquqtN/ZlCw4ghmPqcJHw6mu1X7FkdodDxGmQa9GtQiABPSPS6URnAd4pHv+v6ciE70ulGUfao
	dyEvf4H6DVsJveI7Z8HKYo994UZAhcjZ6zapSLLGY79u2vwP27L9MVem4FzZTE5H4uhK7ca5dlc
	OutJOTb9+LnK01PU0QMms9vbNmM3Y4U75CPC3F6xYY9J5Ma7Qtnjm6/vHs0NnTg8PvfSAonTjA
X-Received: by 2002:a05:622a:5610:b0:536:691f:b7a7 with SMTP id d75a77b69052e-5603dda8d74mr41147971cf.29.1797424167704;
        Wed, 16 Dec 2026 04:29:27 -0800 (PST)
X-Received: by 2002:a05:622a:5610:b0:536:691f:b7a7 with SMTP id d75a77b69052e-5603dda8d74mr41147611cf.29.1797424167277;
        Wed, 16 Dec 2026 04:29:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9df37627bsm6113941fa.40.2026.12.16.04.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:29:26 -0800 (PST)
Date: Wed, 16 Dec 2026 14:29:24 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: misc: qcom,fastrpc: add iommu-ranges
 support for context bank
Message-ID: <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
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
In-Reply-To: <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b228428 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=GMoaFNFQSz3BR7jWtz4A:9 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: HiWd9Vp8VTemwFb48HTpb03oPNeqZuJo
X-Proofpoint-GUID: HiWd9Vp8VTemwFb48HTpb03oPNeqZuJo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX2imBaRJ+iiQt
 +yK4vuNwLdIqAtpGoyqvj6PKv210DtrORHkI5Ck76/Ky06gfEeMwdmr6LFMs7U2A4oMBko9xLF8
 BUT0BC1fFI+2qAxSJ8AlymC649DTTns=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX/enVGkaR5onA
 iMIq+PH0ukSceAIbeBhtWq18v8WABIK7HNmrSuoN4Gh9/nG/7aSJfho4vr4qEvME1sj0oajScEX
 xM4knAPB317YQDuXO0aKyE9hm5wtXg+Z2SXlcAHBymUaRKPbEn/im2/3W1LfLdPySgeXaCa56X7
 M3yJT28zB8ae7ILQQ01OuOJhDsSvearI7WdCBKDRz87aE9LjQ/V3TZOKlP413PZRSauUFjLEbRv
 HZYAoGx+1CdNwl2cyt7MiJAe+bSUjXsZ7wZ5+nMBX5CTKT+dOcFyIzguRKjqTlrmUEgckhK88wz
 6hWOKwq2Hu1mJpUUytbdKcWBkurQ1nQ7MXLQ8zptwwHXqjYxbCybPxsRoRQoVhW4tw0mkX6kq9C
 wJhD0xNoi/2D3StGlJAVRTKmPWfZ7kf+q+EW6fK320dWTEHQDsRjcAshrKH8mtkiyMhOLE+ptox
 IL2La0W0G0GACYZEWwg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> The driver uses the presence of iommu-ranges on a context bank node to
> identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> the IOVA ranges the IOMMU allocator may use for that device; any range
> not listed is left unused.
> 
> Add iommu-ranges to the compute-cb subnode properties so the DT
> validator accepts it on context bank nodes.
> 
> Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> allow platforms that require 64-bit values in iommu-ranges to pass
> binding validation.
> 
> Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> index e945c8ba75e3..f4ca9a767255 100644
> --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> @@ -73,10 +73,10 @@ properties:
>      $ref: /schemas/types.yaml#/definitions/uint32-array
>  
>    "#address-cells":
> -    const: 1
> +    enum: [1, 2]

What do the '2' address cells mean here? The context bank nodes are not
directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
matter anything here.

>  
>    "#size-cells":
> -    const: 0
> +    enum: [0, 2]
>  
>  patternProperties:
>    "(compute-)?cb@[0-9]*$":
> @@ -98,6 +98,8 @@ patternProperties:
>          minItems: 1
>          maxItems: 10
>  
> +      iommu-ranges: true
> +
>        qcom,nsessions:
>          $ref: /schemas/types.yaml#/definitions/uint32
>          default: 1
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
