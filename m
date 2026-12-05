Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505399;
	b=x1sg8rZoQtSGFK3H0OIOEISRdif/oqPl3hUbtvr8q+qv+uBsoJGkw6IFYSuQ4XXE1tAc
	 HIB5cE6aWMOzxtZ0LZapbe4OeI45xHGVK0wBccZEw16H4g6PEjZUSUdU0RUSV+6q1Dypg
	 2CwlMAvj7nMsbtJFujhHIvQ235m9kaGdq6mTi+3uU7Zw1Olr8nMfBfLBKzyC1sR8+ckos
	 dkUqrRCkEeiG94fQFeOSrJxUY8nI8PB0nv90Ljsz48GQXqd7OAisG78Mz5nmyEVlAGOyT
	 OU2OseR77MVA/3Db/ZzljDmVpOkX4cdGiyr58pdIfXflvJ2EybQhLn9gf2CbKSzhH5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NtVBK84TbaiGsWLf0KFrbuK0tYRkWBjiQTbwKW13/CI=;
	b=f4fj/HLdLhKA8U5jPHuSP5WVoK+KV7kO0gIx97w9+V6wmuvrW5uYU2nHtPU98GFNdVnO
	 jA4/Nlm0BWv3O8ylZ1tH/2ZEB16jCZJNZcLbXCal3aL/4piXdjKH1OGjPYVmU7X3nm0AI
	 O5hDNQT/vSdyokWNj0q8CUaaODJPvsahaND6RTCd3G9Roy6AY/TP0bJUplJiZcSxCD9x2
	 5kK4yTYbj5YOB/ce4hSG8+u1zwgg+25vEEbGWk3KP7lNuHg+UHyFT/A3xuuKb8Id35m/U
	 ++qPBQIPeE5VXMmeadKn7CqFYNBKus1lIFi4jVD8Ygs9VfKzYaDkdFuapcO6CrRLqhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye2OaFMS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSh9q2i3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C17606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 21:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C17606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye2OaFMS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSh9q2i3
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K5seg2685369
	for <devicetree@vger.kernel.org>; Sat, 5 Dec 2026 21:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NtVBK84TbaiGsWLf0KFrbuK0
	tYRkWBjiQTbwKW13/CI=; b=Ye2OaFMS/5qygd8lC8IVxOnGQL5w7KPPA33GDSG4
	p2hAIrmODn89A94NrkQ89R8Nb8wKPGWM4bmJl0LKtjrtt8aNBe49QxlUOKU8sr1p
	Yb8jd4u/wXisr1l5HS+l00SE5RnqOCFvxdpAxdcot+yuqI3XJJIl6i5LaMyCq3SR
	1kVOI/9cupRz1R95BC4HrNLHlyf6aUjKiVQUDslDdOF2kRbu2e0QsjjmIF0RqwdD
	aguw1W3Vh2KJVM/mLbAuh2gEP9ZUyo1sZ7SKMLxWxDPgLAIBWfLydjM3l7T+6Wo5
	qAzkcX9P9cv/MqowT53i3bzNRVRhGD/wd1MHaFd1IdhyBw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk524dq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 21:16:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so414807185a.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 13:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796505396; x=1797110196; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NtVBK84TbaiGsWLf0KFrbuK0tYRkWBjiQTbwKW13/CI=;
        b=FSh9q2i3yECQvbjrJBAsuFR2ruvWYi/TMNSLMZLGTldI1T3EkHYpwyaAQaPGFQRU1Z
         ptymcu8WNicYdOTmfFEpsNIH8GYZzn6NroKviUbOx/VdII+wpiukuSuKPeeDFf2J49TU
         eVTMNEzYg0k9Ot1pvQzTpj8w0QG6Q33hbduHyo5z3foaTCvsufO1XE42w09zz2UrjOy+
         MA0podH5nwaTI245a0TIP2C7YVgNQzG0n88rhiRD5EXI24p29LFPKTNmPJ05dlO6z+TS
         kNAVVu+FqGJWdRuq1/ejM0sZMgUV6bAx9d3ylPu5r6L6VD5AbWPYtffuvp5CPI67L0w0
         lsrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505396; x=1797110196;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NtVBK84TbaiGsWLf0KFrbuK0tYRkWBjiQTbwKW13/CI=;
        b=acDQ5Gl+HvuWnlGMFrJ19eblmrmzxASwbGkubIPfZboAxqaixAcB7JL/2z0YNTM3IZ
         zAKOVoFDp+BOJ2NYaafZ+5k6PhMmBoNGAQhGoRbsDVgETD+4GY5OBoBhXgnW5dH89AQS
         E4uJN0eABYP0GiWtVK8r+RvHKDK/mMfKNr5q37VXq73nEoq5Y+guqljFFexVSFni2NB0
         ri2AaljQptRfEiuO13/3lMGVEMQCZpLsO3lVraL78JLBZJ7fMZHhZym+okpeCsROyyRI
         QR52TwchyZm8niXWwzcukp31HWtDOCC1IR8+hPlUrAhGtO31KkV+xqV4rOsxtJ+ilfTI
         oheQ==
