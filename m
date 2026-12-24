Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121256;
	b=lXhbuPRvzdgDwN5rMB1zFkvbggrUA7jYzXaWrVuVjqwKhGKYYdWKWqwmpmH6WpfDQhe7
	 zEEViHEmeXZ+eNGJ81yOCDaAF5K7TiYFIX35wxLES6URhkKTK4IN//cfAUN90sEv+0Ne4
	 qyAR9Sbhn1/mX4zdcUTG7xYNZwR67O0N4NsPZZMJsq4L2cKVvitbcAvMKFo7DJPexQdTu
	 1EpGjWUCL0EIGTkWC1CICCLM47LEoT8MVWcwdT8bvWcSBB7BaO7Ta0Gv1UCVgT/jekq5M
	 E/FaF8YwgHl6HyOZPLyVOwpb0cGH9BwwacIKjv+i6c1FVHx6WkSHYQTKXPgZ9XyoY9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
	b=XgeXBEYf/4DVhWuN0BzpDbpTrBHDZIzFzRD6swK7HXo+P7IO3U7nFxu5n1/nsIjQwExQ
	 0Twod4aQAafa1bLHSwhjK4Wuv3FMsSIeXOAFb09J9QCnvHEDZIjiOhlkGl2PFu2U+HY6y
	 XgDR4FRAmSULcga7Bfu2TjjcX/jd9X+wcJ+M8Oz9bepBlJxxDTEYaIF3SE2bykDwhEYa2
	 mAjgyH7JN+R7dkn1NmLq4W2LeJ6V6R6EU0QTg1RVmFm/qNvGtsCWAgpRPR9AWvq6FVDKw
	 vzTaLqq+gvPkC6CvREPwAIH25mo5JQ7h7ezUsv22uDmVsN1DrACBdnLWBaTWK9AfSyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMPVbILK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cCLP45ma;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEE9606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CEE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMPVbILK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cCLP45ma
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3JF62701680
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:07:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5bz2OL3mpN0BdRWldo/6ewVO
	Nb1CkhidO4BlDQGhvEA=; b=BMPVbILKjpmuhxKsKCx4yaazcNMJ3fFwdd8tkCxo
	HJh+2QrqS/5MbryFtrkcw8VtYc5QRU94danbnTbKorvayYKa83NqIm50b1ixDvo9
	l0vQIEkErX/GiRBlJDm1fCFyA/LTfHG7+CHapkzY29y6dXQ5KREGHWhFSNt+CLt/
	AR5JKXNnytMwNjMfNJnUpvkteEUHQDqbHQxL3GFnc56lteffbX/qsRNor4QciaP4
	sEdby/AkeGC/5DzH2owXVhhmn0lshw/cRkq8Xqvt4bRFRBz7WWlX77uBK7tLa0Dk
	LCmQcYjlkHOqj3cTdu9OOoun0i0RDpdJKinNghsmGw2Mjg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndghw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:07:34 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so150351241.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121254; x=1798726054; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
        b=cCLP45maSTzJZxiqXyyNXE5GxzonpA9nnPltaKJcIETpHVTdgeIKJ4ReZS+ZJUd7x9
         HBQ5tgcLZiCii+mPkvcEEWbUfxVboUOSiNN49DdwfEny8IlRDCuoRz/P2EXVSYy3vICu
         4JkB1G+MGwz6tAms/WmGZf2UahQxBPNwW3dIA87krweaRaYMxPnU7PupRaS6NzAGYVLy
         4iALdKicOVcHs7DQRZ3zzOCWt9GKB3mCE5agFRB3uehP8usQxrkkHTVIpETlHzIdyp8X
         KGr7xYYQusHXz6J7WHcOXRAyZ9YgIroyBPLHCS3TRI5YIgck/3Sy3guryQs5hxm8juuC
         owUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121254; x=1798726054;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
        b=nRZLa/XI5QwxoJsn6YQfncRFtNof2DSLd8j5vqPcsOufyigrqYFCDaBEGPVIChHsoe
         JWSJU+RFIPEw2RQqf95IvqAE9PjYkUm8YFPi8Pqxfr8/WziUNgt5j6fjRNzmtm3QIFEX
         wCkeEw82zSP7y+qrYlN1u03G0xg7XuMRCpjMvEq/2TKiRGGqVCyh2vawWGI+g4jU2Fl9
         eE/0z/DlHOJe5trKgrWKBlX/XfZUjXazjO80e9Ed+9rxkiYX6FcEyEObbwwnBKMVWQgY
         pE/zivgz+R2aFgc+0HqX9J3EvdvuIHjQ982kh25tzK9QJsVUGPGYzn08xDjjFlRHv3NE
         obyw==
