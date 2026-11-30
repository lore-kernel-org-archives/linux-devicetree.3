Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032308;
	b=Nwk5Envjf4023hMbedzKm8FFNKb/3r7AdC6tDVTyq1AR9pIDRNyktvGXkPBG9Z+kMQXa
	 rs5A05Cg6ZMRsnzIJUErf6KldTEzeMPyCjCR6ZXfSDmArsQt+wsWGxbRpmve4t0i1u5PL
	 Ov748PRheCI9Bg6ffNefNLwUy0ryxqDcgoujqC4F68OYmYaDWNSGQoCBEoYtb8AaUO5Nx
	 NQXWx3cbzKpBxnLQ51vBJGc50fb/ywArYE3sF+rfhV29yXbaskrbaFRUbDfqJFz/UGv+g
	 t1Q5WVXOoBbXqwXgoYedtq631D8cU+nOCtlB4oP7DruxerW2D4NPTg5/bmrOOei0lrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
	b=Q9E6ba37m0D6pJTbx8Av1060pogd5msR1CiLzaJDEjn3TaH/mgwRBL9WcQysgD980Y99
	 3Hxkcr3nzb0p7ZmTcQ3YY7hB5ikmDMEaGqbdJ9Q9HC/CnpgNXRlMBRTC8bOlUh2U0tk9+
	 h1kbuCWpa3mDZ49JnBaYFGdPCCx1ppeIQQ80jXIvCYUo8kmxMKSAiEuo5DTT0XlQSVu/D
	 7Bjx/6MFBl5Kl3uTXRhlK0ZAcJ3SwUBfG9p/sb3d7Re9mWz3GWb7SbKXJ3POfk4M17tP0
	 TzImDYtCES5PFis6QkfCHbsgHCOLlbCWqI5+0f0L8ZAmoY7CSmxaso1URWOEya/OJLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VB4doc3H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bsrm5lRV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E50606A69A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67E50606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VB4doc3H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bsrm5lRV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V6CO1866239
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=; b=VB4doc3Hb6nXHtQH
	oM9icZ+GWD//q74TQY2fzhi2BSffmiBJwZ5EvZWS9KW8PVd7DWRgcT2XN854CCBF
	Z8vWuCRrt9NRgexmnyhoQRU0ehHT2sNg0TQCDlhHYkefqA7wFNxDtCat+WkOgSYZ
	zhDtGT413ATWkD3EpsfHfVQ4QGz0dV660uYwTRGET3Ehi6T1BNEak6Gd8qTNbzVT
	q42YMwEgl4U+gX/bnrSnQ028vSvv0AR7jWeFy455w+dkOjZXwqRo2RyF5I/eagWL
	1kpBzl/gE2VVPVe9JxUEfVdwI8/yKPOg+ZlZsLUIRnXiwA03scoWxvJmXPMxI3vX
	qFUV+w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dqq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94965dfec53so91906985a.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032307; x=1796637107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
        b=bsrm5lRVg5zmDGIFJmfDy6P+ex2d7s7CILhEqL1vuS7/u/32Fxh7X63lfp28go8yYo
         cJ5voM88r1L3eVXisoZD6aZ8EVBkWqdE3DIv8dOvV9/GcQSN7iVXFCxR6Z2s0ogvK5gO
         R0kPuF6//5F0OBhofFsfnDFMN+5VSkiiSPd3Smr979GaO/JT5C/Q+VQVDFlVl6X9NfFj
         dGN1Ld/ZxauxVzZ2V5InkF8lpVkdsDCeyYXLH1jFKZiI8awe3TeD1jdFoLuUTz3KrlNF
         G+t03NNjScko0fAvCTcCnheEGfPnsZSF8EylV+AfLXz7i3IXt5eIKssKJtUqQoXUwosd
         5nfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032307; x=1796637107;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
        b=2BKqo1NoCloRwdn77hKEjazg4FsTQwnVIwk2V7YjabYtlgN6DjIJMpijxSmBXpza7B
         lcwxVfrV/0OfUweC82oiYHz6t7TgV9W5hc6WKY2e4EvAHpYN5kNgNmhn5H5Pil1al8Ik
         lEMxlMpYi9jp9582aOtEhDTc4/5luTHVcm9X1PEUuoUEYDNjSs/j090gHADwJzUsin5S
         xTdGlqLoExg/SGGw0jp2mEWEnDzOAJL91bLpCZZmIRwfdbo8VphJDJveKXYQJ4gZo17P
         2S77mnfYLhiHU7rHJniqN5gxrDrqbu/ZPTQnhSACv+ZwjVnre2tiHtVp17c5ELkOl8Kt
         aQOA==
