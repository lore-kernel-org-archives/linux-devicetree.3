Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892331;
	b=yp9NoVOlhQ8iaLbDYlYHm50COXylaLjaux2eZAihNIgDmJHmKDvJnx4aM9OuENwwjzrb
	 4EeVPMQO+UlSvxSapxnla+wZtCXPteN2o6n147QCiua9DNv+V1i/+/swZhyQkorpStbX1
	 vVDU17Kr4gmvdmmFroWtQVcq2CLZ6UxvO8+HH9n3O1LXzyO5oqdM6hms7wyXcQvHIvsTm
	 JCv99I9U/ubs4vFpchBR6aMnRG/dUxbJ80QU7D+rLG1YK0BobteeIVhZPfq3/7fLAl1HZ
	 Syk/sea+CckRqwxzb/WaxaYcJXioHjeLrIVrCH0pBOA81gIX/JA/HfDzPqAJjEUaVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/mEijsn7bq2mBnv4Kt3AjJkidstkxCnZIXr53MsywmQ=;
	b=brK7YZQZJixYOs0DP173BPnJH1Ny5BU70QOXZGzG3Rn+vSUabzo/Y4a6+pcCSpEzdw0w
	 hNREYJGsXpaWNInFmdv6sXuN1AI3i7I5dwI63novcATufwZJmP9HHzRU5JwAEki9VjoXg
	 zDp1FzvJuZ8SxaN9oB6RAbrpg66DmnCLfSwScShsZIePeZPGjbeT021BVntSx4XKFEHI7
	 K4wz3SrFOBvBIyYHmj7tpvVPRzOnXjgEBYR4fvIafwZ+2H8O8TzajqDB2MtQabGfcayAj
	 aZ0SWJkJYFbzJZiPauKzR7mEJRVAO0610Vv3ISn3bPx88c6VasLKBrkYhCs8Nu0/X7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdehPfBq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alAqriZE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260AE606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 260AE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdehPfBq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alAqriZE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2nKEe008102
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:45:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/mEijsn7bq2mBnv4Kt3AjJkidstkxCnZIXr53MsywmQ=; b=QdehPfBqfV1Xp8xq
	kNjBNF9rnCMym0xMPiYNCTDAqGjf1SaSttXDtA1DEnDG8+Nrg5P/sAMSmSnO8Aqt
	Y3a89Q+aarFnAkPyqSpDz25f4UaEH5Z/yolJ1ViQKETjT1t1/MeDzhM2uaBAeRB2
	Fx9Z8fnLJ7ucr95o4livL3RqmNhM2iSqQcrZogGnOV/2BLjYdJj9NpkRY45CZNvo
	O6FEZ9qcIc9Dro118aiE/OHrg8tQc7DUQnaQNYst6OZlCOyoybKo26RivhcXsLvM
	35XU5PmN/3akiWbrbaLMZXAq4XG+gE02ZHe9bLoEAx9jwrqkPWwgV06EFQAUJ32I
	rIbyrg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg02q70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:45:29 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3ad11f50so3693731cf.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 00:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796892329; x=1797497129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/mEijsn7bq2mBnv4Kt3AjJkidstkxCnZIXr53MsywmQ=;
        b=alAqriZE8xn+SzB5hCdGvkcRAndiITsh4DF9uU3kOWeVy1WXSud1sVTr73moZN+9iX
         klAKq10duRcTUMCz6LVXSSQp4G1o5zze0TJumOrVxOD/8gOdgx48zd9BxIOvK2Ng26yY
         rWrKsw7hjEnJuYRDHgSnuE2QbNtes37vyXRFzc1PKsYBy/yZu8P3nf1L1H0FIj6PavOx
         G7/7qmVEZFP6f5Rpa56TLDtt67JJknq11t9IC41E6x6WId/AbOdd0s0wVME98LHKPWrz
         DHv4n8Wp92fcHJVKbpiN8NIsTgDtdf7mWEAweXMLdSY2TC+wtrhzRRHMAp48wJ7AIma6
         e/mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892329; x=1797497129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/mEijsn7bq2mBnv4Kt3AjJkidstkxCnZIXr53MsywmQ=;
        b=Z8zve3qm5OOnd8Mt1R78D6HHNLSdEhzCcgsHx6cPTWT7YcQlOcNzC9efWY/hpqj6w6
         BWvjsPN4jA0/lhFXDwJz1Y/az0efbwrV5ogtF/IRf28yB4X+tgKBLkejNE7HTkFGLjHm
         A2w+lr9mnDA9wIl6ldnRaKzR+m7qkBdOUQKFnTIuDsazCS6wTbrOpLObulzSeWFBQB+g
         En5xDHJMauB5Q5mKH7ca+OqYUNafUbZolEdyRhfo5q/WnALqTdd+QWaAnmiU8FuBy6Tr
         gMDU85dOIARr7/fz8a5qgUvd4JvEkNlejPY7iwVtGc1GAyXSdrlgzRQWop+u2j2LCmpT
         Y9Dw==
