Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040732;
	b=I9youRGnlEHBzaHOwpPLD+S7vVIUOkZGGafOcuraU1hSAZmhEQLRhmptM9YJCHgUpGn0
	 ntaxUj/Pc8j3uOs9LSUXGZs3EhK8RW/cmn6xSupJFEv1Z1hI5eaUUYbDe/56+KwsQzZq4
	 Mgx7zoTw7afLwQ/sdstSW4bVkkx0lh2c6eNOtydwKEDqLNgSGDiK5Z8tF73wzWV/XG4qo
	 UOgPp7lYYu2p/SxMqsZ0G9dEtvueMrJBTmOnBnbnoZO0kiHXyHOJ2CfoFurSZ6HdF2q0I
	 L4JmPzmyHmlkLy/XJX3j2u6Hqj8zGFYpJNtyypSANMMKhM1RJsBkICkegOq7tzVjFiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ng4Q3bW9T9H+LLHuxaeq6Avfb5IwC3bqQFmXfWzwPwI=;
	b=G4rhL5/TJAljfqV5N1x1WwH3IsiF+7QhEAk2H86SC8s2zR56BXhKpt52cuiBoGl0pfDo
	 sPSEwns81Oe6RVwiEhwE+erZaDePxyzwkNDwM0uck9wYSJvwWvDTng3KuZWE9KBKQmLYh
	 eG3u1DftjZeFNsAKspv2IJtJKw47MIkn+DfEZa/FO7mbG001vvARytQ4tOn/aGf8XvgRc
	 /iy4wsyb7fhkBpN1jNm1lvEV7VErI6GH5jUFPXZP1bS57Wv++qpztLv0UeOR30gZA3cJ7
	 sDtRXPEUED32QydWzex6L9jtsvDk5RbHggvcCY932I4S/aKB7kyyai2xXnOWrFKHvlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=grQ+ehkq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhQ54r8W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3C5606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3C5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=grQ+ehkq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhQ54r8W
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VA3C367304
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:12:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ng4Q3bW9T9H+LLHuxaeq6Avfb5IwC3bqQFmXfWzwPwI=; b=grQ+ehkqELR62Ef0
	C/asA4oUKI5RTjXFZWyNCefQ5SEoMW0SQ6TNZ+yCtAHbRpK+3anfv1sKsz3eIjO3
	Bi4upynR4CKT3Zav6X6VFizSjUCjyVo4SOgluY489V+eS6QGqq8EW7xje85uNVtp
	VYtUwpNpEeQtqDqqKrPY2jecgqynbAB4Ue4gJnrgOeHLDSsmfPBOgjYWF7Uwqyfc
	T37ifjGKhGYq47oL0OFP90sM5ND77P3X8PoITpUexNAJfXhmaOI+dhpUsAuGipvk
	n7BbpRiOL2WcLfEl70NPDJN2yofLm17d4UwQoLwxX1fh7+kiPTy9KBNVxMuj8AaY
	/I8bDQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1t1td-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:12:11 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so22648311cf.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040731; x=1796645531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ng4Q3bW9T9H+LLHuxaeq6Avfb5IwC3bqQFmXfWzwPwI=;
        b=hhQ54r8WMYcvfW1IsGBULo44a1s87Tvd+1P/UqQWO/38rNYPro9dcyCUoPkbV16AVu
         273eXV4zmJwLmOQAyexQtCMl+CUqhQAehtQtRq0pG6rQEU1IkTEhCPHHPXjWVPtv/YfW
         OJDqd4T/NvY5bcTnQWtomT5JtVNaFI0jdvWhnx2AXZ7TAxDbBo6envChLqmOXeGJ5KQJ
         k3xSjmqoZOCPrQe20nQdRL8DydehiRq1ljR98inpUTGptMgVRHi9VL8jbTKnBHGSLB9U
         sh7H8vBo/pEN17CtLaNQwG9QhUUjkzRUOLHCwouP4M33HmLOWyaKWph/xWbN0M4g7TZB
         lH/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040731; x=1796645531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ng4Q3bW9T9H+LLHuxaeq6Avfb5IwC3bqQFmXfWzwPwI=;
        b=pISvSWaKU7tUEtN4OPg8MkfSOOS67BxD+WGnDc3QQcy2m3H860bHdKIrerJTrJNUuL
         8hi4NTkepU9h6FEvXNjtgXYBaA7jppfdwhqM5+r+G/N7x3gN52l7fTQ2z4tV1U09AnME
         eWQj2HbljqBDR8X3X2cKkAvUElIfAoFO1JN3lvPGS3Sx6OCQ4Y3m6uT3EwvG/U/LLwin
         fdjF2JeS6odQF7lcZbWGiq3uYJYvS/T0fjIYYxBsMdM6Bs3s8OID1rtBCbuEZ4tElaE2
         epXnch9l5mNcCfWaTFJ9mSvfSTPpf3ePi9f8Mc+fCePqPxXzTQm8Nxmm1kbrHNZeee0F
         4KJw==
