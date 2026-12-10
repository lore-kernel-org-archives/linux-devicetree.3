Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901813;
	b=XJciU6D3cgkpdD16qy0LO7lSuFQATkUc27uqsyQ3hdCvSSvBI6MVZIVk5N3Sik3SanEm
	 szukHOJQCI/Tz3Vn9bQbDbvwR2pG9aMuHUx4iVsXax0BCvZiR6fzb3Dvf/ZIxWIdw7a5f
	 P8C/n173uAKCGw9MF25hSnmCqh49Z6XtTXvmMUd8CbFXaKj9pYBVorh89sB+LBHpm9KWe
	 k6itbisBuv032sDAW6JV+RGMGU7K+lUTXUllWhvj5B9yJdjCh0AZSJFMSUaiCs2s3UcqV
	 lPCgIHKomQA5h1/HnedSA16eTNE5YmT2uXNJMIi7iqhT1G5cVTtcR1VbbN7+x4Y9N+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3OVAtGLH+i0gNLxEv1MRUpFDbY6XII/xIs8rLcdfpTE=;
	b=GoY7/RTIU14ScpLVc6+Xe0E8xqBOnv6liFuwTUhyXQWDzWxPozEa7pxzYRH6fpql48HU
	 7m4/7mNIAgF8m7zfBOc64kk1cjsr5oiHh523Vt98tyUXTZuHeP2/YDJW9ZZOjTXEnfHF3
	 p3S/IsNuUZITpe2V2CBtZn77fYHWYQwgt/FMqeudP+AN1P9mh72cnmoRLbZ7jlDRWrGLY
	 G4rvRrNJRfg0TEgZ7cT50E3e/8NaUtbA33BfsMOB2FrqKGqmvEyZkVUz45hSYI9H9kFyH
	 v77IV22rvBlcM2UYFGS+OrZom7E/lLxmwx03dI49DY7PrFpIqkHsHzGo9i56tuO3M3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4zUoJlc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PcNugilc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86767606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86767606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4zUoJlc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PcNugilc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OQjh3749601
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:23:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3OVAtGLH+i0gNLxEv1MRUpFDbY6XII/xIs8rLcdfpTE=; b=k4zUoJlc0bGXGOKP
	AIgbQrfO0DO7gCKkXQLoyQbXbJFpWX5QVeWGj8+nbVgfKhv+hJ4auqC1qDvWgLG+
	4eyVs+Jo86KtKdO80Y3S7iDwx/xlyzLSQAvPthAq0fX71FjSx0iDohJis3IT/f2f
	J9+M2sjYTpd9FIL/c62+zXHBFqaY8qqnlIFXZqUkY8nDy/JlX8CSDrc0eVET/nh1
	XDaBPHgTWEuRJj8GrYoJ4EEGhNL3F3lwFVRXYrZEennieo9ut3fAfIZ/1D5haiNY
	ZjuryfwkR1NW3pYrtSIi1q3RmlDuwCImvOhZHmU7sEzo0T5IuAzvrexjiQwDxjbT
	/4qkiA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpgvmk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:23:30 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cbd8c22b1so3792361cf.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901810; x=1797506610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OVAtGLH+i0gNLxEv1MRUpFDbY6XII/xIs8rLcdfpTE=;
        b=PcNugilcqA0LaWFghfIDwyZDNUEO5aT2GBnz3qJGmUIVLkqgLDFhsAQgunI403XKW+
         AcBh1TSkpnkv6aQfjHvm2hR7M720c4PFLaszfvFUtVASX28eBQp4Hedhk/ZmFyWtdV5K
         mFkQQQh0UgxJuIlrhRnIZIBgQfzSscC+chEvkPCI+yucUEVZHrT0pbvu1oud9Z7kQHde
         1AAmtm6K+CbsIT+NWn/xLMzg5vRQDDvG4QsIDEUAH3Jh77Tm3XzPShym2CMi9v/+7lXZ
         C+ov4EoC7sm7I5ywiLHOsL6PWVJz1zgkN5qf/ZuDqmWutr56OydBwRAGh5xvp5/Fr8Wp
         cU5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901810; x=1797506610;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OVAtGLH+i0gNLxEv1MRUpFDbY6XII/xIs8rLcdfpTE=;
        b=PFKAHEECXrzLShXHFLcIZqHzS40iY12IKvWJa7vDW7tvhe6Zw9fO+JoIfhN3LOAvZT
         Kk7hZvkdg+QrFrcWcGfPCmf13o75U2co2RdQFgMetaQchrK3CWXIdrO5QrpISmb9n2E7
         NLu0Yvhvo0z10TnZIvALON6Q/XNbiNPtXpnl7itsUJfYC+Wog7f0Uq/fYhbvMx9ASZEW
         j54duLAii8iBdZqep9jiEERwtRCjVjJss5ygttIDCMLyhmbScBp02zrJuvOnPVZpMAOc
         Wsp6L1dnyzdLiCzXcJoyr1TUegRFYv0FepObm8Gzb4uMnfex17f5GSwDp33PFJmKF2ab
         Zvvw==
