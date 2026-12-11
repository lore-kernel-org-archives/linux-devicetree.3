Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000268;
	b=M8YCfNxvaAFhM5rReqKOoQqDBmU3zmu1FCJBYTEG1I0Q22jPsREiWYl3F3kEcccThhIJ
	 Ot6GvF8U1hbJPrKixK1/HrcuAqyMKhg9qPNr80pR2XccjBQDW612pDCeOdBDrSa0U20j7
	 tlB5iarueD0VMdZxarBJ1ib/WvDMVCIRRqArZeIzT1ZIvWD5BLWUW7sn6KkUxtRRYQBnq
	 KvZhYTkf4yVgZ4cHatKh/aExKhgxKc/Vanx+gh3X7qKEKLbxQz78781gDq/HvafpvM1gl
	 HT6AbtnAB65cUW4yDgIOD0HX1NjS7m1ySYRIql6AB8KoOxvdy5MkYtMIt3UZH6IMlGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=;
	b=H8a5tQEP6RshsPy0iarKwj4aDc9JQVxI1jT6Mu2mmjUmuSQoIOG8YMRkDhMN15Z6VjQt
	 DKthWcWNuJinsOwLjVH9DYdlOERTh0UI15/9GquOi2si4A0xbE0zFLzNXjcmP6KkEeqjD
	 xSnC8XXcwULVsy26DDs/SlSjwlO8YTNHO7YFANTzu3fNt+es68M+liiwSdx61V9V4BEfX
	 IBML2vGcvDeQYD6pl8PijNIymUXQE8E09WKRNHkaGXrTozBqIMahpoXpccRjzJQTyBs87
	 W3qfv+IysKxPRUmvYDeKikiYHRYRGTZ7jERG0dqvxgjiz+L2RV4qlxYxMAG1hK0SAZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItsH74AV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETacgP3W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD48B606A681
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD48B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItsH74AV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETacgP3W
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qC3O3115204
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:44:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=; b=ItsH74AV1n08K22H
	/emFlfQ912vOmvopGzr9D2kUSRxu4/n/nfE5uu2aWC7N7vtBNnc55uebygLj4J6z
	GG3DXkUWZ5FFtdweiQw4/dpY4q+qX4ZwOdJxZI1DBQrFMCwVEyebY/dwfBsJsMjE
	28035LFiiKl76vx0kQTxtitOZn1lIIfFvNbRJRZ89Y8kqjgze94zAmqpn/YRv00L
	eQliewIaqNtLqevV9pV3aRin9LI7eAbE1CRBJH9utRxrze/Mx897aMOFTk4UY243
	foLnhslBT61LZLhGZ9O83jnTpl3KtDllEgrGz5wu0NXkfg9PUdh6MxTGBmSc7W05
	GUR3Vg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htkded-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:44:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a39a014daso3937185a.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000265; x=1797605065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=;
        b=ETacgP3W8cxJ1xKn0ZbjkchpUD5vEmYiRqD3N0JibYY3RsQWVillvstQXBKhpueUg9
         c6zr3n/wLPPwSJO2mY/PVmeQxt7GDPh1+cmH/4RZtFF2nulsElFGb0ErEEGfYwEEPqDd
         aaTEPLG6JBOoJ8HKsuubvgNfiALLsrL6byEEZbC/wVVp3rzOgskDVFPXIzvhp3lkAcYe
         GpSxYQRRwX7aDhWFBdBYH07lFStAPBW8R5jf1jksiBEl4uM8uMLiNGKBMbN2ZBZECozo
         bHt/VmoxwMjlycsrONGpTQ/RYDQ42NlhE1+nM616BxC8+tADowbIXUhd6GEC05qnJYsT
         Us6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000265; x=1797605065;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=;
        b=VzFxi1wpxN7AZlLLRgAFVZY9hcQqtwEqO6YL5Iuj28QAQ19CULMn8h7RQ4MBaVkwA9
         MSLZBkSpIihhcPJrxdTUeGYQqXcIucz5oO1q/KBap6JDYHEjvpb3WVB2D9f+f0xhfEz7
         yhAOSTucoi1kfX3wlMEid/9TQEt2rJXPAR7Rbb4qrZq4r+N3S/hZvxrEXGDfqC4vli0x
         lwnJ/UMbrHfZlDSj/VLzakDi2VVa5zl2giehW1mI7706dsb74Ix7wQIVfNbhqK1GRe0K
         TUF3ZonzQaGy527kA+anhVI+vrmmFAMo2jhgap8sEv2gM3dI+2oNYmcN+M8hhL1wexL5
         Vacw==
X-Forwarded-Encrypted: i=1; AL+hErGFfWc/Dci/t/bNrBnto65acaYM5Mo35oafV1Idmz35D2Ow/rTGsJdpjRNBDUSPYjBSoGGkriaoof1J@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z8ymIXDejD0YI3AAsysR9afHVu8OGBfsBGA5hbZIGHb4AIIBW
	4DP+zMenVwKCaNXUnjNsRFINd72cd8qrmePmzu27r3xBlFZE/32yEzsnh2a6nd9zr+fGRGoD4Ef
	mMXDYc4PJYB6GJ+BPUiIA2FHhbVhYm43Y0ZJY6lUOyNrt0YgulLHj8/adyfpYKFhNu87tZarX
