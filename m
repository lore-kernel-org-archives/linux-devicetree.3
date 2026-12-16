Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420710;
	b=04YIovoDGiVIUnYheZoEJYsj1Qhh4qwZLIY59VxXV8/p2L1S/qqF9/rV+IlrSapfHz+a
	 Hu1OZUSjYBLcXj4MtrAsFosuhhl8HammT5RfM748D+tR4kZFZNRUL5772j+ZpfnEBb/AK
	 zsX3RA9hQDmKsEIqBh8K1i22M1hHg0HyX1un1qVNES+IVk4GUftNcJLI+uEfNq+L+Ndvg
	 sgMdD4S77wfEtNaBw/WXbVacXV89CfpWqZ6uGazofP2EYsyl77gYunccfe+yKonO4+5L+
	 DK9wnnxPTI3ho47xGXOYg96Y4mIGP/QD3vSblmXFQov4Ejq8+L0HifPn/F7vX3//2eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LO4MYkB/FIPbeKSroEgU3x1XwBFQwmaoelFZiGeCnVY=;
	b=bJBdP/TY0mkoh2uWDOirddWy6J1gLKLnOtc0sv8NbLyWB6GNI4S0zJdeuBhdu95dVWMT
	 4vqqEYXGDrsSozFTDasw2opGRykgdEO9oI52bNhCptqPP5VtLgt3THsf5xsWY5aRixXvh
	 1beEqZDd3NuVS91NO3YIYjQC8nBmQBgypfeAv57E9tDP3OcaQgCkF4vmCEIv/nXmt8pV7
	 whE7XWEM1TTLhwt7e3w7IWKrogHPQ9ZduiggClYd/O0ADL4QZFgUfUsSyWJwxphA32JEE
	 a3nuAEHyS3Xu4HxlGLgEhyr6cXTXllobq5OMz3zRSavhJF/M0YiRx+juwNsTpHn1MHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MS9Q/F5N";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ey0XwMC2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01DF606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01DF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MS9Q/F5N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ey0XwMC2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BBga3805589
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:31:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LO4MYkB/FIPbeKSroEgU3x1XwBFQwmaoelFZiGeCnVY=; b=MS9Q/F5NizpA1k1e
	/JpEjU1vYTe0BVjmq2U+WDupcKgFZEKm1wh2jle07QntrAWcVntyU0mqfRwrP2yq
	W+LFAoQkZzOp2VLTx84CMH/NO5BKX/HO8ucEoKRuoS+Gz630aXa9DHQAIR7AIMQs
	YBLj3E6o4qBYGOHWQU+AuC1sA2GqaNdT1uoV8jXxL/fLXzIa4sqavot76ChCOBZT
	8axL4ucw/rYYPvmyRIyf5cqi30W4ollWYVIJhuRY1p+SnRenccmqD8N3QTX1smX+
	9qxmGDMn+OnGS9gksyo07Ne+pYMzmlOys8SrFTdA45DFOSXfu9t1EJ9iGr/03HQH
	Xpn7Qw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2dp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:31:48 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f02539bed9so30312e0c.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420708; x=1798025508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LO4MYkB/FIPbeKSroEgU3x1XwBFQwmaoelFZiGeCnVY=;
        b=Ey0XwMC2uj6C4gnQjSn1NY6NDUAZhavPY8ee81GrkN96mVIFeJwvnQhuqDO/Sey8Ye
         m6gM+6vLP95F9KOlqrfQrXuQKYMyMom7/dnfhXyL6rSf0MZm+PoQrhotwq4OuZwqADef
         v6zF1m8rPk6hBpKqqBofVw72P9jv/Y3vjqUdvoRsqbeXwIcKyqZo3SzptQvjunufQ9eE
         cnMzbKh6nk+YCele93fDj0gnZ6m5s5huXIWeQUMB1Efz3T+p82QXOGUl0fttt8lzKX9W
         rE3Rh6dmRPcDXAxo9TM2bLrx5wQiLougd5NnrCNUPYPbTOZ1CtSA/kekT14qIEVVEFk/
         d8Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420708; x=1798025508;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LO4MYkB/FIPbeKSroEgU3x1XwBFQwmaoelFZiGeCnVY=;
        b=yoBiGDYwWT3xiABOmN3rHB0SDKE/atUAyCBGniA25Ssps9rbWVYk92iZmLzLW4hl93
         qXnCsxPLou4H25MEww9qRcdAbSSMSnM2DqIzFgoDYA6if9biEFYZ7dn3UqD/E9iNkIwm
         R/OKUB2PjGxZN6yJecK4z/gYxx5YUtm+KnFy14K5stY4W+pRkRvVjqj7xLYCblCcbDrB
         vcg4Ts0iNnTHk8dVaubOabtjr9WfgIZsOh8qdLGAF0xSnb7CyzJByTuCSmFgzkr688kS
         7JEEhYN/69nf0EscC7Ci7VT0Ek2+y4t8HiifSX+6qlAekcO5JGrNK+YJmxSWDeta9jLO
         /61w==