X-Forwarded-Encrypted: i=1; AL+hErEvQy7o8KMrhFtVUVyqHtknaFuvlXhTDLkVZDQV48bbw0WIVJemSVWWvb25oj32X85s9UtgVlRnSpZo@vger.kernel.org
X-Gm-Message-State: APuU4Z9iAYjbjoFPk0aji56XYtZOXFZx5EIIhrLnQSl2zMSp9Lk8CGTE
	ZUJsx92byEdmcbm5+3Vgl/2zw4DP0KMQ8mi2ilSuzY4NZiPiU60hK1WD2k8N9k8LUxkEFJiv2/5
	ZfRsimz3FbHGgL2FtuSKpaIIHlIktL+RtB3OOihNqGbSup2cgkboVoEqTOHIQat/i
X-Gm-Gg: AZFdTZcdIksreoE7rXGW7H4XP4uQZm3ual8L+pzrazy/pnQ6kTEEEzHo0hIWxBeWsGu
	GUa6kX/e5YK6NNPNi7Kxf8zoVYNl03Io1woLITGl83CPGYpUw1wXY7vung0JT0o0tAVbGeHjbMO
	n8bXZJQ8IxryXsVJlSE/mfSO5v/KxgvG/2i/kGSicWz1QsgWq6zEZ6jgTsdEcECQH8M6qrnCqhI
	d4bZ/rghHSM6VXVc+7X12g9yOeU3zS89qJBktHoU3UA6V3d/FeYnOx184qy63+9t04Lkf8W9U6z
	NGIue1pwql2bwNsJHrMo6oeoS4x1nlDPL7cxI5J4Nobguh832CAZXeU1uvo88xJhQIJ3Xj8cpUC
	RD6OVVHJWm9l3khrf79ek2J3IAVZ1F0BIfG5UtGxcI7lW84O2vIdvaDp19a6Lgq+FA0DJiCw=
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr62286931cf.5.1796901809787;
        Thu, 10 Dec 2026 03:23:29 -0800 (PST)
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr62286611cf.5.1796901809355;
        Thu, 10 Dec 2026 03:23:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7d98csm182147466b.72.2026.12.10.03.23.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:23:28 -0800 (PST)
Message-ID: <7978bd88-9288-41d4-b2b0-583f87b1b80e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:23:26 +0100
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
Subject: Re: [PATCH 3/5] arm64: dts: qcom: Rename HP EliteBook X G2q Glymur
 variant to -oled
To: Tobias Heider <tobias.heider@canonical.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXyrL8aFeVl3zj
 iGhtK5urJzIqPXc5X/U6ZlVa3Yg+AKAevKlScVJh66hjpFKAMhsvb5YctffYyWO80mj9foyRQXr
 1VEMd+QwG/IvkXDo7PCAx7xl3x0nVqTrh3BSuP5w/dKQYEQAk1bxzR5+w1dnuOipgv7t9+bh5oy
 Ry/ev7I1ez0pd3/JBsqF9LSwBATTOcD1A+AluLvrmb9YNwsXTBltsqQXV0uP7jKvGlaqk5vv4BJ
 m6aVZ8lLMKk3RthUMyignUrTXiHFogWfUoWjJHZaUziJT5dO0+kyeFhF66GkrThW2fP2fEaJEJs
 Jrr3nxtwzoZ43YbiiNVQXHnGWP08lMH0uGAsRyF59zi7u0Md7NNFEYLkJdJ40+vk8Mv1L7Yigxv
 NZXPrRDFVJUUkN0UxSc1DtRo9SWEPuyU5t6xHfG7ct9UqK7vlxFKPrQhZZKZjVvhz6Vtv7o3qfx
 xC8tVZheDo3AgRD1iBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX4QabIp8lnzxi
 8adv7y5zVOZPcE5dEZCYiO/u+CmMgGUjomE0mDQ8b06sBpiy2dbuwv0xVyj68Ibtnm1kxWoSKve
 jcCyAAbLCrPNx4gZvPewCknaO4uQyPA=
X-Proofpoint-ORIG-GUID: g7OHzmD3G7vra7txcpL2fDALibRnJWC7
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a8bb2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=2H3wbWDeH7hFNdF8U0cA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-GUID: g7OHzmD3G7vra7txcpL2fDALibRnJWC7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

On 11/30/26 7:19 PM, Tobias Heider wrote:
> Update the compatible and model to include panel type and rename the device
> tree to glymur-hp-elitebook-x-g2q-oled.dts to match the panel-specific
> compatible.
> 
> No other functional change.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