X-Forwarded-Encrypted: i=1; AL+hErGnioLhOZA91Y7wsjmQG7iJqhjAQvWVlr9wsVOrrCYXPPSPy9RXZ3EphrLfdiUWU9kZttiIOOR0AAgz@vger.kernel.org
X-Gm-Message-State: APuU4Z+tnYdtaexAY+fWEwALpohBEaQLcQDkYx+woTT5Lazn5KwSgvvQ
	SQv/4rxF8LUPxIOChJkxQFQ2pFMT+uIGPw0QU9d9UsDgomi+1Yqh3mdM+9npwbLRibRdOrWcrEJ
	b/hflNS144/Q43Sog/9t7y+UMKa3UEtjpD2OisdcoURKE+vuM5HTIsW3dR/sKmeg/
X-Gm-Gg: AZFdTZcqWZzQ8E5dt20tncoTd1FNTuT8D9kaSX4Vhc42AeplminUw/hSLCyW1Q2PRk/
	6GEYFIMb/45G56aVaD/d4NYaaLV2ERgIXUX0QTGBdoEWYIPFwDFOpM7Il6je0hjIRpakb0iXUQR
	Mc35sOZOjjl90WTt9pFIBGsjzbN5+ZHhJEsZrr2xDSomwozWL3wYIw4PeJE6M2Izu0zb8XEd54Z
	eclTah4LF8QrXMgac03ihQMBpPkwPr6orFmmxNTMvmz66fRUsLSHeH4Vc427ekk95KZMufUvYgT
	PRQiyLqako9UUbAhWgbkrjjMW85C3l6IMFI1087jjt0eTWa8Pofdk6ZibW6Mo72BRrVbpwm9rXt
	EKk+iTq+r7aK2Lyuvhu2STKkRHUuizmrVZXrvU7AuUHMb8ePQRGbD58BOPNxxLrzfW2JrHXI=
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1219709885a.3.1796032306835;
        Mon, 30 Nov 2026 01:51:46 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1219707185a.3.1796032306422;
        Mon, 30 Nov 2026 01:51:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:45 -0800 (PST)
Message-ID: <d5d06e21-82d1-4388-966f-149e68577c7b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:43 +0100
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
Subject: Re: [PATCH RESEND v4 19/20] arm64: dts: qcom: hawi: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-19-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-19-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: PyKQztJT7qKxlMDdl2XkwoVFpL7lgrVk
X-Proofpoint-GUID: PyKQztJT7qKxlMDdl2XkwoVFpL7lgrVk
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d4733 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=EdqLEfvIscyUhf1CPi8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX5rpb1JQASLvD
 WwGfc7tLvDrY3d9yj2n2k1IK1xYUYFiNMAJ0fpWUdUQRUKxTUSm9T7a88l2aLZ1I+JVd2ZNq40u
 yxSXKbDzdbxUjpBLfMIp5tjr8UKkIzE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1JMK9H2x+SSc
 VA6JifQ6B/0QanMk3WjhLan6+DwNxzOgnv+TVQ6MTRVIsTMjiVL2oHKCGK6RVci+KjqpjyGt3eL
 O9t8+9pPLNTHYvhsQTBbx7kXajKqFuBEFhMxQh0BX6lsqK1TiRgabKC4lcQ/3rJQ20kPaCX5PTl
 YgP0MtoHRDhpeHGUZxq5teoYq7GQ+dbu4r1h/iNgcjqW1XZNshj/bLwScFbkbe3uN2DE+kmq7I8
 vJfxmsssDaMP+mKSdbYYmLtLYHavOr2+M0wiXLAh57e6gw2XPysRb8FKtE158A5WCuAJgKUHTBI
 EHiXHR1e5JqcUYVROBh2/6sniiq/YP6LdMIJEa3fb8GBtFkvbdOdJCb3YYy2pBWM6BZnz7RKbwM
 NoxvsjRourm/rvh4NYnVGhbpRQlf/iRwJY6N46tex0G1ISOdyuhiUCdfR+mbYTbFHdaFKOAhlUU
 NKraxIHrIYV7ZG1IkCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Hawi the Adreno SMMU GPU TCU is a separate hardware block with a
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
