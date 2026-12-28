Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476788;
	b=uhBEdw/6pfaPTVjljhQseJfSV4Z8X/aSCG2B0I8ebsIpAswVYXKLiIbAbtleFp4tJcVT
	 1/JPhIk6C1yThMeVYO/UNkBW+gT4PgUfKDKOhNB/28Hzu1otEMPOAYpmTIaBVmgUYlzvy
	 tOF7fhDyeVBF2a4t7sSGgOT2hpR9acoail75HTcEFvOM+ZMqJT0E0u3h0f5iil+MuxL5u
	 lfolSMvzWl+iiXhNxf1emWTu89BULm+At+zuja94dRdI75MjL0Feh8Kyo1Wd3GiSl6UgJ
	 TVjt2GAO0LZbe5F6mNOtDypL0cj1cpXC7+vTClLiIDIy+h/Tmq7goqa4CxreeOmN0QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=;
	b=xffGPTs/9xeiwAOvAqGg3fHVknVBJ3V0UeSdBss3oxn2c3AZVyH4DsHE2mx38wVjcQj+
	 46ajcKs6xZEk/7dFv/G5MNhljxkj0DMOUJ9ArQrskw0E0yy/Rj6rmKTMv2JfVH1BgHsFR
	 kHT+Sfbe/jAaj90KotN0s2DVIv9/bjqfLfCCFLfhUslfE6bXxdUsk1vyVHYP4Xtoavt1G
	 kDOKnctsAnW/2pSVTv7Fn5fr1rlN5I/xuycw9OX1g4+6rLa2Hjqj55AY37CN8PeYF+ZkK
	 GTYnvpHLhbFk76hHDpdZia4Nz0IpH8sk6htm/xcfPbdpFaPvehu9VJNcEoZrYHyBD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ez4ffxwr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSyW3dkY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F90606A335
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 16:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58F90606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ez4ffxwr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSyW3dkY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFl6Bv2426519
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 16:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=; b=Ez4ffxwr/mGoi7bV
	Da8BtotFZtPinqRXuBhB2q/j7wma137ZNJ75Asw93QcVm2Rj829mZgEvWHI3pHUz
	XuHBYQfrYr2X+1Ji4m+pVr6Lo7h6kw2ti2GumVTOr5VFYTJiiri6bBVNTTowA+a/
	FvpYz1kKpdyF6wDCPEiN/eMOzN6v9xI0DZ2OoGlzJID/zW6dc3cdc4mcIDZfR4Pd
	0L68yCLFqHTxvUKs6mnSdGiJW6YYrfhriFatyXvjX0lZcEYcJZaNiSyiQHl9aPTe
	/ByWPDzp1Omsoe5x9N8tpHmOrnHRbuLpJhtgoyoV9r4yZQ2I9i4gkUnrnWjZ0RTP
	rv8H3g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfnu18-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 16:53:06 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9538d0fc59aso1114172285a.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 08:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798476785; x=1799081585; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=;
        b=PSyW3dkYVqjdmzgpWDsHxMD6fQi+75FAz7s+WDDgFpofuM4DVHf5lBTNcaPIK+/qDW
         Y4QI8XVwMFWRtb0UhC6tRW1mm0uOFAiKayb2kw0ryYZBAeS4q0WP5eLctNFn8Dnao9iy
         /SQBdc/qhk/s9l809aLoGRzOnvjI3cfDqtiHPFohdBFwel3IfeOS1ix72MtHtSv39JTv
         /2FDiRMv4y/7w2xYtZS0PRr/mq5T5NEwylfAHPkYqbZmUPVl0d6VxmM7v5InEom54Nwk
         grA3ltUKT+qnuJC6RlHDQRLa0IfeoSuohAaae+dPYEMdp5MSXtHOdTIAJkOklGcRNUxr
         dxSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476785; x=1799081585;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=;
        b=l7j2b4wqJmU2QT3ppguVZeOTYnzLfogRkAlFEGdevRe6KYWkv6HqkNN0TurEd6VKQi
         QfWxKo1h2iiWwED64L/MbG0vhmyBKoh1HCAL561S8ai28mJkyDRXkDGSYvohZZpbDScD
         ndUtH4OOpDCk9hNTwjqshffLUbReQgDRa7ZUZrZW+SbZzglODDCWr5rnFvTl3lIHDExg
         PUsI0wJN3+9v7xxsGK+XPJADCBpv++c78Lv6aAk9+u4RSXEIy9cujxWhdlcmUFHe+ciA
         lvaDDkzPCfGidBqC3ymF04BdpzMA+VPZvOfSSPR824xmDfYi8wDnQr7weNStIjj1ikkr
         +c7g==
X-Forwarded-Encrypted: i=1; AL+hErGcrvuGkzodIc4piZy578wQVOghdieQ25UwGs3KQFXmghpvPUbTJStzwNAVrVQSRCvKcWs7KAgtAG2J@vger.kernel.org
X-Gm-Message-State: AB4q+uGLjqcw77tw7MloJzcBYHX7oaxUr2ZdUbk8qjij3b9He+StFUum
	mqfpXCFBMnmCRrNZ83dn7prm/G/wOAw7NvCyQLUCsenvNMqmosRmadngeGhBl0fCBkHf3o1IzBv
	rW0XboOk40r4siV2KBgCZf9vjJO7mKoShB0mwBwJ74VE+xyImlEbQloDREAzQ2zoQ