X-Gm-Gg: AZFdTZe+61Zaz/DXWaiKbHwYXkESUf2Ei/bjCcLgloJQZM47ezNTU+vgzihOGkPlwAQ
	emWp3/uAIpqe8ySSetxVHTyT5o6x6hPUyGrdGjMr1hTUsFGg9If3Qca1XZsR8dl0FiK2ZVDC8Ji
	m3qdorOt/ha7SX6oZjKRDBGxboTP5YtE0MuMXJ6PYtKQwTU8XTYmE0lFnD8j1GLcJbXdFcNRxPM
	QPRnihSVZhAucHrt3wDIA+GI5jez5dqtKoiHBWtyxJgLSBUwoXahv4fMp5yDILdAESsxkDtF08k
	3noyVHDiRUBac6S7G2gryZP6/+MOlaqaMvZtm9Iich5dMKAhDS+G/gcopDByr+BOAKhsrpL2k5z
	BTU/IB8+cF9iSD6Wa1UyTI+gNmXQQXbsF1ugHv0Z2bBC1lZ4ii9Hu5jJSzYHFTxxzof3c+fQ=
X-Received: by 2002:a05:620a:a0d4:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ae6db29c4mr367438285a.3.1797000264896;
        Fri, 11 Dec 2026 06:44:24 -0800 (PST)
X-Received: by 2002:a05:620a:a0d4:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ae6db29c4mr367432385a.3.1797000264249;
        Fri, 11 Dec 2026 06:44:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14af0sm605657e87.22.2026.12.11.06.44.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:44:23 -0800 (PST)
Message-ID: <539040de-e051-46fe-a2f5-58e38d9d2932@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:44:20 +0100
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
Subject: Re: [PATCH 03/11] dt-bindings: regulator: qcom,usb-vbus-regulator:
 Add pmi8998 and pm660
To: David Heidelberg <david@ixit.cz>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Robin Snyders
 <robin@snyders.xyz>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Sebastian Reichel <sre@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-pm@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261031-pmi8998-vbus-v1-0-4d805e5a0f27@ixit.cz>
 <20261031-pmi8998-vbus-v1-3-4d805e5a0f27@ixit.cz>
 <8433ec2e-0f0e-4816-b3a5-6cdd7a6d1040@oss.qualcomm.com>
 <3c21a85e-4aa4-4c95-808e-a73a6e4f43ab@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3c21a85e-4aa4-4c95-808e-a73a6e4f43ab@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX5SinLStHAS6Z
 i6krsUNMnqb/XOEdurl/kDRMGizZ+UFHc3J4JRsCFoVjEGMgXW82odCzvK1Z1pL50KZc7Qh0YEC
 gjIpJLo3entme8CcIeCd5cF5A7QJL+d65T0r6AI4P+1XHIMqFFmkNdvSXCVP/SQW35VUow1Z++N
 e+5LW32/HVvTaqxtjdYb+kcP1wMsJJ4uJGusd+acN41FcNjboGvNv2ol+883MKI7RBmb6yLHPyU
 jGZvka3LbhSndAQlUuQbFL7Ur/GSXEn5DLDA3CilI2kuPaX1mElqOx5nb7d0tW43mDYgEOwBGDw
 fF8dLHstFuIRVdkMoEHO/zVx+EocLSmZ5OwTfuLb6WOhR63nngWDb4Wj0u2FZgmferHfamXcFWh
 RNZIemaBxnU46tyCeJa6ywpgJWX1P3277yohKzVDlxypp65SksH2OOfDHjNE98xLWRZLxmCji1V
 dTARm5GFlqUUTAwihLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX/1y3ok345olO
 K42FKj2mL8xjpYZiVyHyykS+MMyvo1ic2NBL+xlQHf64/9p0Y3IWwcDfpuhSbgezSE5PlbCGGeI
 F1ny7GgOrdiN1ej7ss1chDZW3UmlD1M=
X-Proofpoint-ORIG-GUID: 54r6zbaAUsjePH3Adeu5lOQZkfWj84Ff
X-Proofpoint-GUID: 54r6zbaAUsjePH3Adeu5lOQZkfWj84Ff
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c0c49 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=soiY5HRRP-u14HR2CXIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

On 11/2/26 11:04 AM, David Heidelberg wrote:
> On 02/11/2026 10:58, Konrad Dybcio wrote:
>> On 10/31/26 4:05 PM, David Heidelberg via B4 Relay wrote:
>>> From: David Heidelberg <david@ixit.cz>
>>>
>>> The VBUS register block on the PMI8998 and PM660 PMIC shares the design
>>> with the PM8150B one. Define corresponding compatible string, having the
>>> qcom,pm8150b-vbus-reg as a fallback.
>>>
>>> Signed-off-by: David Heidelberg <david@ixit.cz>
>>> ---
>>
>> This is absolutely not true. They both have a similar CMD_OTG
>> register at +0x40 which makes the driver seem like it's working
>> for you, but otherwise the register layout diverges a lot.
> 
> In that case, since current skeleton and implemented features are common, I would add separate pmi8998/pm660 compatible to the driver, without functional changes AND without the compatible fallback to 8150b?

Yes

Konrad
