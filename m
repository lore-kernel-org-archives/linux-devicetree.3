Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726496;
	b=RBMfthjqbjkqoUukx56lg1Wkq9L2ROy3JHlHPOdSgt0Jw/+gAj9IuoTAXzlTpLRxefq8
	 qultWvQ9nUNxXklcjJNzvPPy5nF0ZFbVyajLFotkkneI0SJtG56BFvHDiEyEe6AUd/uZi
	 BQreSA2qzYm+aq0FRR4IVkMxaZyy6r4SWmzpr0NTpb2A2cjPRqJOQH/xXyYJOtAyiPZVC
	 ORnNU+NA//4E2VHmusfamhfP0I0S9zfv30PE+L+XezC4Tk+Q3H6et8fkgzTrnHD+6FZDq
	 oHuhkRBc1bPkQCsU/0kEEkMv1lnN/kbMCNmGGL7ovMY8+0r+KQgeMc5FvwsC11xgZGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8MqrmgAHLfVK7thm3JD3mpkr+zb/Lz6SPJDk4xbORNg=;
	b=XsQPqmQzHblzAvHNaLOcKd7CYQkI69uQu5p7FSM/s43uqa5ofnTS5TWuLhBwiKClyjfz
	 iV8s+P7qdg1o/g3AU65xmqh4gAKpVc5BwrA2aDDORe28bSrirXtaEGIls7HBtRRnqqHvB
	 Hr5OmLX3B74y7Fz11iYgpoejUhqx4OpCxsSMUQKqnW0151iPAY4Wnd5VpuHfDopgprIdt
	 h8PMrDNidShnQyIP32g4cfJP5k+U7uO4+nKxRx5oR2M+h+Qc+Ma00wrCIC2QLczK4McbW
	 I8aelVx76nf4269m6RRipvdMrJoxd9uCi8ODC3auYSsxLMQgMTBYCLqlHghHjc9O6nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YWHdkCYq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1kvFnRP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53631606A33C
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53631606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YWHdkCYq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1kvFnRP
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886rPB1745606
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:41:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8MqrmgAHLfVK7thm3JD3mpkr
	+zb/Lz6SPJDk4xbORNg=; b=YWHdkCYqgGyZiG68qiRcuJ4sFJZhkCo5Dvx3e0qA
	loXuI7/cBWSx3vPYv2Jk3uFVFvXPCjUpObsRIAk+k81ugrhau5h+9Ph0+lTyK0Fa
	EDvyfHJjzPEDoTB04C8j6Er75o+SLae9Y5LAnU6QANif8QhNGS2ZRH9BbAhDH2dR
	9Xqu5lgKo3H9NsYwEt+KAkmFxin6UJYn48LBeeuUNAlWNYbHuqubBr2nNFigr/J5
	qP/EPVFDndyImMRfmijI8Syd0/9twA6lU+zuHKwdGSJMd8PxzdXIiPkApJKOOVS6
	zQfe3n2yZFKhAk2IB9Sifq+u8RspDLj11FSqVCHTwRjQyg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3erhra-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:41:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so684613485a.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726494; x=1797331294; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8MqrmgAHLfVK7thm3JD3mpkr+zb/Lz6SPJDk4xbORNg=;
        b=T1kvFnRP/X2379vgppP44lXY2BBAoIOseKlINE4en+UtXAWvL9Vuf8ElFnB3UHTT1N
         UdFYeRG+7ZB5Bvbh0Ar1k45/tvZiXV9I/KJ//L3bdzUlqlXkijMdWlgl657N2MpYIRIp
         M5ewTfhnu+mdgMuoDB3Ekofh+O4cTDZxCIfc0hFc0Ti+g3tvCXsinqUjpGsJ6Nju7VFV
         kqZrF3J7Xpfa88OKs5DL4xQN5lh5eE7ppFC9MUxW9iYAlHymMFPQwIgJgLJDPT140awO
         SaFF3faN2jZehiNCtj/L0r/8FhW2f0K2HL8jAYqzteOwrMFf+TuCHP2neltoQcbbJzCx
         v+Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726494; x=1797331294;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8MqrmgAHLfVK7thm3JD3mpkr+zb/Lz6SPJDk4xbORNg=;
        b=1SVnTjyWSqZDRbWVeHGhABIReCmdxuiC3tk7MFWfa2kPIYX9/yY29EAb1hw6iCV1ZP
         +6eAIx2Uka1HJCLgDZ8hk4zM5SF2IJR72uT0JfwWsQVloGcMcWcaS7G9xtaoA9jTE9DW
         8p+He6wRZpoQWFT1W5VlDa+ZHrtFjcW1wyixmKucjhbTay9CqxssroN+q/QaOyWuxN50
         8liUydqoA111xBswswALrh30R88ymgi0Eqsw+j1920yI6xFDIL2fSVBEp3pdRIJCfsQV
         8EylkOySXOGnDJBT0m88bR7GxpcC0u1UVYVM3RPL2FJTvF6gA2VrriELvFMavRZcoDs5
         V/Zg==