X-Forwarded-Encrypted: i=1; AL+hErF06u4VFNz8LiUQyPRKmobBK36/SZqOpRYpwFxeh9yBSqmW2D3wJWaJB+gLec8xSayO877xpMAbiu6A@vger.kernel.org
X-Gm-Message-State: AB4q+uF75eYeW2MxpGg8CRISDD26/Z3XmFeXj2cCgqAxaLmUGoHw8VMV
	tRkxvLznoVhf7+eTuJig9q60zJoE5K8CrVe2iVoNzcGHC70XXuLZeM1GiYQzlO5BuRqB9QNiBgo
	qT0j5XJSPDW10H7bdFbY9jpQtx4sYHewHW/I23Es7TujsP+pn5G4UPYqjI7cXKkf5
X-Gm-Gg: AZFdTZdpkMOwP0B1iDjbiWrnHBPPiLDjTTyt/syt9C3u5hb5krHZTFA8yBV98UajZAZ
	RLeIj2JGtWetnKuzZ0TnnhhIDGTfdTHRMbLPtwQImRRQg8Q4LhmWjcGgHuy6W1qOnu4FRLSx2zY
	tayYT88nh20gzyva8vsOJu3QfMGRGy7u2nNatqoVTAVljjkBIgDCeggEZ4BvxXI4qISPq5wy/Pj
	Uvl7ON9nz8Tishp8X+pt7+aDwkdx60U5vEWzAWKHGiFyByEgw2mYNfZ3GoekQf7305/Z+t3Hrxt
	sbmEUH4r0+sJ9+XNsq8THYlr+wo73yvl4pwFgX2wI/J392ZlRBYE6+TqaqtOdJcilxVVltzUFlq
	aB5+8TrgwsRp7Dm67puHd7VUTObVWy7kFXNLvpDeRQ/SGk/XUM/+kQeBgFDlLNqA7WxWGhzI6G0
	1UsfpWmQ==
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1273558e0c.3.1797420708134;
        Wed, 16 Dec 2026 03:31:48 -0800 (PST)
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1273533e0c.3.1797420707723;
        Wed, 16 Dec 2026 03:31:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecef67sm70613366b.50.2026.12.16.03.31.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:31:46 -0800 (PST)
Message-ID: <77d689d5-6394-4491-b0c3-b4d382bf4087@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:31:45 +0100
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
Subject: Re: [PATCH 2/4] arm64: dts: qcom: ipq9650: add RDP488 common DT file
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <20261120-ipq9650_various_devices-v1-2-14f53b84c42c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-ipq9650_various_devices-v1-2-14f53b84c42c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2276a4 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=stPS8hCCoZOA5iUNYLAA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: 6de8YVXim7bvy3s-ETJTZivvhQWpKlRX
X-Proofpoint-GUID: 6de8YVXim7bvy3s-ETJTZivvhQWpKlRX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX/4iIP2szU6Jp
 L5N9dfydhsfEC5UC84yD9nhk/Z9YBTIa/gTzSWqkDxuEVfvu8VGurd0lINucVmoy7YQKy/UB5Qq
 wKnkptd9LCqa5WZ3gOgphuJJqRU1hjg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX6YAQ46NjPvak
 k9kQ5XhC1o7dBmT9uZLkYqZmD7zhTc05bLTZai+lEaIC+6ConrIZBJVAz0lvFjFM1g6+M+piiQc
 2MreKBR6W3BL1Naa9dRfF0VYUQpQmjgntxzPeCoufhEPO2uBWjJAr+87x+xhf0spxHeHy165VgN
 y/0kKdCzeDPY5GYQ5u+Ly0hEO7CKt62GtG1ZY7+1hmr0cbwKw3JDGj65WsGotkNaemUBWfzbmol
 lVXDjX/NCCjPTDi0c/w2A9lCKa+0U7IH0puEdHPzZ2KwnXvQaCv3JyTNTBb/quPFCKSL+SXggUl
 47drCZckYUMqJnkndPkrJml8kqxmlbHaYrc2TuW6MC6qNog1UQgwruxs/ibNlyNIEuqV9v22co9
 7yjQuYG6IcXpl5skt9mtVZuFLni9CpF7qrQqEXZ1cGJhgyqVgJH4HNH5mipus+bEbhGDSCbIf6J
 4dsCBQQR4eOcvylMGlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 11/20/26 9:59 AM, Kathiravan Thirumoorthy wrote:
> Add a common DT file for RDP488 to share the common definitions
> between the eMMC and NAND boards.
> 
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
