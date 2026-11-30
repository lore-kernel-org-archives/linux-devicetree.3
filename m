Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040619;
	b=tpc6owEtWFqkQQ4ZzmKRrCcj60JiR9l5V4IJljg+dhTr0MFJ7PtRObSBdvuFwwryGRy2
	 85vHklV73NxlFT/QlDGNIrY29rSAVv7H/RiLaznoHJAtXcY/5NLIIwrdAjJ8v+BbGOJzA
	 pjtzjhnVVF0TWNeIi1KAjx+jAMNyJK43H85kkI1GEX7O5kNU0587EYJZ6CVvAksn0hWEM
	 QqBrKMpfXjb5alUJDkAxGN0rCMfzllCwVi3mNb/MGxS21sG92swMz9LjP76pFZ3uLXfS9
	 99KTU8N889/gJRnmrAq/6NeDczlQZsDAnMbWuHpaldv+mMKA/tofMTPGWkHuxGIyZHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=30SVLq52DAJRqABIZS6JyC5fO+VNtb+nwXQkQQCBaBQ=;
	b=3jXUYdQRKFSBmyuPiocOfeZYT4sn2z/qUWGXkqC1taeQ3VEDv6gzntPxd5smnDAJaTqQ
	 GNk6WUUXK5Jw0thUV4jClT2UOLTvlvoM9dN17GBGd9323lQxNCHeE4asQS2sc69BTGQRH
	 ZQclMTk1+wAdTrD6clu2s4DJJmsYmREITtR3azhCXD9ybpykkDmKWKZVexU8SDRKDgOpQ
	 SStfjANGDRFTmXu4fA+MIZ+uyyaT+zAxbm5zvU3crAuzf7dfHUTt8FWCA+Wq3vDUlaLRk
	 2MbV+tttM811tfMTYZ9MNymZoqKvFWEV3TkHqECaX501zRwlX54S1ygEDI7x0flLNsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D54fkBCw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KIS8uQjY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B34606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B34606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D54fkBCw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KIS8uQjY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0gO1721483
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:10:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	30SVLq52DAJRqABIZS6JyC5fO+VNtb+nwXQkQQCBaBQ=; b=D54fkBCwQDxLF2Hs
	6h4kP6jZd9vyXOFFD4ndE3ex1l+Jpzpc/86P3z1dOr9kWK5ux0txV26OEtp2jFcg
	RqZCAQzIQPslSQHsk5mDIhaWyb80YzttjdSCVq0QtLSdzgo9ZsNCos+jL3tVftho
	hjzh+0w7Ifi5vQRRHkAnbwLFQP0dqRJP0fy6a0ehggvl6kWgbNOFPZcV49INv9/a
	lZj6j76nv7U6afwJeLJ4CJdHrh5s1nhMwmY3lq+vlCqkSwKXmM2AmQtLV8NwCwCe
	p1knuFSDAr/e1xzx4nv5NOlWI592AQq4ZT7JNuVK3jYBGtN30qi4uufzo45bDcy5
	mvrzkw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfs3t3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:10:18 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53657d237ddso16214451cf.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040618; x=1796645418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30SVLq52DAJRqABIZS6JyC5fO+VNtb+nwXQkQQCBaBQ=;
        b=KIS8uQjYWLxubltcHRps52WvAvmcJqjSMsQRTEHoIRuSWfD7DRymZYIW/j9Fk3M0A/
         56DG7f4YfcXPYjUbCVpVWSSjdhXWqf2M4ed41xJJldQKvRjN77caLtuHmFK186/VoYZY
         opEcYlzlCq18nvGnpw2eETfj35TcItO77wspsgX2ujqVe+BhH6Ps0mL5M0Chwe4B0Cv/
         6ZoDztfyUGMFiVG51Zx4+Lkaxwkacfiwiho2c57mRjFhB3BaqRHadzwqy5hgqgDLr8MH
         G9AW3tZci9bL54/6BjOM0s/6Dt3hh/y9T23Zt3nVy1607n6CabJ0LIe8hS2ug9tj7rP2
         udHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040618; x=1796645418;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30SVLq52DAJRqABIZS6JyC5fO+VNtb+nwXQkQQCBaBQ=;
        b=SUGmU/ZN2fn1FXg/lqZ4CESxpKNLT0R0xII9Hx/qCwkWQdl7Th8F3G6gzsxyChGvI+
         xt+EFxmBpbuVHWIO+KLHw0YKnW7KIGCeHtQh/AB3xm1nWd+njbrzh2zUURiB44tLSC+s
         1tYP6v8Ve84lrVWoVFIv9HCUoc5LVq2Nu5eHUKyB6sfFUvrBxN21/2yFakWaq2qcHzvM
         bbX/nzfWenaGBZbKB+l5vu/qXeW6fHpbKIfyFx8qU41f9uwjhrtL8/HiLjuZ2IINo8Ln
         MYxLHUG6nWeT2kLcRQqotTdv9ckKwHPuJ+Cbyeknq3Gbqc3+ctR0QTIOzKyjQYeKa3/U
         zo1g==