X-Forwarded-Encrypted: i=1; AL+hErGCBbYMhFLO49O/Hy8ktjztyTFZZeE2unIWgF7hxJV8GN1NyyHB1yxvAjl2yyo3Tq2b2FKYdSAKil2M@vger.kernel.org
X-Gm-Message-State: APuU4Z8cZIFpTxjlJGQhtitjqS7Gr//2eTK8UDyVCV85ZsbuPKbhkrLu
	hurMAtQhoQs5pExLy8/vVQS8th1sqU9Ff0Wr+MgMdQmwrVd1ZRx/xL3fY26920HIy2a65CL+LrU
	DsSIo5sh5M/+6FVLKLaTOApRQnPbHuTuqcQLD6yigT2fyJfi7PpWeeG2CIrRHnZBs
X-Gm-Gg: AZFdTZcBEHlEJaFZN+ac5oCPzBARC3gAlp7GEKHsZh5neAmN+aRaxN4xL09roIm+R8I
	HVLORg27xSc8lPecD237P9cYAh6+vsKxx0F9Zb0+gyQxWEcLJLIIP6zu8hLMBz7NdVWhBo8OyrH
	GdsF+oyIp6cq1UILsRM6EpqSwjed00oi+aAhTu3BvrVU6Kr1TyYQQI7NlCynolI8zPAdpHLR9Qa
	KljMItFEWxXjgPSc8ssW5meT+GggjmzRyDhfc/IfydCfZONVcCQZGadt/4oChCkbG5+td3OquOH
	g2XxVpDEc2yC9zTshYWLhfjueotN/mYD5JMYgF8PRpC5kJ8eiMlFHzWgi/QEr6i07vZjTlyWyhv
	bkcg+9DlK3/WzoiJ1pDIQG7CrScP/nSktF0WTwOfOAqUSSyxRT0PigQKCK7XV
X-Received: by 2002:a05:620a:5404:10b0:949:727a:44e8 with SMTP id af79cd13be357-94ab27a718cmr335775485a.35.1796726493498;
        Tue, 08 Dec 2026 02:41:33 -0800 (PST)
X-Received: by 2002:a05:620a:5404:10b0:949:727a:44e8 with SMTP id af79cd13be357-94ab27a718cmr335773785a.35.1796726492867;
        Tue, 08 Dec 2026 02:41:32 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a19d7sm36514615e9.0.2026.12.08.02.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:41:32 -0800 (PST)
Date: Tue, 8 Dec 2026 12:41:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sm8650-valve-deckard: add Type-C
 connector
Message-ID: <xrhiwpyp3s4lpcpbi3zskrbqydryf7jba6nlkdwbv4majious3@rblvpzbdl5ok>
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-3-4af33e89ea9e@linaro.org>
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
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-3-4af33e89ea9e@linaro.org>
X-Proofpoint-GUID: hVX1egVoRXKfDJblX_-vQqFp81tIlsuu
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17dede cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=EjUQKXRHW6SIlQkBmAYA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX/cxmihQ2OOnD
 KI14P7dLXIbNm9xNKcVHYNxWmrTWZ8ucIqMajmAFqwMtEzy8RtjCa2L4e1AZz2zprbZ+W/jQ5pc
 qQgS/MOQJ508sI68Aqp3sOwy2l2JOe4=
X-Proofpoint-ORIG-GUID: hVX1egVoRXKfDJblX_-vQqFp81tIlsuu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX9+L/pzh69pQY
 U3Dl1jTjup5hZYgijaFElIZVLGi/QJfJJ6Og6UKV+gbLAQu1cEb1MGmzPB0U+frACyKv3c+Ege7
 9gJq+hvYlmpefZgPaHLAZf5Ykp7V9EWU6LP7SrbiJ4OMILzjtOibxpNbLBcr0sdRzOQ7daudZ0C
 2CQY/A5kbW7XdrZTzhBvVo8JlZqSuRcsHV1llUHs7MrXm7FNIljj9PhMl92Jp+9T0CkA28fVsbx
 G0apE+hjpQXkqiw0CLHoX90SkSxy8E8AIb83UbxlzpT+i3TeC2TErsryscz5rQDs/xbAT/6qO5f
 jyWPNEQqStYONqSV5LIn7NFbGiJUpUZIyWMfrKhcg+O6zq9CkSdmO3nySOCixvF34UQqkLIK5iX
 lPOhjirQZpMxo4uWUk2JwslF6m3fK8Ctc2UajNAU2c24Y1/2t6w6yhOxVaHB2S6ITWlaGhTEl2X
 6ZzZd7isHJIZ0TZjMpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035

On 26-11-25 12:54:08, Neil Armstrong wrote:
> Enable the Type-C controller and PHY on the PM8550b and add a
> connector tied to the USB3 controller to support dual data-role
> and power-mode.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