X-Forwarded-Encrypted: i=1; AL+hErGjneJ/3LisQuJIp+xKJpHxV+bJ42j1Y4TPazQCIs1mUlml2NwRVxSP0W/tkE4iEChl1BFdrn+G/Mp1@vger.kernel.org
X-Gm-Message-State: APuU4Z+ibd250u0wUbZ5JTM6IBpDcHqQVtBiR0ZG0VlsP3OrLJFU/2iA
	baFjantYEbBP04sHx5/cF6j7kRZS/K6kD3nNnviniCGfdzrp/xRqxZ22G2Xlj9Bi+dj/NzD3cuo
	JMtGZ06vyC1vmNaHuaR+5OFty4CTk2EUlIhSEm+W12MsooHKnFk8crfD52pksmXBP
X-Gm-Gg: AZFdTZeZ72LKa1Z/TiV6bQ461Gh/JqRr5j1biwjG3atb6u5nVBgYV7tsurPlqKRTKKh
	DaT2IMa1N4cKFMI1Bm3CaQ3kIQwhUgnMLIVRYo+ep8TjuK6O/weSBU0Wt/1nPFeitU4lhb+pPy/
	rx9YVZ9peWlhSvRyqv2908jXENCxuKslagZG6jHJSY8QLm+9KwEj9i66GdWGaWo7l75wQltMM0D
	5awunyKzOrfnclXd0Saj02xfbD+ijyhyOardpCtq3XToPHSQx6Idu3Htj/QgtjB4q/f8F6kvb5N
	pg2ql8j1SqNpLRz5mbx5mZvRXlmyLS63Ty4eqJ8dG1vXaOg7uAvwY2nogX2qy7ImBl3MBBASFok
	SwaETE+OQe2zL4Rp/REH3qotCEXzHPEDz8eOVifCvdIERS1RqXLA91CJ40RLt5HoeHuFuj7g=
X-Received: by 2002:a05:620a:a914:b0:949:afe9:5539 with SMTP id af79cd13be357-949ba8e9975mr6342213485a.2.1796040730682;
        Mon, 30 Nov 2026 04:12:10 -0800 (PST)
X-Received: by 2002:a05:620a:a914:b0:949:afe9:5539 with SMTP id af79cd13be357-949ba8e9975mr6342209585a.2.1796040730300;
        Mon, 30 Nov 2026 04:12:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51f086ac2dsm232129966b.52.2026.11.30.04.12.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:12:09 -0800 (PST)
Message-ID: <5bcf9cfe-b1cb-4296-9174-591c6a5dd20f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:12:07 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2-industrial-mezzanine:
 Disable ASPM for TC9563 switch
To: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-ik_disable_aspm-v1-1-f43d8ca7703b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-ik_disable_aspm-v1-1-f43d8ca7703b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d681b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=yjaaOI3RpECaTOoKTYUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: _cMtijR5YrqXzmZ9Whd3jIR5nAuX3Wnu
X-Proofpoint-GUID: _cMtijR5YrqXzmZ9Whd3jIR5nAuX3Wnu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXxoblJ08nTMCX
 uYTxiixQyGCKsT3XR3HxA7zCT/FYnkEDPUNlRCiaqvC1orqpzZ+MDb4TTSP/qcCUc3nZPTzJt4o
 CeNz0XrFLbLyQeRd5Kq+JO0rY6ZCqGoSC/26uDBeU7tEulD0AIsfQYgB94RM+n60kit1kf1beex
 34MZgQAoahDWzlMxS90WJeezBawFEwzRctCpCrJZEKfRYzYILh5FvIX+CRL9R+gu2eNN06gtT4Y
 dYAzjRBfeusBUHdAiyLpnQVakQNN++J2HaW5WFrTgb9T33i7UIDyCyixf2C34eAEE7AtJGgqf1N
 XCfGNIYf6kAgHseLOZjoelPxVUqrijPbsgy6nd40qaGs3s1oVMWxGVxeYEISkl2d37/jJVKUTl1
 00/4WkpRBARdlSOHbFOt6sghlSLoe4ItyMe63VOegOWF1Cb31iJChtuLpVBMUs9LGBW6EkxysAp
 SF+D0NpjOVL+dBOUXRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX3zp0zhij5Jh0
 QGreZVljoJOHcFZifVFexMdY4I3yFRK5SqjmOxVc3nQ1Aq1M0gF7OIjl1UKd2kNzjTjg7u+468A
 2CCU6pg+OHjqw8Y0RrwQHSQr21b/p7I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/12/26 8:40 AM, Sushrut Shree Trivedi wrote:
> In QCS6490 RB3gen2 Industrial Mezzanine platform, we have single TC9563
> switch on PCIe0 and two TC9563 switches connected in cascade on PCIe1.
> When ASPM L0s and L1 (excluding L1 sub-states) are enabled on this PCIe
> hierarchy, data traffic may require coordinated recovery across more
> than one link and switch. A failure or delay in one link’s transition
> could therefore make the end-to-end path temporarily unavailable
> resulting in software reporting a link-down or failed return to L0.
> 
> To avoid the same, disable ASPM L0s and L1 for this platform via DT for
> every individual PCIe link.

Okay but this is a topology that we have across a number of boards.
Can we please make that coordinated recovery path robust so that
we don't have to carry hacks for each one?

+Mani, does this smell right?

Konrad