X-Forwarded-Encrypted: i=1; AL+hErGHYMOwhV/x8eil2Wola2jRyeJe2pwr/woCDwgicZCCl7vpwUK42d3T5RN09Z2a/R5cLqwlVGBtShz5@vger.kernel.org
X-Gm-Message-State: APuU4Z9CUK8+f7wyXNNPJmrjOP/S477MtuZJ4MRnMFISILMhoZD9jJQH
	6rEB1hxlQRpbwFfM4cdgz/HSAbGKgjfjnlyezr+d//XHQQ3wWLoLHAXzabqlsis1Hn1fvGySbYn
	WqQ6zZNYx1PWv7ZPSM8tXTgGqGAVmwNjUbAvfn0vyMZJYolXQU0LxhvKlw10rgKno
X-Gm-Gg: AZFdTZf8AdMBRnlFdsCIMthYmtIPKMEI37Oc7vkWDkcAEVX9v8vP0bkoEmY4MjwgFlc
	oSRyvfQLHeKxRB4irVtreBkrDTu1oKqbpgDploMhKNql0AuwGxX9d6GNJX0+nzBZCre5S9LaUGb
	YJsXYt0F6ZpsXnUtaIKrSHTgKuG1ujdAO9j7AXLFMfur9PAowD35qWFGY8qCHmJCPOKEUlH/j+X
	Q/abZO9KWCgp2W/yGyF/IEBgoZGChbszf93E3v0N+bAMCoAdsCrhIKPErdb5VaIZ9moh9P2bXRI
	HiyQNkBTAL92jj0G4M0KOe9MLOtQ5yXqPM9bnQcwWj5Kqn4mawlD4JKOL/s77NVbEYWTyz56CKd
	xJkd6pepffUCBpE/CA7Hy1KHa04gtRGDb3zwnP1zZRy3vdW+1QUyVNkrOLPHMWELtN1aMGRg=
X-Received: by 2002:a05:620a:8719:20b0:949:b116:182c with SMTP id af79cd13be357-949bab698d9mr5446105385a.6.1796040617592;
        Mon, 30 Nov 2026 04:10:17 -0800 (PST)
X-Received: by 2002:a05:620a:8719:20b0:949:b116:182c with SMTP id af79cd13be357-949bab698d9mr5446101185a.6.1796040617089;
        Mon, 30 Nov 2026 04:10:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b022b2bsm1161537466b.83.2026.11.30.04.10.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:10:16 -0800 (PST)
Message-ID: <337eeafb-33ce-468d-ae93-7a76eb82958f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:10:12 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm7125-samsung: add grip sensor
To: Erikas Bitovtas <xerikasxx@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-sm7125-samsung-grip-sensor-v1-0-d45dd9c845e7@gmail.com>
 <20261112-sm7125-samsung-grip-sensor-v1-2-d45dd9c845e7@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-sm7125-samsung-grip-sensor-v1-2-d45dd9c845e7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX+69HXR97opOk
 ZMrkN6TniUzVqUFVxFzM9Ywvt+M5X5RlTqfCDgkoquzD0TI0bIRvqQlHJwkX4csbaHvfbObigKU
 XXygUQKTqNLfmHvUmR4KGwgnhKRhZNQ=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d67aa cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=qex7-HbQ-9tnDZ91_pMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: tnL0ta1WUv3jiNwJ464DFI29FbYXTs2X
X-Proofpoint-GUID: tnL0ta1WUv3jiNwJ464DFI29FbYXTs2X
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX+U+wVO71dtC3
 nQ/LT2i02W49AD5429PJfTo4Qi36rqPoevq4ILWXXxAGWLx6azfGu10yj81SZPWIe/l0Yu2MrjG
 zaOAVheduV93PASvncau9daMO3F5Er4+PXFixan3G4Yb3qWNzK38uMksVZOL/knyKZl5DjVCIe1
 4LGI3likFJKf0vTbHlIB6inxfSeYbPn0SxsjkLa8RDEmUFt8tt2+3LQ3tUF9QIjv+xT4+EM1N6C
 NUxNa+36Q+vB8IAFuGtLtO/Ammfb4+menAGUEgBcicaX5pbZN2pmr893uL/gOBzpHNwWge9JRDj
 db+jLlEQhiBdEGCenNaTKA0kNriYeMw0LdVV3JkTYbxq7X+SWZe2kwiz+XjhJPb8kuaF101IrSJ
 aZbwmpuK+AeXuANryNEkGexRn9io6LP7uasevoRKz2mzjijp1iCHBM6wuNBmVDg/9bRcK9XPivB
 TyJGEH3oAbxJvJ9jxzg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/12/26 2:32 PM, Erikas Bitovtas wrote:
> Samsung Galaxy A52 and A72 use a Semtech SX9360 SAR sensor to detect if
> the phone has been gripped. Add this sensor to the device tree
> configuration.
> 
> No I2C bus is being muxed on GPIOs 51 and 52 on SM7125, so we bit-bang
> instead.
> 
> Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