X-Forwarded-Encrypted: i=1; AL+hErG6Ir+0LevazHS5O4xlmD972D3lwc1VyiZWGpIQMej6dHnkx0UKezZaknJxFiOsLj+j/pTYECqyACV8@vger.kernel.org
X-Gm-Message-State: AB4q+uHYz54hWV+jLYlyXq5QFm8sNOzSv7jVD+CjdEh2agXgdx8w3+ed
	GMqqjRuu1KT95ewFC0AEA3Oyldt9QHbQ7latcLGPn29pd/l/3tA4yTyPbw7nxB4fEo71z5G1A+y
	eKSfa1hlgbSVt/bp+YgwcjuVVbg4AyHYNLpXvbLie4GuxwfkeEmmP4jAw4OCBXD44
X-Gm-Gg: AZFdTZfVFzikPSZld2e9ctdCnP9aGL0xHXK7oYUQU6fxD2TsVpmVIZcvnUKq4/Dcney
	ioKeawW2/z2HmIklh9QBQ3UshBpUMrRY/CgEf/+YbFFVpw1sCGD408RLUvP3sfpa+XRTAtsIDJv
	ZxttRiEuyZvgWRxXv6XgKgJBq8aJDb/Qb55h3orkHyjfjKHPUWTBWPC17DYjaYavyKBkfhF/XHr
	+q3os1J97j+CqbVyk2KbtB70QORL9kCKLyobgiI96Ifj4mhHQU1pPp5gF/OgNvjHmGRWFhiamm/
	Fi3AXG5bC+88hUzqe3KtJjFN1bmeSE5nTm4klJbc35irh9qidJ9wKaUJvrq7dSbkhskFQk6coRp
	LDjsQVrpfJiG4LPZkhbdE1lPgFBQEV8BunO96sSfxCw5Usy33p/Aq/0drWh8X9LJnbfbW0y06s1
	Ax
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7ddbffe69a4mr3104429137.6.1798121253768;
        Thu, 24 Dec 2026 06:07:33 -0800 (PST)
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7ddbffe69a4mr3104415137.6.1798121253251;
        Thu, 24 Dec 2026 06:07:33 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm124583465e9.4.2026.12.24.06.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:07:32 -0800 (PST)
Date: Thu, 24 Dec 2026 16:07:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 9/9] arm64: dts: qcom: eliza-evk: Add native HDMI
Message-ID: <nggnv2ik3rxrcyengmrlltjhhkmfhqs6n2orgr2xz2buv3uo5r@jrbxzrjndzwu>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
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
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX1QDAR13ujLDn
 YndCZ8gZayiZ1PsGExt9tq72wnfIhSSBY0Ygq/1X69rNK0zdkOCiy7MbnZ8b6HP6OXQAMjLqtzI
 eaqfBEiD4ojin5R/jgsTmloXSAD+iw4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXz1ppObKAodYc
 AX5l98lVMRXOyt7TCjMBGEUlXbKq2UXx4zZcevFD8IsntBR4kA9QERS/Dc2j+VnBoHwwiignLn4
 9zBx8FfA7dcQXg1bi2z/KVjwuFYHM3T2iSGypYEB4mTWoq7lgEsieiwhVR3fF/gY+/9rduyu7QQ
 VQSNXOzPthW8JpBvp5xBeGC1YQaZlRmK+6yRJqcjEYWXzP6NVk8f9XGxvNyYZz5kNbBsSyd89iA
 4r1dRpg87Lt5n3wDCf3MTd5D209rPt9QJBVePNusGtPL/o0yPyLuhB3KpjBfP71KjE5srQHy/1w
 ivf2oNB0ZOfLpcyXpUygKBX8QF6/jwytG+jOmzEAS4CaXdYdQD5OJJt0F26y5tBmyTt7LutlEiH
 U99vXytYmpaLBDaHaOtmq7gPRG6EPrzSce5A1qjDWet4+E2Ue+s5yE3kGVKt59AyVFVFZD8Rtcd
 0nl4PSeIMx+HPR0dpZg==
X-Proofpoint-GUID: 9foxX9R99FQGxjHcH5-nTnH8preazJg5
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2d2726 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=dRVOcV5t_X_5DyVn8ScA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: 9foxX9R99FQGxjHcH5-nTnH8preazJg5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240056

On 26-12-21 15:03:34, Krzysztof Kozlowski wrote:
> Eliza EVK comes with two HDMI outputs: native eARC and via Lontium
> DSI2HDMI converter.  Add the first one, with the 5V power supply.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
