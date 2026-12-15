Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326770;
	b=Wx9vJobdOxgHFFiB7MLwlu5afYB9J0EqO0G5pxRL4jUpJVO3nHlJNNPCTJGnSFPlcPY8
	 ayMx87HtRzE3fr4CR5I2HWvc0ERTTtEbSJ/BZ2m74mBrQe50j0wkl08aiKvXX4i9J8mtS
	 8cynfewRfv5uVCXlobwqVOPXopBjnUSNJTaNfu5u+Wt4+mCiyN++0Pflt7zpVB7Em4rzD
	 uu/Hy/2FzD1KpQVZwYPkNj+RxF1hF5Pi6KuvO3i605/pgx6VFd0JJbZvRemDgPoeEsuWk
	 QiU6VWtpb1qhjxwfhMV5F7kJe/Nedsjb9XQez5zSZVVcFbdpM0+SOoUqLe2H9qwi3+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
	b=35w7UeFl/kTzIszljEcFUv9dT/QCklAAfa8TTC77XMVc4IEjS2HNYcKwWeYR+ADW4Ijt
	 TfiUac1/bD2ox7tlaUd3CoYIi+xGoGaQPRTJmQQuNtblxwrnSdOUz4h+35L/blN7e8V+K
	 XwPy2cFydqmNRVWbAAZRjzdxit5mrYOmNKtDFoZjjYIYOt+q5XcfQwRVeHU9fdGXN4PKM
	 vRmJLd6UF/Lhr6UNECauMAf+9QPgLrduBHmi6BEROWtgYzTeoOHVJfqbUud/YnXDyORKS
	 eyECoV/XPfRZnGhd93AtGV09hSO8Mx3uc8tHESN78Uwcv7vyc4DmQgUTCnXmXColwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDVtXbQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcmToxpf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7267C606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7267C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDVtXbQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcmToxpf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53V7u145027
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=; b=oDVtXbQeoM0oblOl
	hNn7CDwqGNcBWBteRISW+TiBJs6ItqIK5WT82wZa3Ryf/r2sWMmBtMxmUOnzeIRp
	Kb42b8FcrJUPWcdCmTSkLSmqO4UEyVo7UyFV2uMpDX3k9+isXekwhnuIFENpGBcl
	BUTK659c5MAPujyKTGxsKsw/3GVOYcuUbtIAJgQAdCAhy9716l6ZvpKeiEdA/WxN
	gU/98ymm5OeQRdIu0VcgZkqvuZr5fTdW37Pmt2uL5W4J/ht21xzhDAvrKCaS2357
	IYGIPJBpGbQkNW7v7qjW3MBk17ozraN0aBbKYv8VLXrAPCleLUsq5sddlVbOyrwM
	KFb9dA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh1k8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:26:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602cdecf95so549211cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326768; x=1797931568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
        b=DcmToxpftiUs/lmQTNgiBt0P51dVXkpHQm4p5nVaX/hdMS9PXh4MaQyhHYRGsFATRR
         9Nv1qG+OcsFh0ry0r8Iz5QaXgzaj+/em1e4HcjzNQi0UHu7N58iohpiCwZtfpiGuTfLr
         o36dPFe9J6hm7NTWNemEujBKXxdRUiWTammozs/1VI/1bfN+fJqCvaMWb18gUqcMR1Ql
         ea+DPMXMSOr+iexzX8n/zW1X1sxtlWrdx5LH2+PVKOUu2ht4TOQZCtbHW/HEeqs0loPQ
         UUOpz4tMh7VrVzHXKywP11s/rsTBL4Qnaek1M5SumTtNPaS6wZOAyuGrxJ5CTN4Joe6F
         oO0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326768; x=1797931568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
        b=DCzQcB7Qzd08lNP+6nuBYUGIFULbbv5DlKip9R7f6VM4YlQXiFpV1SxP9fQfkH5sOK
         BoEvM2vLudHW2bYZ8umsp0THR7WhirEleGJMK4pmMs5gO6ajunyBHDJfsD6PI7a/A4h2
         1SoYjRiFV+QYJ0LFbfGfIvlUEfvlns23diOrV9rPTvCgZvTgHN1SZTokNXVKRVM7xrWC
         zI4yYsuNa+75EYS4Y0kHiQKQrmwRIHL3OAXGAJBWLguiHBnJHfHxOL1wN/aBOz5YayYX
         nMQnsK1ybLzTl45qowtH63z4P+TqldPsx52AibHWo5K9HAsCLdAVbxC3s9m4pa08bB7O
         XP7Q==