X-Forwarded-Encrypted: i=1; AL+hErHJzEJXPYtQFoETv/8tR+8wZGd046OWLzZ8ryZ3lKwTbkGG0sVyg6SIo0KZ5u1rtYX6XQElQr5dZtwv@vger.kernel.org
X-Gm-Message-State: APuU4Z+gQ5WuWerUaTmRFlRzBUH8HWfvousmRsNw2ssLUb7grCC4Qu3p
	luqva2lQAJRXBLqyORXofZ1lt3FiQ0JNy2LPMcZQ1U3XZKE1YgeG+qVQ9cZsMKDlgMR3TTCd1Mb
	COeqOd9M8LUp4QqmTQm43ruaQvGNPXwKY+aIFWtBBAVcAfNVI0LzgppNxR5gICZur
X-Gm-Gg: AZFdTZfJxLOuZXq6CqnEu+IWIwesg9kBJIqjQLOwwHIn9fPoGE4uCAJr5QcJ+kzC+Sj
	D//Sbi0eDLBhaEPcUWfCKc0Ffl6tejqyTmAxndQWlAfC1STIpHfBVheO8TpGumT8V8gAEhlaiSP
	yByXyD0cHdEJC51oubE8MEHlzLU59oracEVWeJqTwYh+aHNsIVInzLchbVQZZV1y7C4t8nlZmqV
	BjA7w43lkQvkaAeDzfBG6NIT03wGI228gsNZazJz2TAmUGTMIhKtBCVGjIyr+YLBWk3ZCGPhVAv
	b7o9jQO6JpRHGBn49oHcWd5+MK/0ucECBAf2O5CgFXxIbEXwgm4iC+A6tjaVbtb4BXvCYT2YFdY
	o+nCGZ5HipOObak7BkD24l7W7lWc7srMW4HtR2+smvq2CH1w4tm4xsMJkmoxTeg==
X-Received: by 2002:a05:620a:29c2:b0:94a:7ada:a2fc with SMTP id af79cd13be357-94a827e169cmr956179785a.20.1796505396349;
        Sat, 05 Dec 2026 13:16:36 -0800 (PST)
X-Received: by 2002:a05:620a:29c2:b0:94a:7ada:a2fc with SMTP id af79cd13be357-94a827e169cmr956175985a.20.1796505395611;
        Sat, 05 Dec 2026 13:16:35 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf168b1fcsm56102805e9.0.2026.12.05.13.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:16:34 -0800 (PST)
Date: Sat, 5 Dec 2026 23:16:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Christopher Obbard <chris.obbard@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Drop
 serial stdout-path
Message-ID: <ujentvcp4e24ukswehwznancwdgdzjoevguvbqzokz4xedkdl5@p352bqjy2cz6>
References: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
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
In-Reply-To: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NCBTYWx0ZWRfX4+vIhEuU5Hxr
 JZU4vhWHT+BKchY+34lq+/7Bd7c97d8RVuNkvfvHd4PZ5oBZqIdWxWz6wmP8d925V8mzJGAIR/n
 vWKkDmDNqmSgZ1EZwiteJbkB0ZVy2Ds=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b147f35 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=aFnrYhuI4gMcc6hoiRcA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: kwvN-vOPTa5qlPjd_HJhHy67Nz1TvbnZ
X-Proofpoint-ORIG-GUID: kwvN-vOPTa5qlPjd_HJhHy67Nz1TvbnZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NCBTYWx0ZWRfX8akS2KCkVIjU
 it1IXYx5Uf0CGdo/FP879MSRchYoPv1JgiOVz08JkxQVtyPOVOavMgimK7jhuGK5HYoFI53H97+
 fHU7A+oqaRRpZBUfYAzxjt9I3YNZlzD67EwnycifeX2hUGEz48GZosoNRAnmGSfVGvFJCQcDiXz
 D6DBkePtt59GBU5S9tm4dFEl0SUr2Ttx2uuM1IgHYl142/uE1vw+Xdi37A/n7Tsw0VN2e9zRsxV
 5y3vy3JEZtGHW76dsBcx7ypXyzes0/xN0u19DRaoD3OczTzf6cP9Wg8AWoOjv9dxfs+k6XmChTo
 QR27VTlJYeFSRHgfnTgS/xMHPujogxA2SdQHts79TAoOt1Ya+NCuUZO3AUKs3C+uJVSwaK/xXk7
 6YncKaiUQx/VlGKceNdsFm6aiX0od8Cqyio89G4DItWYnk5ZVgSxXcQpHpOYgUinDd6yQppvHE1
 LZ2yhGEpyLUawvzSY/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050084

On 26-12-05 18:51:41, Christopher Obbard wrote:
> The ThinkPad T14s Gen 7 sets /chosen/stdout-path to serial0. With no
> console= on the kernel command line the kernel uses the DT stdout-path
> as the preferred console so /dev/console becomes ttyMSM0 rather than the
> framebuffer console.
> 
> Userspace that keys off /dev/console then ends up on a UART the user
> cannot see. The Debian installer, for example, detects a serial console
> and starts the text frontend on ttyMSM0 instead of the graphical
> installer. The panel stays at the fbcon banner and the machine looks
> as if it has hung.
> 
> The laptop has no user-accessible UART so drop the stdout-path like
> the other Glymur laptops and the x1e ThinkPad T14s. The serial0 alias
> is kept so the debug UART can still be selected with
> console=ttyMSM0,115200n8.
> 
> The patch was tested on the device.
> 
> Fixes: 300f5c59beb2 ("arm64: dts: qcom: Add Lenovo ThinkPad T14s Gen 7")
> Signed-off-by: Christopher Obbard <chris.obbard@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