X-Gm-Gg: AZFdTZfWnZi2z/1OO168SnLCGYPLuuZeNueiJP7qGnBFPDVRD5UlojdNV/F7gXA37wp
	fxcvBHEoCTMCdFtia/A5OMgfcTsTdZ0HYO9+O6RaDsnXUKb2GrZe7X5Rdljktykig1eEkE/3Dl9
	TpLi2ROu5qKjDVDWI5YF5/UCIfrrtmbriyvzZ6ejFlDU8uEsJva7YQK0ii0LDUC6HiD2PMSnVTI
	rYx0VUv4nHTDj8hlUM41kYtvdF5srzafaXzEPGaarxfykQywyxiGmH2Sn/bqerwTvRQmKrWIGdn
	5Bxrp/AxfECOiKidPS8ZXN4FZIwl2LmOOBqmntkw14vYkt7Y8YoEOGCR0kWFIHr04SPSUuGfPWC
	dIynBNjMWS5v0/NI67ZxEtn+9a9GkykGiR69WF0o1lqK6+eNeT/IdjE4/AYaCb6pOWruHfmD9ts
	jitHT/dnoA4ZeT2QklICwSBGzERHKrh5XWod7ljZh7aMIXZFU5ZmY3WEAAgI+lwfL+PP05P9rNR
	GEorSs=
X-Received: by 2002:a05:620a:a705:b0:949:73f3:843 with SMTP id af79cd13be357-9562c4db86cmr2770765985a.74.1798476785417;
        Mon, 28 Dec 2026 08:53:05 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:949:73f3:843 with SMTP id af79cd13be357-9562c4db86cmr2770762685a.74.1798476784927;
        Mon, 28 Dec 2026 08:53:04 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm35413626f8f.11.2026.12.28.08.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:53:04 -0800 (PST)
Date: Mon, 28 Dec 2026 17:53:02 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Jianping Li <jianping.li@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] misc: fastrpc: add UAPI flags for extended IOVA
 mapping
Message-ID: <azKT7rGR28l-BUPo@tern>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-4-5dca3aa2c2d3@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261007-extended-mapping-v2-4-5dca3aa2c2d3@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2NiBTYWx0ZWRfX7K3bgvZ/MO0L
 ipW2HjocSrlrTcj+M9uwyqT6jzan9EClZQ5gA3Pu874pTNuuBW291a36zzkiEvh5GFmCTJxlHRM
 pp/pBthE5c/yXpmkArhIbgr9AYnWHeUdEXhPCmrIMC+pWDLJ+SMEpYxHbcKEWsA8yEQ1VHpxt+0
 ZwnPSxybwuJJAKd9mZg2cv4HZuAedtI3rQwLtdAVeqJwtuRqe1Uy/TzYe1IB5rGywNtl1J7Z2IW
 xFgbWIsmPWkDfRgTWFdcnY7Ln7feA21ZkL2SkDTWAmJ63upUVdYyXeqMuefpRJRjFiuspsqgaB4
 FEQ/xm7Bk3iOQ4++GjWGE0b4aG0gOxvhPAuIsN1X+g25HANvhRX00CWWZsaQkxmG1+VVhqX4lIc
 H5J4r658umJ8JGA30g8EoHHrzwcpBm0QUvXV1gSfpU1dvI6g8DlA9ut4hDXaxfMbi/Rc800sNPR
 llUrkEp/qYKJ6aUgM3w==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b3293f2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=G1Z-9kc-5AjfLdkYsBkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: GL6naJkBKjyuc6doKFKHkPwg9_CGDEgK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2NiBTYWx0ZWRfX8UlsypXC+9La
 Ock83Axi+1WLmB2yK3ZsbiJg5YG98OleMI2YnKMpmJdBICfGHFXd+Gz/tGVypOcMOk4ocMEpVD4
 9VlFg6TwI1wLkCiz4ixeZqkHFOQ1td8=
X-Proofpoint-ORIG-GUID: GL6naJkBKjyuc6doKFKHkPwg9_CGDEgK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280066

Hi Vinayak,

On Wed, Oct 07, 2026 at 05:07:51PM +0530, Vinayak Katoch wrote:
[...]
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
[...]
> @@ -252,6 +257,7 @@ struct fastrpc_map {
>  	u64 len;
>  	u64 raddr;
>  	u32 attr;
> +	u32 flags;
[...]

While rebasing this series on v7.4, I hit a conflict between this patch
and f116b7202308 ("misc: fastrpc: avoid duplicate DMA mappings in
fastrpc_create_maps()"), which was merged after you posted v2.

Both add a "flags" field to struct fastrpc_map, but with different
meanings: v7.4 uses it for the internal FASTRPC_MAP_DMA_HANDLE flag,
while this patch stores the flags from userspace in it and compares
them when looking up an existing map. The two uses need to be kept
apart, otherwise the comparison defeats the fix in f116b7202308, and
userspace could set the internal flag.

For my rebase, I made the lookup only compare whether the maps are
regular or extended, and only stored the two new extended flags from
userspace. This is only build-tested, but I can share the patch if it
helps for v3.

Best,
- Loïc