X-Forwarded-Encrypted: i=1; AL+hErEfj/5045uCYwlJjvICDK92MOtCgG6Dq5No2E3HElFjR5wrP0Bll78RkT/h4jWtlTI+uDa9Dk9+rz2y@vger.kernel.org
X-Gm-Message-State: APuU4Z/amn2KQehrZNddj4wyM5dD1uwRA46omAHOVRXXrwd0d6DGS5v+
	wm9Z8VzE+a9buvu3vcoNEdMO2J27T9+Pjsa7Yqs+x+t3xhARkDS6/8BKZrvFIv5h8TiFK0bxqWS
	FDEPDNhCescW8d9DT4mF/TQk+mTW93C1zXKkg8Vy5JuPAJd8OyAsQsP891nVwESCB
X-Gm-Gg: AZFdTZdaM42jDYFbbbMlEJhxVH3Ukj8prAhi9ad/7vncrvqASg3oEsS421/7gaV8bTL
	TWeYquyuaMCM4J/Y+WVlIQs5hSqL0pyMgrTmi4TK0ZrAic/1hqIrEdxW6GvbnjTIyfAoWnNnwz0
	bANgfPBqeJBhhiTTrHZBakghe+AeRs2/s3rRMgJGS9MFHCUO8Ns2kFlfmQzXJNI6WJgOsgctwRr
	53PBCiqD0Y1JzKpk1ePqM1gcEOF0tPHWgbekavYOwXYsc051jo/bLCo2XKMWnb+ZGSVGXUCBuGZ
	UcPRah5mMAJglyUm9cmqJg2fvCURRlDOEQM4wWC+1eXx6kxfnUB2U7jCNRXm/i9fn2IDfaHfE7r
	zsfTuoflrf9d4MmZSDTvsof+phQWEqC3m8C5Rr6czINjCZY0mOtKYaB8Jcw99t8y79U18BYA=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30461491cf.5.1797326767762;
        Tue, 15 Dec 2026 01:26:07 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30461161cf.5.1797326767151;
        Tue, 15 Dec 2026 01:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm36128166b.38.2026.12.15.01.26.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:06 -0800 (PST)
Message-ID: <3911ea27-6e56-463c-9d91-08d316a45ebf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:04 +0100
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
Subject: Re: [PATCH 07/10] arm64: dts: qcom: sdm845-shift-axolotl: Enable fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7YXIfn28j7LFabyvgaWkh0d1fqYrpY51
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX9WIiB6DctnOI
 75gDfxKUEUGcqskI1gAV8IdIBv4m8WW+DjtgGSzDH1KHbTBrdG0bV/zqQNzZaiTJ+BenT93yMQQ
 ksSmtMLpOva8ZdTofsutfJy22CUoPUWfcd2n+YFfg7GEvqZegFsxxVNfsJlLfILe/q2tbULxoSL
 NhhHaCNMGx2svv8NDw/Vm9QBTp8lCGW/StNSza8dYg8+4dBa+B3as4jkQgRbUGGR4qABRr+j06i
 6/f2EL2kLBGlRbFq97KDWUDIi94SvcKTmPC2rzmx4qHpdB1JjAtTpEmaJzwxwcqLzbDyjN+qSRW
 0ApRYhYFLiQmGjPGCqQsdospvsdAa+E5pnc/gjailjgHkwC8ZV6VLkYyOsbUw6BaohDutUybvif
 w3zS3+ssD84InyWzb4Jtc+f2E9CfV2Jvj6S6xsMidKhve36FnxVwU+JWa2NwER5XLv0jt8VTHlx
 jfWAhsSjR7MqpNHKJmg==
X-Proofpoint-ORIG-GUID: 7YXIfn28j7LFabyvgaWkh0d1fqYrpY51
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX78saOtuhLTnc
 9gZ1ngfZRep5Vyx5QzH7lXHm3oM1FshvCj+ubUG+L5BfBrmDMKxBDG0+n7IXIjomazVEBEqqZTQ
 SveLgpEK3SUDY3dBhTzaZKSC5Oby5TE=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2107b0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=PRGuVaguvd1y0CeYFeAA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on SHIFT6mq (axolotl) with its battery NTC
> thermistor coefficients and populate charge termination current and JEITA
> temperature ranges in the simple-battery node.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
