Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413376;
	b=OzlPRLQotd5Bh5dRBbOKQvF6rDyUi5zW28KR47v8FsZGBdL/x1EgOGnks6slceap0KwE
	 t/qkB8reOFpsKQdboDS7tfxQ7PZxxxVYd0FvUuEwES3h2V847mdV+YVDzZYomt4oKZaVf
	 s38M4/J8c2hzoKUQ0hNIhH1J16uX+E7XyxqTKtqUPJKyfXY1uWICG0Jp0cQY7BWnfnIal
	 UiVlO+5uC2pb49W45jnqcTRwGUWjHuvGunjd5l33Cuaqj9EflIw1ZwvRaY4n+kW4+qjEw
	 JZKrxV7Q6UeL2gluB3IJHlTEn/RDD2g9bAc4A9v1D0X6L8MGVDBh14eooXXJ52Vpfnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413376;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kXeCOV24dg7BfX9/XTeM+T8AWnRxhuXeJA/iGIqWJ6U=;
	b=T+5w8B+BeJ0XwAvEKkxX+YOh/xLp3/h6GEgHGO2IfbdJtSVMszyW1ft4NLSkFYId00TP
	 g9SF/Gc6zHeuSMSL3qYsl8omNhlat4tuvJvIb0zjVIde+V0zlTpMgM5bjEzDHXqvCxyVB
	 ovCVxSH/oKwTZmx8rpcgOgWkvTlaCdCATWFOR6Xltq+1R5uTO/GLKiBK3bxPt6ZjlvOKr
	 I0DC6erWtH4uuMGto4GUdrb5GdU/ohxl5czLR0o71CwJPb6WZC/pD93CcOWZqQYawhbjy
	 YKfMcCzhRm1fv77XOxa7Jzo59JMXxWJOOY0WJoMA0CQ0rawwSrxiVoi6qwv+yUnOhFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTvvM25q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXx0DbVp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3C5606A327
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3C5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTvvM25q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXx0DbVp
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B9573805327
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kXeCOV24dg7BfX9/XTeM+T8AWnRxhuXeJA/iGIqWJ6U=; b=NTvvM25qR2kc4F3f
	WB5HzZcT/UuHUaBCmXcw3kffX+DqATMC69qO13cv8vj8WFhjQHUtH80puEThzxbs
	VS2kfY3kMb6zGphB4ffHOEtjYUHAfITySYXuq+drZGAeAPYTK4v+2rxcAOp/KlOE
	QLm7ihZxBbto8HzsduCkStq72yPi27WIQt9uFUFuwzXt48K+4MnyaPybVgVpZNL9
	3y25pSu+gOixc2yO2/TtnmZWg4ps0ZHp8cMCBWQUfa2oij47NEO2uGW42PaCN47R
	i0GhFaqaZQzc6Ae+W5jnkCxNXBKUUd+jJ8fE50nygn+ZWXkkdneeGcf1rbz0IrKi
	/TSGHw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1t2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:29:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so2989021cf.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413374; x=1798018174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kXeCOV24dg7BfX9/XTeM+T8AWnRxhuXeJA/iGIqWJ6U=;
        b=VXx0DbVpfIMVBOmN3HDEjNBzh3FMYR8ugcwtT0EsRoP1/SOx8pbAFjkHl1gWj8pLeU
         wCUxdugfxwaW1PxnwbMhaJoQ+NlKRrY1mrRDko6jwUmvILMiLCUHPRgBN8vtOnD3X9j3
         e2geG/EqXUDz1LXP+6mhlc5dvYcJ+4sZYGwlOPVxX2+FB9js5ZkyFO+P9mZE4oF4ZAwg
         zvCPN0XL8D1Vm5OYaXCXI8/rJPFXq5i+L7ah2KKT4U2B8q92IEr77oFB5FM78RVq10Gu
         sHv4wSkZloJTTw6K+HsZmmgcbxk542f3EHSjFRxr73A6bvGv3i9Id3DutrfIT1F3y2Ev
         IPGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413374; x=1798018174;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kXeCOV24dg7BfX9/XTeM+T8AWnRxhuXeJA/iGIqWJ6U=;
        b=q4Pf1ftSm5AtdaY8FGhy5ka8lxmIAFWWn2S119apM0QLQU3FrUqAEQT8fINbojqlhB
         Dw4V9bziNdqFptHAUnuwYkBG7bRmCP+8GffV34zcCFZt3jj0tCyC6Dl/CxwOkRmuxoa9
         z1RusfRzHnfNRMlf5g2pPdacrlDlmyZkjz8dCvAn1ZZpa4pgy2XfCW1UnGS3UW0zCY6b
         UxNZRQQpVqDGeZPSc5k4iMDuwXqQfwPmw13LQpkZqOG8IPpUKFThGoiPIYsp2KYXjPM4
         n7ae52NGLXmK6hziPMNhBo/qJRZnWYuWXy+uuW2LNDtQEjB/b2ADGtE8wUO3EgHCii79
         pjtQ==