X-Forwarded-Encrypted: i=1; AL+hErEyCBkyhY04JNw3W4OawPJNGE8/oLe3/64VUdbLYrDwzmZ5U7kSD3twwgPjifJWT3NaOBS2Xopt1f4j@vger.kernel.org
X-Gm-Message-State: APuU4Z9P1Ss3f1/8RFzIC9hTTNohjlICo20z5arCgtYCr0RgdDlyAXU4
	UMGLfqru9xdG1Q0rjRtYgPnaBAMldKlWqxLeC1HUEQj5McCQwGhHIXLm6qxMv9BsEwWyzCl2x+H
	c9mpk4ipopJ1S31xk3SbmXPKkn84O3HWEhsUR/tE6OCjJiJh3erHbVMpHEO9+lzHr
X-Gm-Gg: AZFdTZe4M/ZPNFQXdnXYwRPiZokXNiR/Ntx/z/WZDErXKen0EFhO+BmTJi5eZ9y1Nw+
	NTIYtFOHihprewL7oyVnhbP1j/LLuNWtKXzbwHCJGV5//RVhJnnR2ODw+djD0xdzwU/1bhss3Wz
	sunBBIGE/DqBcGmfjN5T/QiQm/25ej7BJknp1AqBfke6TH4bvUvX3ScNwSNiu4bYnEhQOepxzSQ
	5SFy0H6RrBbm5u//5ETtGt2w4J4uOE8nz45vPxS3SMczAiU2SliClDCaAn34+okqtggSZ+SBik/
	vzDk8cGzSvG8UWWzRbopTVi89/Ol7BmYg3v2IsrmfltuO/dwYjWIRkHCYM6TdmR07sOJf3hCdmY
	8gmLGn7J+i3xwNdxBBjETAgEeNhCKLm2DLAl/4RoLBAQaESJUcS8DaLHzhKtS4zmp+p6l3ho=
X-Received: by 2002:a05:622a:aa0a:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e84fbcb0cmr68527781cf.2.1796892329242;
        Thu, 10 Dec 2026 00:45:29 -0800 (PST)
X-Received: by 2002:a05:622a:aa0a:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e84fbcb0cmr68527281cf.2.1796892328576;
        Thu, 10 Dec 2026 00:45:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c51ed2sm162610466b.60.2026.12.10.00.45.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:45:27 -0800 (PST)
Message-ID: <00ae4b48-28d3-48f2-ac5e-d41391e80ad6@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:45:25 +0100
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
Subject: Re: [PATCH] dt-bindings: usb: cypress,cypd4226: Allow pinctrl
 properties
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>,
        linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        kernel test robot <lkp@intel.com>
References: <20261209-cypd4226-v1-1-cd2e994d438d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-cypd4226-v1-1-cd2e994d438d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: mLpL0T72WaloJbc26jSCNx2ZW3hq4aDD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX3YSfrZKR1Y9J
 z2WhxeZTqCHxY6zaMaOpGFFQw0YjMDKwUcLrLFxTe8CTKrYyJVhePPe6S1yAWEfGcFn3pYFoEjb
 u8Oy/UXVvzgK5mSg0hX1ylaFzC22WxWcvMywiE83W5NvR+LD4y9UCLsDzipA1I2nlpVB6S+8y0t
 SUDU7Nz24mJZj09kPVhUx/AhXNcfwj85kKC6wDaomzqG5koSx1V75r/uQno/OYJtHRKfvy8oXqj
 yFxnnjqyJAis26TSSTCVBU9Axa8tSFvG16BwvZO5jI7mfoVqn1qcdLAGeJNQNYyijHNyQ4AnWdY
 N0hq7lJBTbeZNxEfwQ5e2ispMP3tCFZNxj0QMKqpny2kEKKUrEyukcO1HzSs1r309f2EnyCA++2
 X5kzjpLHLs/T9PLQ/kN73bYNUkeb51a92p/MBxwu3Z1n4SDT7mjIEf7mS4Fn8MbvgpYbLoXpdWJ
 vPaLaf48m/xNw+GWmRQ==
X-Proofpoint-ORIG-GUID: mLpL0T72WaloJbc26jSCNx2ZW3hq4aDD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX5juEIjdf7Xct
 8ZH9QuCBqqJJwK8eo2+kc+W8QTCuPQbupZN7wwAklviLH+hrk3vxztHRqHl9cY9t3qIITgJ4gqZ
 wQQXhw4zsXxOFUwurQQVQidPLggbC+Q=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a66a9 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=Lni4-G4XbGvgDQ5KZmoA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100034

On 12/9/26 7:31 PM, Bjorn Andersson wrote:
> The CYPD4226 binding forbids pinctrl properties, causing dtbs_check
> to report "False schema does not allow" for the Arduino Monza
> controller node. That node uses its default pinctrl state to
> configure the host interrupt GPIO.
> 
> Drop the CYPD4226-specific prohibitions and the explicit pinctrl
> declarations. Let the generic pinctrl consumer schema validate these
> properties for all three compatibles.
> 
> Fixes: a11d61551ae9 ("dt-bindings: usb: cypress,cypd4226: Add cypd6129/cypd6229 support")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/r/202610151448.T0qpz4x8-lkp@intel.com/
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