X-Forwarded-Encrypted: i=1; AL+hErFQvCMvWT3K9+zR5ssAkMNsn4xOHW6RENVfln5egDvne8fTgYf1756QAk1Ywej9bs+e9PphKgF28Bh8@vger.kernel.org
X-Gm-Message-State: AB4q+uF7vIA/ubd3iI7kHEkLDiN7WNzY2Rzf3qI+iocwFQSvWo8iJXRG
	WWZtCpVFU/Mu3mKR2KalgYgn3sZ6njNhvtP8ZgYd0P+RMIRE+dAK8TI8a+hoGFG7fIldTAJgn4C
	1UvnnFbMccmWez+D/ZHBbDR1akJ6MSRWhIPsg59BEA2JZ0rvrF2yp2c0o4AOamRhL
X-Gm-Gg: AZFdTZcmE5HVo3+nkB5+sczwDTtZ1FKNWcATQn0fu4URsp1Kq0c+8ktxCH2KfFURiDT
	XQWaSVcbRrKwum/s9XEKkvpe4L+5BwRbbPfPsecW/OicYhE82xH98SwnOgxyrRHaRm5BZnC7umx
	bLsFSHVD2recvGi6dNoDRHx1Tr95CFzhZqcPJNATNxTReJECvcPUz7Xtw5C8Tg34BmeQONUk9Zo
	p3qNxSw41XKkbO8hIoDQzWGNTJzPQO9klXGxYbqpj+7UAd2S5aJaoiYWlqqls0ak7Xoy29tRr0w
	8Gy/VjIIVx0y2QVK0tKKATBCS2tkAJIdbInKVJv+1TCht3ZUid5g/3LGXULCG8o6vbJCg/vcILN
	uHeuIXFZkKntj+ZNSKowMVU1purcINuHVSoMkzbK0NMOVynsedYEWMMxyfEDYJdYOIMO3d75o7o
	/3iLIIzw==
X-Received: by 2002:a05:622a:8595:b0:560:25fb:d98a with SMTP id d75a77b69052e-5603dcf0b77mr41198871cf.2.1797413374266;
        Wed, 16 Dec 2026 01:29:34 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:560:25fb:d98a with SMTP id d75a77b69052e-5603dcf0b77mr41198611cf.2.1797413373799;
        Wed, 16 Dec 2026 01:29:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb2c0bsm62338766b.45.2026.12.16.01.29.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:29:33 -0800 (PST)
Message-ID: <996f158a-8cf4-4732-b5dc-1fc546926ce6@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:29:29 +0100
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
Subject: Re: [PATCH v3 06/18] phy: qcom-ipq806x-usb: power down the SS PHY on
 exit
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-6-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-6-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2259ff cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=7qSxeczm7Lfxqn2MbEYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: kJGwxQVuUmoB5ZpcLX3puGKLf4iXJyk_
X-Proofpoint-GUID: kJGwxQVuUmoB5ZpcLX3puGKLf4iXJyk_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX/DGkkhY1OpBa
 uR/LMiE8vHLMNcQln4EVEWEbwCentpVq1auYNHjcrlvc8V0Qowtfb3szxL7jzpXJ7PPzE+G+xIv
 VzKYqQRWdFcKm+fpgY+0DT6BHi4Hqfs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX67Aa6b8WZIBW
 O3uSvGRDlwigx0YDl4MvQ1qvxoxUyLMeE8xtHnN1J5xz8xCggRLQ2l4vCc8TqvV2Mm0m63jWtcK
 DDPT+qwYTEMMZc9OtXuYz5v3VehD5Ye92KzGY0OOVh2s9xLMuGTz9we8XFk5HyCKAabkyCgif1X
 9teSJmHkRA7hV356Lh0fith5M+4yjSdVwda2W9uaZME7zSZJLVoUpBXTqzYNvnhCmIWzYIt0Qzq
 JT0uRIRJUGN+cZKWXcaA5uJZucbr72BmDms+U3R1+EdEHvR4Gf3ODUMwEzgLt1QaYP6aH8+X1xF
 nk+7ZTpSz426IurbL5K3B8gy86CTB0zLDtAqMGhIXJye/N2EMGeu2vM/zxHrMYLWNFz+424qqIu
 8maIC+cBq4tU46uS4W/taB06aRL/u4+Q1Zf1mMriM+e1Xhi3G19MWUyFboL+AOnkm9kVwrVnOIf
 k9JSBWEbHzLMBnD0//Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The SS PHY exit sequence is meant to put the PHY into retention by
> setting TEST_POWERDOWN in SS_PHY_CTRL, but it clears the bit instead,
> leaving the PHY powered.
> 
> Set the bit on exit, as intended, and clear it again on init, so that
> the PHY comes out of retention when it is initialized again.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
